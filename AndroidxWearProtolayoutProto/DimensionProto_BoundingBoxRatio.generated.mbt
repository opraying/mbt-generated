/// java: androidx.wear.protolayout.proto.DimensionProto$BoundingBoxRatio
/// shell: name only
pub struct DimensionProto_BoundingBoxRatio(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for DimensionProto_BoundingBoxRatio with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for DimensionProto_BoundingBoxRatio with from_jobject(obj) {
  DimensionProto_BoundingBoxRatio(obj)
}

pub impl @JniRuntime.JavaObject for DimensionProto_BoundingBoxRatio with static_class_name() {
  Some(b"androidx/wear/protolayout/proto/DimensionProto$BoundingBoxRatio")
}

pub impl Eq for DimensionProto_BoundingBoxRatio with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for DimensionProto_BoundingBoxRatio with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for DimensionProto_BoundingBoxRatio with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend DimensionProto_BoundingBoxRatio with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend DimensionProto_BoundingBoxRatio with Eq::{equal, not_equal}

pub extend DimensionProto_BoundingBoxRatio with Hash::{hash_combine, hash}

pub extend DimensionProto_BoundingBoxRatio with Show::{output, to_string}

pub impl @debug.Debug for DimensionProto_BoundingBoxRatio with to_repr(self) {
  @debug.Repr::opaque_("DimensionProto_BoundingBoxRatio", @debug.Repr::literal(self.0.to_string()))
}

pub extend DimensionProto_BoundingBoxRatio with @debug.Debug::{to_repr}

pub(open) trait IsDimensionProto_BoundingBoxRatio {
  as_dimension_proto_bounding_box_ratio(Self) -> DimensionProto_BoundingBoxRatio
}

pub impl IsDimensionProto_BoundingBoxRatio for DimensionProto_BoundingBoxRatio with as_dimension_proto_bounding_box_ratio(self) {
  self
}

pub extend DimensionProto_BoundingBoxRatio with IsDimensionProto_BoundingBoxRatio::{as_dimension_proto_bounding_box_ratio}

pub impl IsDimensionProto_BoundingBoxRatioOrBuilder for DimensionProto_BoundingBoxRatio with as_dimension_proto_bounding_box_ratio_or_builder(self) {
  DimensionProto_BoundingBoxRatioOrBuilder::from_jobject(self.0)
}

pub extend DimensionProto_BoundingBoxRatio with IsDimensionProto_BoundingBoxRatioOrBuilder::{as_dimension_proto_bounding_box_ratio_or_builder}

