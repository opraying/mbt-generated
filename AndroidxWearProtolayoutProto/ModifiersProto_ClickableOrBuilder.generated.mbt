///|
/// java: androidx.wear.protolayout.proto.ModifiersProto$ClickableOrBuilder
/// shell: name only
pub struct ModifiersProto_ClickableOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_ClickableOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_ClickableOrBuilder with fn from_jobject(
  obj,
) {
  ModifiersProto_ClickableOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_ClickableOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ModifiersProto$ClickableOrBuilder")
}

///|
pub impl Eq for ModifiersProto_ClickableOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersProto_ClickableOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersProto_ClickableOrBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersProto_ClickableOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersProto_ClickableOrBuilder with Eq::{equal, not_equal}

///|
pub extend ModifiersProto_ClickableOrBuilder with Hash::{hash_combine, hash}

///|
pub extend ModifiersProto_ClickableOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersProto_ClickableOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersProto_ClickableOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersProto_ClickableOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersProto_ClickableOrBuilder {
  fn as_modifiers_proto_clickable_or_builder(Self) -> ModifiersProto_ClickableOrBuilder
}

///|
pub impl IsModifiersProto_ClickableOrBuilder for ModifiersProto_ClickableOrBuilder with fn as_modifiers_proto_clickable_or_builder(
  self,
) {
  self
}

///|
pub extend ModifiersProto_ClickableOrBuilder with IsModifiersProto_ClickableOrBuilder::{
  as_modifiers_proto_clickable_or_builder,
}
