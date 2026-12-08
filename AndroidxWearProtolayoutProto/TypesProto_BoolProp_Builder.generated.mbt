///|
/// java: androidx.wear.protolayout.proto.TypesProto$BoolProp$Builder
/// shell: name only
pub struct TypesProto_BoolProp_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TypesProto_BoolProp_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TypesProto_BoolProp_Builder with fn from_jobject(
  obj,
) {
  TypesProto_BoolProp_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TypesProto_BoolProp_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/TypesProto$BoolProp$Builder")
}

///|
pub impl Eq for TypesProto_BoolProp_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TypesProto_BoolProp_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TypesProto_BoolProp_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TypesProto_BoolProp_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TypesProto_BoolProp_Builder with Eq::{equal, not_equal}

///|
pub extend TypesProto_BoolProp_Builder with Hash::{hash_combine, hash}

///|
pub extend TypesProto_BoolProp_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for TypesProto_BoolProp_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TypesProto_BoolProp_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TypesProto_BoolProp_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTypesProto_BoolProp_Builder {
  fn as_types_proto_bool_prop_builder(Self) -> TypesProto_BoolProp_Builder
}

///|
pub impl IsTypesProto_BoolProp_Builder for TypesProto_BoolProp_Builder with fn as_types_proto_bool_prop_builder(
  self,
) {
  self
}

///|
pub extend TypesProto_BoolProp_Builder with IsTypesProto_BoolProp_Builder::{
  as_types_proto_bool_prop_builder,
}

///|
pub impl IsTypesProto_BoolPropOrBuilder for TypesProto_BoolProp_Builder with fn as_types_proto_bool_prop_or_builder(
  self,
) {
  TypesProto_BoolPropOrBuilder::from_jobject(self.0)
}

///|
pub extend TypesProto_BoolProp_Builder with IsTypesProto_BoolPropOrBuilder::{
  as_types_proto_bool_prop_or_builder,
}
