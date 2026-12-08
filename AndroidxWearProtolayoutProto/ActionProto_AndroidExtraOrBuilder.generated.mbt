///|
/// java: androidx.wear.protolayout.proto.ActionProto$AndroidExtraOrBuilder
/// shell: name only
pub struct ActionProto_AndroidExtraOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidExtraOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidExtraOrBuilder with fn from_jobject(
  obj,
) {
  ActionProto_AndroidExtraOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidExtraOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ActionProto$AndroidExtraOrBuilder")
}

///|
pub impl Eq for ActionProto_AndroidExtraOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionProto_AndroidExtraOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionProto_AndroidExtraOrBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionProto_AndroidExtraOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionProto_AndroidExtraOrBuilder with Eq::{equal, not_equal}

///|
pub extend ActionProto_AndroidExtraOrBuilder with Hash::{hash_combine, hash}

///|
pub extend ActionProto_AndroidExtraOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionProto_AndroidExtraOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActionProto_AndroidExtraOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionProto_AndroidExtraOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionProto_AndroidExtraOrBuilder {
  fn as_action_proto_android_extra_or_builder(Self) -> ActionProto_AndroidExtraOrBuilder
}

///|
pub impl IsActionProto_AndroidExtraOrBuilder for ActionProto_AndroidExtraOrBuilder with fn as_action_proto_android_extra_or_builder(
  self,
) {
  self
}

///|
pub extend ActionProto_AndroidExtraOrBuilder with IsActionProto_AndroidExtraOrBuilder::{
  as_action_proto_android_extra_or_builder,
}
