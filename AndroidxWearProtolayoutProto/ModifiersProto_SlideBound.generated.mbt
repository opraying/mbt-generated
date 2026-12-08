///|
/// java: androidx.wear.protolayout.proto.ModifiersProto$SlideBound
/// shell: name only
pub struct ModifiersProto_SlideBound(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_SlideBound with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_SlideBound with fn from_jobject(
  obj,
) {
  ModifiersProto_SlideBound(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_SlideBound with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ModifiersProto$SlideBound")
}

///|
pub impl Eq for ModifiersProto_SlideBound with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersProto_SlideBound with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersProto_SlideBound with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersProto_SlideBound with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersProto_SlideBound with Eq::{equal, not_equal}

///|
pub extend ModifiersProto_SlideBound with Hash::{hash_combine, hash}

///|
pub extend ModifiersProto_SlideBound with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersProto_SlideBound with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersProto_SlideBound",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersProto_SlideBound with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersProto_SlideBound {
  fn as_modifiers_proto_slide_bound(Self) -> ModifiersProto_SlideBound
}

///|
pub impl IsModifiersProto_SlideBound for ModifiersProto_SlideBound with fn as_modifiers_proto_slide_bound(
  self,
) {
  self
}

///|
pub extend ModifiersProto_SlideBound with IsModifiersProto_SlideBound::{
  as_modifiers_proto_slide_bound,
}

///|
pub impl IsModifiersProto_SlideBoundOrBuilder for ModifiersProto_SlideBound with fn as_modifiers_proto_slide_bound_or_builder(
  self,
) {
  ModifiersProto_SlideBoundOrBuilder::from_jobject(self.0)
}

///|
pub extend ModifiersProto_SlideBound with IsModifiersProto_SlideBoundOrBuilder::{
  as_modifiers_proto_slide_bound_or_builder,
}
