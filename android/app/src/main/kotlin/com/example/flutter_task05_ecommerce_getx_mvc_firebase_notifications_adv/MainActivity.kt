package com.example.flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv

import android.os.Handler
import android.os.Looper
import com.example.flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv.security.RootDetector

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.util.concurrent.Executors

class MainActivity : FlutterActivity() {

    private val channelName = "com.example.ecommerce/security"
    private val executor = Executors.newSingleThreadExecutor()

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, channelName)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "isDeviceRooted" -> {
                        // الفحص على thread منفصل حتى ما يعلّق الـ UI
                        executor.execute {
                            val rooted = try {
                                RootDetector(applicationContext).isDeviceRooted()
                            } catch (e: Exception) {
                                true // إذا صار خطأ نعتبر الجهاز غير آمن (fail-safe)
                            }
                            Handler(Looper.getMainLooper()).post { result.success(rooted) }
                        }
                    }
                    else -> result.notImplemented()
                }
            }
    }

    override fun onDestroy() {
    executor.shutdown()
    super.onDestroy()
    }
}