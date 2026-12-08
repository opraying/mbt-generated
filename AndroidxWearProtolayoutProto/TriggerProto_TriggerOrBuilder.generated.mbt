///|
/// java: androidx.wear.protolayout.proto.TriggerProto$TriggerOrBuilder
/// shell: name only
pub struct TriggerProto_TriggerOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TriggerProto_TriggerOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TriggerProto_TriggerOrBuilder with fn from_jobject(
  obj,
) {
  TriggerProto_TriggerOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TriggerProto_TriggerOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/TriggerProto$TriggerOrBuilder")
}

///|
pub impl Eq for TriggerProto_TriggerOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TriggerProto_TriggerOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TriggerProto_TriggerOrBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TriggerProto_TriggerOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TriggerProto_TriggerOrBuilder with Eq::{equal, not_equal}

///|
pub extend TriggerProto_TriggerOrBuilder with Hash::{hash_combine, hash}

///|
pub extend TriggerProto_TriggerOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for TriggerProto_TriggerOrBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TriggerProto_TriggerOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TriggerProto_TriggerOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTriggerProto_TriggerOrBuilder {
  fn as_trigger_proto_trigger_or_builder(Self) -> TriggerProto_TriggerOrBuilder
}

///|
pub impl IsTriggerProto_TriggerOrBuilder for TriggerProto_TriggerOrBuilder with fn as_trigger_proto_trigger_or_builder(
  self,
) {
  self
}

///|
pub extend TriggerProto_TriggerOrBuilder with IsTriggerProto_TriggerOrBuilder::{
  as_trigger_proto_trigger_or_builder,
}
