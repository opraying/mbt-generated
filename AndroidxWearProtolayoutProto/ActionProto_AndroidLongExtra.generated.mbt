///|
/// java: androidx.wear.protolayout.proto.ActionProto$AndroidLongExtra
/// shell: name only
pub struct ActionProto_AndroidLongExtra(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidLongExtra with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidLongExtra with fn from_jobject(
  obj,
) {
  ActionProto_AndroidLongExtra(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidLongExtra with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ActionProto$AndroidLongExtra")
}

///|
pub impl Eq for ActionProto_AndroidLongExtra with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionProto_AndroidLongExtra with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionProto_AndroidLongExtra with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionProto_AndroidLongExtra with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionProto_AndroidLongExtra with Eq::{equal, not_equal}

///|
pub extend ActionProto_AndroidLongExtra with Hash::{hash_combine, hash}

///|
pub extend ActionProto_AndroidLongExtra with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionProto_AndroidLongExtra with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActionProto_AndroidLongExtra",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionProto_AndroidLongExtra with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionProto_AndroidLongExtra {
  fn as_action_proto_android_long_extra(Self) -> ActionProto_AndroidLongExtra
}

///|
pub impl IsActionProto_AndroidLongExtra for ActionProto_AndroidLongExtra with fn as_action_proto_android_long_extra(
  self,
) {
  self
}

///|
pub extend ActionProto_AndroidLongExtra with IsActionProto_AndroidLongExtra::{
  as_action_proto_android_long_extra,
}

///|
pub impl IsActionProto_AndroidLongExtraOrBuilder for ActionProto_AndroidLongExtra with fn as_action_proto_android_long_extra_or_builder(
  self,
) {
  ActionProto_AndroidLongExtraOrBuilder::from_jobject(self.0)
}

///|
pub extend ActionProto_AndroidLongExtra with IsActionProto_AndroidLongExtraOrBuilder::{
  as_action_proto_android_long_extra_or_builder,
}
