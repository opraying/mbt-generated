///|
/// Handler class to open a file from resources directory in the application APK.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewAssetLoader.ResourcesPathHandler>
/// java: androidx.webkit.WebViewAssetLoader$ResourcesPathHandler
pub struct WebViewAssetLoader_ResourcesPathHandler(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebViewAssetLoader_ResourcesPathHandler with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebViewAssetLoader_ResourcesPathHandler with fn from_jobject(
  obj,
) {
  WebViewAssetLoader_ResourcesPathHandler(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebViewAssetLoader_ResourcesPathHandler with fn static_class_name() {
  Some(b"androidx/webkit/WebViewAssetLoader$ResourcesPathHandler")
}

///|
pub impl Eq for WebViewAssetLoader_ResourcesPathHandler with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for WebViewAssetLoader_ResourcesPathHandler with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebViewAssetLoader_ResourcesPathHandler with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebViewAssetLoader_ResourcesPathHandler with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebViewAssetLoader_ResourcesPathHandler with Eq::{equal, not_equal}

///|
pub extend WebViewAssetLoader_ResourcesPathHandler with Hash::{
  hash_combine,
  hash,
}

///|
pub extend WebViewAssetLoader_ResourcesPathHandler with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for WebViewAssetLoader_ResourcesPathHandler with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WebViewAssetLoader_ResourcesPathHandler",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebViewAssetLoader_ResourcesPathHandler with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebViewAssetLoader_ResourcesPathHandler {
  fn as_web_view_asset_loader_resources_path_handler(Self) -> WebViewAssetLoader_ResourcesPathHandler
}

///|
pub impl IsWebViewAssetLoader_ResourcesPathHandler for WebViewAssetLoader_ResourcesPathHandler with fn as_web_view_asset_loader_resources_path_handler(
  self,
) {
  self
}

///|
pub extend WebViewAssetLoader_ResourcesPathHandler with IsWebViewAssetLoader_ResourcesPathHandler::{
  as_web_view_asset_loader_resources_path_handler,
}

///|
pub impl IsWebViewAssetLoader_PathHandler for WebViewAssetLoader_ResourcesPathHandler with fn as_web_view_asset_loader_path_handler(
  self,
) {
  WebViewAssetLoader_PathHandler::from_jobject(self.0)
}

///|
pub extend WebViewAssetLoader_ResourcesPathHandler with IsWebViewAssetLoader_PathHandler::{
  as_web_view_asset_loader_path_handler,
}

///|
pub impl @JavaLang.IsObject for WebViewAssetLoader_ResourcesPathHandler with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebViewAssetLoader_ResourcesPathHandler with @JavaLang.IsObject::{
  as_object,
}

///|
let m_web_view_asset_loader_resources_path_handler__handle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewAssetLoader$ResourcesPathHandler", b"handle", b"(Ljava/lang/String;)Landroid/webkit/WebResourceResponse;",
  false,
)

///|
/// Opens the requested file from application's resources directory.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewAssetLoader.ResourcesPathHandler#handle(java.lang.String)>
pub fn WebViewAssetLoader_ResourcesPathHandler::handle(
  self : WebViewAssetLoader_ResourcesPathHandler,
  path : String,
) -> @AndroidWebkit.WebResourceResponse? {
  let args = m_web_view_asset_loader_resources_path_handler__handle.borrow_args(
    1,
  )
  args.set_string(0, path)
  let value = m_web_view_asset_loader_resources_path_handler__handle.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_web_view_asset_loader_resources_path_handler__handle.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidWebkit.WebResourceResponse::from_jobject(obj))
  }
}

///|
let m_web_view_asset_loader_resources_path_handler__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewAssetLoader$ResourcesPathHandler", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewAssetLoader.ResourcesPathHandler#ResourcesPathHandler(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] WebViewAssetLoader_ResourcesPathHandler::new(
  context : T,
) -> WebViewAssetLoader_ResourcesPathHandler {
  let made = m_web_view_asset_loader_resources_path_handler__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => WebViewAssetLoader_ResourcesPathHandler::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebViewAssetLoader_ResourcesPathHandler::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WebViewAssetLoader_ResourcesPathHandler::cast(
  obj : T,
) -> WebViewAssetLoader_ResourcesPathHandler? {
  @JniRuntime.cast(obj.as_jobject())
}
