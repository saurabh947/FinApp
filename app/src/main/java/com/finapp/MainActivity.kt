package com.finapp

import android.Manifest
import android.content.pm.PackageManager
import android.graphics.drawable.ColorDrawable
import android.os.Build
import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.collectAsState
import androidx.compose.runtime.getValue
import com.finapp.data.SettingsRepository
import com.finapp.data.ThemeMode
import com.finapp.ui.FinAppNavHost
import com.finapp.ui.theme.FinAppTheme
import com.finapp.util.AppLog
import com.finapp.util.LocalCurrency

class MainActivity : ComponentActivity() {
    // Answer to the launch-time notification prompt (permission-probe build only).
    private val askNotifications =
        registerForActivityResult(ActivityResultContracts.RequestPermission()) { granted ->
            AppLog.event("Notification permission granted=$granted")
        }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // Permission-probe build: ask for notification permission at launch, so a fresh install
        // opens on Android's permission dialog. Only on a fresh start (savedInstanceState == null):
        // on recreation (rotation, dark mode) the first request is still open or already answered,
        // and asking again would log a false "granted=false" or re-show a denied dialog.
        if (BuildConfig.ASK_PERMISSION_AT_LAUNCH &&
            savedInstanceState == null &&
            Build.VERSION.SDK_INT >= 33 &&
            checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) != PackageManager.PERMISSION_GRANTED
        ) {
            askNotifications.launch(Manifest.permission.POST_NOTIFICATIONS)
        }
        // Launch (pre-Compose) window background, matched to the saved theme, set from code.
        val startDark = SettingsRepository.settings.value.theme == ThemeMode.DARK
        window.setBackgroundDrawable(
            ColorDrawable(if (startDark) 0xFF303030.toInt() else 0xFFFFFFFF.toInt())
        )
        enableEdgeToEdge()
        setContent {
            val settings by SettingsRepository.settings.collectAsState()
            FinAppTheme(darkTheme = settings.theme == ThemeMode.DARK) {
                CompositionLocalProvider(LocalCurrency provides settings.currency) {
                    FinAppNavHost()
                }
            }
        }
    }
}
