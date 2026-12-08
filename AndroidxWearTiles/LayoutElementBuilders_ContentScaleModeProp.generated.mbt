///|
/// An extensible `ContentScaleMode` property.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.ContentScaleModeProp>
/// java: androidx.wear.tiles.LayoutElementBuilders$ContentScaleModeProp
pub struct LayoutElementBuilders_ContentScaleModeProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ContentScaleModeProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ContentScaleModeProp with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_ContentScaleModeProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ContentScaleModeProp with fn static_class_name() {
  Some(b"androidx/wear/tiles/LayoutElementBuilders$ContentScaleModeProp")
}

///|
pub impl Eq for LayoutElementBuilders_ContentScaleModeProp with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_ContentScaleModeProp with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_ContentScaleModeProp with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_ContentScaleModeProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_ContentScaleModeProp with Eq::{
  equal,
  not_equal,
}

///|
pub extend LayoutElementBuilders_ContentScaleModeProp with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementBuilders_ContentScaleModeProp with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementBuilders_ContentScaleModeProp with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_ContentScaleModeProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_ContentScaleModeProp with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsLayoutElementBuilders_ContentScaleModeProp {
  fn as_layout_element_builders_content_scale_mode_prop(Self) -> LayoutElementBuilders_ContentScaleModeProp
}

///|
pub impl IsLayoutElementBuilders_ContentScaleModeProp for LayoutElementBuilders_ContentScaleModeProp with fn as_layout_element_builders_content_scale_mode_prop(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_ContentScaleModeProp with IsLayoutElementBuilders_ContentScaleModeProp::{
  as_layout_element_builders_content_scale_mode_prop,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_ContentScaleModeProp with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_ContentScaleModeProp with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_content_scale_mode_prop__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$ContentScaleModeProp", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.ContentScaleModeProp#getFingerprint()>
pub fn LayoutElementBuilders_ContentScaleModeProp::fingerprint(
  self : LayoutElementBuilders_ContentScaleModeProp,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_layout_element_builders_content_scale_mode_prop__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_content_scale_mode_prop__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$ContentScaleModeProp", b"getValue",
  b"()I", false,
)

///|
/// Gets the value. Intended for testing purposes only.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.ContentScaleModeProp#getValue()>
pub fn LayoutElementBuilders_ContentScaleModeProp::value(
  self : LayoutElementBuilders_ContentScaleModeProp,
) -> Int32 {
  let value = m_layout_element_builders_content_scale_mode_prop__value.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_ContentScaleModeProp::cast(
  obj : T,
) -> LayoutElementBuilders_ContentScaleModeProp? {
  @JniRuntime.cast(obj.as_jobject())
}
