///|
/// java: androidx.wear.protolayout.proto.ActionProto$AndroidDoubleExtraOrBuilder
/// shell: name only
pub struct ActionProto_AndroidDoubleExtraOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidDoubleExtraOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidDoubleExtraOrBuilder with fn from_jobject(
  obj,
) {
  ActionProto_AndroidDoubleExtraOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_AndroidDoubleExtraOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/ActionProto$AndroidDoubleExtraOrBuilder",
  )
}

///|
pub impl Eq for ActionProto_AndroidDoubleExtraOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ActionProto_AndroidDoubleExtraOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionProto_AndroidDoubleExtraOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionProto_AndroidDoubleExtraOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionProto_AndroidDoubleExtraOrBuilder with Eq::{equal, not_equal}

///|
pub extend ActionProto_AndroidDoubleExtraOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ActionProto_AndroidDoubleExtraOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ActionProto_AndroidDoubleExtraOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActionProto_AndroidDoubleExtraOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionProto_AndroidDoubleExtraOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionProto_AndroidDoubleExtraOrBuilder {
  fn as_action_proto_android_double_extra_or_builder(Self) -> ActionProto_AndroidDoubleExtraOrBuilder
}

///|
pub impl IsActionProto_AndroidDoubleExtraOrBuilder for ActionProto_AndroidDoubleExtraOrBuilder with fn as_action_proto_android_double_extra_or_builder(
  self,
) {
  self
}

///|
pub extend ActionProto_AndroidDoubleExtraOrBuilder with IsActionProto_AndroidDoubleExtraOrBuilder::{
  as_action_proto_android_double_extra_or_builder,
}
