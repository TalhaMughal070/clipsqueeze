package com.clipsqueeze.videocompressor

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugins.GeneratedPluginRegistrant

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        // Manually register all plugins to ensure correct ordering and 
        // prevent activity result interception conflicts between ffmpeg_kit
        // and image_picker plugins.
        GeneratedPluginRegistrant.registerWith(flutterEngine)
    }
}
