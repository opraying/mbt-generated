///|
/// Compatibility version of `WebResourceRequest`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebResourceRequestCompat>
/// java: androidx.webkit.WebResourceRequestCompat
pub struct WebResourceRequestCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebResourceRequestCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebResourceRequestCompat with fn from_jobject(
  obj,
) {
  WebResourceRequestCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebResourceRequestCompat with fn static_class_name() {
  Some(b"androidx/webkit/WebResourceRequestCompat")
}

///|
pub impl Eq for WebResourceRequestCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebResourceRequestCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebResourceRequestCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebResourceRequestCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebResourceRequestCompat with Eq::{equal, not_equal}

///|
pub extend WebResourceRequestCompat with Hash::{hash_combine, hash}

///|
pub extend WebResourceRequestCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for WebResourceRequestCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebResourceRequestCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebResourceRequestCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebResourceRequestCompat {
  fn as_web_resource_request_compat(Self) -> WebResourceRequestCompat
}

///|
pub impl IsWebResourceRequestCompat for WebResourceRequestCompat with fn as_web_resource_request_compat(
  self,
) {
  self
}

///|
pub extend WebResourceRequestCompat with IsWebResourceRequestCompat::{
  as_web_resource_request_compat,
}

///|
pub impl @JavaLang.IsObject for WebResourceRequestCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebResourceRequestCompat with @JavaLang.IsObject::{as_object}

///|
let m_web_resource_request_compat__is_redirect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebResourceRequestCompat", b"isRedirect", b"(Landroid/webkit/WebResourceRequest;)Z",
  true,
)

///|
/// Gets whether the request was a result of a server-side redirect.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebResourceRequestCompat#isRedirect(android.webkit.WebResourceRequest)>
pub fn[T : @AndroidWebkit.IsWebResourceRequest] WebResourceRequestCompat::is_redirect(
  request : T,
) -> Bool {
  let value = m_web_resource_request_compat__is_redirect.invoke_static_bool_obj(
    request.as_web_resource_request().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] WebResourceRequestCompat::cast(
  obj : T,
) -> WebResourceRequestCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
