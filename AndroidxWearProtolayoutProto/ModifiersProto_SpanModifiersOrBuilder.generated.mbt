///|
/// java: androidx.wear.protolayout.proto.ModifiersProto$SpanModifiersOrBuilder
/// shell: name only
pub struct ModifiersProto_SpanModifiersOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_SpanModifiersOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_SpanModifiersOrBuilder with fn from_jobject(
  obj,
) {
  ModifiersProto_SpanModifiersOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_SpanModifiersOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ModifiersProto$SpanModifiersOrBuilder")
}

///|
pub impl Eq for ModifiersProto_SpanModifiersOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersProto_SpanModifiersOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersProto_SpanModifiersOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersProto_SpanModifiersOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersProto_SpanModifiersOrBuilder with Eq::{equal, not_equal}

///|
pub extend ModifiersProto_SpanModifiersOrBuilder with Hash::{hash_combine, hash}

///|
pub extend ModifiersProto_SpanModifiersOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersProto_SpanModifiersOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersProto_SpanModifiersOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersProto_SpanModifiersOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersProto_SpanModifiersOrBuilder {
  fn as_modifiers_proto_span_modifiers_or_builder(Self) -> ModifiersProto_SpanModifiersOrBuilder
}

///|
pub impl IsModifiersProto_SpanModifiersOrBuilder for ModifiersProto_SpanModifiersOrBuilder with fn as_modifiers_proto_span_modifiers_or_builder(
  self,
) {
  self
}

///|
pub extend ModifiersProto_SpanModifiersOrBuilder with IsModifiersProto_SpanModifiersOrBuilder::{
  as_modifiers_proto_span_modifiers_or_builder,
}
