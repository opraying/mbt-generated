///|
/// java: androidx.wear.protolayout.proto.ModifiersProto$Border
/// shell: name only
pub struct ModifiersProto_Border(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_Border with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_Border with fn from_jobject(
  obj,
) {
  ModifiersProto_Border(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_Border with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ModifiersProto$Border")
}

///|
pub impl Eq for ModifiersProto_Border with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersProto_Border with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersProto_Border with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersProto_Border with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersProto_Border with Eq::{equal, not_equal}

///|
pub extend ModifiersProto_Border with Hash::{hash_combine, hash}

///|
pub extend ModifiersProto_Border with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersProto_Border with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersProto_Border",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersProto_Border with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersProto_Border {
  fn as_modifiers_proto_border(Self) -> ModifiersProto_Border
}

///|
pub impl IsModifiersProto_Border for ModifiersProto_Border with fn as_modifiers_proto_border(
  self,
) {
  self
}

///|
pub extend ModifiersProto_Border with IsModifiersProto_Border::{
  as_modifiers_proto_border,
}

///|
pub impl IsModifiersProto_BorderOrBuilder for ModifiersProto_Border with fn as_modifiers_proto_border_or_builder(
  self,
) {
  ModifiersProto_BorderOrBuilder::from_jobject(self.0)
}

///|
pub extend ModifiersProto_Border with IsModifiersProto_BorderOrBuilder::{
  as_modifiers_proto_border_or_builder,
}
