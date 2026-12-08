///|
/// java: androidx.wear.protolayout.proto.TypesProto$Int32Prop$Builder
/// shell: name only
pub struct TypesProto_Int32Prop_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TypesProto_Int32Prop_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TypesProto_Int32Prop_Builder with fn from_jobject(
  obj,
) {
  TypesProto_Int32Prop_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TypesProto_Int32Prop_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/TypesProto$Int32Prop$Builder")
}

///|
pub impl Eq for TypesProto_Int32Prop_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TypesProto_Int32Prop_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TypesProto_Int32Prop_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TypesProto_Int32Prop_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TypesProto_Int32Prop_Builder with Eq::{equal, not_equal}

///|
pub extend TypesProto_Int32Prop_Builder with Hash::{hash_combine, hash}

///|
pub extend TypesProto_Int32Prop_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for TypesProto_Int32Prop_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TypesProto_Int32Prop_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TypesProto_Int32Prop_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTypesProto_Int32Prop_Builder {
  fn as_types_proto_int32prop_builder(Self) -> TypesProto_Int32Prop_Builder
}

///|
pub impl IsTypesProto_Int32Prop_Builder for TypesProto_Int32Prop_Builder with fn as_types_proto_int32prop_builder(
  self,
) {
  self
}

///|
pub extend TypesProto_Int32Prop_Builder with IsTypesProto_Int32Prop_Builder::{
  as_types_proto_int32prop_builder,
}

///|
pub impl IsTypesProto_Int32PropOrBuilder for TypesProto_Int32Prop_Builder with fn as_types_proto_int32prop_or_builder(
  self,
) {
  TypesProto_Int32PropOrBuilder::from_jobject(self.0)
}

///|
pub extend TypesProto_Int32Prop_Builder with IsTypesProto_Int32PropOrBuilder::{
  as_types_proto_int32prop_or_builder,
}
