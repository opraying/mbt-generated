/// java: androidx.wear.protolayout.proto.ActionProto$AndroidBooleanExtraOrBuilder
/// shell: name only
pub struct ActionProto_AndroidBooleanExtraOrBuilder(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ActionProto_AndroidBooleanExtraOrBuilder with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ActionProto_AndroidBooleanExtraOrBuilder with from_jobject(obj) {
  ActionProto_AndroidBooleanExtraOrBuilder(obj)
}

pub impl @JniRuntime.JavaObject for ActionProto_AndroidBooleanExtraOrBuilder with static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ActionProto$AndroidBooleanExtraOrBuilder")
}

pub impl Eq for ActionProto_AndroidBooleanExtraOrBuilder with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ActionProto_AndroidBooleanExtraOrBuilder with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ActionProto_AndroidBooleanExtraOrBuilder with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ActionProto_AndroidBooleanExtraOrBuilder with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ActionProto_AndroidBooleanExtraOrBuilder with Eq::{equal, not_equal}

pub extend ActionProto_AndroidBooleanExtraOrBuilder with Hash::{hash_combine, hash}

pub extend ActionProto_AndroidBooleanExtraOrBuilder with Show::{output, to_string}

pub impl @debug.Debug for ActionProto_AndroidBooleanExtraOrBuilder with to_repr(self) {
  @debug.Repr::opaque_("ActionProto_AndroidBooleanExtraOrBuilder", @debug.Repr::literal(self.0.to_string()))
}

pub extend ActionProto_AndroidBooleanExtraOrBuilder with @debug.Debug::{to_repr}

pub(open) trait IsActionProto_AndroidBooleanExtraOrBuilder {
  as_action_proto_android_boolean_extra_or_builder(Self) -> ActionProto_AndroidBooleanExtraOrBuilder
}

pub impl IsActionProto_AndroidBooleanExtraOrBuilder for ActionProto_AndroidBooleanExtraOrBuilder with as_action_proto_android_boolean_extra_or_builder(self) {
  self
}

pub extend ActionProto_AndroidBooleanExtraOrBuilder with IsActionProto_AndroidBooleanExtraOrBuilder::{as_action_proto_android_boolean_extra_or_builder}

