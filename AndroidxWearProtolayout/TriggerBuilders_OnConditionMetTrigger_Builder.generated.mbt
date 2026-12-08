///|
/// Builder for `OnConditionMetTrigger`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TriggerBuilders.OnConditionMetTrigger.Builder>
/// java: androidx.wear.protolayout.TriggerBuilders$OnConditionMetTrigger$Builder
pub struct TriggerBuilders_OnConditionMetTrigger_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TriggerBuilders_OnConditionMetTrigger_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TriggerBuilders_OnConditionMetTrigger_Builder with fn from_jobject(
  obj,
) {
  TriggerBuilders_OnConditionMetTrigger_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TriggerBuilders_OnConditionMetTrigger_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/TriggerBuilders$OnConditionMetTrigger$Builder",
  )
}

///|
pub impl Eq for TriggerBuilders_OnConditionMetTrigger_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for TriggerBuilders_OnConditionMetTrigger_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TriggerBuilders_OnConditionMetTrigger_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TriggerBuilders_OnConditionMetTrigger_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TriggerBuilders_OnConditionMetTrigger_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend TriggerBuilders_OnConditionMetTrigger_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend TriggerBuilders_OnConditionMetTrigger_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for TriggerBuilders_OnConditionMetTrigger_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TriggerBuilders_OnConditionMetTrigger_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TriggerBuilders_OnConditionMetTrigger_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsTriggerBuilders_OnConditionMetTrigger_Builder {
  fn as_trigger_builders_on_condition_met_trigger_builder(Self) -> TriggerBuilders_OnConditionMetTrigger_Builder
}

///|
pub impl IsTriggerBuilders_OnConditionMetTrigger_Builder for TriggerBuilders_OnConditionMetTrigger_Builder with fn as_trigger_builders_on_condition_met_trigger_builder(
  self,
) {
  self
}

///|
pub extend TriggerBuilders_OnConditionMetTrigger_Builder with IsTriggerBuilders_OnConditionMetTrigger_Builder::{
  as_trigger_builders_on_condition_met_trigger_builder,
}

///|
pub impl IsTriggerBuilders_Trigger_Builder for TriggerBuilders_OnConditionMetTrigger_Builder with fn as_trigger_builders_trigger_builder(
  self,
) {
  TriggerBuilders_Trigger_Builder::from_jobject(self.0)
}

///|
pub extend TriggerBuilders_OnConditionMetTrigger_Builder with IsTriggerBuilders_Trigger_Builder::{
  as_trigger_builders_trigger_builder,
}

///|
pub impl @JavaLang.IsObject for TriggerBuilders_OnConditionMetTrigger_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TriggerBuilders_OnConditionMetTrigger_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_trigger_builders_on_condition_met_trigger_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TriggerBuilders$OnConditionMetTrigger$Builder", b"<init>",
  b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TriggerBuilders.OnConditionMetTrigger.Builder#Builder()>
pub fn TriggerBuilders_OnConditionMetTrigger_Builder::new() -> TriggerBuilders_OnConditionMetTrigger_Builder {
  let made = m_trigger_builders_on_condition_met_trigger_builder__new.invoke_new_0()
  match made {
    Some(obj) =>
      TriggerBuilders_OnConditionMetTrigger_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TriggerBuilders_OnConditionMetTrigger_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_trigger_builders_on_condition_met_trigger_builder__set_condition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TriggerBuilders$OnConditionMetTrigger$Builder", b"setCondition",
  b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;)Landroidx/wear/protolayout/TriggerBuilders$OnConditionMetTrigger$Builder;",
  false,
)

///|
/// Sets dynamic boolean used as trigger.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TriggerBuilders.OnConditionMetTrigger.Builder#setCondition(androidx.wear.protolayout.expression.DynamicBuilders.DynamicBool)>
pub fn[T : @AndroidxWearProtolayoutExpression.IsDynamicBuilders_DynamicBool] TriggerBuilders_OnConditionMetTrigger_Builder::set_condition(
  self : TriggerBuilders_OnConditionMetTrigger_Builder,
  condition : T,
) -> TriggerBuilders_OnConditionMetTrigger_Builder {
  let value = m_trigger_builders_on_condition_met_trigger_builder__set_condition.invoke_obj_obj(
    self.0,
    condition.as_dynamic_builders_dynamic_bool().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TriggerBuilders_OnConditionMetTrigger_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      TriggerBuilders_OnConditionMetTrigger_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TriggerBuilders_OnConditionMetTrigger_Builder::cast(
  obj : T,
) -> TriggerBuilders_OnConditionMetTrigger_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
