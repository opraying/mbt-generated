///|
/// Encapsulates information about errors that occurred during loading of web resources.
/// Docs: <https://developer.android.com/reference/android/webkit/WebResourceError>
/// java: android.webkit.WebResourceError
pub struct WebResourceError(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebResourceError with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebResourceError with fn from_jobject(obj) {
  WebResourceError(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebResourceError with fn static_class_name() {
  Some(b"android/webkit/WebResourceError")
}

///|
pub impl Eq for WebResourceError with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebResourceError with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebResourceError with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebResourceError with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebResourceError with Eq::{equal, not_equal}

///|
pub extend WebResourceError with Hash::{hash_combine, hash}

///|
pub extend WebResourceError with Show::{output, to_string}

///|
pub impl @debug.Debug for WebResourceError with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebResourceError",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebResourceError with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebResourceError {
  fn as_web_resource_error(Self) -> WebResourceError
}

///|
pub impl IsWebResourceError for WebResourceError with fn as_web_resource_error(
  self,
) {
  self
}

///|
pub extend WebResourceError with IsWebResourceError::{as_web_resource_error}

///|
pub impl @JavaLang.IsObject for WebResourceError with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebResourceError with @JavaLang.IsObject::{as_object}

///|
let m_web_resource_error__description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebResourceError", b"getDescription", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Gets the string describing the error.
/// Docs: <https://developer.android.com/reference/android/webkit/WebResourceError#getDescription()>
pub fn WebResourceError::description(
  self : WebResourceError,
) -> @JavaLang.CharSequence? {
  let value = m_web_resource_error__description.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_web_resource_error__error_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebResourceError", b"getErrorCode", b"()I", false,
)

///|
/// Gets the error code of the error.
/// Docs: <https://developer.android.com/reference/android/webkit/WebResourceError#getErrorCode()>
pub fn WebResourceError::error_code(self : WebResourceError) -> Int32 {
  let value = m_web_resource_error__error_code.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] WebResourceError::cast(
  obj : T,
) -> WebResourceError? {
  @JniRuntime.cast(obj.as_jobject())
}
