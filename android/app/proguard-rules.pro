# Flutter Wrapper
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.embedding.** { *; }
-keep class io.flutter.plugin.common.** { *; }
-keep class io.flutter.plugins.** { *; }

# Keep project models for json_serializable / Freezed
-keep class com.bayito.outlet.bayitooutlet.models.** { *; }
-keepclassmembers class com.bayito.outlet.bayitooutlet.models.** {
    <init>(...);
    *;
}
