///|
/// java: androidx.wear.protolayout.proto.TypesProto$FloatPropOrBuilder
/// shell: name only
pub struct TypesProto_FloatPropOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TypesProto_FloatPropOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TypesProto_FloatPropOrBuilder with fn from_jobject(
  obj,
) {
  TypesProto_FloatPropOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TypesProto_FloatPropOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/TypesProto$FloatPropOrBuilder")
}

///|
pub impl Eq for TypesProto_FloatPropOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TypesProto_FloatPropOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TypesProto_FloatPropOrBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TypesProto_FloatPropOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TypesProto_FloatPropOrBuilder with Eq::{equal, not_equal}

///|
pub extend TypesProto_FloatPropOrBuilder with Hash::{hash_combine, hash}

///|
pub extend TypesProto_FloatPropOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for TypesProto_FloatPropOrBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TypesProto_FloatPropOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TypesProto_FloatPropOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTypesProto_FloatPropOrBuilder {
  fn as_types_proto_float_prop_or_builder(Self) -> TypesProto_FloatPropOrBuilder
}

///|
pub impl IsTypesProto_FloatPropOrBuilder for TypesProto_FloatPropOrBuilder with fn as_types_proto_float_prop_or_builder(
  self,
) {
  self
}

///|
pub extend TypesProto_FloatPropOrBuilder with IsTypesProto_FloatPropOrBuilder::{
  as_types_proto_float_prop_or_builder,
}
