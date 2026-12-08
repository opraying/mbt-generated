///|
/// java: androidx.wear.protolayout.proto.ModifiersProto$ShadowOrBuilder
/// shell: name only
pub struct ModifiersProto_ShadowOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_ShadowOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_ShadowOrBuilder with fn from_jobject(
  obj,
) {
  ModifiersProto_ShadowOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_ShadowOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ModifiersProto$ShadowOrBuilder")
}

///|
pub impl Eq for ModifiersProto_ShadowOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersProto_ShadowOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersProto_ShadowOrBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersProto_ShadowOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersProto_ShadowOrBuilder with Eq::{equal, not_equal}

///|
pub extend ModifiersProto_ShadowOrBuilder with Hash::{hash_combine, hash}

///|
pub extend ModifiersProto_ShadowOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersProto_ShadowOrBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersProto_ShadowOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersProto_ShadowOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersProto_ShadowOrBuilder {
  fn as_modifiers_proto_shadow_or_builder(Self) -> ModifiersProto_ShadowOrBuilder
}

///|
pub impl IsModifiersProto_ShadowOrBuilder for ModifiersProto_ShadowOrBuilder with fn as_modifiers_proto_shadow_or_builder(
  self,
) {
  self
}

///|
pub extend ModifiersProto_ShadowOrBuilder with IsModifiersProto_ShadowOrBuilder::{
  as_modifiers_proto_shadow_or_builder,
}
