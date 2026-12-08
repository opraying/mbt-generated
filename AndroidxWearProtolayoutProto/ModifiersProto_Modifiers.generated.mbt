///|
/// java: androidx.wear.protolayout.proto.ModifiersProto$Modifiers
/// shell: name only
pub struct ModifiersProto_Modifiers(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_Modifiers with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_Modifiers with fn from_jobject(
  obj,
) {
  ModifiersProto_Modifiers(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_Modifiers with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ModifiersProto$Modifiers")
}

///|
pub impl Eq for ModifiersProto_Modifiers with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersProto_Modifiers with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersProto_Modifiers with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersProto_Modifiers with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersProto_Modifiers with Eq::{equal, not_equal}

///|
pub extend ModifiersProto_Modifiers with Hash::{hash_combine, hash}

///|
pub extend ModifiersProto_Modifiers with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersProto_Modifiers with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersProto_Modifiers",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersProto_Modifiers with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersProto_Modifiers {
  fn as_modifiers_proto_modifiers(Self) -> ModifiersProto_Modifiers
}

///|
pub impl IsModifiersProto_Modifiers for ModifiersProto_Modifiers with fn as_modifiers_proto_modifiers(
  self,
) {
  self
}

///|
pub extend ModifiersProto_Modifiers with IsModifiersProto_Modifiers::{
  as_modifiers_proto_modifiers,
}

///|
pub impl IsModifiersProto_ModifiersOrBuilder for ModifiersProto_Modifiers with fn as_modifiers_proto_modifiers_or_builder(
  self,
) {
  ModifiersProto_ModifiersOrBuilder::from_jobject(self.0)
}

///|
pub extend ModifiersProto_Modifiers with IsModifiersProto_ModifiersOrBuilder::{
  as_modifiers_proto_modifiers_or_builder,
}
