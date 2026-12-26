# Keep WebView JS interface methods if we add any later.
-keepclassmembers class * {
    @android.webkit.JavascriptInterface <methods>;
}
