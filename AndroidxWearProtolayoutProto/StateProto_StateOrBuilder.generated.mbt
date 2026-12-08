///|
/// java: androidx.wear.protolayout.proto.StateProto$StateOrBuilder
/// shell: name only
pub struct StateProto_StateOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StateProto_StateOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StateProto_StateOrBuilder with fn from_jobject(
  obj,
) {
  StateProto_StateOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for StateProto_StateOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/StateProto$StateOrBuilder")
}

///|
pub impl Eq for StateProto_StateOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StateProto_StateOrBuilder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StateProto_StateOrBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StateProto_StateOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StateProto_StateOrBuilder with Eq::{equal, not_equal}

///|
pub extend StateProto_StateOrBuilder with Hash::{hash_combine, hash}

///|
pub extend StateProto_StateOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for StateProto_StateOrBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StateProto_StateOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StateProto_StateOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsStateProto_StateOrBuilder {
  fn as_state_proto_state_or_builder(Self) -> StateProto_StateOrBuilder
}

///|
pub impl IsStateProto_StateOrBuilder for StateProto_StateOrBuilder with fn as_state_proto_state_or_builder(
  self,
) {
  self
}

///|
pub extend StateProto_StateOrBuilder with IsStateProto_StateOrBuilder::{
  as_state_proto_state_or_builder,
}
