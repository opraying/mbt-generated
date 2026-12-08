///|
/// java: androidx.wear.protolayout.proto.FingerprintProto$NodeFingerprintOrBuilder
/// shell: name only
pub struct FingerprintProto_NodeFingerprintOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FingerprintProto_NodeFingerprintOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FingerprintProto_NodeFingerprintOrBuilder with fn from_jobject(
  obj,
) {
  FingerprintProto_NodeFingerprintOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for FingerprintProto_NodeFingerprintOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/FingerprintProto$NodeFingerprintOrBuilder",
  )
}

///|
pub impl Eq for FingerprintProto_NodeFingerprintOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for FingerprintProto_NodeFingerprintOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FingerprintProto_NodeFingerprintOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FingerprintProto_NodeFingerprintOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FingerprintProto_NodeFingerprintOrBuilder with Eq::{equal, not_equal}

///|
pub extend FingerprintProto_NodeFingerprintOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend FingerprintProto_NodeFingerprintOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for FingerprintProto_NodeFingerprintOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "FingerprintProto_NodeFingerprintOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FingerprintProto_NodeFingerprintOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsFingerprintProto_NodeFingerprintOrBuilder {
  fn as_fingerprint_proto_node_fingerprint_or_builder(Self) -> FingerprintProto_NodeFingerprintOrBuilder
}

///|
pub impl IsFingerprintProto_NodeFingerprintOrBuilder for FingerprintProto_NodeFingerprintOrBuilder with fn as_fingerprint_proto_node_fingerprint_or_builder(
  self,
) {
  self
}

///|
pub extend FingerprintProto_NodeFingerprintOrBuilder with IsFingerprintProto_NodeFingerprintOrBuilder::{
  as_fingerprint_proto_node_fingerprint_or_builder,
}
