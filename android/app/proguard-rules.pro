# Add project specific ProGuard rules here.
# By default, the flags in proguard-android-optimize.txt will be applied.
# You can remove the ones that you don't need or modify others.

# If you want to enable optimization, you can add the following line.
#-optimizations !code/simplification/arithmetic,!code/simplification/conditional,!field/*,!class/merging/*

# Flutter specific rules (keep these)
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.embedding.** { *; }

-keep class android.arch.lifecycle.** { *; }
-keep class * implements android.os.Parcelable {
  public static final android.os.Parcelable$Creator *;
}

# For the google_mlkit_entity_extraction package and its dependencies
-keep class com.google.mlkit.** { *; }
-keep class com.google.android.gms.** { *; }
-keep class com.google.firebase.** { *; }
-dontwarn com.google.mlkit.**
-dontwarn com.google.android.gms.**
-dontwarn com.google.firebase.**

# For local_auth package
-keep class io.flutter.plugins.localauth.** { *; }
-dontwarn io.flutter.plugins.localauth.**

# For flutter_secure_storage
-keep class com.dexterous.flutterlocalauth.** { *; }
-dontwarn com.dexterous.flutterlocalauth.**

# For speech_to_text
-keep class com.csdcorp.speech_to_text.** { *; }
-dontwarn com.csdcorp.speech_to_text.**

# For flutter_overlay_window
-keep class flutter.overlay.window.** { *; }
-dontwarn flutter.overlay.window.**

# For volume_key_board
-keep class com.jideguru.volume_key_board.** { *; }
-dontwarn com.jideguru.volume_key_board.**

# Drift related rules (if any generated classes need to be kept)
-keepnames class * extends drift.sqlite_async.api.GeneratedDatabase

# Keep custom Application class if any
-keep class com.ledgerzero.ledger_zero.Application { *; }
