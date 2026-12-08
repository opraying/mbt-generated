///|
/// java: androidx.wear.protolayout.proto.TriggerProto$OnLoadTriggerOrBuilder
/// shell: name only
pub struct TriggerProto_OnLoadTriggerOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TriggerProto_OnLoadTriggerOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TriggerProto_OnLoadTriggerOrBuilder with fn from_jobject(
  obj,
) {
  TriggerProto_OnLoadTriggerOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TriggerProto_OnLoadTriggerOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/TriggerProto$OnLoadTriggerOrBuilder")
}

///|
pub impl Eq for TriggerProto_OnLoadTriggerOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TriggerProto_OnLoadTriggerOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TriggerProto_OnLoadTriggerOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TriggerProto_OnLoadTriggerOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TriggerProto_OnLoadTriggerOrBuilder with Eq::{equal, not_equal}

///|
pub extend TriggerProto_OnLoadTriggerOrBuilder with Hash::{hash_combine, hash}

///|
pub extend TriggerProto_OnLoadTriggerOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for TriggerProto_OnLoadTriggerOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TriggerProto_OnLoadTriggerOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TriggerProto_OnLoadTriggerOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTriggerProto_OnLoadTriggerOrBuilder {
  fn as_trigger_proto_on_load_trigger_or_builder(Self) -> TriggerProto_OnLoadTriggerOrBuilder
}

///|
pub impl IsTriggerProto_OnLoadTriggerOrBuilder for TriggerProto_OnLoadTriggerOrBuilder with fn as_trigger_proto_on_load_trigger_or_builder(
  self,
) {
  self
}

///|
pub extend TriggerProto_OnLoadTriggerOrBuilder with IsTriggerProto_OnLoadTriggerOrBuilder::{
  as_trigger_proto_on_load_trigger_or_builder,
}
