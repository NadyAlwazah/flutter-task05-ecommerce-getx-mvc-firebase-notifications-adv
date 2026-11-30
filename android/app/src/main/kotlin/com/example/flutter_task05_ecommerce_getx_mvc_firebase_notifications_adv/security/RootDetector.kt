package com.example.flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv.security

import android.content.Context
import android.content.pm.PackageManager
import android.os.Build
import java.io.BufferedReader
import java.io.File
import java.io.InputStreamReader
import android.util.Log

class RootDetector(private val context: Context) {

    // (أي فحص من الفحوصات يكشف روت) 
    // true يرجع Rooted اذا الجهاز
    fun isDeviceRooted(): Boolean {
        val results = mapOf(
            "suBinaries" to checkSuBinaries(),
            "dangerousPaths" to checkDangerousPaths(),
            "privilegedAccess" to checkPrivilegedAccess(),
            "buildTags" to checkBuildTags(),
            "rootApps" to checkRootManagementApps(),
            "debuggableProps" to checkDebuggableProps(),
            "buildType" to checkBuildType()
        )
        results.forEach { (name, value) -> Log.d("RootDetector", "$name = $value") }
    return results.values.any { it }
    }


    // 1- su البحث عن ملفات 
    private fun checkSuBinaries(): Boolean {
        val paths = arrayOf(
            "/system/bin/su",
            "/system/xbin/su",
            "/sbin/su",
            "/system/su",
            "/system/sd/xbin/su",
            "/system/bin/.ext/.su",
            "/system/usr/we-need-root/su",
            "/data/local/su",
            "/data/local/bin/su",
            "/data/local/xbin/su",
            "/su/bin/su",
            "/vendor/bin/su"
        )
        return paths.any { File(it).exists() }
    }

    // 2-  إذا لقيناها قابلة للكتابة فهذا روت ،read-only مسارات النظام يلي لازم تكون 
    private fun checkDangerousPaths(): Boolean {
        val systemPaths = arrayOf("/system", "/system/bin", "/system/sbin", "/system/xbin", "/vendor/bin", "/sbin", "/etc")
        try {
            val reader = BufferedReader(InputStreamReader(File("/proc/mounts").inputStream()))
            reader.useLines { lines ->
                for (line in lines) {
                    val parts = line.split(" ")
                    if (parts.size < 4) continue
                    val mountPoint = parts[1]
                    val options = parts[3].split(",")
                    if (systemPaths.contains(mountPoint) && options.contains("rw")) {
                        return true
                    }
                }
            }
        } catch (_: Exception) {
        }
        return false
    }


    // 3-   PATH ضمن مسارات su البحث عن 
    private fun checkPrivilegedAccess(): Boolean {
        var process: Process? = null
        return try {
            process = Runtime.getRuntime().exec(arrayOf("which", "su"))
            process.inputStream.bufferedReader().use { !it.readLine().isNullOrBlank() }
        } catch (_: Exception) {
            false
        } finally {
            process?.destroy()
        }
    }


    // 4-  (غالباً ROM معدّل) test-keys  نسخة النظام موقّعة بـ 
        private fun checkBuildTags(): Boolean {
        val tags = Build.TAGS
        return tags != null && tags.contains("test-keys")
    }

    // 5- تطبيقات إدارة الروت
    private fun checkRootManagementApps(): Boolean {
        val packages = arrayOf(
            "com.topjohnwu.magisk",
            "eu.chainfire.supersu",
            "com.noshufou.android.su",
            "com.koushikdutta.superuser",
            "com.thirdparty.superuser",
            "com.yellowes.su",
            "com.kingroot.kinguser",
            "com.kingo.root"
        )
        val pm = context.packageManager
        return packages.any {
            try {
                pm.getPackageInfo(it, 0)
                true
            } catch (_: PackageManager.NameNotFoundException) {
                false
            }
        }
    }

    // 6- خصائص النظام الخطيرة
    private fun checkDebuggableProps(): Boolean {
        return try {
            val clazz = Class.forName("android.os.SystemProperties")
            val get = clazz.getMethod("get", String::class.java)
            val debuggable = get.invoke(null, "ro.debuggable") as String
            val secure = get.invoke(null, "ro.secure") as String
            debuggable == "1" || secure == "0"
        } catch (_: Exception) {
            false
        }
    }

    // 7- تسمح بصلاحيات الروت (userdebug أو eng) نسخة تطوير 
    private fun checkBuildType(): Boolean {
        return Build.TYPE == "userdebug" || Build.TYPE == "eng"
    }
}