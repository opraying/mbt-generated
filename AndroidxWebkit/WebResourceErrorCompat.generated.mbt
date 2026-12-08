///|
/// Compatibility version of `WebResourceError`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebResourceErrorCompat>
/// java: androidx.webkit.WebResourceErrorCompat
pub struct WebResourceErrorCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebResourceErrorCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebResourceErrorCompat with fn from_jobject(
  obj,
) {
  WebResourceErrorCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebResourceErrorCompat with fn static_class_name() {
  Some(b"androidx/webkit/WebResourceErrorCompat")
}

///|
pub impl Eq for WebResourceErrorCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebResourceErrorCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebResourceErrorCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebResourceErrorCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebResourceErrorCompat with Eq::{equal, not_equal}

///|
pub extend WebResourceErrorCompat with Hash::{hash_combine, hash}

///|
pub extend WebResourceErrorCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for WebResourceErrorCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebResourceErrorCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebResourceErrorCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebResourceErrorCompat {
  fn as_web_resource_error_compat(Self) -> WebResourceErrorCompat
}

///|
pub impl IsWebResourceErrorCompat for WebResourceErrorCompat with fn as_web_resource_error_compat(
  self,
) {
  self
}

///|
pub extend WebResourceErrorCompat with IsWebResourceErrorCompat::{
  as_web_resource_error_compat,
}

///|
pub impl @JavaLang.IsObject for WebResourceErrorCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebResourceErrorCompat with @JavaLang.IsObject::{as_object}

///|
let m_web_resource_error_compat__debug_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebResourceErrorCompat", b"getDebugCode", b"()I", false,
)

///|
/// Internal error code that may not be stable over time.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebResourceErrorCompat#getDebugCode()>
pub fn WebResourceErrorCompat::debug_code(
  self : WebResourceErrorCompat,
) -> Int32 {
  let value = m_web_resource_error_compat__debug_code.invoke_i32_0(self.0)
  value
}

///|
let m_web_resource_error_compat__description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebResourceErrorCompat", b"getDescription", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Gets the string describing the error.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebResourceErrorCompat#getDescription()>
pub fn WebResourceErrorCompat::description(
  self : WebResourceErrorCompat,
) -> @JavaLang.CharSequence {
  let value = m_web_resource_error_compat__description.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
let m_web_resource_error_compat__error_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebResourceErrorCompat", b"getErrorCode", b"()I", false,
)

///|
/// Gets the error code of the error.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebResourceErrorCompat#getErrorCode()>
pub fn WebResourceErrorCompat::error_code(
  self : WebResourceErrorCompat,
) -> Int32 {
  let value = m_web_resource_error_compat__error_code.invoke_i32_0(self.0)
  value
}

///|
let m_web_resource_error_compat__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebResourceErrorCompat", b"<init>", b"()V", false,
)

///|
/// This class cannot be created by applications.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebResourceErrorCompat#WebResourceErrorCompat()>
pub fn WebResourceErrorCompat::new() -> WebResourceErrorCompat {
  let made = m_web_resource_error_compat__new.invoke_new_0()
  match made {
    Some(obj) => WebResourceErrorCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebResourceErrorCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WebResourceErrorCompat::cast(
  obj : T,
) -> WebResourceErrorCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
