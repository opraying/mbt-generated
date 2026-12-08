///|
/// A type for specifying horizontal layout constraints when using `DpProp` on a data bindable layout element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.HorizontalLayoutConstraint>
/// java: androidx.wear.protolayout.DimensionBuilders$HorizontalLayoutConstraint
pub struct DimensionBuilders_HorizontalLayoutConstraint(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_HorizontalLayoutConstraint with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_HorizontalLayoutConstraint with fn from_jobject(
  obj,
) {
  DimensionBuilders_HorizontalLayoutConstraint(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_HorizontalLayoutConstraint with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/DimensionBuilders$HorizontalLayoutConstraint",
  )
}

///|
pub impl Eq for DimensionBuilders_HorizontalLayoutConstraint with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionBuilders_HorizontalLayoutConstraint with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionBuilders_HorizontalLayoutConstraint with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionBuilders_HorizontalLayoutConstraint with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionBuilders_HorizontalLayoutConstraint with Eq::{
  equal,
  not_equal,
}

///|
pub extend DimensionBuilders_HorizontalLayoutConstraint with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DimensionBuilders_HorizontalLayoutConstraint with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DimensionBuilders_HorizontalLayoutConstraint with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DimensionBuilders_HorizontalLayoutConstraint",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionBuilders_HorizontalLayoutConstraint with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDimensionBuilders_HorizontalLayoutConstraint {
  fn as_dimension_builders_horizontal_layout_constraint(Self) -> DimensionBuilders_HorizontalLayoutConstraint
}

///|
pub impl IsDimensionBuilders_HorizontalLayoutConstraint for DimensionBuilders_HorizontalLayoutConstraint with fn as_dimension_builders_horizontal_layout_constraint(
  self,
) {
  self
}

///|
pub extend DimensionBuilders_HorizontalLayoutConstraint with IsDimensionBuilders_HorizontalLayoutConstraint::{
  as_dimension_builders_horizontal_layout_constraint,
}

///|
pub impl @JavaLang.IsObject for DimensionBuilders_HorizontalLayoutConstraint with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_HorizontalLayoutConstraint with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dimension_builders_horizontal_layout_constraint__horizontal_alignment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$HorizontalLayoutConstraint", b"getHorizontalAlignment",
  b"()I", false,
)

///|
/// Gets the horizontal alignment of the actual content within the space reserved by value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.HorizontalLayoutConstraint#getHorizontalAlignment()>
pub fn DimensionBuilders_HorizontalLayoutConstraint::horizontal_alignment(
  self : DimensionBuilders_HorizontalLayoutConstraint,
) -> Int32 {
  let value = m_dimension_builders_horizontal_layout_constraint__horizontal_alignment.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] DimensionBuilders_HorizontalLayoutConstraint::cast(
  obj : T,
) -> DimensionBuilders_HorizontalLayoutConstraint? {
  @JniRuntime.cast(obj.as_jobject())
}
