/// java: androidx.wear.protolayout.proto.ActionProto$AndroidDoubleExtra
/// shell: name only
pub struct ActionProto_AndroidDoubleExtra(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ActionProto_AndroidDoubleExtra with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ActionProto_AndroidDoubleExtra with from_jobject(obj) {
  ActionProto_AndroidDoubleExtra(obj)
}

pub impl @JniRuntime.JavaObject for ActionProto_AndroidDoubleExtra with static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ActionProto$AndroidDoubleExtra")
}

pub impl Eq for ActionProto_AndroidDoubleExtra with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ActionProto_AndroidDoubleExtra with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ActionProto_AndroidDoubleExtra with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ActionProto_AndroidDoubleExtra with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ActionProto_AndroidDoubleExtra with Eq::{equal, not_equal}

pub extend ActionProto_AndroidDoubleExtra with Hash::{hash_combine, hash}

pub extend ActionProto_AndroidDoubleExtra with Show::{output, to_string}

pub impl @debug.Debug for ActionProto_AndroidDoubleExtra with to_repr(self) {
  @debug.Repr::opaque_("ActionProto_AndroidDoubleExtra", @debug.Repr::literal(self.0.to_string()))
}

pub extend ActionProto_AndroidDoubleExtra with @debug.Debug::{to_repr}

pub(open) trait IsActionProto_AndroidDoubleExtra {
  as_action_proto_android_double_extra(Self) -> ActionProto_AndroidDoubleExtra
}

pub impl IsActionProto_AndroidDoubleExtra for ActionProto_AndroidDoubleExtra with as_action_proto_android_double_extra(self) {
  self
}

pub extend ActionProto_AndroidDoubleExtra with IsActionProto_AndroidDoubleExtra::{as_action_proto_android_double_extra}

pub impl IsActionProto_AndroidDoubleExtraOrBuilder for ActionProto_AndroidDoubleExtra with as_action_proto_android_double_extra_or_builder(self) {
  ActionProto_AndroidDoubleExtraOrBuilder::from_jobject(self.0)
}

pub extend ActionProto_AndroidDoubleExtra with IsActionProto_AndroidDoubleExtraOrBuilder::{as_action_proto_android_double_extra_or_builder}

