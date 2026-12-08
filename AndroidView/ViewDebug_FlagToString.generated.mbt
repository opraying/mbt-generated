///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.FlagToString>
/// java: android.view.ViewDebug$FlagToString
pub struct ViewDebug_FlagToString(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewDebug_FlagToString with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewDebug_FlagToString with fn from_jobject(
  obj,
) {
  ViewDebug_FlagToString(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewDebug_FlagToString with fn static_class_name() {
  Some(b"android/view/ViewDebug$FlagToString")
}

///|
pub impl Eq for ViewDebug_FlagToString with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewDebug_FlagToString with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewDebug_FlagToString with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewDebug_FlagToString with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewDebug_FlagToString with Eq::{equal, not_equal}

///|
pub extend ViewDebug_FlagToString with Hash::{hash_combine, hash}

///|
pub extend ViewDebug_FlagToString with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewDebug_FlagToString with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewDebug_FlagToString",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewDebug_FlagToString with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewDebug_FlagToString {
  fn as_view_debug_flag_to_string(Self) -> ViewDebug_FlagToString
}

///|
pub impl IsViewDebug_FlagToString for ViewDebug_FlagToString with fn as_view_debug_flag_to_string(
  self,
) {
  self
}

///|
pub extend ViewDebug_FlagToString with IsViewDebug_FlagToString::{
  as_view_debug_flag_to_string,
}

///|
pub impl @JavaLang.IsObject for ViewDebug_FlagToString with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewDebug_FlagToString with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ViewDebug_FlagToString with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ViewDebug_FlagToString with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
let m_view_debug_flag_to_string__equals_noargs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewDebug$FlagToString", b"equals", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.FlagToString#equals()>
pub fn ViewDebug_FlagToString::equals_noargs(
  self : ViewDebug_FlagToString,
) -> Int32 {
  let value = m_view_debug_flag_to_string__equals_noargs.invoke_i32_0(self.0)
  value
}

///|
let m_view_debug_flag_to_string__mask : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewDebug$FlagToString", b"mask", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.FlagToString#mask()>
pub fn ViewDebug_FlagToString::mask(self : ViewDebug_FlagToString) -> Int32 {
  let value = m_view_debug_flag_to_string__mask.invoke_i32_0(self.0)
  value
}

///|
let m_view_debug_flag_to_string__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewDebug$FlagToString", b"name", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.FlagToString#name()>
pub fn ViewDebug_FlagToString::name(self : ViewDebug_FlagToString) -> String? {
  let value = m_view_debug_flag_to_string__name.invoke_string_0(self.0)
  value
}

///|
let m_view_debug_flag_to_string__output_if : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewDebug$FlagToString", b"outputIf", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.FlagToString#outputIf()>
pub fn ViewDebug_FlagToString::output_if(self : ViewDebug_FlagToString) -> Bool {
  let value = m_view_debug_flag_to_string__output_if.invoke_bool_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewDebug_FlagToString::cast(
  obj : T,
) -> ViewDebug_FlagToString? {
  @JniRuntime.cast(obj.as_jobject())
}
