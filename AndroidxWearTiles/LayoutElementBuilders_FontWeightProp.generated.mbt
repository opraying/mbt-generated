///|
/// An extensible `FontWeight` property.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.FontWeightProp>
/// java: androidx.wear.tiles.LayoutElementBuilders$FontWeightProp
pub struct LayoutElementBuilders_FontWeightProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_FontWeightProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_FontWeightProp with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_FontWeightProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_FontWeightProp with fn static_class_name() {
  Some(b"androidx/wear/tiles/LayoutElementBuilders$FontWeightProp")
}

///|
pub impl Eq for LayoutElementBuilders_FontWeightProp with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_FontWeightProp with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_FontWeightProp with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_FontWeightProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_FontWeightProp with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_FontWeightProp with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_FontWeightProp with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_FontWeightProp with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_FontWeightProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_FontWeightProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_FontWeightProp {
  fn as_layout_element_builders_font_weight_prop(Self) -> LayoutElementBuilders_FontWeightProp
}

///|
pub impl IsLayoutElementBuilders_FontWeightProp for LayoutElementBuilders_FontWeightProp with fn as_layout_element_builders_font_weight_prop(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_FontWeightProp with IsLayoutElementBuilders_FontWeightProp::{
  as_layout_element_builders_font_weight_prop,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_FontWeightProp with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_FontWeightProp with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_font_weight_prop__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$FontWeightProp", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.FontWeightProp#getFingerprint()>
pub fn LayoutElementBuilders_FontWeightProp::fingerprint(
  self : LayoutElementBuilders_FontWeightProp,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_layout_element_builders_font_weight_prop__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_font_weight_prop__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$FontWeightProp", b"getValue", b"()I",
  false,
)

///|
/// Gets the value. Intended for testing purposes only.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.FontWeightProp#getValue()>
pub fn LayoutElementBuilders_FontWeightProp::value(
  self : LayoutElementBuilders_FontWeightProp,
) -> Int32 {
  let value = m_layout_element_builders_font_weight_prop__value.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_FontWeightProp::cast(
  obj : T,
) -> LayoutElementBuilders_FontWeightProp? {
  @JniRuntime.cast(obj.as_jobject())
}
