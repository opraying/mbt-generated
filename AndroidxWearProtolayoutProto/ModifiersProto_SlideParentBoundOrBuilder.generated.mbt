///|
/// java: androidx.wear.protolayout.proto.ModifiersProto$SlideParentBoundOrBuilder
/// shell: name only
pub struct ModifiersProto_SlideParentBoundOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_SlideParentBoundOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_SlideParentBoundOrBuilder with fn from_jobject(
  obj,
) {
  ModifiersProto_SlideParentBoundOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_SlideParentBoundOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/ModifiersProto$SlideParentBoundOrBuilder",
  )
}

///|
pub impl Eq for ModifiersProto_SlideParentBoundOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersProto_SlideParentBoundOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersProto_SlideParentBoundOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersProto_SlideParentBoundOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersProto_SlideParentBoundOrBuilder with Eq::{equal, not_equal}

///|
pub extend ModifiersProto_SlideParentBoundOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ModifiersProto_SlideParentBoundOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ModifiersProto_SlideParentBoundOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersProto_SlideParentBoundOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersProto_SlideParentBoundOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersProto_SlideParentBoundOrBuilder {
  fn as_modifiers_proto_slide_parent_bound_or_builder(Self) -> ModifiersProto_SlideParentBoundOrBuilder
}

///|
pub impl IsModifiersProto_SlideParentBoundOrBuilder for ModifiersProto_SlideParentBoundOrBuilder with fn as_modifiers_proto_slide_parent_bound_or_builder(
  self,
) {
  self
}

///|
pub extend ModifiersProto_SlideParentBoundOrBuilder with IsModifiersProto_SlideParentBoundOrBuilder::{
  as_modifiers_proto_slide_parent_bound_or_builder,
}
