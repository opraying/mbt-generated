///|
/// A type for specifying layout constraints when using `DegreesProp` on a data bindable layout element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.AngularLayoutConstraint>
/// java: androidx.wear.protolayout.DimensionBuilders$AngularLayoutConstraint
pub struct DimensionBuilders_AngularLayoutConstraint(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_AngularLayoutConstraint with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_AngularLayoutConstraint with fn from_jobject(
  obj,
) {
  DimensionBuilders_AngularLayoutConstraint(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_AngularLayoutConstraint with fn static_class_name() {
  Some(b"androidx/wear/protolayout/DimensionBuilders$AngularLayoutConstraint")
}

///|
pub impl Eq for DimensionBuilders_AngularLayoutConstraint with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionBuilders_AngularLayoutConstraint with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionBuilders_AngularLayoutConstraint with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionBuilders_AngularLayoutConstraint with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionBuilders_AngularLayoutConstraint with Eq::{equal, not_equal}

///|
pub extend DimensionBuilders_AngularLayoutConstraint with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DimensionBuilders_AngularLayoutConstraint with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DimensionBuilders_AngularLayoutConstraint with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DimensionBuilders_AngularLayoutConstraint",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionBuilders_AngularLayoutConstraint with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDimensionBuilders_AngularLayoutConstraint {
  fn as_dimension_builders_angular_layout_constraint(Self) -> DimensionBuilders_AngularLayoutConstraint
}

///|
pub impl IsDimensionBuilders_AngularLayoutConstraint for DimensionBuilders_AngularLayoutConstraint with fn as_dimension_builders_angular_layout_constraint(
  self,
) {
  self
}

///|
pub extend DimensionBuilders_AngularLayoutConstraint with IsDimensionBuilders_AngularLayoutConstraint::{
  as_dimension_builders_angular_layout_constraint,
}

///|
pub impl @JavaLang.IsObject for DimensionBuilders_AngularLayoutConstraint with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_AngularLayoutConstraint with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dimension_builders_angular_layout_constraint__angular_alignment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$AngularLayoutConstraint", b"getAngularAlignment",
  b"()I", false,
)

///|
/// Gets angular alignment of the actual content within the space reserved by value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.AngularLayoutConstraint#getAngularAlignment()>
pub fn DimensionBuilders_AngularLayoutConstraint::angular_alignment(
  self : DimensionBuilders_AngularLayoutConstraint,
) -> Int32 {
  let value = m_dimension_builders_angular_layout_constraint__angular_alignment.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_dimension_builders_angular_layout_constraint__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$AngularLayoutConstraint", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.AngularLayoutConstraint#getFingerprint()>
pub fn DimensionBuilders_AngularLayoutConstraint::fingerprint(
  self : DimensionBuilders_AngularLayoutConstraint,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_dimension_builders_angular_layout_constraint__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_dimension_builders_angular_layout_constraint__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$AngularLayoutConstraint", b"toProto",
  b"()Landroidx/wear/protolayout/proto/DimensionProto$DegreesProp;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.AngularLayoutConstraint#toProto()>
pub fn DimensionBuilders_AngularLayoutConstraint::to_proto(
  self : DimensionBuilders_AngularLayoutConstraint,
) -> @AndroidxWearProtolayoutProto.DimensionProto_DegreesProp {
  let value = m_dimension_builders_angular_layout_constraint__to_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.DimensionProto_DegreesProp::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.DimensionProto_DegreesProp::from_jobject(
        obj,
      )
  }
}

///|
let m_dimension_builders_angular_layout_constraint__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$AngularLayoutConstraint", b"getValue",
  b"()F", false,
)

///|
/// Gets the fixed value to reserve the space when used on a layout-changing data bind.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.AngularLayoutConstraint#getValue()>
pub fn DimensionBuilders_AngularLayoutConstraint::value(
  self : DimensionBuilders_AngularLayoutConstraint,
) -> Float {
  let value = m_dimension_builders_angular_layout_constraint__value.invoke_f32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] DimensionBuilders_AngularLayoutConstraint::cast(
  obj : T,
) -> DimensionBuilders_AngularLayoutConstraint? {
  @JniRuntime.cast(obj.as_jobject())
}
