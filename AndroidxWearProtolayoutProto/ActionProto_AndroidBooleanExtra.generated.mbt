///|
/// java: androidx.wear.protolayout.proto.ActionProto$AndroidBooleanExtra
/// shell: name only
pub struct ActionProto_AndroidBooleanExtra(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidBooleanExtra with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidBooleanExtra with fn from_jobject(
  obj,
) {
  ActionProto_AndroidBooleanExtra(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidBooleanExtra with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ActionProto$AndroidBooleanExtra")
}

///|
pub impl Eq for ActionProto_AndroidBooleanExtra with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionProto_AndroidBooleanExtra with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionProto_AndroidBooleanExtra with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionProto_AndroidBooleanExtra with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionProto_AndroidBooleanExtra with Eq::{equal, not_equal}

///|
pub extend ActionProto_AndroidBooleanExtra with Hash::{hash_combine, hash}

///|
pub extend ActionProto_AndroidBooleanExtra with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionProto_AndroidBooleanExtra with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActionProto_AndroidBooleanExtra",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionProto_AndroidBooleanExtra with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionProto_AndroidBooleanExtra {
  fn as_action_proto_android_boolean_extra(Self) -> ActionProto_AndroidBooleanExtra
}

///|
pub impl IsActionProto_AndroidBooleanExtra for ActionProto_AndroidBooleanExtra with fn as_action_proto_android_boolean_extra(
  self,
) {
  self
}

///|
pub extend ActionProto_AndroidBooleanExtra with IsActionProto_AndroidBooleanExtra::{
  as_action_proto_android_boolean_extra,
}

///|
pub impl IsActionProto_AndroidBooleanExtraOrBuilder for ActionProto_AndroidBooleanExtra with fn as_action_proto_android_boolean_extra_or_builder(
  self,
) {
  ActionProto_AndroidBooleanExtraOrBuilder::from_jobject(self.0)
}

///|
pub extend ActionProto_AndroidBooleanExtra with IsActionProto_AndroidBooleanExtraOrBuilder::{
  as_action_proto_android_boolean_extra_or_builder,
}
