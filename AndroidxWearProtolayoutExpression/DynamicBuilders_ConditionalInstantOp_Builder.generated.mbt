///|
/// Builder for `ConditionalInstantOp`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.ConditionalInstantOp.Builder>
/// java: androidx.wear.protolayout.expression.DynamicBuilders$ConditionalInstantOp$Builder
pub struct DynamicBuilders_ConditionalInstantOp_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_ConditionalInstantOp_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_ConditionalInstantOp_Builder with fn from_jobject(
  obj,
) {
  DynamicBuilders_ConditionalInstantOp_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_ConditionalInstantOp_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/DynamicBuilders$ConditionalInstantOp$Builder",
  )
}

///|
pub impl Eq for DynamicBuilders_ConditionalInstantOp_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicBuilders_ConditionalInstantOp_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicBuilders_ConditionalInstantOp_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicBuilders_ConditionalInstantOp_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicBuilders_ConditionalInstantOp_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DynamicBuilders_ConditionalInstantOp_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicBuilders_ConditionalInstantOp_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicBuilders_ConditionalInstantOp_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicBuilders_ConditionalInstantOp_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicBuilders_ConditionalInstantOp_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDynamicBuilders_ConditionalInstantOp_Builder {
  fn as_dynamic_builders_conditional_instant_op_builder(Self) -> DynamicBuilders_ConditionalInstantOp_Builder
}

///|
pub impl IsDynamicBuilders_ConditionalInstantOp_Builder for DynamicBuilders_ConditionalInstantOp_Builder with fn as_dynamic_builders_conditional_instant_op_builder(
  self,
) {
  self
}

///|
pub extend DynamicBuilders_ConditionalInstantOp_Builder with IsDynamicBuilders_ConditionalInstantOp_Builder::{
  as_dynamic_builders_conditional_instant_op_builder,
}

///|
pub impl IsDynamicBuilders_DynamicInstant_Builder for DynamicBuilders_ConditionalInstantOp_Builder with fn as_dynamic_builders_dynamic_instant_builder(
  self,
) {
  DynamicBuilders_DynamicInstant_Builder::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_ConditionalInstantOp_Builder with IsDynamicBuilders_DynamicInstant_Builder::{
  as_dynamic_builders_dynamic_instant_builder,
}

///|
pub impl @JavaLang.IsObject for DynamicBuilders_ConditionalInstantOp_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_ConditionalInstantOp_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dynamic_builders_conditional_instant_op_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$ConditionalInstantOp$Builder",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.ConditionalInstantOp.Builder#Builder()>
pub fn DynamicBuilders_ConditionalInstantOp_Builder::new() -> DynamicBuilders_ConditionalInstantOp_Builder {
  let made = m_dynamic_builders_conditional_instant_op_builder__new.invoke_new_0()
  match made {
    Some(obj) => DynamicBuilders_ConditionalInstantOp_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_ConditionalInstantOp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_dynamic_builders_conditional_instant_op_builder__set_condition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$ConditionalInstantOp$Builder",
  b"setCondition", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;)Landroidx/wear/protolayout/expression/DynamicBuilders$ConditionalInstantOp$Builder;",
  false,
)

///|
/// Sets the condition to use.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.ConditionalInstantOp.Builder#setCondition(androidx.wear.protolayout.expression.DynamicBuilders.DynamicBool)>
pub fn[T : IsDynamicBuilders_DynamicBool] DynamicBuilders_ConditionalInstantOp_Builder::set_condition(
  self : DynamicBuilders_ConditionalInstantOp_Builder,
  condition : T,
) -> DynamicBuilders_ConditionalInstantOp_Builder {
  let value = m_dynamic_builders_conditional_instant_op_builder__set_condition.invoke_obj_obj(
    self.0,
    condition.as_dynamic_builders_dynamic_bool().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_ConditionalInstantOp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicBuilders_ConditionalInstantOp_Builder::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_conditional_instant_op_builder__set_value_if_false : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$ConditionalInstantOp$Builder",
  b"setValueIfFalse", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant;)Landroidx/wear/protolayout/expression/DynamicBuilders$ConditionalInstantOp$Builder;",
  false,
)

///|
/// Sets the instant to yield if condition is false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.ConditionalInstantOp.Builder#setValueIfFalse(androidx.wear.protolayout.expression.DynamicBuilders.DynamicInstant)>
pub fn[T : IsDynamicBuilders_DynamicInstant] DynamicBuilders_ConditionalInstantOp_Builder::set_value_if_false(
  self : DynamicBuilders_ConditionalInstantOp_Builder,
  value_if_false : T,
) -> DynamicBuilders_ConditionalInstantOp_Builder {
  let value = m_dynamic_builders_conditional_instant_op_builder__set_value_if_false.invoke_obj_obj(
    self.0,
    value_if_false.as_dynamic_builders_dynamic_instant().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_ConditionalInstantOp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicBuilders_ConditionalInstantOp_Builder::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_conditional_instant_op_builder__set_value_if_true : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$ConditionalInstantOp$Builder",
  b"setValueIfTrue", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant;)Landroidx/wear/protolayout/expression/DynamicBuilders$ConditionalInstantOp$Builder;",
  false,
)

///|
/// Sets the instant to yield if condition is true.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.ConditionalInstantOp.Builder#setValueIfTrue(androidx.wear.protolayout.expression.DynamicBuilders.DynamicInstant)>
pub fn[T : IsDynamicBuilders_DynamicInstant] DynamicBuilders_ConditionalInstantOp_Builder::set_value_if_true(
  self : DynamicBuilders_ConditionalInstantOp_Builder,
  value_if_true : T,
) -> DynamicBuilders_ConditionalInstantOp_Builder {
  let value = m_dynamic_builders_conditional_instant_op_builder__set_value_if_true.invoke_obj_obj(
    self.0,
    value_if_true.as_dynamic_builders_dynamic_instant().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_ConditionalInstantOp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicBuilders_ConditionalInstantOp_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DynamicBuilders_ConditionalInstantOp_Builder::cast(
  obj : T,
) -> DynamicBuilders_ConditionalInstantOp_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
