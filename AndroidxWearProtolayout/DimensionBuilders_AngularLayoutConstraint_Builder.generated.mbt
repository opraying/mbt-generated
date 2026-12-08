///|
/// Builder for `AngularLayoutConstraint`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.AngularLayoutConstraint.Builder>
/// java: androidx.wear.protolayout.DimensionBuilders$AngularLayoutConstraint$Builder
pub struct DimensionBuilders_AngularLayoutConstraint_Builder(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_AngularLayoutConstraint_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_AngularLayoutConstraint_Builder with fn from_jobject(
  obj,
) {
  DimensionBuilders_AngularLayoutConstraint_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_AngularLayoutConstraint_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/DimensionBuilders$AngularLayoutConstraint$Builder",
  )
}

///|
pub impl Eq for DimensionBuilders_AngularLayoutConstraint_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionBuilders_AngularLayoutConstraint_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionBuilders_AngularLayoutConstraint_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionBuilders_AngularLayoutConstraint_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionBuilders_AngularLayoutConstraint_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DimensionBuilders_AngularLayoutConstraint_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DimensionBuilders_AngularLayoutConstraint_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DimensionBuilders_AngularLayoutConstraint_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DimensionBuilders_AngularLayoutConstraint_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionBuilders_AngularLayoutConstraint_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDimensionBuilders_AngularLayoutConstraint_Builder {
  fn as_dimension_builders_angular_layout_constraint_builder(Self) -> DimensionBuilders_AngularLayoutConstraint_Builder
}

///|
pub impl IsDimensionBuilders_AngularLayoutConstraint_Builder for DimensionBuilders_AngularLayoutConstraint_Builder with fn as_dimension_builders_angular_layout_constraint_builder(
  self,
) {
  self
}

///|
pub extend DimensionBuilders_AngularLayoutConstraint_Builder with IsDimensionBuilders_AngularLayoutConstraint_Builder::{
  as_dimension_builders_angular_layout_constraint_builder,
}

///|
pub impl @JavaLang.IsObject for DimensionBuilders_AngularLayoutConstraint_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_AngularLayoutConstraint_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dimension_builders_angular_layout_constraint_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$AngularLayoutConstraint$Builder",
  b"build", b"()Landroidx/wear/protolayout/DimensionBuilders$AngularLayoutConstraint;",
  false,
)

///|
/// Builds an instance of `AngularLayoutConstraint`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.AngularLayoutConstraint.Builder#build()>
pub fn DimensionBuilders_AngularLayoutConstraint_Builder::build(
  self : DimensionBuilders_AngularLayoutConstraint_Builder,
) -> DimensionBuilders_AngularLayoutConstraint {
  let value = m_dimension_builders_angular_layout_constraint_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_AngularLayoutConstraint::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DimensionBuilders_AngularLayoutConstraint::from_jobject(obj)
  }
}

///|
let m_dimension_builders_angular_layout_constraint_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$AngularLayoutConstraint$Builder",
  b"<init>", b"(F)V", false,
)

///|
/// Creates a new builder for `AngularLayoutConstraint`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.AngularLayoutConstraint.Builder#Builder(float)>
pub fn DimensionBuilders_AngularLayoutConstraint_Builder::new(
  value : Float,
) -> DimensionBuilders_AngularLayoutConstraint_Builder {
  let args = m_dimension_builders_angular_layout_constraint_builder__new.borrow_args(
    1,
  )
  args.set_f32(0, value)
  let made = m_dimension_builders_angular_layout_constraint_builder__new.invoke_new(
    args,
  )
  m_dimension_builders_angular_layout_constraint_builder__new.release_args()
  match made {
    Some(obj) =>
      DimensionBuilders_AngularLayoutConstraint_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_AngularLayoutConstraint_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_dimension_builders_angular_layout_constraint_builder__set_angular_alignment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$AngularLayoutConstraint$Builder",
  b"setAngularAlignment", b"(I)Landroidx/wear/protolayout/DimensionBuilders$AngularLayoutConstraint$Builder;",
  false,
)

///|
/// Sets angular alignment of the actual content within the space reserved by value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.AngularLayoutConstraint.Builder#setAngularAlignment(int)>
pub fn DimensionBuilders_AngularLayoutConstraint_Builder::set_angular_alignment(
  self : DimensionBuilders_AngularLayoutConstraint_Builder,
  angular_alignment : Int32,
) -> DimensionBuilders_AngularLayoutConstraint_Builder {
  let value = m_dimension_builders_angular_layout_constraint_builder__set_angular_alignment.invoke_obj_i32(
    self.0,
    angular_alignment,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_AngularLayoutConstraint_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      DimensionBuilders_AngularLayoutConstraint_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DimensionBuilders_AngularLayoutConstraint_Builder::cast(
  obj : T,
) -> DimensionBuilders_AngularLayoutConstraint_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
