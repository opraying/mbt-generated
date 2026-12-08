///|
/// java: androidx.wear.protolayout.proto.ActionProto$LaunchActionOrBuilder
/// shell: name only
pub struct ActionProto_LaunchActionOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionProto_LaunchActionOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_LaunchActionOrBuilder with fn from_jobject(
  obj,
) {
  ActionProto_LaunchActionOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_LaunchActionOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ActionProto$LaunchActionOrBuilder")
}

///|
pub impl Eq for ActionProto_LaunchActionOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionProto_LaunchActionOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionProto_LaunchActionOrBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionProto_LaunchActionOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionProto_LaunchActionOrBuilder with Eq::{equal, not_equal}

///|
pub extend ActionProto_LaunchActionOrBuilder with Hash::{hash_combine, hash}

///|
pub extend ActionProto_LaunchActionOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionProto_LaunchActionOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActionProto_LaunchActionOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionProto_LaunchActionOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionProto_LaunchActionOrBuilder {
  fn as_action_proto_launch_action_or_builder(Self) -> ActionProto_LaunchActionOrBuilder
}

///|
pub impl IsActionProto_LaunchActionOrBuilder for ActionProto_LaunchActionOrBuilder with fn as_action_proto_launch_action_or_builder(
  self,
) {
  self
}

///|
pub extend ActionProto_LaunchActionOrBuilder with IsActionProto_LaunchActionOrBuilder::{
  as_action_proto_launch_action_or_builder,
}
