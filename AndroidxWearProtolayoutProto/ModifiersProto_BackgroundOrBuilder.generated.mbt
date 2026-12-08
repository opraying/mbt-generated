///|
/// java: androidx.wear.protolayout.proto.ModifiersProto$BackgroundOrBuilder
/// shell: name only
pub struct ModifiersProto_BackgroundOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_BackgroundOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_BackgroundOrBuilder with fn from_jobject(
  obj,
) {
  ModifiersProto_BackgroundOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_BackgroundOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ModifiersProto$BackgroundOrBuilder")
}

///|
pub impl Eq for ModifiersProto_BackgroundOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersProto_BackgroundOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersProto_BackgroundOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersProto_BackgroundOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersProto_BackgroundOrBuilder with Eq::{equal, not_equal}

///|
pub extend ModifiersProto_BackgroundOrBuilder with Hash::{hash_combine, hash}

///|
pub extend ModifiersProto_BackgroundOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersProto_BackgroundOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersProto_BackgroundOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersProto_BackgroundOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersProto_BackgroundOrBuilder {
  fn as_modifiers_proto_background_or_builder(Self) -> ModifiersProto_BackgroundOrBuilder
}

///|
pub impl IsModifiersProto_BackgroundOrBuilder for ModifiersProto_BackgroundOrBuilder with fn as_modifiers_proto_background_or_builder(
  self,
) {
  self
}

///|
pub extend ModifiersProto_BackgroundOrBuilder with IsModifiersProto_BackgroundOrBuilder::{
  as_modifiers_proto_background_or_builder,
}
