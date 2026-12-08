///|
/// java: androidx.wear.protolayout.proto.FingerprintProto$NodeFingerprint
/// shell: name only
pub struct FingerprintProto_NodeFingerprint(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FingerprintProto_NodeFingerprint with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FingerprintProto_NodeFingerprint with fn from_jobject(
  obj,
) {
  FingerprintProto_NodeFingerprint(obj)
}

///|
pub impl @JniRuntime.JavaObject for FingerprintProto_NodeFingerprint with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/FingerprintProto$NodeFingerprint")
}

///|
pub impl Eq for FingerprintProto_NodeFingerprint with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FingerprintProto_NodeFingerprint with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FingerprintProto_NodeFingerprint with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FingerprintProto_NodeFingerprint with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FingerprintProto_NodeFingerprint with Eq::{equal, not_equal}

///|
pub extend FingerprintProto_NodeFingerprint with Hash::{hash_combine, hash}

///|
pub extend FingerprintProto_NodeFingerprint with Show::{output, to_string}

///|
pub impl @debug.Debug for FingerprintProto_NodeFingerprint with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FingerprintProto_NodeFingerprint",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FingerprintProto_NodeFingerprint with @debug.Debug::{to_repr}

///|
pub(open) trait IsFingerprintProto_NodeFingerprint {
  fn as_fingerprint_proto_node_fingerprint(Self) -> FingerprintProto_NodeFingerprint
}

///|
pub impl IsFingerprintProto_NodeFingerprint for FingerprintProto_NodeFingerprint with fn as_fingerprint_proto_node_fingerprint(
  self,
) {
  self
}

///|
pub extend FingerprintProto_NodeFingerprint with IsFingerprintProto_NodeFingerprint::{
  as_fingerprint_proto_node_fingerprint,
}

///|
pub impl IsFingerprintProto_NodeFingerprintOrBuilder for FingerprintProto_NodeFingerprint with fn as_fingerprint_proto_node_fingerprint_or_builder(
  self,
) {
  FingerprintProto_NodeFingerprintOrBuilder::from_jobject(self.0)
}

///|
pub extend FingerprintProto_NodeFingerprint with IsFingerprintProto_NodeFingerprintOrBuilder::{
  as_fingerprint_proto_node_fingerprint_or_builder,
}
