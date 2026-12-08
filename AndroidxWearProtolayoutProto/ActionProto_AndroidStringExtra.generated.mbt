///|
/// java: androidx.wear.protolayout.proto.ActionProto$AndroidStringExtra
/// shell: name only
pub struct ActionProto_AndroidStringExtra(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidStringExtra with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidStringExtra with fn from_jobject(
  obj,
) {
  ActionProto_AndroidStringExtra(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidStringExtra with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ActionProto$AndroidStringExtra")
}

///|
pub impl Eq for ActionProto_AndroidStringExtra with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionProto_AndroidStringExtra with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionProto_AndroidStringExtra with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionProto_AndroidStringExtra with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionProto_AndroidStringExtra with Eq::{equal, not_equal}

///|
pub extend ActionProto_AndroidStringExtra with Hash::{hash_combine, hash}

///|
pub extend ActionProto_AndroidStringExtra with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionProto_AndroidStringExtra with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActionProto_AndroidStringExtra",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionProto_AndroidStringExtra with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionProto_AndroidStringExtra {
  fn as_action_proto_android_string_extra(Self) -> ActionProto_AndroidStringExtra
}

///|
pub impl IsActionProto_AndroidStringExtra for ActionProto_AndroidStringExtra with fn as_action_proto_android_string_extra(
  self,
) {
  self
}

///|
pub extend ActionProto_AndroidStringExtra with IsActionProto_AndroidStringExtra::{
  as_action_proto_android_string_extra,
}

///|
pub impl IsActionProto_AndroidStringExtraOrBuilder for ActionProto_AndroidStringExtra with fn as_action_proto_android_string_extra_or_builder(
  self,
) {
  ActionProto_AndroidStringExtraOrBuilder::from_jobject(self.0)
}

///|
pub extend ActionProto_AndroidStringExtra with IsActionProto_AndroidStringExtraOrBuilder::{
  as_action_proto_android_string_extra_or_builder,
}
