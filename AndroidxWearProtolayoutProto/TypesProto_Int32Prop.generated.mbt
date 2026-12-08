///|
/// java: androidx.wear.protolayout.proto.TypesProto$Int32Prop
/// shell: name only
pub struct TypesProto_Int32Prop(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TypesProto_Int32Prop with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TypesProto_Int32Prop with fn from_jobject(
  obj,
) {
  TypesProto_Int32Prop(obj)
}

///|
pub impl @JniRuntime.JavaObject for TypesProto_Int32Prop with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/TypesProto$Int32Prop")
}

///|
pub impl Eq for TypesProto_Int32Prop with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TypesProto_Int32Prop with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TypesProto_Int32Prop with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TypesProto_Int32Prop with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TypesProto_Int32Prop with Eq::{equal, not_equal}

///|
pub extend TypesProto_Int32Prop with Hash::{hash_combine, hash}

///|
pub extend TypesProto_Int32Prop with Show::{output, to_string}

///|
pub impl @debug.Debug for TypesProto_Int32Prop with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TypesProto_Int32Prop",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TypesProto_Int32Prop with @debug.Debug::{to_repr}

///|
pub(open) trait IsTypesProto_Int32Prop {
  fn as_types_proto_int32prop(Self) -> TypesProto_Int32Prop
}

///|
pub impl IsTypesProto_Int32Prop for TypesProto_Int32Prop with fn as_types_proto_int32prop(
  self,
) {
  self
}

///|
pub extend TypesProto_Int32Prop with IsTypesProto_Int32Prop::{
  as_types_proto_int32prop,
}

///|
pub impl IsTypesProto_Int32PropOrBuilder for TypesProto_Int32Prop with fn as_types_proto_int32prop_or_builder(
  self,
) {
  TypesProto_Int32PropOrBuilder::from_jobject(self.0)
}

///|
pub extend TypesProto_Int32Prop with IsTypesProto_Int32PropOrBuilder::{
  as_types_proto_int32prop_or_builder,
}
