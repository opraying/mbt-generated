///|
/// java: androidx.wear.protolayout.proto.ModifiersProto$ArcModifiers
/// shell: name only
pub struct ModifiersProto_ArcModifiers(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_ArcModifiers with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_ArcModifiers with fn from_jobject(
  obj,
) {
  ModifiersProto_ArcModifiers(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_ArcModifiers with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ModifiersProto$ArcModifiers")
}

///|
pub impl Eq for ModifiersProto_ArcModifiers with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersProto_ArcModifiers with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersProto_ArcModifiers with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersProto_ArcModifiers with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersProto_ArcModifiers with Eq::{equal, not_equal}

///|
pub extend ModifiersProto_ArcModifiers with Hash::{hash_combine, hash}

///|
pub extend ModifiersProto_ArcModifiers with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersProto_ArcModifiers with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersProto_ArcModifiers",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersProto_ArcModifiers with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersProto_ArcModifiers {
  fn as_modifiers_proto_arc_modifiers(Self) -> ModifiersProto_ArcModifiers
}

///|
pub impl IsModifiersProto_ArcModifiers for ModifiersProto_ArcModifiers with fn as_modifiers_proto_arc_modifiers(
  self,
) {
  self
}

///|
pub extend ModifiersProto_ArcModifiers with IsModifiersProto_ArcModifiers::{
  as_modifiers_proto_arc_modifiers,
}

///|
pub impl IsModifiersProto_ArcModifiersOrBuilder for ModifiersProto_ArcModifiers with fn as_modifiers_proto_arc_modifiers_or_builder(
  self,
) {
  ModifiersProto_ArcModifiersOrBuilder::from_jobject(self.0)
}

///|
pub extend ModifiersProto_ArcModifiers with IsModifiersProto_ArcModifiersOrBuilder::{
  as_modifiers_proto_arc_modifiers_or_builder,
}
