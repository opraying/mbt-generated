///|
/// A type for specifying vertical layout constraints when using `DpProp` on a data bindable layout element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.VerticalLayoutConstraint>
/// java: androidx.wear.protolayout.DimensionBuilders$VerticalLayoutConstraint
pub struct DimensionBuilders_VerticalLayoutConstraint(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_VerticalLayoutConstraint with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_VerticalLayoutConstraint with fn from_jobject(
  obj,
) {
  DimensionBuilders_VerticalLayoutConstraint(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_VerticalLayoutConstraint with fn static_class_name() {
  Some(b"androidx/wear/protolayout/DimensionBuilders$VerticalLayoutConstraint")
}

///|
pub impl Eq for DimensionBuilders_VerticalLayoutConstraint with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionBuilders_VerticalLayoutConstraint with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionBuilders_VerticalLayoutConstraint with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionBuilders_VerticalLayoutConstraint with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionBuilders_VerticalLayoutConstraint with Eq::{
  equal,
  not_equal,
}

///|
pub extend DimensionBuilders_VerticalLayoutConstraint with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DimensionBuilders_VerticalLayoutConstraint with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DimensionBuilders_VerticalLayoutConstraint with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DimensionBuilders_VerticalLayoutConstraint",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionBuilders_VerticalLayoutConstraint with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDimensionBuilders_VerticalLayoutConstraint {
  fn as_dimension_builders_vertical_layout_constraint(Self) -> DimensionBuilders_VerticalLayoutConstraint
}

///|
pub impl IsDimensionBuilders_VerticalLayoutConstraint for DimensionBuilders_VerticalLayoutConstraint with fn as_dimension_builders_vertical_layout_constraint(
  self,
) {
  self
}

///|
pub extend DimensionBuilders_VerticalLayoutConstraint with IsDimensionBuilders_VerticalLayoutConstraint::{
  as_dimension_builders_vertical_layout_constraint,
}

///|
pub impl @JavaLang.IsObject for DimensionBuilders_VerticalLayoutConstraint with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_VerticalLayoutConstraint with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dimension_builders_vertical_layout_constraint__vertical_alignment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$VerticalLayoutConstraint", b"getVerticalAlignment",
  b"()I", false,
)

///|
/// Gets the vertical alignment of the actual content within the space reserved by value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.VerticalLayoutConstraint#getVerticalAlignment()>
pub fn DimensionBuilders_VerticalLayoutConstraint::vertical_alignment(
  self : DimensionBuilders_VerticalLayoutConstraint,
) -> Int32 {
  let value = m_dimension_builders_vertical_layout_constraint__vertical_alignment.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] DimensionBuilders_VerticalLayoutConstraint::cast(
  obj : T,
) -> DimensionBuilders_VerticalLayoutConstraint? {
  @JniRuntime.cast(obj.as_jobject())
}
