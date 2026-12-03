/// java: androidx.wear.protolayout.proto.ModifiersProto$TransformationOrBuilder
/// shell: name only
pub struct ModifiersProto_TransformationOrBuilder(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ModifiersProto_TransformationOrBuilder with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ModifiersProto_TransformationOrBuilder with from_jobject(obj) {
  ModifiersProto_TransformationOrBuilder(obj)
}

pub impl @JniRuntime.JavaObject for ModifiersProto_TransformationOrBuilder with static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ModifiersProto$TransformationOrBuilder")
}

pub impl Eq for ModifiersProto_TransformationOrBuilder with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ModifiersProto_TransformationOrBuilder with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ModifiersProto_TransformationOrBuilder with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ModifiersProto_TransformationOrBuilder with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ModifiersProto_TransformationOrBuilder with Eq::{equal, not_equal}

pub extend ModifiersProto_TransformationOrBuilder with Hash::{hash_combine, hash}

pub extend ModifiersProto_TransformationOrBuilder with Show::{output, to_string}

pub impl @debug.Debug for ModifiersProto_TransformationOrBuilder with to_repr(self) {
  @debug.Repr::opaque_("ModifiersProto_TransformationOrBuilder", @debug.Repr::literal(self.0.to_string()))
}

pub extend ModifiersProto_TransformationOrBuilder with @debug.Debug::{to_repr}

pub(open) trait IsModifiersProto_TransformationOrBuilder {
  as_modifiers_proto_transformation_or_builder(Self) -> ModifiersProto_TransformationOrBuilder
}

pub impl IsModifiersProto_TransformationOrBuilder for ModifiersProto_TransformationOrBuilder with as_modifiers_proto_transformation_or_builder(self) {
  self
}

pub extend ModifiersProto_TransformationOrBuilder with IsModifiersProto_TransformationOrBuilder::{as_modifiers_proto_transformation_or_builder}

