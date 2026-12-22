package com.pangankitalabs.pangankita

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

/** Owns the engine channel and the lifetime of the launch sound. */
class MainActivity : FlutterActivity() {
    private var channel: MethodChannel? = null
    private val intro by lazy { IntroAudio(applicationContext) }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        channel = MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "$packageName/intro",
        ).also { it.setMethodCallHandler(intro) }
        intro.prepare()
    }

    override fun onResume() {
        super.onResume()
        intro.resumed = true
    }

    override fun onPause() {
        intro.resumed = false
        intro.release()
        super.onPause()
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        channel?.setMethodCallHandler(null)
        channel = null
        intro.release()
        super.cleanUpFlutterEngine(flutterEngine)
    }
}
