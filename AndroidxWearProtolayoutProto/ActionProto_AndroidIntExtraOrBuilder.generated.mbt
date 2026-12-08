///|
/// java: androidx.wear.protolayout.proto.ActionProto$AndroidIntExtraOrBuilder
/// shell: name only
pub struct ActionProto_AndroidIntExtraOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidIntExtraOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidIntExtraOrBuilder with fn from_jobject(
  obj,
) {
  ActionProto_AndroidIntExtraOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidIntExtraOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ActionProto$AndroidIntExtraOrBuilder")
}

///|
pub impl Eq for ActionProto_AndroidIntExtraOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionProto_AndroidIntExtraOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionProto_AndroidIntExtraOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionProto_AndroidIntExtraOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionProto_AndroidIntExtraOrBuilder with Eq::{equal, not_equal}

///|
pub extend ActionProto_AndroidIntExtraOrBuilder with Hash::{hash_combine, hash}

///|
pub extend ActionProto_AndroidIntExtraOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionProto_AndroidIntExtraOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActionProto_AndroidIntExtraOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionProto_AndroidIntExtraOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionProto_AndroidIntExtraOrBuilder {
  fn as_action_proto_android_int_extra_or_builder(Self) -> ActionProto_AndroidIntExtraOrBuilder
}

///|
pub impl IsActionProto_AndroidIntExtraOrBuilder for ActionProto_AndroidIntExtraOrBuilder with fn as_action_proto_android_int_extra_or_builder(
  self,
) {
  self
}

///|
pub extend ActionProto_AndroidIntExtraOrBuilder with IsActionProto_AndroidIntExtraOrBuilder::{
  as_action_proto_android_int_extra_or_builder,
}
