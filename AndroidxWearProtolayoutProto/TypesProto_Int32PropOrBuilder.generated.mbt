///|
/// java: androidx.wear.protolayout.proto.TypesProto$Int32PropOrBuilder
/// shell: name only
pub struct TypesProto_Int32PropOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TypesProto_Int32PropOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TypesProto_Int32PropOrBuilder with fn from_jobject(
  obj,
) {
  TypesProto_Int32PropOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TypesProto_Int32PropOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/TypesProto$Int32PropOrBuilder")
}

///|
pub impl Eq for TypesProto_Int32PropOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TypesProto_Int32PropOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TypesProto_Int32PropOrBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TypesProto_Int32PropOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TypesProto_Int32PropOrBuilder with Eq::{equal, not_equal}

///|
pub extend TypesProto_Int32PropOrBuilder with Hash::{hash_combine, hash}

///|
pub extend TypesProto_Int32PropOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for TypesProto_Int32PropOrBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TypesProto_Int32PropOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TypesProto_Int32PropOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTypesProto_Int32PropOrBuilder {
  fn as_types_proto_int32prop_or_builder(Self) -> TypesProto_Int32PropOrBuilder
}

///|
pub impl IsTypesProto_Int32PropOrBuilder for TypesProto_Int32PropOrBuilder with fn as_types_proto_int32prop_or_builder(
  self,
) {
  self
}

///|
pub extend TypesProto_Int32PropOrBuilder with IsTypesProto_Int32PropOrBuilder::{
  as_types_proto_int32prop_or_builder,
}
