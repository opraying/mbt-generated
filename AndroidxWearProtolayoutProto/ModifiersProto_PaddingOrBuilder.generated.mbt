///|
/// java: androidx.wear.protolayout.proto.ModifiersProto$PaddingOrBuilder
/// shell: name only
pub struct ModifiersProto_PaddingOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_PaddingOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_PaddingOrBuilder with fn from_jobject(
  obj,
) {
  ModifiersProto_PaddingOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_PaddingOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ModifiersProto$PaddingOrBuilder")
}

///|
pub impl Eq for ModifiersProto_PaddingOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersProto_PaddingOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersProto_PaddingOrBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersProto_PaddingOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersProto_PaddingOrBuilder with Eq::{equal, not_equal}

///|
pub extend ModifiersProto_PaddingOrBuilder with Hash::{hash_combine, hash}

///|
pub extend ModifiersProto_PaddingOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersProto_PaddingOrBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersProto_PaddingOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersProto_PaddingOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersProto_PaddingOrBuilder {
  fn as_modifiers_proto_padding_or_builder(Self) -> ModifiersProto_PaddingOrBuilder
}

///|
pub impl IsModifiersProto_PaddingOrBuilder for ModifiersProto_PaddingOrBuilder with fn as_modifiers_proto_padding_or_builder(
  self,
) {
  self
}

///|
pub extend ModifiersProto_PaddingOrBuilder with IsModifiersProto_PaddingOrBuilder::{
  as_modifiers_proto_padding_or_builder,
}
