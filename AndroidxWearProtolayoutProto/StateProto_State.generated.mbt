///|
/// java: androidx.wear.protolayout.proto.StateProto$State
/// shell: name only
pub struct StateProto_State(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StateProto_State with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StateProto_State with fn from_jobject(obj) {
  StateProto_State(obj)
}

///|
pub impl @JniRuntime.JavaObject for StateProto_State with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/StateProto$State")
}

///|
pub impl Eq for StateProto_State with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StateProto_State with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StateProto_State with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StateProto_State with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StateProto_State with Eq::{equal, not_equal}

///|
pub extend StateProto_State with Hash::{hash_combine, hash}

///|
pub extend StateProto_State with Show::{output, to_string}

///|
pub impl @debug.Debug for StateProto_State with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StateProto_State",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StateProto_State with @debug.Debug::{to_repr}

///|
pub(open) trait IsStateProto_State {
  fn as_state_proto_state(Self) -> StateProto_State
}

///|
pub impl IsStateProto_State for StateProto_State with fn as_state_proto_state(
  self,
) {
  self
}

///|
pub extend StateProto_State with IsStateProto_State::{as_state_proto_state}

///|
pub impl IsStateProto_StateOrBuilder for StateProto_State with fn as_state_proto_state_or_builder(
  self,
) {
  StateProto_StateOrBuilder::from_jobject(self.0)
}

///|
pub extend StateProto_State with IsStateProto_StateOrBuilder::{
  as_state_proto_state_or_builder,
}
