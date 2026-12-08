///|
/// Builder for `VerticalLayoutConstraint`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.VerticalLayoutConstraint.Builder>
/// java: androidx.wear.protolayout.DimensionBuilders$VerticalLayoutConstraint$Builder
pub struct DimensionBuilders_VerticalLayoutConstraint_Builder(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_VerticalLayoutConstraint_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_VerticalLayoutConstraint_Builder with fn from_jobject(
  obj,
) {
  DimensionBuilders_VerticalLayoutConstraint_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_VerticalLayoutConstraint_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/DimensionBuilders$VerticalLayoutConstraint$Builder",
  )
}

///|
pub impl Eq for DimensionBuilders_VerticalLayoutConstraint_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionBuilders_VerticalLayoutConstraint_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionBuilders_VerticalLayoutConstraint_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionBuilders_VerticalLayoutConstraint_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionBuilders_VerticalLayoutConstraint_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DimensionBuilders_VerticalLayoutConstraint_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DimensionBuilders_VerticalLayoutConstraint_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DimensionBuilders_VerticalLayoutConstraint_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DimensionBuilders_VerticalLayoutConstraint_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionBuilders_VerticalLayoutConstraint_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDimensionBuilders_VerticalLayoutConstraint_Builder {
  fn as_dimension_builders_vertical_layout_constraint_builder(Self) -> DimensionBuilders_VerticalLayoutConstraint_Builder
}

///|
pub impl IsDimensionBuilders_VerticalLayoutConstraint_Builder for DimensionBuilders_VerticalLayoutConstraint_Builder with fn as_dimension_builders_vertical_layout_constraint_builder(
  self,
) {
  self
}

///|
pub extend DimensionBuilders_VerticalLayoutConstraint_Builder with IsDimensionBuilders_VerticalLayoutConstraint_Builder::{
  as_dimension_builders_vertical_layout_constraint_builder,
}

///|
pub impl IsDimensionBuilders_DpPropLayoutConstraint_Builder for DimensionBuilders_VerticalLayoutConstraint_Builder with fn as_dimension_builders_dp_prop_layout_constraint_builder(
  self,
) {
  DimensionBuilders_DpPropLayoutConstraint_Builder::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_VerticalLayoutConstraint_Builder with IsDimensionBuilders_DpPropLayoutConstraint_Builder::{
  as_dimension_builders_dp_prop_layout_constraint_builder,
}

///|
pub impl @JavaLang.IsObject for DimensionBuilders_VerticalLayoutConstraint_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_VerticalLayoutConstraint_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dimension_builders_vertical_layout_constraint_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$VerticalLayoutConstraint$Builder",
  b"build", b"()Landroidx/wear/protolayout/DimensionBuilders$VerticalLayoutConstraint;",
  false,
)

///|
/// Builds an instance of `VerticalLayoutConstraint`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.VerticalLayoutConstraint.Builder#build()>
pub fn DimensionBuilders_VerticalLayoutConstraint_Builder::build(
  self : DimensionBuilders_VerticalLayoutConstraint_Builder,
) -> DimensionBuilders_VerticalLayoutConstraint {
  let value = m_dimension_builders_vertical_layout_constraint_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_VerticalLayoutConstraint::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DimensionBuilders_VerticalLayoutConstraint::from_jobject(obj)
  }
}

///|
let m_dimension_builders_vertical_layout_constraint_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$VerticalLayoutConstraint$Builder",
  b"<init>", b"(F)V", false,
)

///|
/// Creates a new builder for `VerticalLayoutConstraint`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.VerticalLayoutConstraint.Builder#Builder(float)>
pub fn DimensionBuilders_VerticalLayoutConstraint_Builder::new(
  value : Float,
) -> DimensionBuilders_VerticalLayoutConstraint_Builder {
  let args = m_dimension_builders_vertical_layout_constraint_builder__new.borrow_args(
    1,
  )
  args.set_f32(0, value)
  let made = m_dimension_builders_vertical_layout_constraint_builder__new.invoke_new(
    args,
  )
  m_dimension_builders_vertical_layout_constraint_builder__new.release_args()
  match made {
    Some(obj) =>
      DimensionBuilders_VerticalLayoutConstraint_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_VerticalLayoutConstraint_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_dimension_builders_vertical_layout_constraint_builder__set_vertical_alignment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$VerticalLayoutConstraint$Builder",
  b"setVerticalAlignment", b"(I)Landroidx/wear/protolayout/DimensionBuilders$VerticalLayoutConstraint$Builder;",
  false,
)

///|
/// Sets the vertical alignment of the actual content within the space reserved by value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.VerticalLayoutConstraint.Builder#setVerticalAlignment(int)>
pub fn DimensionBuilders_VerticalLayoutConstraint_Builder::set_vertical_alignment(
  self : DimensionBuilders_VerticalLayoutConstraint_Builder,
  vertical_alignment : Int32,
) -> DimensionBuilders_VerticalLayoutConstraint_Builder {
  let value = m_dimension_builders_vertical_layout_constraint_builder__set_vertical_alignment.invoke_obj_i32(
    self.0,
    vertical_alignment,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_VerticalLayoutConstraint_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      DimensionBuilders_VerticalLayoutConstraint_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DimensionBuilders_VerticalLayoutConstraint_Builder::cast(
  obj : T,
) -> DimensionBuilders_VerticalLayoutConstraint_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
