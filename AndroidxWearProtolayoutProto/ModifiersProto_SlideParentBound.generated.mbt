///|
/// java: androidx.wear.protolayout.proto.ModifiersProto$SlideParentBound
/// shell: name only
pub struct ModifiersProto_SlideParentBound(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_SlideParentBound with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_SlideParentBound with fn from_jobject(
  obj,
) {
  ModifiersProto_SlideParentBound(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_SlideParentBound with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ModifiersProto$SlideParentBound")
}

///|
pub impl Eq for ModifiersProto_SlideParentBound with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersProto_SlideParentBound with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersProto_SlideParentBound with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersProto_SlideParentBound with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersProto_SlideParentBound with Eq::{equal, not_equal}

///|
pub extend ModifiersProto_SlideParentBound with Hash::{hash_combine, hash}

///|
pub extend ModifiersProto_SlideParentBound with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersProto_SlideParentBound with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersProto_SlideParentBound",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersProto_SlideParentBound with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersProto_SlideParentBound {
  fn as_modifiers_proto_slide_parent_bound(Self) -> ModifiersProto_SlideParentBound
}

///|
pub impl IsModifiersProto_SlideParentBound for ModifiersProto_SlideParentBound with fn as_modifiers_proto_slide_parent_bound(
  self,
) {
  self
}

///|
pub extend ModifiersProto_SlideParentBound with IsModifiersProto_SlideParentBound::{
  as_modifiers_proto_slide_parent_bound,
}

///|
pub impl IsModifiersProto_SlideParentBoundOrBuilder for ModifiersProto_SlideParentBound with fn as_modifiers_proto_slide_parent_bound_or_builder(
  self,
) {
  ModifiersProto_SlideParentBoundOrBuilder::from_jobject(self.0)
}

///|
pub extend ModifiersProto_SlideParentBound with IsModifiersProto_SlideParentBoundOrBuilder::{
  as_modifiers_proto_slide_parent_bound_or_builder,
}
