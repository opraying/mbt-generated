///|
/// java: androidx.wear.protolayout.proto.ModifiersProto$ModifiersOrBuilder
/// shell: name only
pub struct ModifiersProto_ModifiersOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_ModifiersOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_ModifiersOrBuilder with fn from_jobject(
  obj,
) {
  ModifiersProto_ModifiersOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_ModifiersOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ModifiersProto$ModifiersOrBuilder")
}

///|
pub impl Eq for ModifiersProto_ModifiersOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersProto_ModifiersOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersProto_ModifiersOrBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersProto_ModifiersOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersProto_ModifiersOrBuilder with Eq::{equal, not_equal}

///|
pub extend ModifiersProto_ModifiersOrBuilder with Hash::{hash_combine, hash}

///|
pub extend ModifiersProto_ModifiersOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersProto_ModifiersOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersProto_ModifiersOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersProto_ModifiersOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersProto_ModifiersOrBuilder {
  fn as_modifiers_proto_modifiers_or_builder(Self) -> ModifiersProto_ModifiersOrBuilder
}

///|
pub impl IsModifiersProto_ModifiersOrBuilder for ModifiersProto_ModifiersOrBuilder with fn as_modifiers_proto_modifiers_or_builder(
  self,
) {
  self
}

///|
pub extend ModifiersProto_ModifiersOrBuilder with IsModifiersProto_ModifiersOrBuilder::{
  as_modifiers_proto_modifiers_or_builder,
}
