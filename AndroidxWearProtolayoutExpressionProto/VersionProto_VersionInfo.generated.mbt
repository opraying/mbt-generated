///|
/// java: androidx.wear.protolayout.expression.proto.VersionProto$VersionInfo
/// shell: name only
pub struct VersionProto_VersionInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VersionProto_VersionInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VersionProto_VersionInfo with fn from_jobject(
  obj,
) {
  VersionProto_VersionInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for VersionProto_VersionInfo with fn static_class_name() {
  Some(b"androidx/wear/protolayout/expression/proto/VersionProto$VersionInfo")
}

///|
pub impl Eq for VersionProto_VersionInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VersionProto_VersionInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VersionProto_VersionInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VersionProto_VersionInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VersionProto_VersionInfo with Eq::{equal, not_equal}

///|
pub extend VersionProto_VersionInfo with Hash::{hash_combine, hash}

///|
pub extend VersionProto_VersionInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for VersionProto_VersionInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "VersionProto_VersionInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VersionProto_VersionInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsVersionProto_VersionInfo {
  fn as_version_proto_version_info(Self) -> VersionProto_VersionInfo
}

///|
pub impl IsVersionProto_VersionInfo for VersionProto_VersionInfo with fn as_version_proto_version_info(
  self,
) {
  self
}

///|
pub extend VersionProto_VersionInfo with IsVersionProto_VersionInfo::{
  as_version_proto_version_info,
}

///|
pub impl IsVersionProto_VersionInfoOrBuilder for VersionProto_VersionInfo with fn as_version_proto_version_info_or_builder(
  self,
) {
  VersionProto_VersionInfoOrBuilder::from_jobject(self.0)
}

///|
pub extend VersionProto_VersionInfo with IsVersionProto_VersionInfoOrBuilder::{
  as_version_proto_version_info_or_builder,
}
