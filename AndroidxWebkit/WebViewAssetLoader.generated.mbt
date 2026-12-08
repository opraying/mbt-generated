///|
/// Helper class to load local files including application's static assets and resources using http(s):// URLs inside a `android.webkit.WebView` class.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewAssetLoader>
/// java: androidx.webkit.WebViewAssetLoader
pub struct WebViewAssetLoader(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebViewAssetLoader with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebViewAssetLoader with fn from_jobject(obj) {
  WebViewAssetLoader(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebViewAssetLoader with fn static_class_name() {
  Some(b"androidx/webkit/WebViewAssetLoader")
}

///|
pub impl Eq for WebViewAssetLoader with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebViewAssetLoader with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebViewAssetLoader with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebViewAssetLoader with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebViewAssetLoader with Eq::{equal, not_equal}

///|
pub extend WebViewAssetLoader with Hash::{hash_combine, hash}

///|
pub extend WebViewAssetLoader with Show::{output, to_string}

///|
pub impl @debug.Debug for WebViewAssetLoader with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebViewAssetLoader",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebViewAssetLoader with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebViewAssetLoader {
  fn as_web_view_asset_loader(Self) -> WebViewAssetLoader
}

///|
pub impl IsWebViewAssetLoader for WebViewAssetLoader with fn as_web_view_asset_loader(
  self,
) {
  self
}

///|
pub extend WebViewAssetLoader with IsWebViewAssetLoader::{
  as_web_view_asset_loader,
}

///|
pub impl @JavaLang.IsObject for WebViewAssetLoader with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebViewAssetLoader with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewAssetLoader#DEFAULT_DOMAIN>
pub const WebViewAssetLoader_DEFAULT_DOMAIN : String = "appassets.androidplatform.net"

///|
let m_web_view_asset_loader__should_intercept_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewAssetLoader", b"shouldInterceptRequest", b"(Landroid/net/Uri;)Landroid/webkit/WebResourceResponse;",
  false,
)

///|
/// Attempt to resolve the `url` to an application resource or asset, and return a `WebResourceResponse` for the content.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewAssetLoader#shouldInterceptRequest(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] WebViewAssetLoader::should_intercept_request(
  self : WebViewAssetLoader,
  url : T,
) -> @AndroidWebkit.WebResourceResponse? {
  let value = m_web_view_asset_loader__should_intercept_request.invoke_obj_obj(
    self.0,
    url.as_uri().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidWebkit.WebResourceResponse::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WebViewAssetLoader::cast(
  obj : T,
) -> WebViewAssetLoader? {
  @JniRuntime.cast(obj.as_jobject())
}
