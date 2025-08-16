package com.example.bmsk_driver
import android.content.Intent
import android.net.Uri
import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val CHANNEL = "com.example.ussd"

    override fun configureFlutterEngine(flutterEngine: io.flutter.embedding.engine.FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler {
            call, result ->
            if (call.method == "callUssd") {
                val code = call.argument<String>("code")
                val encoded = Uri.encode(code)
                val intent = Intent(Intent.ACTION_CALL)
                intent.data = Uri.parse("tel:$encoded")
                startActivity(intent)
                result.success("USSD sent")
            } else {
                result.notImplemented()
            }
        }
    }
}
