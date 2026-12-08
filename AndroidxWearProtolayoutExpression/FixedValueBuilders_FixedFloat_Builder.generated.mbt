///|
/// Builder for `FixedFloat`.
/// signature: Ljava/lang/Object;Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat$Builder;Landroidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue$Builder<Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/FixedValueBuilders.FixedFloat.Builder>
/// java: androidx.wear.protolayout.expression.FixedValueBuilders$FixedFloat$Builder
pub struct FixedValueBuilders_FixedFloat_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FixedValueBuilders_FixedFloat_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FixedValueBuilders_FixedFloat_Builder with fn from_jobject(
  obj,
) {
  FixedValueBuilders_FixedFloat_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for FixedValueBuilders_FixedFloat_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/FixedValueBuilders$FixedFloat$Builder",
  )
}

///|
pub impl Eq for FixedValueBuilders_FixedFloat_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FixedValueBuilders_FixedFloat_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FixedValueBuilders_FixedFloat_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FixedValueBuilders_FixedFloat_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FixedValueBuilders_FixedFloat_Builder with Eq::{equal, not_equal}

///|
pub extend FixedValueBuilders_FixedFloat_Builder with Hash::{hash_combine, hash}

///|
pub extend FixedValueBuilders_FixedFloat_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for FixedValueBuilders_FixedFloat_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "FixedValueBuilders_FixedFloat_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FixedValueBuilders_FixedFloat_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsFixedValueBuilders_FixedFloat_Builder {
  fn as_fixed_value_builders_fixed_float_builder(Self) -> FixedValueBuilders_FixedFloat_Builder
}

///|
pub impl IsFixedValueBuilders_FixedFloat_Builder for FixedValueBuilders_FixedFloat_Builder with fn as_fixed_value_builders_fixed_float_builder(
  self,
) {
  self
}

///|
pub extend FixedValueBuilders_FixedFloat_Builder with IsFixedValueBuilders_FixedFloat_Builder::{
  as_fixed_value_builders_fixed_float_builder,
}

///|
pub impl IsDynamicBuilders_DynamicFloat_Builder for FixedValueBuilders_FixedFloat_Builder with fn as_dynamic_builders_dynamic_float_builder(
  self,
) {
  DynamicBuilders_DynamicFloat_Builder::from_jobject(self.0)
}

///|
pub extend FixedValueBuilders_FixedFloat_Builder with IsDynamicBuilders_DynamicFloat_Builder::{
  as_dynamic_builders_dynamic_float_builder,
}

///|
pub impl IsDynamicDataBuilders_DynamicDataValue_Builder for FixedValueBuilders_FixedFloat_Builder with fn as_dynamic_data_builders_dynamic_data_value_builder(
  self,
) {
  DynamicDataBuilders_DynamicDataValue_Builder::from_jobject(self.0)
}

///|
pub extend FixedValueBuilders_FixedFloat_Builder with IsDynamicDataBuilders_DynamicDataValue_Builder::{
  as_dynamic_data_builders_dynamic_data_value_builder,
}

///|
pub impl @JavaLang.IsObject for FixedValueBuilders_FixedFloat_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FixedValueBuilders_FixedFloat_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_fixed_value_builders_fixed_float_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/FixedValueBuilders$FixedFloat$Builder",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/FixedValueBuilders.FixedFloat.Builder#Builder()>
pub fn FixedValueBuilders_FixedFloat_Builder::new() -> FixedValueBuilders_FixedFloat_Builder {
  let made = m_fixed_value_builders_fixed_float_builder__new.invoke_new_0()
  match made {
    Some(obj) => FixedValueBuilders_FixedFloat_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FixedValueBuilders_FixedFloat_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_fixed_value_builders_fixed_float_builder__set_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/FixedValueBuilders$FixedFloat$Builder",
  b"setValue", b"(F)Landroidx/wear/protolayout/expression/FixedValueBuilders$FixedFloat$Builder;",
  false,
)

///|
/// Sets the value. Note that a NaN value is considered invalid and any expression with this node will have an invalid value delivered via DynamicTypeValueReceiver#onInvalidate()}.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/FixedValueBuilders.FixedFloat.Builder#setValue(float)>
pub fn FixedValueBuilders_FixedFloat_Builder::set_value(
  self : FixedValueBuilders_FixedFloat_Builder,
  value : Float,
) -> FixedValueBuilders_FixedFloat_Builder {
  let args = m_fixed_value_builders_fixed_float_builder__set_value.borrow_args(
    1,
  )
  args.set_f32(0, value)
  let value = m_fixed_value_builders_fixed_float_builder__set_value.invoke_obj(
    self.0,
    args,
  )
  m_fixed_value_builders_fixed_float_builder__set_value.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      FixedValueBuilders_FixedFloat_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => FixedValueBuilders_FixedFloat_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] FixedValueBuilders_FixedFloat_Builder::cast(
  obj : T,
) -> FixedValueBuilders_FixedFloat_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
