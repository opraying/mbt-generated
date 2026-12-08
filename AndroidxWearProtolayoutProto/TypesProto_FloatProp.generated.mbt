///|
/// java: androidx.wear.protolayout.proto.TypesProto$FloatProp
/// shell: name only
pub struct TypesProto_FloatProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TypesProto_FloatProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TypesProto_FloatProp with fn from_jobject(
  obj,
) {
  TypesProto_FloatProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for TypesProto_FloatProp with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/TypesProto$FloatProp")
}

///|
pub impl Eq for TypesProto_FloatProp with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TypesProto_FloatProp with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TypesProto_FloatProp with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TypesProto_FloatProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TypesProto_FloatProp with Eq::{equal, not_equal}

///|
pub extend TypesProto_FloatProp with Hash::{hash_combine, hash}

///|
pub extend TypesProto_FloatProp with Show::{output, to_string}

///|
pub impl @debug.Debug for TypesProto_FloatProp with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TypesProto_FloatProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TypesProto_FloatProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsTypesProto_FloatProp {
  fn as_types_proto_float_prop(Self) -> TypesProto_FloatProp
}

///|
pub impl IsTypesProto_FloatProp for TypesProto_FloatProp with fn as_types_proto_float_prop(
  self,
) {
  self
}

///|
pub extend TypesProto_FloatProp with IsTypesProto_FloatProp::{
  as_types_proto_float_prop,
}

///|
pub impl IsTypesProto_FloatPropOrBuilder for TypesProto_FloatProp with fn as_types_proto_float_prop_or_builder(
  self,
) {
  TypesProto_FloatPropOrBuilder::from_jobject(self.0)
}

///|
pub extend TypesProto_FloatProp with IsTypesProto_FloatPropOrBuilder::{
  as_types_proto_float_prop_or_builder,
}
