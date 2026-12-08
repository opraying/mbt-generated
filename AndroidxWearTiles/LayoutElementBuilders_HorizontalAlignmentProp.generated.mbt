///|
/// An extensible `HorizontalAlignment` property.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.HorizontalAlignmentProp>
/// java: androidx.wear.tiles.LayoutElementBuilders$HorizontalAlignmentProp
pub struct LayoutElementBuilders_HorizontalAlignmentProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_HorizontalAlignmentProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_HorizontalAlignmentProp with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_HorizontalAlignmentProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_HorizontalAlignmentProp with fn static_class_name() {
  Some(b"androidx/wear/tiles/LayoutElementBuilders$HorizontalAlignmentProp")
}

///|
pub impl Eq for LayoutElementBuilders_HorizontalAlignmentProp with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_HorizontalAlignmentProp with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_HorizontalAlignmentProp with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_HorizontalAlignmentProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_HorizontalAlignmentProp with Eq::{
  equal,
  not_equal,
}

///|
pub extend LayoutElementBuilders_HorizontalAlignmentProp with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementBuilders_HorizontalAlignmentProp with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementBuilders_HorizontalAlignmentProp with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_HorizontalAlignmentProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_HorizontalAlignmentProp with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsLayoutElementBuilders_HorizontalAlignmentProp {
  fn as_layout_element_builders_horizontal_alignment_prop(Self) -> LayoutElementBuilders_HorizontalAlignmentProp
}

///|
pub impl IsLayoutElementBuilders_HorizontalAlignmentProp for LayoutElementBuilders_HorizontalAlignmentProp with fn as_layout_element_builders_horizontal_alignment_prop(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_HorizontalAlignmentProp with IsLayoutElementBuilders_HorizontalAlignmentProp::{
  as_layout_element_builders_horizontal_alignment_prop,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_HorizontalAlignmentProp with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_HorizontalAlignmentProp with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_horizontal_alignment_prop__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$HorizontalAlignmentProp", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.HorizontalAlignmentProp#getFingerprint()>
pub fn LayoutElementBuilders_HorizontalAlignmentProp::fingerprint(
  self : LayoutElementBuilders_HorizontalAlignmentProp,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_layout_element_builders_horizontal_alignment_prop__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_horizontal_alignment_prop__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$HorizontalAlignmentProp", b"getValue",
  b"()I", false,
)

///|
/// Gets the value. Intended for testing purposes only.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.HorizontalAlignmentProp#getValue()>
pub fn LayoutElementBuilders_HorizontalAlignmentProp::value(
  self : LayoutElementBuilders_HorizontalAlignmentProp,
) -> Int32 {
  let value = m_layout_element_builders_horizontal_alignment_prop__value.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_HorizontalAlignmentProp::cast(
  obj : T,
) -> LayoutElementBuilders_HorizontalAlignmentProp? {
  @JniRuntime.cast(obj.as_jobject())
}
