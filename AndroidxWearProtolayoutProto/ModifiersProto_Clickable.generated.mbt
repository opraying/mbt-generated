///|
/// java: androidx.wear.protolayout.proto.ModifiersProto$Clickable
/// shell: name only
pub struct ModifiersProto_Clickable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_Clickable with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_Clickable with fn from_jobject(
  obj,
) {
  ModifiersProto_Clickable(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_Clickable with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ModifiersProto$Clickable")
}

///|
pub impl Eq for ModifiersProto_Clickable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersProto_Clickable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersProto_Clickable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersProto_Clickable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersProto_Clickable with Eq::{equal, not_equal}

///|
pub extend ModifiersProto_Clickable with Hash::{hash_combine, hash}

///|
pub extend ModifiersProto_Clickable with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersProto_Clickable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersProto_Clickable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersProto_Clickable with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersProto_Clickable {
  fn as_modifiers_proto_clickable(Self) -> ModifiersProto_Clickable
}

///|
pub impl IsModifiersProto_Clickable for ModifiersProto_Clickable with fn as_modifiers_proto_clickable(
  self,
) {
  self
}

///|
pub extend ModifiersProto_Clickable with IsModifiersProto_Clickable::{
  as_modifiers_proto_clickable,
}

///|
pub impl IsModifiersProto_ClickableOrBuilder for ModifiersProto_Clickable with fn as_modifiers_proto_clickable_or_builder(
  self,
) {
  ModifiersProto_ClickableOrBuilder::from_jobject(self.0)
}

///|
pub extend ModifiersProto_Clickable with IsModifiersProto_ClickableOrBuilder::{
  as_modifiers_proto_clickable_or_builder,
}
