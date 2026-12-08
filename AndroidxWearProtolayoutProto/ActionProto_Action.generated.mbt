///|
/// java: androidx.wear.protolayout.proto.ActionProto$Action
/// shell: name only
pub struct ActionProto_Action(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionProto_Action with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_Action with fn from_jobject(obj) {
  ActionProto_Action(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_Action with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ActionProto$Action")
}

///|
pub impl Eq for ActionProto_Action with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionProto_Action with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionProto_Action with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionProto_Action with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionProto_Action with Eq::{equal, not_equal}

///|
pub extend ActionProto_Action with Hash::{hash_combine, hash}

///|
pub extend ActionProto_Action with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionProto_Action with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActionProto_Action",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionProto_Action with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionProto_Action {
  fn as_action_proto_action(Self) -> ActionProto_Action
}

///|
pub impl IsActionProto_Action for ActionProto_Action with fn as_action_proto_action(
  self,
) {
  self
}

///|
pub extend ActionProto_Action with IsActionProto_Action::{
  as_action_proto_action,
}

///|
pub impl IsActionProto_ActionOrBuilder for ActionProto_Action with fn as_action_proto_action_or_builder(
  self,
) {
  ActionProto_ActionOrBuilder::from_jobject(self.0)
}

///|
pub extend ActionProto_Action with IsActionProto_ActionOrBuilder::{
  as_action_proto_action_or_builder,
}
