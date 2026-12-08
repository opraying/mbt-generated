///|
/// java: androidx.wear.protolayout.proto.ActionProto$LoadAction
/// shell: name only
pub struct ActionProto_LoadAction(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionProto_LoadAction with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_LoadAction with fn from_jobject(
  obj,
) {
  ActionProto_LoadAction(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_LoadAction with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ActionProto$LoadAction")
}

///|
pub impl Eq for ActionProto_LoadAction with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionProto_LoadAction with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionProto_LoadAction with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionProto_LoadAction with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionProto_LoadAction with Eq::{equal, not_equal}

///|
pub extend ActionProto_LoadAction with Hash::{hash_combine, hash}

///|
pub extend ActionProto_LoadAction with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionProto_LoadAction with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActionProto_LoadAction",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionProto_LoadAction with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionProto_LoadAction {
  fn as_action_proto_load_action(Self) -> ActionProto_LoadAction
}

///|
pub impl IsActionProto_LoadAction for ActionProto_LoadAction with fn as_action_proto_load_action(
  self,
) {
  self
}

///|
pub extend ActionProto_LoadAction with IsActionProto_LoadAction::{
  as_action_proto_load_action,
}

///|
pub impl IsActionProto_LoadActionOrBuilder for ActionProto_LoadAction with fn as_action_proto_load_action_or_builder(
  self,
) {
  ActionProto_LoadActionOrBuilder::from_jobject(self.0)
}

///|
pub extend ActionProto_LoadAction with IsActionProto_LoadActionOrBuilder::{
  as_action_proto_load_action_or_builder,
}
