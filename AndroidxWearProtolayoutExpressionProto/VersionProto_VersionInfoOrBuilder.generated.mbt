/// java: androidx.wear.protolayout.expression.proto.VersionProto$VersionInfoOrBuilder
/// shell: name only
pub struct VersionProto_VersionInfoOrBuilder(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for VersionProto_VersionInfoOrBuilder with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for VersionProto_VersionInfoOrBuilder with from_jobject(obj) {
  VersionProto_VersionInfoOrBuilder(obj)
}

pub impl @JniRuntime.JavaObject for VersionProto_VersionInfoOrBuilder with static_class_name() {
  Some(b"androidx/wear/protolayout/expression/proto/VersionProto$VersionInfoOrBuilder")
}

pub impl Eq for VersionProto_VersionInfoOrBuilder with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for VersionProto_VersionInfoOrBuilder with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for VersionProto_VersionInfoOrBuilder with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend VersionProto_VersionInfoOrBuilder with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend VersionProto_VersionInfoOrBuilder with Eq::{equal, not_equal}

pub extend VersionProto_VersionInfoOrBuilder with Hash::{hash_combine, hash}

pub extend VersionProto_VersionInfoOrBuilder with Show::{output, to_string}

pub impl @debug.Debug for VersionProto_VersionInfoOrBuilder with to_repr(self) {
  @debug.Repr::opaque_("VersionProto_VersionInfoOrBuilder", @debug.Repr::literal(self.0.to_string()))
}

pub extend VersionProto_VersionInfoOrBuilder with @debug.Debug::{to_repr}

pub(open) trait IsVersionProto_VersionInfoOrBuilder {
  as_version_proto_version_info_or_builder(Self) -> VersionProto_VersionInfoOrBuilder
}

pub impl IsVersionProto_VersionInfoOrBuilder for VersionProto_VersionInfoOrBuilder with as_version_proto_version_info_or_builder(self) {
  self
}

pub extend VersionProto_VersionInfoOrBuilder with IsVersionProto_VersionInfoOrBuilder::{as_version_proto_version_info_or_builder}

