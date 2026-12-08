///|
/// java: androidx.wear.protolayout.proto.ActionProto$AndroidExtra
/// shell: name only
pub struct ActionProto_AndroidExtra(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidExtra with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidExtra with fn from_jobject(
  obj,
) {
  ActionProto_AndroidExtra(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidExtra with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ActionProto$AndroidExtra")
}

///|
pub impl Eq for ActionProto_AndroidExtra with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionProto_AndroidExtra with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionProto_AndroidExtra with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionProto_AndroidExtra with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionProto_AndroidExtra with Eq::{equal, not_equal}

///|
pub extend ActionProto_AndroidExtra with Hash::{hash_combine, hash}

///|
pub extend ActionProto_AndroidExtra with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionProto_AndroidExtra with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActionProto_AndroidExtra",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionProto_AndroidExtra with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionProto_AndroidExtra {
  fn as_action_proto_android_extra(Self) -> ActionProto_AndroidExtra
}

///|
pub impl IsActionProto_AndroidExtra for ActionProto_AndroidExtra with fn as_action_proto_android_extra(
  self,
) {
  self
}

///|
pub extend ActionProto_AndroidExtra with IsActionProto_AndroidExtra::{
  as_action_proto_android_extra,
}

///|
pub impl IsActionProto_AndroidExtraOrBuilder for ActionProto_AndroidExtra with fn as_action_proto_android_extra_or_builder(
  self,
) {
  ActionProto_AndroidExtraOrBuilder::from_jobject(self.0)
}

///|
pub extend ActionProto_AndroidExtra with IsActionProto_AndroidExtraOrBuilder::{
  as_action_proto_android_extra_or_builder,
}
