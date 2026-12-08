///|
/// java: androidx.wear.protolayout.proto.StateProto$State$Builder
/// shell: name only
pub struct StateProto_State_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StateProto_State_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StateProto_State_Builder with fn from_jobject(
  obj,
) {
  StateProto_State_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for StateProto_State_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/StateProto$State$Builder")
}

///|
pub impl Eq for StateProto_State_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StateProto_State_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StateProto_State_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StateProto_State_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StateProto_State_Builder with Eq::{equal, not_equal}

///|
pub extend StateProto_State_Builder with Hash::{hash_combine, hash}

///|
pub extend StateProto_State_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for StateProto_State_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StateProto_State_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StateProto_State_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsStateProto_State_Builder {
  fn as_state_proto_state_builder(Self) -> StateProto_State_Builder
}

///|
pub impl IsStateProto_State_Builder for StateProto_State_Builder with fn as_state_proto_state_builder(
  self,
) {
  self
}

///|
pub extend StateProto_State_Builder with IsStateProto_State_Builder::{
  as_state_proto_state_builder,
}

///|
pub impl IsStateProto_StateOrBuilder for StateProto_State_Builder with fn as_state_proto_state_or_builder(
  self,
) {
  StateProto_StateOrBuilder::from_jobject(self.0)
}

///|
pub extend StateProto_State_Builder with IsStateProto_StateOrBuilder::{
  as_state_proto_state_or_builder,
}
