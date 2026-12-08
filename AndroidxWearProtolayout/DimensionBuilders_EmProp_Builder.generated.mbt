///|
/// Builder for `EmProp`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.EmProp.Builder>
/// java: androidx.wear.protolayout.DimensionBuilders$EmProp$Builder
pub struct DimensionBuilders_EmProp_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_EmProp_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_EmProp_Builder with fn from_jobject(
  obj,
) {
  DimensionBuilders_EmProp_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_EmProp_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/DimensionBuilders$EmProp$Builder")
}

///|
pub impl Eq for DimensionBuilders_EmProp_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionBuilders_EmProp_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionBuilders_EmProp_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionBuilders_EmProp_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionBuilders_EmProp_Builder with Eq::{equal, not_equal}

///|
pub extend DimensionBuilders_EmProp_Builder with Hash::{hash_combine, hash}

///|
pub extend DimensionBuilders_EmProp_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for DimensionBuilders_EmProp_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DimensionBuilders_EmProp_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionBuilders_EmProp_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDimensionBuilders_EmProp_Builder {
  fn as_dimension_builders_em_prop_builder(Self) -> DimensionBuilders_EmProp_Builder
}

///|
pub impl IsDimensionBuilders_EmProp_Builder for DimensionBuilders_EmProp_Builder with fn as_dimension_builders_em_prop_builder(
  self,
) {
  self
}

///|
pub extend DimensionBuilders_EmProp_Builder with IsDimensionBuilders_EmProp_Builder::{
  as_dimension_builders_em_prop_builder,
}

///|
pub impl @JavaLang.IsObject for DimensionBuilders_EmProp_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_EmProp_Builder with @JavaLang.IsObject::{as_object}

///|
let m_dimension_builders_em_prop_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$EmProp$Builder", b"build", b"()Landroidx/wear/protolayout/DimensionBuilders$EmProp;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.EmProp.Builder#build()>
pub fn DimensionBuilders_EmProp_Builder::build(
  self : DimensionBuilders_EmProp_Builder,
) -> DimensionBuilders_EmProp {
  let value = m_dimension_builders_em_prop_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_EmProp::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DimensionBuilders_EmProp::from_jobject(obj)
  }
}

///|
let m_dimension_builders_em_prop_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$EmProp$Builder", b"<init>", b"()V",
  false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.EmProp.Builder#Builder()>
pub fn DimensionBuilders_EmProp_Builder::new() -> DimensionBuilders_EmProp_Builder {
  let made = m_dimension_builders_em_prop_builder__new.invoke_new_0()
  match made {
    Some(obj) => DimensionBuilders_EmProp_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_EmProp_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_dimension_builders_em_prop_builder__set_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$EmProp$Builder", b"setValue", b"(F)Landroidx/wear/protolayout/DimensionBuilders$EmProp$Builder;",
  false,
)

///|
/// Sets the value, in em.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.EmProp.Builder#setValue(float)>
pub fn DimensionBuilders_EmProp_Builder::set_value(
  self : DimensionBuilders_EmProp_Builder,
  value : Float,
) -> DimensionBuilders_EmProp_Builder {
  let args = m_dimension_builders_em_prop_builder__set_value.borrow_args(1)
  args.set_f32(0, value)
  let value = m_dimension_builders_em_prop_builder__set_value.invoke_obj(
    self.0,
    args,
  )
  m_dimension_builders_em_prop_builder__set_value.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_EmProp_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DimensionBuilders_EmProp_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DimensionBuilders_EmProp_Builder::cast(
  obj : T,
) -> DimensionBuilders_EmProp_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
