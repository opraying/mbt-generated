///|
/// java: androidx.wear.protolayout.proto.ModifiersProto$Border$Builder
/// shell: name only
pub struct ModifiersProto_Border_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_Border_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_Border_Builder with fn from_jobject(
  obj,
) {
  ModifiersProto_Border_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_Border_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ModifiersProto$Border$Builder")
}

///|
pub impl Eq for ModifiersProto_Border_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersProto_Border_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersProto_Border_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersProto_Border_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersProto_Border_Builder with Eq::{equal, not_equal}

///|
pub extend ModifiersProto_Border_Builder with Hash::{hash_combine, hash}

///|
pub extend ModifiersProto_Border_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersProto_Border_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersProto_Border_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersProto_Border_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersProto_Border_Builder {
  fn as_modifiers_proto_border_builder(Self) -> ModifiersProto_Border_Builder
}

///|
pub impl IsModifiersProto_Border_Builder for ModifiersProto_Border_Builder with fn as_modifiers_proto_border_builder(
  self,
) {
  self
}

///|
pub extend ModifiersProto_Border_Builder with IsModifiersProto_Border_Builder::{
  as_modifiers_proto_border_builder,
}

///|
pub impl IsModifiersProto_BorderOrBuilder for ModifiersProto_Border_Builder with fn as_modifiers_proto_border_or_builder(
  self,
) {
  ModifiersProto_BorderOrBuilder::from_jobject(self.0)
}

///|
pub extend ModifiersProto_Border_Builder with IsModifiersProto_BorderOrBuilder::{
  as_modifiers_proto_border_or_builder,
}
