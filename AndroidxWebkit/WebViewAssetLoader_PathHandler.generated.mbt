///|
/// A handler that produces responses for a registered path.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewAssetLoader.PathHandler>
/// java: androidx.webkit.WebViewAssetLoader$PathHandler
pub struct WebViewAssetLoader_PathHandler(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebViewAssetLoader_PathHandler with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebViewAssetLoader_PathHandler with fn from_jobject(
  obj,
) {
  WebViewAssetLoader_PathHandler(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebViewAssetLoader_PathHandler with fn static_class_name() {
  Some(b"androidx/webkit/WebViewAssetLoader$PathHandler")
}

///|
pub impl Eq for WebViewAssetLoader_PathHandler with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebViewAssetLoader_PathHandler with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebViewAssetLoader_PathHandler with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebViewAssetLoader_PathHandler with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebViewAssetLoader_PathHandler with Eq::{equal, not_equal}

///|
pub extend WebViewAssetLoader_PathHandler with Hash::{hash_combine, hash}

///|
pub extend WebViewAssetLoader_PathHandler with Show::{output, to_string}

///|
pub impl @debug.Debug for WebViewAssetLoader_PathHandler with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebViewAssetLoader_PathHandler",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebViewAssetLoader_PathHandler with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebViewAssetLoader_PathHandler {
  fn as_web_view_asset_loader_path_handler(Self) -> WebViewAssetLoader_PathHandler
}

///|
pub impl IsWebViewAssetLoader_PathHandler for WebViewAssetLoader_PathHandler with fn as_web_view_asset_loader_path_handler(
  self,
) {
  self
}

///|
pub extend WebViewAssetLoader_PathHandler with IsWebViewAssetLoader_PathHandler::{
  as_web_view_asset_loader_path_handler,
}

///|
pub impl @JavaLang.IsObject for WebViewAssetLoader_PathHandler with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebViewAssetLoader_PathHandler with @JavaLang.IsObject::{as_object}

///|
let m_web_view_asset_loader_path_handler__handle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewAssetLoader$PathHandler", b"handle", b"(Ljava/lang/String;)Landroid/webkit/WebResourceResponse;",
  false,
)

///|
/// Handles the requested URL by returning the appropriate response.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewAssetLoader.PathHandler#handle(java.lang.String)>
pub fn WebViewAssetLoader_PathHandler::handle(
  self : WebViewAssetLoader_PathHandler,
  path : String,
) -> @AndroidWebkit.WebResourceResponse? {
  let args = m_web_view_asset_loader_path_handler__handle.borrow_args(1)
  args.set_string(0, path)
  let value = m_web_view_asset_loader_path_handler__handle.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_web_view_asset_loader_path_handler__handle.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidWebkit.WebResourceResponse::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WebViewAssetLoader_PathHandler::cast(
  obj : T,
) -> WebViewAssetLoader_PathHandler? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.webkit.WebViewAssetLoader$PathHandler.handle`.
pub fn WebViewAssetLoader_PathHandler::implement(
  handle : (String) -> @AndroidWebkit.WebResourceResponse? raise?,
) -> WebViewAssetLoader_PathHandler raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/webkit/WebViewAssetLoader$PathHandler"],
    (__sig, __args) => {
      if __sig ==
        "handle(Ljava/lang/String;)Landroid/webkit/WebResourceResponse;" &&
        __args.length() >= 1 {
        let __a0 : String = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            ""
          }
          Some(obj) => obj.as_string()
        }
        match handle(__a0) {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  WebViewAssetLoader_PathHandler::from_jobject(__proxy)
}
