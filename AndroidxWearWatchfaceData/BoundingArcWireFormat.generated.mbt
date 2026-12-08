///|
/// java: androidx.wear.watchface.data.BoundingArcWireFormat
/// shell: name only
pub struct BoundingArcWireFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BoundingArcWireFormat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BoundingArcWireFormat with fn from_jobject(
  obj,
) {
  BoundingArcWireFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for BoundingArcWireFormat with fn static_class_name() {
  Some(b"androidx/wear/watchface/data/BoundingArcWireFormat")
}

///|
pub impl Eq for BoundingArcWireFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BoundingArcWireFormat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BoundingArcWireFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BoundingArcWireFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BoundingArcWireFormat with Eq::{equal, not_equal}

///|
pub extend BoundingArcWireFormat with Hash::{hash_combine, hash}

///|
pub extend BoundingArcWireFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for BoundingArcWireFormat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BoundingArcWireFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BoundingArcWireFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsBoundingArcWireFormat {
  fn as_bounding_arc_wire_format(Self) -> BoundingArcWireFormat
}

///|
pub impl IsBoundingArcWireFormat for BoundingArcWireFormat with fn as_bounding_arc_wire_format(
  self,
) {
  self
}

///|
pub extend BoundingArcWireFormat with IsBoundingArcWireFormat::{
  as_bounding_arc_wire_format,
}
