///|
/// java: androidx.wear.protolayout.proto.ActionProto$AndroidIntExtra
/// shell: name only
pub struct ActionProto_AndroidIntExtra(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidIntExtra with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidIntExtra with fn from_jobject(
  obj,
) {
  ActionProto_AndroidIntExtra(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidIntExtra with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ActionProto$AndroidIntExtra")
}

///|
pub impl Eq for ActionProto_AndroidIntExtra with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionProto_AndroidIntExtra with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionProto_AndroidIntExtra with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionProto_AndroidIntExtra with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionProto_AndroidIntExtra with Eq::{equal, not_equal}

///|
pub extend ActionProto_AndroidIntExtra with Hash::{hash_combine, hash}

///|
pub extend ActionProto_AndroidIntExtra with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionProto_AndroidIntExtra with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActionProto_AndroidIntExtra",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionProto_AndroidIntExtra with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionProto_AndroidIntExtra {
  fn as_action_proto_android_int_extra(Self) -> ActionProto_AndroidIntExtra
}

///|
pub impl IsActionProto_AndroidIntExtra for ActionProto_AndroidIntExtra with fn as_action_proto_android_int_extra(
  self,
) {
  self
}

///|
pub extend ActionProto_AndroidIntExtra with IsActionProto_AndroidIntExtra::{
  as_action_proto_android_int_extra,
}

///|
pub impl IsActionProto_AndroidIntExtraOrBuilder for ActionProto_AndroidIntExtra with fn as_action_proto_android_int_extra_or_builder(
  self,
) {
  ActionProto_AndroidIntExtraOrBuilder::from_jobject(self.0)
}

///|
pub extend ActionProto_AndroidIntExtra with IsActionProto_AndroidIntExtraOrBuilder::{
  as_action_proto_android_int_extra_or_builder,
}
