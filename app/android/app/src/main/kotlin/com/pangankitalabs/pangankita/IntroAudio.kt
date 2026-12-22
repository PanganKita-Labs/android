package com.pangankitalabs.pangankita

import android.content.Context
import android.media.MediaPlayer
import android.util.Log
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.io.IOException

/** Prepares the bundled music while Flutter starts. All callbacks run on the main thread. */
internal class IntroAudio(private val context: Context) : MethodChannel.MethodCallHandler {
    private var player: MediaPlayer? = null
    private var prepared = false
    private var pending: MethodChannel.Result? = null
    private var resumed = false
    private val focus = IntroAudioFocus(context, ::release)

    fun resume() {
        resumed = true
        startIfReady()
    }

    fun pause() {
        resumed = false
        release()
    }

    fun prepare() {
        if (player != null) return
        try {
            val source = MediaPlayer()
            player = source
            source.setAudioAttributes(focus.attributes)
            context.resources.openRawResourceFd(R.raw.intro).use { file ->
                source.setDataSource(file.fileDescriptor, file.startOffset, file.length)
            }
            source.setOnPreparedListener {
                if (it !== player) return@setOnPreparedListener
                prepared = true
                startIfReady()
            }
            source.setOnCompletionListener { if (it === player) release() }
            source.setOnErrorListener { failed, _, _ ->
                if (failed === player) release()
                true
            }
            source.prepareAsync()
        } catch (_: IOException) {
            release()
            Log.w("PanganKita", "Intro audio could not be read")
        } catch (_: RuntimeException) {
            release()
            Log.w("PanganKita", "Intro audio unavailable")
        }
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "play" -> {
                if (pending != null || focus.held) return result.success(false)
                pending = result
                // A pause during Flutter startup can release the preloaded player.
                if (player == null) prepare()
                startIfReady()
            }
            "stop" -> {
                release()
                result.success(null)
            }
            else -> result.notImplemented()
        }
    }

    private fun startIfReady() {
        // Playback, preparation and resume can arrive in any order. Flutter
        // cancels the pending request with stop if its startup deadline expires.
        if (!resumed) return
        if (!prepared || pending == null) return
        val source = player ?: return
        try {
            if (!focus.acquire()) return release()
            source.start()
            completeRequest(started = true)
        } catch (_: RuntimeException) {
            release()
            Log.w("PanganKita", "Intro audio could not start")
        }
    }

    private fun completeRequest(started: Boolean) {
        val request = pending
        pending = null
        request?.success(started)
    }

    fun release() {
        val source = player
        player = null
        prepared = false
        source?.release()
        focus.abandon()
        completeRequest(started = false)
    }
}
