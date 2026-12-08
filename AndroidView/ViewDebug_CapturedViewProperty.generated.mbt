///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.CapturedViewProperty>
/// java: android.view.ViewDebug$CapturedViewProperty
pub struct ViewDebug_CapturedViewProperty(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewDebug_CapturedViewProperty with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewDebug_CapturedViewProperty with fn from_jobject(
  obj,
) {
  ViewDebug_CapturedViewProperty(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewDebug_CapturedViewProperty with fn static_class_name() {
  Some(b"android/view/ViewDebug$CapturedViewProperty")
}

///|
pub impl Eq for ViewDebug_CapturedViewProperty with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewDebug_CapturedViewProperty with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewDebug_CapturedViewProperty with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewDebug_CapturedViewProperty with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewDebug_CapturedViewProperty with Eq::{equal, not_equal}

///|
pub extend ViewDebug_CapturedViewProperty with Hash::{hash_combine, hash}

///|
pub extend ViewDebug_CapturedViewProperty with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewDebug_CapturedViewProperty with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewDebug_CapturedViewProperty",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewDebug_CapturedViewProperty with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewDebug_CapturedViewProperty {
  fn as_view_debug_captured_view_property(Self) -> ViewDebug_CapturedViewProperty
}

///|
pub impl IsViewDebug_CapturedViewProperty for ViewDebug_CapturedViewProperty with fn as_view_debug_captured_view_property(
  self,
) {
  self
}

///|
pub extend ViewDebug_CapturedViewProperty with IsViewDebug_CapturedViewProperty::{
  as_view_debug_captured_view_property,
}

///|
pub impl @JavaLang.IsObject for ViewDebug_CapturedViewProperty with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewDebug_CapturedViewProperty with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ViewDebug_CapturedViewProperty with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ViewDebug_CapturedViewProperty with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
let m_view_debug_captured_view_property__retrieve_return : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewDebug$CapturedViewProperty", b"retrieveReturn", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.CapturedViewProperty#retrieveReturn()>
pub fn ViewDebug_CapturedViewProperty::retrieve_return(
  self : ViewDebug_CapturedViewProperty,
) -> Bool {
  let value = m_view_debug_captured_view_property__retrieve_return.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewDebug_CapturedViewProperty::cast(
  obj : T,
) -> ViewDebug_CapturedViewProperty? {
  @JniRuntime.cast(obj.as_jobject())
}
