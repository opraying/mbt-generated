///|
/// java: androidx.wear.protolayout.proto.ModifiersProto$SlideBoundOrBuilder
/// shell: name only
pub struct ModifiersProto_SlideBoundOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_SlideBoundOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_SlideBoundOrBuilder with fn from_jobject(
  obj,
) {
  ModifiersProto_SlideBoundOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_SlideBoundOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ModifiersProto$SlideBoundOrBuilder")
}

///|
pub impl Eq for ModifiersProto_SlideBoundOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersProto_SlideBoundOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersProto_SlideBoundOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersProto_SlideBoundOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersProto_SlideBoundOrBuilder with Eq::{equal, not_equal}

///|
pub extend ModifiersProto_SlideBoundOrBuilder with Hash::{hash_combine, hash}

///|
pub extend ModifiersProto_SlideBoundOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersProto_SlideBoundOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersProto_SlideBoundOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersProto_SlideBoundOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersProto_SlideBoundOrBuilder {
  fn as_modifiers_proto_slide_bound_or_builder(Self) -> ModifiersProto_SlideBoundOrBuilder
}

///|
pub impl IsModifiersProto_SlideBoundOrBuilder for ModifiersProto_SlideBoundOrBuilder with fn as_modifiers_proto_slide_bound_or_builder(
  self,
) {
  self
}

///|
pub extend ModifiersProto_SlideBoundOrBuilder with IsModifiersProto_SlideBoundOrBuilder::{
  as_modifiers_proto_slide_bound_or_builder,
}
