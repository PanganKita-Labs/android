package com.pangankitalabs.pangankita

import android.content.Context
import android.media.AudioAttributes
import android.media.AudioFocusRequest
import android.media.AudioManager
import android.os.Build
import android.util.Log

/** Owns transient focus for the intro, without changing the device's volume or route. */
internal class IntroAudioFocus(private val context: Context, private val onLoss: () -> Unit) {
    val attributes: AudioAttributes = AudioAttributes.Builder()
        .setUsage(AudioAttributes.USAGE_MEDIA)
        .setContentType(AudioAttributes.CONTENT_TYPE_MUSIC)
        .build()

    private var owner: AudioManager.OnAudioFocusChangeListener? = null
    private var abandonFocus: (() -> Unit)? = null
    val held: Boolean get() = owner != null

    fun acquire(): Boolean {
        val audio = context.getSystemService(AudioManager::class.java) ?: return false
        if (audio.ringerMode != AudioManager.RINGER_MODE_NORMAL) return false
        if (hasMusicPlayer(audio)) return false
        val listener = object : AudioManager.OnAudioFocusChangeListener {
            override fun onAudioFocusChange(change: Int) {
                if (this === owner && change < 0) onLoss()
            }
        }
        val gain = AudioManager.AUDIOFOCUS_GAIN_TRANSIENT_MAY_DUCK
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val request = AudioFocusRequest.Builder(gain)
                .setAudioAttributes(attributes)
                .setOnAudioFocusChangeListener(listener)
                .build()
            if (audio.requestAudioFocus(request) != AudioManager.AUDIOFOCUS_REQUEST_GRANTED) {
                return false
            }
            abandonFocus = { audio.abandonAudioFocusRequest(request) }
        } else {
            // API 24–25 only support the stream-based focus API.
            val result = audio.requestAudioFocus(listener, AudioManager.STREAM_MUSIC, gain)
            if (result != AudioManager.AUDIOFOCUS_REQUEST_GRANTED) return false
            abandonFocus = { audio.abandonAudioFocus(listener) }
        }
        owner = listener
        return true
    }

    fun abandon() {
        val release = abandonFocus
        owner = null
        abandonFocus = null
        try {
            release?.invoke()
        } catch (_: RuntimeException) {
            Log.w("PanganKita", "Could not abandon intro audio focus")
        }
    }

    // A silent effect can activate the music stream. Defer to players that
    // explicitly declare music and rely on focus when the query is unavailable.
    private fun hasMusicPlayer(audio: AudioManager): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return false
        return try {
            audio.activePlaybackConfigurations.any {
                val attrs = it.audioAttributes
                attrs.usage == AudioAttributes.USAGE_MEDIA &&
                    attrs.contentType == AudioAttributes.CONTENT_TYPE_MUSIC
            }
        } catch (_: SecurityException) {
            false
        }
    }
}
