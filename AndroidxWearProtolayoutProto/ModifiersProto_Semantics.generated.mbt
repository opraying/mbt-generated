///|
/// java: androidx.wear.protolayout.proto.ModifiersProto$Semantics
/// shell: name only
pub struct ModifiersProto_Semantics(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_Semantics with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_Semantics with fn from_jobject(
  obj,
) {
  ModifiersProto_Semantics(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_Semantics with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ModifiersProto$Semantics")
}

///|
pub impl Eq for ModifiersProto_Semantics with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersProto_Semantics with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersProto_Semantics with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersProto_Semantics with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersProto_Semantics with Eq::{equal, not_equal}

///|
pub extend ModifiersProto_Semantics with Hash::{hash_combine, hash}

///|
pub extend ModifiersProto_Semantics with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersProto_Semantics with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersProto_Semantics",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersProto_Semantics with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersProto_Semantics {
  fn as_modifiers_proto_semantics(Self) -> ModifiersProto_Semantics
}

///|
pub impl IsModifiersProto_Semantics for ModifiersProto_Semantics with fn as_modifiers_proto_semantics(
  self,
) {
  self
}

///|
pub extend ModifiersProto_Semantics with IsModifiersProto_Semantics::{
  as_modifiers_proto_semantics,
}

///|
pub impl IsModifiersProto_SemanticsOrBuilder for ModifiersProto_Semantics with fn as_modifiers_proto_semantics_or_builder(
  self,
) {
  ModifiersProto_SemanticsOrBuilder::from_jobject(self.0)
}

///|
pub extend ModifiersProto_Semantics with IsModifiersProto_SemanticsOrBuilder::{
  as_modifiers_proto_semantics_or_builder,
}
