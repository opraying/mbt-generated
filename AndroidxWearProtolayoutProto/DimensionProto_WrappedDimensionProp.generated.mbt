/// java: androidx.wear.protolayout.proto.DimensionProto$WrappedDimensionProp
/// shell: name only
pub struct DimensionProto_WrappedDimensionProp(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for DimensionProto_WrappedDimensionProp with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for DimensionProto_WrappedDimensionProp with from_jobject(obj) {
  DimensionProto_WrappedDimensionProp(obj)
}

pub impl @JniRuntime.JavaObject for DimensionProto_WrappedDimensionProp with static_class_name() {
  Some(b"androidx/wear/protolayout/proto/DimensionProto$WrappedDimensionProp")
}

pub impl Eq for DimensionProto_WrappedDimensionProp with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for DimensionProto_WrappedDimensionProp with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for DimensionProto_WrappedDimensionProp with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend DimensionProto_WrappedDimensionProp with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend DimensionProto_WrappedDimensionProp with Eq::{equal, not_equal}

pub extend DimensionProto_WrappedDimensionProp with Hash::{hash_combine, hash}

pub extend DimensionProto_WrappedDimensionProp with Show::{output, to_string}

pub impl @debug.Debug for DimensionProto_WrappedDimensionProp with to_repr(self) {
  @debug.Repr::opaque_("DimensionProto_WrappedDimensionProp", @debug.Repr::literal(self.0.to_string()))
}

pub extend DimensionProto_WrappedDimensionProp with @debug.Debug::{to_repr}

pub(open) trait IsDimensionProto_WrappedDimensionProp {
  as_dimension_proto_wrapped_dimension_prop(Self) -> DimensionProto_WrappedDimensionProp
}

pub impl IsDimensionProto_WrappedDimensionProp for DimensionProto_WrappedDimensionProp with as_dimension_proto_wrapped_dimension_prop(self) {
  self
}

pub extend DimensionProto_WrappedDimensionProp with IsDimensionProto_WrappedDimensionProp::{as_dimension_proto_wrapped_dimension_prop}

pub impl IsDimensionProto_WrappedDimensionPropOrBuilder for DimensionProto_WrappedDimensionProp with as_dimension_proto_wrapped_dimension_prop_or_builder(self) {
  DimensionProto_WrappedDimensionPropOrBuilder::from_jobject(self.0)
}

pub extend DimensionProto_WrappedDimensionProp with IsDimensionProto_WrappedDimensionPropOrBuilder::{as_dimension_proto_wrapped_dimension_prop_or_builder}

