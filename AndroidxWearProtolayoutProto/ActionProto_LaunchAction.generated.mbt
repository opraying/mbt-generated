///|
/// java: androidx.wear.protolayout.proto.ActionProto$LaunchAction
/// shell: name only
pub struct ActionProto_LaunchAction(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionProto_LaunchAction with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_LaunchAction with fn from_jobject(
  obj,
) {
  ActionProto_LaunchAction(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_LaunchAction with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ActionProto$LaunchAction")
}

///|
pub impl Eq for ActionProto_LaunchAction with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionProto_LaunchAction with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionProto_LaunchAction with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionProto_LaunchAction with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionProto_LaunchAction with Eq::{equal, not_equal}

///|
pub extend ActionProto_LaunchAction with Hash::{hash_combine, hash}

///|
pub extend ActionProto_LaunchAction with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionProto_LaunchAction with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActionProto_LaunchAction",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionProto_LaunchAction with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionProto_LaunchAction {
  fn as_action_proto_launch_action(Self) -> ActionProto_LaunchAction
}

///|
pub impl IsActionProto_LaunchAction for ActionProto_LaunchAction with fn as_action_proto_launch_action(
  self,
) {
  self
}

///|
pub extend ActionProto_LaunchAction with IsActionProto_LaunchAction::{
  as_action_proto_launch_action,
}

///|
pub impl IsActionProto_LaunchActionOrBuilder for ActionProto_LaunchAction with fn as_action_proto_launch_action_or_builder(
  self,
) {
  ActionProto_LaunchActionOrBuilder::from_jobject(self.0)
}

///|
pub extend ActionProto_LaunchAction with IsActionProto_LaunchActionOrBuilder::{
  as_action_proto_launch_action_or_builder,
}
