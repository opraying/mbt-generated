///|
/// java: androidx.wear.protolayout.proto.ActionProto$AndroidActivity$Builder
/// shell: name only
pub struct ActionProto_AndroidActivity_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidActivity_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidActivity_Builder with fn from_jobject(
  obj,
) {
  ActionProto_AndroidActivity_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidActivity_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ActionProto$AndroidActivity$Builder")
}

///|
pub impl Eq for ActionProto_AndroidActivity_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionProto_AndroidActivity_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionProto_AndroidActivity_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionProto_AndroidActivity_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionProto_AndroidActivity_Builder with Eq::{equal, not_equal}

///|
pub extend ActionProto_AndroidActivity_Builder with Hash::{hash_combine, hash}

///|
pub extend ActionProto_AndroidActivity_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionProto_AndroidActivity_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActionProto_AndroidActivity_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionProto_AndroidActivity_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionProto_AndroidActivity_Builder {
  fn as_action_proto_android_activity_builder(Self) -> ActionProto_AndroidActivity_Builder
}

///|
pub impl IsActionProto_AndroidActivity_Builder for ActionProto_AndroidActivity_Builder with fn as_action_proto_android_activity_builder(
  self,
) {
  self
}

///|
pub extend ActionProto_AndroidActivity_Builder with IsActionProto_AndroidActivity_Builder::{
  as_action_proto_android_activity_builder,
}

///|
pub impl IsActionProto_AndroidActivityOrBuilder for ActionProto_AndroidActivity_Builder with fn as_action_proto_android_activity_or_builder(
  self,
) {
  ActionProto_AndroidActivityOrBuilder::from_jobject(self.0)
}

///|
pub extend ActionProto_AndroidActivity_Builder with IsActionProto_AndroidActivityOrBuilder::{
  as_action_proto_android_activity_or_builder,
}
