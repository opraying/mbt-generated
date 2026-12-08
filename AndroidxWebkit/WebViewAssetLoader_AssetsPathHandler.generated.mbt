///|
/// Handler class to open a file from assets directory in the application APK.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewAssetLoader.AssetsPathHandler>
/// java: androidx.webkit.WebViewAssetLoader$AssetsPathHandler
pub struct WebViewAssetLoader_AssetsPathHandler(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebViewAssetLoader_AssetsPathHandler with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebViewAssetLoader_AssetsPathHandler with fn from_jobject(
  obj,
) {
  WebViewAssetLoader_AssetsPathHandler(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebViewAssetLoader_AssetsPathHandler with fn static_class_name() {
  Some(b"androidx/webkit/WebViewAssetLoader$AssetsPathHandler")
}

///|
pub impl Eq for WebViewAssetLoader_AssetsPathHandler with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebViewAssetLoader_AssetsPathHandler with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebViewAssetLoader_AssetsPathHandler with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebViewAssetLoader_AssetsPathHandler with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebViewAssetLoader_AssetsPathHandler with Eq::{equal, not_equal}

///|
pub extend WebViewAssetLoader_AssetsPathHandler with Hash::{hash_combine, hash}

///|
pub extend WebViewAssetLoader_AssetsPathHandler with Show::{output, to_string}

///|
pub impl @debug.Debug for WebViewAssetLoader_AssetsPathHandler with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WebViewAssetLoader_AssetsPathHandler",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebViewAssetLoader_AssetsPathHandler with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebViewAssetLoader_AssetsPathHandler {
  fn as_web_view_asset_loader_assets_path_handler(Self) -> WebViewAssetLoader_AssetsPathHandler
}

///|
pub impl IsWebViewAssetLoader_AssetsPathHandler for WebViewAssetLoader_AssetsPathHandler with fn as_web_view_asset_loader_assets_path_handler(
  self,
) {
  self
}

///|
pub extend WebViewAssetLoader_AssetsPathHandler with IsWebViewAssetLoader_AssetsPathHandler::{
  as_web_view_asset_loader_assets_path_handler,
}

///|
pub impl IsWebViewAssetLoader_PathHandler for WebViewAssetLoader_AssetsPathHandler with fn as_web_view_asset_loader_path_handler(
  self,
) {
  WebViewAssetLoader_PathHandler::from_jobject(self.0)
}

///|
pub extend WebViewAssetLoader_AssetsPathHandler with IsWebViewAssetLoader_PathHandler::{
  as_web_view_asset_loader_path_handler,
}

///|
pub impl @JavaLang.IsObject for WebViewAssetLoader_AssetsPathHandler with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebViewAssetLoader_AssetsPathHandler with @JavaLang.IsObject::{
  as_object,
}

///|
let m_web_view_asset_loader_assets_path_handler__handle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewAssetLoader$AssetsPathHandler", b"handle", b"(Ljava/lang/String;)Landroid/webkit/WebResourceResponse;",
  false,
)

///|
/// Opens the requested file from the application's assets directory.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewAssetLoader.AssetsPathHandler#handle(java.lang.String)>
pub fn WebViewAssetLoader_AssetsPathHandler::handle(
  self : WebViewAssetLoader_AssetsPathHandler,
  path : String,
) -> @AndroidWebkit.WebResourceResponse? {
  let args = m_web_view_asset_loader_assets_path_handler__handle.borrow_args(1)
  args.set_string(0, path)
  let value = m_web_view_asset_loader_assets_path_handler__handle.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_web_view_asset_loader_assets_path_handler__handle.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidWebkit.WebResourceResponse::from_jobject(obj))
  }
}

///|
let m_web_view_asset_loader_assets_path_handler__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewAssetLoader$AssetsPathHandler", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewAssetLoader.AssetsPathHandler#AssetsPathHandler(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] WebViewAssetLoader_AssetsPathHandler::new(
  context : T,
) -> WebViewAssetLoader_AssetsPathHandler {
  let made = m_web_view_asset_loader_assets_path_handler__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => WebViewAssetLoader_AssetsPathHandler::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebViewAssetLoader_AssetsPathHandler::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WebViewAssetLoader_AssetsPathHandler::cast(
  obj : T,
) -> WebViewAssetLoader_AssetsPathHandler? {
  @JniRuntime.cast(obj.as_jobject())
}
