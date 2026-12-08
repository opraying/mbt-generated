///|
/// java: androidx.wear.protolayout.proto.TriggerProto$OnConditionMetTriggerOrBuilder
/// shell: name only
pub struct TriggerProto_OnConditionMetTriggerOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TriggerProto_OnConditionMetTriggerOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TriggerProto_OnConditionMetTriggerOrBuilder with fn from_jobject(
  obj,
) {
  TriggerProto_OnConditionMetTriggerOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TriggerProto_OnConditionMetTriggerOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/TriggerProto$OnConditionMetTriggerOrBuilder",
  )
}

///|
pub impl Eq for TriggerProto_OnConditionMetTriggerOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for TriggerProto_OnConditionMetTriggerOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TriggerProto_OnConditionMetTriggerOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TriggerProto_OnConditionMetTriggerOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TriggerProto_OnConditionMetTriggerOrBuilder with Eq::{
  equal,
  not_equal,
}

///|
pub extend TriggerProto_OnConditionMetTriggerOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend TriggerProto_OnConditionMetTriggerOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for TriggerProto_OnConditionMetTriggerOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TriggerProto_OnConditionMetTriggerOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TriggerProto_OnConditionMetTriggerOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsTriggerProto_OnConditionMetTriggerOrBuilder {
  fn as_trigger_proto_on_condition_met_trigger_or_builder(Self) -> TriggerProto_OnConditionMetTriggerOrBuilder
}

///|
pub impl IsTriggerProto_OnConditionMetTriggerOrBuilder for TriggerProto_OnConditionMetTriggerOrBuilder with fn as_trigger_proto_on_condition_met_trigger_or_builder(
  self,
) {
  self
}

///|
pub extend TriggerProto_OnConditionMetTriggerOrBuilder with IsTriggerProto_OnConditionMetTriggerOrBuilder::{
  as_trigger_proto_on_condition_met_trigger_or_builder,
}
