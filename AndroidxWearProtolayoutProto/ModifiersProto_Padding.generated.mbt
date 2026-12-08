///|
/// java: androidx.wear.protolayout.proto.ModifiersProto$Padding
/// shell: name only
pub struct ModifiersProto_Padding(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_Padding with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_Padding with fn from_jobject(
  obj,
) {
  ModifiersProto_Padding(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_Padding with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ModifiersProto$Padding")
}

///|
pub impl Eq for ModifiersProto_Padding with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersProto_Padding with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersProto_Padding with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersProto_Padding with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersProto_Padding with Eq::{equal, not_equal}

///|
pub extend ModifiersProto_Padding with Hash::{hash_combine, hash}

///|
pub extend ModifiersProto_Padding with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersProto_Padding with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersProto_Padding",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersProto_Padding with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersProto_Padding {
  fn as_modifiers_proto_padding(Self) -> ModifiersProto_Padding
}

///|
pub impl IsModifiersProto_Padding for ModifiersProto_Padding with fn as_modifiers_proto_padding(
  self,
) {
  self
}

///|
pub extend ModifiersProto_Padding with IsModifiersProto_Padding::{
  as_modifiers_proto_padding,
}

///|
pub impl IsModifiersProto_PaddingOrBuilder for ModifiersProto_Padding with fn as_modifiers_proto_padding_or_builder(
  self,
) {
  ModifiersProto_PaddingOrBuilder::from_jobject(self.0)
}

///|
pub extend ModifiersProto_Padding with IsModifiersProto_PaddingOrBuilder::{
  as_modifiers_proto_padding_or_builder,
}
