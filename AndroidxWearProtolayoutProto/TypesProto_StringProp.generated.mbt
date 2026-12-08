///|
/// java: androidx.wear.protolayout.proto.TypesProto$StringProp
/// shell: name only
pub struct TypesProto_StringProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TypesProto_StringProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TypesProto_StringProp with fn from_jobject(
  obj,
) {
  TypesProto_StringProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for TypesProto_StringProp with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/TypesProto$StringProp")
}

///|
pub impl Eq for TypesProto_StringProp with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TypesProto_StringProp with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TypesProto_StringProp with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TypesProto_StringProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TypesProto_StringProp with Eq::{equal, not_equal}

///|
pub extend TypesProto_StringProp with Hash::{hash_combine, hash}

///|
pub extend TypesProto_StringProp with Show::{output, to_string}

///|
pub impl @debug.Debug for TypesProto_StringProp with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TypesProto_StringProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TypesProto_StringProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsTypesProto_StringProp {
  fn as_types_proto_string_prop(Self) -> TypesProto_StringProp
}

///|
pub impl IsTypesProto_StringProp for TypesProto_StringProp with fn as_types_proto_string_prop(
  self,
) {
  self
}

///|
pub extend TypesProto_StringProp with IsTypesProto_StringProp::{
  as_types_proto_string_prop,
}

///|
pub impl IsTypesProto_StringPropOrBuilder for TypesProto_StringProp with fn as_types_proto_string_prop_or_builder(
  self,
) {
  TypesProto_StringPropOrBuilder::from_jobject(self.0)
}

///|
pub extend TypesProto_StringProp with IsTypesProto_StringPropOrBuilder::{
  as_types_proto_string_prop_or_builder,
}
