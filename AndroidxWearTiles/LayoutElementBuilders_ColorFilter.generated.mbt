///|
/// Filtering parameters used for images.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.ColorFilter>
/// java: androidx.wear.tiles.LayoutElementBuilders$ColorFilter
pub struct LayoutElementBuilders_ColorFilter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ColorFilter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ColorFilter with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_ColorFilter(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ColorFilter with fn static_class_name() {
  Some(b"androidx/wear/tiles/LayoutElementBuilders$ColorFilter")
}

///|
pub impl Eq for LayoutElementBuilders_ColorFilter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_ColorFilter with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_ColorFilter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_ColorFilter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_ColorFilter with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_ColorFilter with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_ColorFilter with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_ColorFilter with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_ColorFilter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_ColorFilter with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_ColorFilter {
  fn as_layout_element_builders_color_filter(Self) -> LayoutElementBuilders_ColorFilter
}

///|
pub impl IsLayoutElementBuilders_ColorFilter for LayoutElementBuilders_ColorFilter with fn as_layout_element_builders_color_filter(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_ColorFilter with IsLayoutElementBuilders_ColorFilter::{
  as_layout_element_builders_color_filter,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_ColorFilter with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_ColorFilter with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_color_filter__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$ColorFilter", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.ColorFilter#getFingerprint()>
pub fn LayoutElementBuilders_ColorFilter::fingerprint(
  self : LayoutElementBuilders_ColorFilter,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_layout_element_builders_color_filter__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_color_filter__tint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$ColorFilter", b"getTint", b"()Landroidx/wear/tiles/ColorBuilders$ColorProp;",
  false,
)

///|
/// Gets the tint color to use.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.ColorFilter#getTint()>
pub fn LayoutElementBuilders_ColorFilter::tint(
  self : LayoutElementBuilders_ColorFilter,
) -> ColorBuilders_ColorProp? {
  let value = m_layout_element_builders_color_filter__tint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ColorBuilders_ColorProp::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_ColorFilter::cast(
  obj : T,
) -> LayoutElementBuilders_ColorFilter? {
  @JniRuntime.cast(obj.as_jobject())
}
