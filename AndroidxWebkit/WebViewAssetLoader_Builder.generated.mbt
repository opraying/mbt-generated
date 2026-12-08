///|
/// A builder class for constructing `WebViewAssetLoader` objects.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewAssetLoader.Builder>
/// java: androidx.webkit.WebViewAssetLoader$Builder
pub struct WebViewAssetLoader_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebViewAssetLoader_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebViewAssetLoader_Builder with fn from_jobject(
  obj,
) {
  WebViewAssetLoader_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebViewAssetLoader_Builder with fn static_class_name() {
  Some(b"androidx/webkit/WebViewAssetLoader$Builder")
}

///|
pub impl Eq for WebViewAssetLoader_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebViewAssetLoader_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebViewAssetLoader_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebViewAssetLoader_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebViewAssetLoader_Builder with Eq::{equal, not_equal}

///|
pub extend WebViewAssetLoader_Builder with Hash::{hash_combine, hash}

///|
pub extend WebViewAssetLoader_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for WebViewAssetLoader_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebViewAssetLoader_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebViewAssetLoader_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebViewAssetLoader_Builder {
  fn as_web_view_asset_loader_builder(Self) -> WebViewAssetLoader_Builder
}

///|
pub impl IsWebViewAssetLoader_Builder for WebViewAssetLoader_Builder with fn as_web_view_asset_loader_builder(
  self,
) {
  self
}

///|
pub extend WebViewAssetLoader_Builder with IsWebViewAssetLoader_Builder::{
  as_web_view_asset_loader_builder,
}

///|
pub impl @JavaLang.IsObject for WebViewAssetLoader_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebViewAssetLoader_Builder with @JavaLang.IsObject::{as_object}

///|
let m_web_view_asset_loader_builder__add_path_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewAssetLoader$Builder", b"addPathHandler", b"(Ljava/lang/String;Landroidx/webkit/WebViewAssetLoader$PathHandler;)Landroidx/webkit/WebViewAssetLoader$Builder;",
  false,
)

///|
/// Register a `PathHandler` for a specific path.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewAssetLoader.Builder#addPathHandler(java.lang.String,%20androidx.webkit.WebViewAssetLoader.PathHandler)>
pub fn[T : IsWebViewAssetLoader_PathHandler] WebViewAssetLoader_Builder::add_path_handler(
  self : WebViewAssetLoader_Builder,
  path : String,
  handler : T,
) -> WebViewAssetLoader_Builder {
  let args = m_web_view_asset_loader_builder__add_path_handler.borrow_args(2)
  args.set_string(0, path)
  let held1 = handler.as_web_view_asset_loader_path_handler().as_jobject()
  args.set_obj(1, held1)
  let value = m_web_view_asset_loader_builder__add_path_handler.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_web_view_asset_loader_builder__add_path_handler.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      WebViewAssetLoader_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WebViewAssetLoader_Builder::from_jobject(obj)
  }
}

///|
let m_web_view_asset_loader_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewAssetLoader$Builder", b"build", b"()Landroidx/webkit/WebViewAssetLoader;",
  false,
)

///|
/// Build and return a `WebViewAssetLoader` object.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewAssetLoader.Builder#build()>
pub fn WebViewAssetLoader_Builder::build(
  self : WebViewAssetLoader_Builder,
) -> WebViewAssetLoader {
  let value = m_web_view_asset_loader_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      WebViewAssetLoader::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WebViewAssetLoader::from_jobject(obj)
  }
}

///|
let m_web_view_asset_loader_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewAssetLoader$Builder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewAssetLoader.Builder#Builder()>
pub fn WebViewAssetLoader_Builder::new() -> WebViewAssetLoader_Builder {
  let made = m_web_view_asset_loader_builder__new.invoke_new_0()
  match made {
    Some(obj) => WebViewAssetLoader_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebViewAssetLoader_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_web_view_asset_loader_builder__set_domain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewAssetLoader$Builder", b"setDomain", b"(Ljava/lang/String;)Landroidx/webkit/WebViewAssetLoader$Builder;",
  false,
)

///|
/// Set the domain under which app assets can be accessed.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewAssetLoader.Builder#setDomain(java.lang.String)>
pub fn WebViewAssetLoader_Builder::set_domain(
  self : WebViewAssetLoader_Builder,
  domain : String,
) -> WebViewAssetLoader_Builder {
  let args = m_web_view_asset_loader_builder__set_domain.borrow_args(1)
  args.set_string(0, domain)
  let value = m_web_view_asset_loader_builder__set_domain.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_web_view_asset_loader_builder__set_domain.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      WebViewAssetLoader_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WebViewAssetLoader_Builder::from_jobject(obj)
  }
}

///|
let m_web_view_asset_loader_builder__set_http_allowed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewAssetLoader$Builder", b"setHttpAllowed", b"(Z)Landroidx/webkit/WebViewAssetLoader$Builder;",
  false,
)

///|
/// Allow using the HTTP scheme in addition to HTTPS.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewAssetLoader.Builder#setHttpAllowed(boolean)>
pub fn WebViewAssetLoader_Builder::set_http_allowed(
  self : WebViewAssetLoader_Builder,
  http_allowed : Bool,
) -> WebViewAssetLoader_Builder {
  let args = m_web_view_asset_loader_builder__set_http_allowed.borrow_args(1)
  args.set_bool(0, http_allowed)
  let value = m_web_view_asset_loader_builder__set_http_allowed.invoke_obj(
    self.0,
    args,
  )
  m_web_view_asset_loader_builder__set_http_allowed.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      WebViewAssetLoader_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WebViewAssetLoader_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WebViewAssetLoader_Builder::cast(
  obj : T,
) -> WebViewAssetLoader_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
