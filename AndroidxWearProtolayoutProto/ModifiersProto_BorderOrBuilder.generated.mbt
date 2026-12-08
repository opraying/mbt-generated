///|
/// java: androidx.wear.protolayout.proto.ModifiersProto$BorderOrBuilder
/// shell: name only
pub struct ModifiersProto_BorderOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_BorderOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_BorderOrBuilder with fn from_jobject(
  obj,
) {
  ModifiersProto_BorderOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_BorderOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ModifiersProto$BorderOrBuilder")
}

///|
pub impl Eq for ModifiersProto_BorderOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersProto_BorderOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersProto_BorderOrBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersProto_BorderOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersProto_BorderOrBuilder with Eq::{equal, not_equal}

///|
pub extend ModifiersProto_BorderOrBuilder with Hash::{hash_combine, hash}

///|
pub extend ModifiersProto_BorderOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersProto_BorderOrBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersProto_BorderOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersProto_BorderOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersProto_BorderOrBuilder {
  fn as_modifiers_proto_border_or_builder(Self) -> ModifiersProto_BorderOrBuilder
}

///|
pub impl IsModifiersProto_BorderOrBuilder for ModifiersProto_BorderOrBuilder with fn as_modifiers_proto_border_or_builder(
  self,
) {
  self
}

///|
pub extend ModifiersProto_BorderOrBuilder with IsModifiersProto_BorderOrBuilder::{
  as_modifiers_proto_border_or_builder,
}
