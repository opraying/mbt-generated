///|
/// Builder for `DpPropLayoutConstraint`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.DpPropLayoutConstraint.Builder>
/// java: androidx.wear.protolayout.DimensionBuilders$DpPropLayoutConstraint$Builder
pub struct DimensionBuilders_DpPropLayoutConstraint_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_DpPropLayoutConstraint_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_DpPropLayoutConstraint_Builder with fn from_jobject(
  obj,
) {
  DimensionBuilders_DpPropLayoutConstraint_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_DpPropLayoutConstraint_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/DimensionBuilders$DpPropLayoutConstraint$Builder",
  )
}

///|
pub impl Eq for DimensionBuilders_DpPropLayoutConstraint_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionBuilders_DpPropLayoutConstraint_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionBuilders_DpPropLayoutConstraint_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionBuilders_DpPropLayoutConstraint_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionBuilders_DpPropLayoutConstraint_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DimensionBuilders_DpPropLayoutConstraint_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DimensionBuilders_DpPropLayoutConstraint_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DimensionBuilders_DpPropLayoutConstraint_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DimensionBuilders_DpPropLayoutConstraint_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionBuilders_DpPropLayoutConstraint_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDimensionBuilders_DpPropLayoutConstraint_Builder {
  fn as_dimension_builders_dp_prop_layout_constraint_builder(Self) -> DimensionBuilders_DpPropLayoutConstraint_Builder
}

///|
pub impl IsDimensionBuilders_DpPropLayoutConstraint_Builder for DimensionBuilders_DpPropLayoutConstraint_Builder with fn as_dimension_builders_dp_prop_layout_constraint_builder(
  self,
) {
  self
}

///|
pub extend DimensionBuilders_DpPropLayoutConstraint_Builder with IsDimensionBuilders_DpPropLayoutConstraint_Builder::{
  as_dimension_builders_dp_prop_layout_constraint_builder,
}

///|
pub impl @JavaLang.IsObject for DimensionBuilders_DpPropLayoutConstraint_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_DpPropLayoutConstraint_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let f_dimension_builders_dp_prop_layout_constraint_builder__m_fingerprint : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$DpPropLayoutConstraint$Builder",
  b"mFingerprint", b"Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.DpPropLayoutConstraint.Builder#mFingerprint>
pub fn DimensionBuilders_DpPropLayoutConstraint_Builder::get_m_fingerprint(
  self : DimensionBuilders_DpPropLayoutConstraint_Builder,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  match
    f_dimension_builders_dp_prop_layout_constraint_builder__m_fingerprint.get_obj(
      self.0,
    ) {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let f_dimension_builders_dp_prop_layout_constraint_builder__m_impl : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$DpPropLayoutConstraint$Builder",
  b"mImpl", b"Landroidx/wear/protolayout/proto/DimensionProto$DpProp$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.DpPropLayoutConstraint.Builder#mImpl>
pub fn DimensionBuilders_DpPropLayoutConstraint_Builder::get_m_impl(
  self : DimensionBuilders_DpPropLayoutConstraint_Builder,
) -> @AndroidxWearProtolayoutProto.DimensionProto_DpProp_Builder? {
  match
    f_dimension_builders_dp_prop_layout_constraint_builder__m_impl.get_obj(
      self.0,
    ) {
    None => None
    Some(obj) =>
      Some(
        @AndroidxWearProtolayoutProto.DimensionProto_DpProp_Builder::from_jobject(
          obj,
        ),
      )
  }
}

///|
let m_dimension_builders_dp_prop_layout_constraint_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$DpPropLayoutConstraint$Builder",
  b"<init>", b"(F)V", false,
)

///|
/// Creates a new builder for `DpPropLayoutConstraint`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.DpPropLayoutConstraint.Builder#Builder(float)>
pub fn DimensionBuilders_DpPropLayoutConstraint_Builder::new(
  value : Float,
) -> DimensionBuilders_DpPropLayoutConstraint_Builder {
  let args = m_dimension_builders_dp_prop_layout_constraint_builder__new.borrow_args(
    1,
  )
  args.set_f32(0, value)
  let made = m_dimension_builders_dp_prop_layout_constraint_builder__new.invoke_new(
    args,
  )
  m_dimension_builders_dp_prop_layout_constraint_builder__new.release_args()
  match made {
    Some(obj) =>
      DimensionBuilders_DpPropLayoutConstraint_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_DpPropLayoutConstraint_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DimensionBuilders_DpPropLayoutConstraint_Builder::cast(
  obj : T,
) -> DimensionBuilders_DpPropLayoutConstraint_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
