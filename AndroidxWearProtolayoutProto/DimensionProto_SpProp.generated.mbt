/// java: androidx.wear.protolayout.proto.DimensionProto$SpProp
/// shell: name only
pub struct DimensionProto_SpProp(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for DimensionProto_SpProp with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for DimensionProto_SpProp with from_jobject(obj) {
  DimensionProto_SpProp(obj)
}

pub impl @JniRuntime.JavaObject for DimensionProto_SpProp with static_class_name() {
  Some(b"androidx/wear/protolayout/proto/DimensionProto$SpProp")
}

pub impl Eq for DimensionProto_SpProp with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for DimensionProto_SpProp with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for DimensionProto_SpProp with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend DimensionProto_SpProp with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend DimensionProto_SpProp with Eq::{equal, not_equal}

pub extend DimensionProto_SpProp with Hash::{hash_combine, hash}

pub extend DimensionProto_SpProp with Show::{output, to_string}

pub impl @debug.Debug for DimensionProto_SpProp with to_repr(self) {
  @debug.Repr::opaque_("DimensionProto_SpProp", @debug.Repr::literal(self.0.to_string()))
}

pub extend DimensionProto_SpProp with @debug.Debug::{to_repr}

pub(open) trait IsDimensionProto_SpProp {
  as_dimension_proto_sp_prop(Self) -> DimensionProto_SpProp
}

pub impl IsDimensionProto_SpProp for DimensionProto_SpProp with as_dimension_proto_sp_prop(self) {
  self
}

pub extend DimensionProto_SpProp with IsDimensionProto_SpProp::{as_dimension_proto_sp_prop}

pub impl IsDimensionProto_SpPropOrBuilder for DimensionProto_SpProp with as_dimension_proto_sp_prop_or_builder(self) {
  DimensionProto_SpPropOrBuilder::from_jobject(self.0)
}

pub extend DimensionProto_SpProp with IsDimensionProto_SpPropOrBuilder::{as_dimension_proto_sp_prop_or_builder}

