///|
/// java: androidx.wear.protolayout.proto.ModifiersProto$ArcModifiersOrBuilder
/// shell: name only
pub struct ModifiersProto_ArcModifiersOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_ArcModifiersOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_ArcModifiersOrBuilder with fn from_jobject(
  obj,
) {
  ModifiersProto_ArcModifiersOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_ArcModifiersOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ModifiersProto$ArcModifiersOrBuilder")
}

///|
pub impl Eq for ModifiersProto_ArcModifiersOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersProto_ArcModifiersOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersProto_ArcModifiersOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersProto_ArcModifiersOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersProto_ArcModifiersOrBuilder with Eq::{equal, not_equal}

///|
pub extend ModifiersProto_ArcModifiersOrBuilder with Hash::{hash_combine, hash}

///|
pub extend ModifiersProto_ArcModifiersOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersProto_ArcModifiersOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersProto_ArcModifiersOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersProto_ArcModifiersOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersProto_ArcModifiersOrBuilder {
  fn as_modifiers_proto_arc_modifiers_or_builder(Self) -> ModifiersProto_ArcModifiersOrBuilder
}

///|
pub impl IsModifiersProto_ArcModifiersOrBuilder for ModifiersProto_ArcModifiersOrBuilder with fn as_modifiers_proto_arc_modifiers_or_builder(
  self,
) {
  self
}

///|
pub extend ModifiersProto_ArcModifiersOrBuilder with IsModifiersProto_ArcModifiersOrBuilder::{
  as_modifiers_proto_arc_modifiers_or_builder,
}
