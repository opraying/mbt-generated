///|
/// Handler class to open files from application internal storage.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewAssetLoader.InternalStoragePathHandler>
/// java: androidx.webkit.WebViewAssetLoader$InternalStoragePathHandler
pub struct WebViewAssetLoader_InternalStoragePathHandler(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebViewAssetLoader_InternalStoragePathHandler with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebViewAssetLoader_InternalStoragePathHandler with fn from_jobject(
  obj,
) {
  WebViewAssetLoader_InternalStoragePathHandler(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebViewAssetLoader_InternalStoragePathHandler with fn static_class_name() {
  Some(b"androidx/webkit/WebViewAssetLoader$InternalStoragePathHandler")
}

///|
pub impl Eq for WebViewAssetLoader_InternalStoragePathHandler with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for WebViewAssetLoader_InternalStoragePathHandler with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebViewAssetLoader_InternalStoragePathHandler with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebViewAssetLoader_InternalStoragePathHandler with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebViewAssetLoader_InternalStoragePathHandler with Eq::{
  equal,
  not_equal,
}

///|
pub extend WebViewAssetLoader_InternalStoragePathHandler with Hash::{
  hash_combine,
  hash,
}

///|
pub extend WebViewAssetLoader_InternalStoragePathHandler with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for WebViewAssetLoader_InternalStoragePathHandler with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WebViewAssetLoader_InternalStoragePathHandler",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebViewAssetLoader_InternalStoragePathHandler with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsWebViewAssetLoader_InternalStoragePathHandler {
  fn as_web_view_asset_loader_internal_storage_path_handler(Self) -> WebViewAssetLoader_InternalStoragePathHandler
}

///|
pub impl IsWebViewAssetLoader_InternalStoragePathHandler for WebViewAssetLoader_InternalStoragePathHandler with fn as_web_view_asset_loader_internal_storage_path_handler(
  self,
) {
  self
}

///|
pub extend WebViewAssetLoader_InternalStoragePathHandler with IsWebViewAssetLoader_InternalStoragePathHandler::{
  as_web_view_asset_loader_internal_storage_path_handler,
}

///|
pub impl IsWebViewAssetLoader_PathHandler for WebViewAssetLoader_InternalStoragePathHandler with fn as_web_view_asset_loader_path_handler(
  self,
) {
  WebViewAssetLoader_PathHandler::from_jobject(self.0)
}

///|
pub extend WebViewAssetLoader_InternalStoragePathHandler with IsWebViewAssetLoader_PathHandler::{
  as_web_view_asset_loader_path_handler,
}

///|
pub impl @JavaLang.IsObject for WebViewAssetLoader_InternalStoragePathHandler with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebViewAssetLoader_InternalStoragePathHandler with @JavaLang.IsObject::{
  as_object,
}

///|
let m_web_view_asset_loader_internal_storage_path_handler__handle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewAssetLoader$InternalStoragePathHandler", b"handle", b"(Ljava/lang/String;)Landroid/webkit/WebResourceResponse;",
  false,
)

///|
/// Opens the requested file from the exposed data directory.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewAssetLoader.InternalStoragePathHandler#handle(java.lang.String)>
pub fn WebViewAssetLoader_InternalStoragePathHandler::handle(
  self : WebViewAssetLoader_InternalStoragePathHandler,
  path : String,
) -> @AndroidWebkit.WebResourceResponse {
  let args = m_web_view_asset_loader_internal_storage_path_handler__handle.borrow_args(
    1,
  )
  args.set_string(0, path)
  let value = m_web_view_asset_loader_internal_storage_path_handler__handle.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_web_view_asset_loader_internal_storage_path_handler__handle.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidWebkit.WebResourceResponse::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidWebkit.WebResourceResponse::from_jobject(obj)
  }
}

///|
let m_web_view_asset_loader_internal_storage_path_handler__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewAssetLoader$InternalStoragePathHandler", b"<init>", b"(Landroid/content/Context;Ljava/io/File;)V",
  false,
)

///|
/// Creates PathHandler for app's internal storage.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewAssetLoader.InternalStoragePathHandler#InternalStoragePathHandler(android.content.Context,%20java.io.File)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @JavaIo.IsFile] WebViewAssetLoader_InternalStoragePathHandler::new(
  context : T0,
  directory : T1,
) -> WebViewAssetLoader_InternalStoragePathHandler {
  let args = m_web_view_asset_loader_internal_storage_path_handler__new.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = directory.as_file().as_jobject()
  args.set_obj(1, held1)
  let made = m_web_view_asset_loader_internal_storage_path_handler__new.invoke_new(
    args,
  )
  m_web_view_asset_loader_internal_storage_path_handler__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) =>
      WebViewAssetLoader_InternalStoragePathHandler::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebViewAssetLoader_InternalStoragePathHandler::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WebViewAssetLoader_InternalStoragePathHandler::cast(
  obj : T,
) -> WebViewAssetLoader_InternalStoragePathHandler? {
  @JniRuntime.cast(obj.as_jobject())
}
