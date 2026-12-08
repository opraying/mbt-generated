///|
/// java: androidx.wear.protolayout.proto.TriggerProto$Trigger
/// shell: name only
pub struct TriggerProto_Trigger(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TriggerProto_Trigger with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TriggerProto_Trigger with fn from_jobject(
  obj,
) {
  TriggerProto_Trigger(obj)
}

///|
pub impl @JniRuntime.JavaObject for TriggerProto_Trigger with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/TriggerProto$Trigger")
}

///|
pub impl Eq for TriggerProto_Trigger with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TriggerProto_Trigger with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TriggerProto_Trigger with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TriggerProto_Trigger with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TriggerProto_Trigger with Eq::{equal, not_equal}

///|
pub extend TriggerProto_Trigger with Hash::{hash_combine, hash}

///|
pub extend TriggerProto_Trigger with Show::{output, to_string}

///|
pub impl @debug.Debug for TriggerProto_Trigger with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TriggerProto_Trigger",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TriggerProto_Trigger with @debug.Debug::{to_repr}

///|
pub(open) trait IsTriggerProto_Trigger {
  fn as_trigger_proto_trigger(Self) -> TriggerProto_Trigger
}

///|
pub impl IsTriggerProto_Trigger for TriggerProto_Trigger with fn as_trigger_proto_trigger(
  self,
) {
  self
}

///|
pub extend TriggerProto_Trigger with IsTriggerProto_Trigger::{
  as_trigger_proto_trigger,
}

///|
pub impl IsTriggerProto_TriggerOrBuilder for TriggerProto_Trigger with fn as_trigger_proto_trigger_or_builder(
  self,
) {
  TriggerProto_TriggerOrBuilder::from_jobject(self.0)
}

///|
pub extend TriggerProto_Trigger with IsTriggerProto_TriggerOrBuilder::{
  as_trigger_proto_trigger_or_builder,
}
