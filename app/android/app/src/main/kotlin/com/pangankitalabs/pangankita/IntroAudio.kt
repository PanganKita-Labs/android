package com.pangankitalabs.pangankita

import android.content.Context
import android.media.AudioAttributes
import android.media.AudioManager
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
    var resumed = false

    fun prepare() {
        if (player != null) return
        try {
            val source = MediaPlayer()
            player = source
            source.setAudioAttributes(
                AudioAttributes.Builder()
                    .setUsage(AudioAttributes.USAGE_MEDIA)
                    .setContentType(AudioAttributes.CONTENT_TYPE_MUSIC)
                    .build(),
            )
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
                if (player == null || pending != null) return result.success(null)
                pending = result
                startIfReady()
            }
            "stop" -> {
                release()
                result.success(null)
            }
            else -> result.notImplemented()
        }
    }

    private fun canPlay(): Boolean {
        val audio = context.getSystemService(AudioManager::class.java) ?: return false
        return resumed && audio.ringerMode == AudioManager.RINGER_MODE_NORMAL && !audio.isMusicActive
    }

    private fun startIfReady() {
        val source = player ?: return
        if (!prepared || pending == null) return
        try {
            if (!canPlay()) return release()
            source.start()
            completeRequest()
        } catch (_: RuntimeException) {
            release()
            Log.w("PanganKita", "Intro audio could not start")
        }
    }

    private fun completeRequest() {
        val request = pending
        pending = null
        request?.success(null)
    }

    fun release() {
        val source = player
        player = null
        prepared = false
        source?.release()
        completeRequest()
    }
}
