///|
/// java: androidx.wear.protolayout.proto.ActionProto$ActionOrBuilder
/// shell: name only
pub struct ActionProto_ActionOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionProto_ActionOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_ActionOrBuilder with fn from_jobject(
  obj,
) {
  ActionProto_ActionOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_ActionOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ActionProto$ActionOrBuilder")
}

///|
pub impl Eq for ActionProto_ActionOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionProto_ActionOrBuilder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionProto_ActionOrBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionProto_ActionOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionProto_ActionOrBuilder with Eq::{equal, not_equal}

///|
pub extend ActionProto_ActionOrBuilder with Hash::{hash_combine, hash}

///|
pub extend ActionProto_ActionOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionProto_ActionOrBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActionProto_ActionOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionProto_ActionOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionProto_ActionOrBuilder {
  fn as_action_proto_action_or_builder(Self) -> ActionProto_ActionOrBuilder
}

///|
pub impl IsActionProto_ActionOrBuilder for ActionProto_ActionOrBuilder with fn as_action_proto_action_or_builder(
  self,
) {
  self
}

///|
pub extend ActionProto_ActionOrBuilder with IsActionProto_ActionOrBuilder::{
  as_action_proto_action_or_builder,
}
