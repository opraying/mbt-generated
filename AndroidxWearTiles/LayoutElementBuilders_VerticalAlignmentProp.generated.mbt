///|
/// An extensible `VerticalAlignment` property.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.VerticalAlignmentProp>
/// java: androidx.wear.tiles.LayoutElementBuilders$VerticalAlignmentProp
pub struct LayoutElementBuilders_VerticalAlignmentProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_VerticalAlignmentProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_VerticalAlignmentProp with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_VerticalAlignmentProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_VerticalAlignmentProp with fn static_class_name() {
  Some(b"androidx/wear/tiles/LayoutElementBuilders$VerticalAlignmentProp")
}

///|
pub impl Eq for LayoutElementBuilders_VerticalAlignmentProp with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_VerticalAlignmentProp with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_VerticalAlignmentProp with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_VerticalAlignmentProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_VerticalAlignmentProp with Eq::{
  equal,
  not_equal,
}

///|
pub extend LayoutElementBuilders_VerticalAlignmentProp with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementBuilders_VerticalAlignmentProp with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementBuilders_VerticalAlignmentProp with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_VerticalAlignmentProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_VerticalAlignmentProp with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsLayoutElementBuilders_VerticalAlignmentProp {
  fn as_layout_element_builders_vertical_alignment_prop(Self) -> LayoutElementBuilders_VerticalAlignmentProp
}

///|
pub impl IsLayoutElementBuilders_VerticalAlignmentProp for LayoutElementBuilders_VerticalAlignmentProp with fn as_layout_element_builders_vertical_alignment_prop(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_VerticalAlignmentProp with IsLayoutElementBuilders_VerticalAlignmentProp::{
  as_layout_element_builders_vertical_alignment_prop,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_VerticalAlignmentProp with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_VerticalAlignmentProp with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_vertical_alignment_prop__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$VerticalAlignmentProp", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.VerticalAlignmentProp#getFingerprint()>
pub fn LayoutElementBuilders_VerticalAlignmentProp::fingerprint(
  self : LayoutElementBuilders_VerticalAlignmentProp,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_layout_element_builders_vertical_alignment_prop__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_vertical_alignment_prop__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$VerticalAlignmentProp", b"getValue",
  b"()I", false,
)

///|
/// Gets the value. Intended for testing purposes only.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.VerticalAlignmentProp#getValue()>
pub fn LayoutElementBuilders_VerticalAlignmentProp::value(
  self : LayoutElementBuilders_VerticalAlignmentProp,
) -> Int32 {
  let value = m_layout_element_builders_vertical_alignment_prop__value.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_VerticalAlignmentProp::cast(
  obj : T,
) -> LayoutElementBuilders_VerticalAlignmentProp? {
  @JniRuntime.cast(obj.as_jobject())
}
