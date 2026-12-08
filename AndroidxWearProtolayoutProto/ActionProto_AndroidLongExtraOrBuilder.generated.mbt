///|
/// java: androidx.wear.protolayout.proto.ActionProto$AndroidLongExtraOrBuilder
/// shell: name only
pub struct ActionProto_AndroidLongExtraOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidLongExtraOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidLongExtraOrBuilder with fn from_jobject(
  obj,
) {
  ActionProto_AndroidLongExtraOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidLongExtraOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ActionProto$AndroidLongExtraOrBuilder")
}

///|
pub impl Eq for ActionProto_AndroidLongExtraOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionProto_AndroidLongExtraOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionProto_AndroidLongExtraOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionProto_AndroidLongExtraOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionProto_AndroidLongExtraOrBuilder with Eq::{equal, not_equal}

///|
pub extend ActionProto_AndroidLongExtraOrBuilder with Hash::{hash_combine, hash}

///|
pub extend ActionProto_AndroidLongExtraOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionProto_AndroidLongExtraOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActionProto_AndroidLongExtraOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionProto_AndroidLongExtraOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionProto_AndroidLongExtraOrBuilder {
  fn as_action_proto_android_long_extra_or_builder(Self) -> ActionProto_AndroidLongExtraOrBuilder
}

///|
pub impl IsActionProto_AndroidLongExtraOrBuilder for ActionProto_AndroidLongExtraOrBuilder with fn as_action_proto_android_long_extra_or_builder(
  self,
) {
  self
}

///|
pub extend ActionProto_AndroidLongExtraOrBuilder with IsActionProto_AndroidLongExtraOrBuilder::{
  as_action_proto_android_long_extra_or_builder,
}
