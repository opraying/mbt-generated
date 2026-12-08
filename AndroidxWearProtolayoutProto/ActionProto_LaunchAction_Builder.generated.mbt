///|
/// java: androidx.wear.protolayout.proto.ActionProto$LaunchAction$Builder
/// shell: name only
pub struct ActionProto_LaunchAction_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionProto_LaunchAction_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_LaunchAction_Builder with fn from_jobject(
  obj,
) {
  ActionProto_LaunchAction_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_LaunchAction_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ActionProto$LaunchAction$Builder")
}

///|
pub impl Eq for ActionProto_LaunchAction_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionProto_LaunchAction_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionProto_LaunchAction_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionProto_LaunchAction_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionProto_LaunchAction_Builder with Eq::{equal, not_equal}

///|
pub extend ActionProto_LaunchAction_Builder with Hash::{hash_combine, hash}

///|
pub extend ActionProto_LaunchAction_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionProto_LaunchAction_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActionProto_LaunchAction_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionProto_LaunchAction_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionProto_LaunchAction_Builder {
  fn as_action_proto_launch_action_builder(Self) -> ActionProto_LaunchAction_Builder
}

///|
pub impl IsActionProto_LaunchAction_Builder for ActionProto_LaunchAction_Builder with fn as_action_proto_launch_action_builder(
  self,
) {
  self
}

///|
pub extend ActionProto_LaunchAction_Builder with IsActionProto_LaunchAction_Builder::{
  as_action_proto_launch_action_builder,
}

///|
pub impl IsActionProto_LaunchActionOrBuilder for ActionProto_LaunchAction_Builder with fn as_action_proto_launch_action_or_builder(
  self,
) {
  ActionProto_LaunchActionOrBuilder::from_jobject(self.0)
}

///|
pub extend ActionProto_LaunchAction_Builder with IsActionProto_LaunchActionOrBuilder::{
  as_action_proto_launch_action_or_builder,
}
