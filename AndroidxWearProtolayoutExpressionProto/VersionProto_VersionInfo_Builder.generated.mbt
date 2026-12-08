///|
/// java: androidx.wear.protolayout.expression.proto.VersionProto$VersionInfo$Builder
/// shell: name only
pub struct VersionProto_VersionInfo_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VersionProto_VersionInfo_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VersionProto_VersionInfo_Builder with fn from_jobject(
  obj,
) {
  VersionProto_VersionInfo_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for VersionProto_VersionInfo_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/VersionProto$VersionInfo$Builder",
  )
}

///|
pub impl Eq for VersionProto_VersionInfo_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VersionProto_VersionInfo_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VersionProto_VersionInfo_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VersionProto_VersionInfo_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VersionProto_VersionInfo_Builder with Eq::{equal, not_equal}

///|
pub extend VersionProto_VersionInfo_Builder with Hash::{hash_combine, hash}

///|
pub extend VersionProto_VersionInfo_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for VersionProto_VersionInfo_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "VersionProto_VersionInfo_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VersionProto_VersionInfo_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsVersionProto_VersionInfo_Builder {
  fn as_version_proto_version_info_builder(Self) -> VersionProto_VersionInfo_Builder
}

///|
pub impl IsVersionProto_VersionInfo_Builder for VersionProto_VersionInfo_Builder with fn as_version_proto_version_info_builder(
  self,
) {
  self
}

///|
pub extend VersionProto_VersionInfo_Builder with IsVersionProto_VersionInfo_Builder::{
  as_version_proto_version_info_builder,
}

///|
pub impl IsVersionProto_VersionInfoOrBuilder for VersionProto_VersionInfo_Builder with fn as_version_proto_version_info_or_builder(
  self,
) {
  VersionProto_VersionInfoOrBuilder::from_jobject(self.0)
}

///|
pub extend VersionProto_VersionInfo_Builder with IsVersionProto_VersionInfoOrBuilder::{
  as_version_proto_version_info_or_builder,
}
