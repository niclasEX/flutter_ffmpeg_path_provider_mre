package com.example.ffmpeg_pigeon_mre

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        val api = MreApiImpl()
        MreApi.setUp(flutterEngine.dartExecutor.binaryMessenger, api)
    }
}