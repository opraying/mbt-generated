///|
/// java: androidx.wear.protolayout.proto.ActionProto$LoadActionOrBuilder
/// shell: name only
pub struct ActionProto_LoadActionOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionProto_LoadActionOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_LoadActionOrBuilder with fn from_jobject(
  obj,
) {
  ActionProto_LoadActionOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionProto_LoadActionOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ActionProto$LoadActionOrBuilder")
}

///|
pub impl Eq for ActionProto_LoadActionOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionProto_LoadActionOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionProto_LoadActionOrBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionProto_LoadActionOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionProto_LoadActionOrBuilder with Eq::{equal, not_equal}

///|
pub extend ActionProto_LoadActionOrBuilder with Hash::{hash_combine, hash}

///|
pub extend ActionProto_LoadActionOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionProto_LoadActionOrBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActionProto_LoadActionOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionProto_LoadActionOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionProto_LoadActionOrBuilder {
  fn as_action_proto_load_action_or_builder(Self) -> ActionProto_LoadActionOrBuilder
}

///|
pub impl IsActionProto_LoadActionOrBuilder for ActionProto_LoadActionOrBuilder with fn as_action_proto_load_action_or_builder(
  self,
) {
  self
}

///|
pub extend ActionProto_LoadActionOrBuilder with IsActionProto_LoadActionOrBuilder::{
  as_action_proto_load_action_or_builder,
}
