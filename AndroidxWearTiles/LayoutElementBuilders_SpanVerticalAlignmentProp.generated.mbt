///|
/// An extensible `SpanVerticalAlignment` property.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.SpanVerticalAlignmentProp>
/// java: androidx.wear.tiles.LayoutElementBuilders$SpanVerticalAlignmentProp
pub struct LayoutElementBuilders_SpanVerticalAlignmentProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_SpanVerticalAlignmentProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_SpanVerticalAlignmentProp with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_SpanVerticalAlignmentProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_SpanVerticalAlignmentProp with fn static_class_name() {
  Some(b"androidx/wear/tiles/LayoutElementBuilders$SpanVerticalAlignmentProp")
}

///|
pub impl Eq for LayoutElementBuilders_SpanVerticalAlignmentProp with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_SpanVerticalAlignmentProp with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_SpanVerticalAlignmentProp with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_SpanVerticalAlignmentProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_SpanVerticalAlignmentProp with Eq::{
  equal,
  not_equal,
}

///|
pub extend LayoutElementBuilders_SpanVerticalAlignmentProp with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementBuilders_SpanVerticalAlignmentProp with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementBuilders_SpanVerticalAlignmentProp with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_SpanVerticalAlignmentProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_SpanVerticalAlignmentProp with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsLayoutElementBuilders_SpanVerticalAlignmentProp {
  fn as_layout_element_builders_span_vertical_alignment_prop(Self) -> LayoutElementBuilders_SpanVerticalAlignmentProp
}

///|
pub impl IsLayoutElementBuilders_SpanVerticalAlignmentProp for LayoutElementBuilders_SpanVerticalAlignmentProp with fn as_layout_element_builders_span_vertical_alignment_prop(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_SpanVerticalAlignmentProp with IsLayoutElementBuilders_SpanVerticalAlignmentProp::{
  as_layout_element_builders_span_vertical_alignment_prop,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_SpanVerticalAlignmentProp with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_SpanVerticalAlignmentProp with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_span_vertical_alignment_prop__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$SpanVerticalAlignmentProp", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.SpanVerticalAlignmentProp#getFingerprint()>
pub fn LayoutElementBuilders_SpanVerticalAlignmentProp::fingerprint(
  self : LayoutElementBuilders_SpanVerticalAlignmentProp,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_layout_element_builders_span_vertical_alignment_prop__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_span_vertical_alignment_prop__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$SpanVerticalAlignmentProp", b"getValue",
  b"()I", false,
)

///|
/// Gets the value. Intended for testing purposes only.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.SpanVerticalAlignmentProp#getValue()>
pub fn LayoutElementBuilders_SpanVerticalAlignmentProp::value(
  self : LayoutElementBuilders_SpanVerticalAlignmentProp,
) -> Int32 {
  let value = m_layout_element_builders_span_vertical_alignment_prop__value.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_SpanVerticalAlignmentProp::cast(
  obj : T,
) -> LayoutElementBuilders_SpanVerticalAlignmentProp? {
  @JniRuntime.cast(obj.as_jobject())
}
