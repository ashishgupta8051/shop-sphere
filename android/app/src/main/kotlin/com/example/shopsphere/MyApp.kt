package com.example.shopsphere

import android.os.Build
import com.sign3.intelligence.fraud_sdk_flutter.OptionsBuilder
import com.sign3.intelligence.fraud_sdk_flutter.Sign3IntelligencePlugin
import io.flutter.app.FlutterApplication

class MyApp : FlutterApplication() {

    override fun onCreate() {
        super.onCreate()

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            val sign3IntelligencePlugin = Sign3IntelligencePlugin()
            OptionsBuilder.build(
                BuildConfig.CLIENT_ID,
                BuildConfig.SECRET,
                OptionsBuilder.ENV_PROD,  // For Prod: Options.ENV_PROD, For Dev: Options.ENV_DEV
                baseUrl = "https://intelligence-internal.sign3.in"
                )
            sign3IntelligencePlugin.initAsync(this)
        }
    }
}