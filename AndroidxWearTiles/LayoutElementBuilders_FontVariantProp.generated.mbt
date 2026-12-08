///|
/// An extensible `FontVariant` property.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.FontVariantProp>
/// java: androidx.wear.tiles.LayoutElementBuilders$FontVariantProp
pub struct LayoutElementBuilders_FontVariantProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_FontVariantProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_FontVariantProp with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_FontVariantProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_FontVariantProp with fn static_class_name() {
  Some(b"androidx/wear/tiles/LayoutElementBuilders$FontVariantProp")
}

///|
pub impl Eq for LayoutElementBuilders_FontVariantProp with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_FontVariantProp with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_FontVariantProp with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_FontVariantProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_FontVariantProp with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_FontVariantProp with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_FontVariantProp with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_FontVariantProp with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_FontVariantProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_FontVariantProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_FontVariantProp {
  fn as_layout_element_builders_font_variant_prop(Self) -> LayoutElementBuilders_FontVariantProp
}

///|
pub impl IsLayoutElementBuilders_FontVariantProp for LayoutElementBuilders_FontVariantProp with fn as_layout_element_builders_font_variant_prop(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_FontVariantProp with IsLayoutElementBuilders_FontVariantProp::{
  as_layout_element_builders_font_variant_prop,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_FontVariantProp with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_FontVariantProp with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_font_variant_prop__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$FontVariantProp", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.FontVariantProp#getFingerprint()>
pub fn LayoutElementBuilders_FontVariantProp::fingerprint(
  self : LayoutElementBuilders_FontVariantProp,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_layout_element_builders_font_variant_prop__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_font_variant_prop__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$FontVariantProp", b"getValue", b"()I",
  false,
)

///|
/// Gets the value. Intended for testing purposes only.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.FontVariantProp#getValue()>
pub fn LayoutElementBuilders_FontVariantProp::value(
  self : LayoutElementBuilders_FontVariantProp,
) -> Int32 {
  let value = m_layout_element_builders_font_variant_prop__value.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_FontVariantProp::cast(
  obj : T,
) -> LayoutElementBuilders_FontVariantProp? {
  @JniRuntime.cast(obj.as_jobject())
}
