/// java: androidx.wear.protolayout.proto.TypesProto$BoolPropOrBuilder
/// shell: name only
pub struct TypesProto_BoolPropOrBuilder(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for TypesProto_BoolPropOrBuilder with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for TypesProto_BoolPropOrBuilder with from_jobject(obj) {
  TypesProto_BoolPropOrBuilder(obj)
}

pub impl @JniRuntime.JavaObject for TypesProto_BoolPropOrBuilder with static_class_name() {
  Some(b"androidx/wear/protolayout/proto/TypesProto$BoolPropOrBuilder")
}

pub impl Eq for TypesProto_BoolPropOrBuilder with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for TypesProto_BoolPropOrBuilder with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for TypesProto_BoolPropOrBuilder with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend TypesProto_BoolPropOrBuilder with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend TypesProto_BoolPropOrBuilder with Eq::{equal, not_equal}

pub extend TypesProto_BoolPropOrBuilder with Hash::{hash_combine, hash}

pub extend TypesProto_BoolPropOrBuilder with Show::{output, to_string}

pub impl @debug.Debug for TypesProto_BoolPropOrBuilder with to_repr(self) {
  @debug.Repr::opaque_("TypesProto_BoolPropOrBuilder", @debug.Repr::literal(self.0.to_string()))
}

pub extend TypesProto_BoolPropOrBuilder with @debug.Debug::{to_repr}

pub(open) trait IsTypesProto_BoolPropOrBuilder {
  as_types_proto_bool_prop_or_builder(Self) -> TypesProto_BoolPropOrBuilder
}

pub impl IsTypesProto_BoolPropOrBuilder for TypesProto_BoolPropOrBuilder with as_types_proto_bool_prop_or_builder(self) {
  self
}

pub extend TypesProto_BoolPropOrBuilder with IsTypesProto_BoolPropOrBuilder::{as_types_proto_bool_prop_or_builder}

