///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.IntToString>
/// java: android.view.ViewDebug$IntToString
pub struct ViewDebug_IntToString(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewDebug_IntToString with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewDebug_IntToString with fn from_jobject(
  obj,
) {
  ViewDebug_IntToString(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewDebug_IntToString with fn static_class_name() {
  Some(b"android/view/ViewDebug$IntToString")
}

///|
pub impl Eq for ViewDebug_IntToString with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewDebug_IntToString with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewDebug_IntToString with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewDebug_IntToString with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewDebug_IntToString with Eq::{equal, not_equal}

///|
pub extend ViewDebug_IntToString with Hash::{hash_combine, hash}

///|
pub extend ViewDebug_IntToString with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewDebug_IntToString with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewDebug_IntToString",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewDebug_IntToString with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewDebug_IntToString {
  fn as_view_debug_int_to_string(Self) -> ViewDebug_IntToString
}

///|
pub impl IsViewDebug_IntToString for ViewDebug_IntToString with fn as_view_debug_int_to_string(
  self,
) {
  self
}

///|
pub extend ViewDebug_IntToString with IsViewDebug_IntToString::{
  as_view_debug_int_to_string,
}

///|
pub impl @JavaLang.IsObject for ViewDebug_IntToString with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewDebug_IntToString with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ViewDebug_IntToString with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ViewDebug_IntToString with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
let m_view_debug_int_to_string__from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewDebug$IntToString", b"from", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.IntToString#from()>
pub fn ViewDebug_IntToString::from(self : ViewDebug_IntToString) -> Int32 {
  let value = m_view_debug_int_to_string__from.invoke_i32_0(self.0)
  value
}

///|
let m_view_debug_int_to_string__to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewDebug$IntToString", b"to", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.IntToString#to()>
pub fn ViewDebug_IntToString::to(self : ViewDebug_IntToString) -> String? {
  let value = m_view_debug_int_to_string__to.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewDebug_IntToString::cast(
  obj : T,
) -> ViewDebug_IntToString? {
  @JniRuntime.cast(obj.as_jobject())
}
