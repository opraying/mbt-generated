///|
/// java: androidx.wear.protolayout.proto.ActionProto$AndroidStringExtraOrBuilder
/// shell: name only
pub struct ActionProto_AndroidStringExtraOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidStringExtraOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidStringExtraOrBuilder with fn from_jobject(
  obj,
) {
  ActionProto_AndroidStringExtraOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidStringExtraOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/ActionProto$AndroidStringExtraOrBuilder",
  )
}

///|
pub impl Eq for ActionProto_AndroidStringExtraOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ActionProto_AndroidStringExtraOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionProto_AndroidStringExtraOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionProto_AndroidStringExtraOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionProto_AndroidStringExtraOrBuilder with Eq::{equal, not_equal}

///|
pub extend ActionProto_AndroidStringExtraOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ActionProto_AndroidStringExtraOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ActionProto_AndroidStringExtraOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActionProto_AndroidStringExtraOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionProto_AndroidStringExtraOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionProto_AndroidStringExtraOrBuilder {
  fn as_action_proto_android_string_extra_or_builder(Self) -> ActionProto_AndroidStringExtraOrBuilder
}

///|
pub impl IsActionProto_AndroidStringExtraOrBuilder for ActionProto_AndroidStringExtraOrBuilder with fn as_action_proto_android_string_extra_or_builder(
  self,
) {
  self
}

///|
pub extend ActionProto_AndroidStringExtraOrBuilder with IsActionProto_AndroidStringExtraOrBuilder::{
  as_action_proto_android_string_extra_or_builder,
}
