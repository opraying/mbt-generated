///|
/// java: androidx.wear.protolayout.proto.TypesProto$StringPropOrBuilder
/// shell: name only
pub struct TypesProto_StringPropOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TypesProto_StringPropOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TypesProto_StringPropOrBuilder with fn from_jobject(
  obj,
) {
  TypesProto_StringPropOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TypesProto_StringPropOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/TypesProto$StringPropOrBuilder")
}

///|
pub impl Eq for TypesProto_StringPropOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TypesProto_StringPropOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TypesProto_StringPropOrBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TypesProto_StringPropOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TypesProto_StringPropOrBuilder with Eq::{equal, not_equal}

///|
pub extend TypesProto_StringPropOrBuilder with Hash::{hash_combine, hash}

///|
pub extend TypesProto_StringPropOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for TypesProto_StringPropOrBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TypesProto_StringPropOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TypesProto_StringPropOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTypesProto_StringPropOrBuilder {
  fn as_types_proto_string_prop_or_builder(Self) -> TypesProto_StringPropOrBuilder
}

///|
pub impl IsTypesProto_StringPropOrBuilder for TypesProto_StringPropOrBuilder with fn as_types_proto_string_prop_or_builder(
  self,
) {
  self
}

///|
pub extend TypesProto_StringPropOrBuilder with IsTypesProto_StringPropOrBuilder::{
  as_types_proto_string_prop_or_builder,
}
