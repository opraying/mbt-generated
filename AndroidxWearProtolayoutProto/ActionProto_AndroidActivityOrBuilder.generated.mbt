///|
/// java: androidx.wear.protolayout.proto.ActionProto$AndroidActivityOrBuilder
/// shell: name only
pub struct ActionProto_AndroidActivityOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidActivityOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidActivityOrBuilder with fn from_jobject(
  obj,
) {
  ActionProto_AndroidActivityOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidActivityOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ActionProto$AndroidActivityOrBuilder")
}

///|
pub impl Eq for ActionProto_AndroidActivityOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionProto_AndroidActivityOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionProto_AndroidActivityOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionProto_AndroidActivityOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionProto_AndroidActivityOrBuilder with Eq::{equal, not_equal}

///|
pub extend ActionProto_AndroidActivityOrBuilder with Hash::{hash_combine, hash}

///|
pub extend ActionProto_AndroidActivityOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionProto_AndroidActivityOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActionProto_AndroidActivityOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionProto_AndroidActivityOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionProto_AndroidActivityOrBuilder {
  fn as_action_proto_android_activity_or_builder(Self) -> ActionProto_AndroidActivityOrBuilder
}

///|
pub impl IsActionProto_AndroidActivityOrBuilder for ActionProto_AndroidActivityOrBuilder with fn as_action_proto_android_activity_or_builder(
  self,
) {
  self
}

///|
pub extend ActionProto_AndroidActivityOrBuilder with IsActionProto_AndroidActivityOrBuilder::{
  as_action_proto_android_activity_or_builder,
}
