///|
/// Docs: <https://developer.android.com/reference/java/lang/Deprecated>
/// java: java.lang.Deprecated
pub struct Deprecated(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Deprecated with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Deprecated with fn from_jobject(obj) {
  Deprecated(obj)
}

///|
pub impl @JniRuntime.JavaObject for Deprecated with fn static_class_name() {
  Some(b"java/lang/Deprecated")
}

///|
pub impl Eq for Deprecated with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Deprecated with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Deprecated with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Deprecated with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Deprecated with Eq::{equal, not_equal}

///|
pub extend Deprecated with Hash::{hash_combine, hash}

///|
pub extend Deprecated with Show::{output, to_string}

///|
pub impl @debug.Debug for Deprecated with fn to_repr(self) {
  @debug.Repr::opaque_("Deprecated", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Deprecated with @debug.Debug::{to_repr}

///|
pub(open) trait IsDeprecated {
  fn as_deprecated(Self) -> Deprecated
}

///|
pub impl IsDeprecated for Deprecated with fn as_deprecated(self) {
  self
}

///|
pub extend Deprecated with IsDeprecated::{as_deprecated}

///|
pub impl IsObject for Deprecated with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend Deprecated with IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for Deprecated with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend Deprecated with @JavaLangAnnotation.IsAnnotation::{as_annotation}

///|
let m_deprecated__for_removal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Deprecated", b"forRemoval", b"()Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Deprecated#forRemoval()>
pub fn Deprecated::for_removal(
  self : Deprecated,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_deprecated__for_removal.invoke_bool_0(self.0)
  value
}

///|
pub fn Deprecated::for_removal_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_deprecated__since : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Deprecated", b"since", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Deprecated#since()>
pub fn Deprecated::since(
  self : Deprecated,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_deprecated__since.invoke_string_0(self.0)
  value
}

///|
pub fn Deprecated::since_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] Deprecated::cast(obj : T) -> Deprecated? {
  @JniRuntime.cast(obj.as_jobject())
}
