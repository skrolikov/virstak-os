package com.virstak.viri

import android.service.voice.VoiceInteractionService
import android.os.Bundle

/**
 * Каркас компонента ассистента Viri для VIRSTAK OS.
 *
 * Ограничение проекта (AGENTS.md/BUILD.md):
 * системная роль ассистента и обработка кнопки изучаются только после проверки
 * фактического keylayout/политики кнопки. Этот файл — стабильная заготовка,
 * не изменяющая состояние телефона.
 */
class ViriService : VoiceInteractionService() {

    override fun onCreate() {
        super.onCreate()
        // TODO: инициализация ассистента после подтверждения политики кнопки
    }

    override fun onStartListening() {
        super.onStartListening()
        // TODO: включить прослушивание только после проверки keylayout
    }

    override fun onStopListening() {
        super.onStopListening()
    }

    override fun onAction(command: String, extras: Bundle?, callback: CancellationSignal?) {
        super.onAction(command, extras, callback)
        // TODO: обработка команд ассистента
    }

}
