///|
/// java: androidx.wear.protolayout.proto.TriggerProto$OnConditionMetTrigger$Builder
/// shell: name only
pub struct TriggerProto_OnConditionMetTrigger_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TriggerProto_OnConditionMetTrigger_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TriggerProto_OnConditionMetTrigger_Builder with fn from_jobject(
  obj,
) {
  TriggerProto_OnConditionMetTrigger_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TriggerProto_OnConditionMetTrigger_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/TriggerProto$OnConditionMetTrigger$Builder",
  )
}

///|
pub impl Eq for TriggerProto_OnConditionMetTrigger_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for TriggerProto_OnConditionMetTrigger_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TriggerProto_OnConditionMetTrigger_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TriggerProto_OnConditionMetTrigger_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TriggerProto_OnConditionMetTrigger_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend TriggerProto_OnConditionMetTrigger_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend TriggerProto_OnConditionMetTrigger_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for TriggerProto_OnConditionMetTrigger_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TriggerProto_OnConditionMetTrigger_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TriggerProto_OnConditionMetTrigger_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsTriggerProto_OnConditionMetTrigger_Builder {
  fn as_trigger_proto_on_condition_met_trigger_builder(Self) -> TriggerProto_OnConditionMetTrigger_Builder
}

///|
pub impl IsTriggerProto_OnConditionMetTrigger_Builder for TriggerProto_OnConditionMetTrigger_Builder with fn as_trigger_proto_on_condition_met_trigger_builder(
  self,
) {
  self
}

///|
pub extend TriggerProto_OnConditionMetTrigger_Builder with IsTriggerProto_OnConditionMetTrigger_Builder::{
  as_trigger_proto_on_condition_met_trigger_builder,
}

///|
pub impl IsTriggerProto_OnConditionMetTriggerOrBuilder for TriggerProto_OnConditionMetTrigger_Builder with fn as_trigger_proto_on_condition_met_trigger_or_builder(
  self,
) {
  TriggerProto_OnConditionMetTriggerOrBuilder::from_jobject(self.0)
}

///|
pub extend TriggerProto_OnConditionMetTrigger_Builder with IsTriggerProto_OnConditionMetTriggerOrBuilder::{
  as_trigger_proto_on_condition_met_trigger_or_builder,
}
