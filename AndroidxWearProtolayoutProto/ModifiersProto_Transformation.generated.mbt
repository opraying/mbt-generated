///|
/// java: androidx.wear.protolayout.proto.ModifiersProto$Transformation
/// shell: name only
pub struct ModifiersProto_Transformation(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_Transformation with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_Transformation with fn from_jobject(
  obj,
) {
  ModifiersProto_Transformation(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_Transformation with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ModifiersProto$Transformation")
}

///|
pub impl Eq for ModifiersProto_Transformation with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersProto_Transformation with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersProto_Transformation with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersProto_Transformation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersProto_Transformation with Eq::{equal, not_equal}

///|
pub extend ModifiersProto_Transformation with Hash::{hash_combine, hash}

///|
pub extend ModifiersProto_Transformation with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersProto_Transformation with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersProto_Transformation",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersProto_Transformation with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersProto_Transformation {
  fn as_modifiers_proto_transformation(Self) -> ModifiersProto_Transformation
}

///|
pub impl IsModifiersProto_Transformation for ModifiersProto_Transformation with fn as_modifiers_proto_transformation(
  self,
) {
  self
}

///|
pub extend ModifiersProto_Transformation with IsModifiersProto_Transformation::{
  as_modifiers_proto_transformation,
}

///|
pub impl IsModifiersProto_TransformationOrBuilder for ModifiersProto_Transformation with fn as_modifiers_proto_transformation_or_builder(
  self,
) {
  ModifiersProto_TransformationOrBuilder::from_jobject(self.0)
}

///|
pub extend ModifiersProto_Transformation with IsModifiersProto_TransformationOrBuilder::{
  as_modifiers_proto_transformation_or_builder,
}
