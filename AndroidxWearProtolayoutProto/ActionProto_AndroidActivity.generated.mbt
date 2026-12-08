///|
/// java: androidx.wear.protolayout.proto.ActionProto$AndroidActivity
/// shell: name only
pub struct ActionProto_AndroidActivity(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidActivity with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidActivity with fn from_jobject(
  obj,
) {
  ActionProto_AndroidActivity(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidActivity with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ActionProto$AndroidActivity")
}

///|
pub impl Eq for ActionProto_AndroidActivity with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionProto_AndroidActivity with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionProto_AndroidActivity with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionProto_AndroidActivity with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionProto_AndroidActivity with Eq::{equal, not_equal}

///|
pub extend ActionProto_AndroidActivity with Hash::{hash_combine, hash}

///|
pub extend ActionProto_AndroidActivity with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionProto_AndroidActivity with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActionProto_AndroidActivity",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionProto_AndroidActivity with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionProto_AndroidActivity {
  fn as_action_proto_android_activity(Self) -> ActionProto_AndroidActivity
}

///|
pub impl IsActionProto_AndroidActivity for ActionProto_AndroidActivity with fn as_action_proto_android_activity(
  self,
) {
  self
}

///|
pub extend ActionProto_AndroidActivity with IsActionProto_AndroidActivity::{
  as_action_proto_android_activity,
}

///|
pub impl IsActionProto_AndroidActivityOrBuilder for ActionProto_AndroidActivity with fn as_action_proto_android_activity_or_builder(
  self,
) {
  ActionProto_AndroidActivityOrBuilder::from_jobject(self.0)
}

///|
pub extend ActionProto_AndroidActivity with IsActionProto_AndroidActivityOrBuilder::{
  as_action_proto_android_activity_or_builder,
}
