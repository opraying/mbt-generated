///|
/// java: androidx.wear.protolayout.proto.ModifiersProto$CornerRadiusOrBuilder
/// shell: name only
pub struct ModifiersProto_CornerRadiusOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_CornerRadiusOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_CornerRadiusOrBuilder with fn from_jobject(
  obj,
) {
  ModifiersProto_CornerRadiusOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_CornerRadiusOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ModifiersProto$CornerRadiusOrBuilder")
}

///|
pub impl Eq for ModifiersProto_CornerRadiusOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersProto_CornerRadiusOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersProto_CornerRadiusOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersProto_CornerRadiusOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersProto_CornerRadiusOrBuilder with Eq::{equal, not_equal}

///|
pub extend ModifiersProto_CornerRadiusOrBuilder with Hash::{hash_combine, hash}

///|
pub extend ModifiersProto_CornerRadiusOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersProto_CornerRadiusOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersProto_CornerRadiusOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersProto_CornerRadiusOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersProto_CornerRadiusOrBuilder {
  fn as_modifiers_proto_corner_radius_or_builder(Self) -> ModifiersProto_CornerRadiusOrBuilder
}

///|
pub impl IsModifiersProto_CornerRadiusOrBuilder for ModifiersProto_CornerRadiusOrBuilder with fn as_modifiers_proto_corner_radius_or_builder(
  self,
) {
  self
}

///|
pub extend ModifiersProto_CornerRadiusOrBuilder with IsModifiersProto_CornerRadiusOrBuilder::{
  as_modifiers_proto_corner_radius_or_builder,
}
