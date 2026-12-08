///|
/// java: androidx.wear.watchface.data.RenderParametersWireFormat
/// shell: name only
pub struct RenderParametersWireFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RenderParametersWireFormat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RenderParametersWireFormat with fn from_jobject(
  obj,
) {
  RenderParametersWireFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for RenderParametersWireFormat with fn static_class_name() {
  Some(b"androidx/wear/watchface/data/RenderParametersWireFormat")
}

///|
pub impl Eq for RenderParametersWireFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RenderParametersWireFormat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RenderParametersWireFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RenderParametersWireFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RenderParametersWireFormat with Eq::{equal, not_equal}

///|
pub extend RenderParametersWireFormat with Hash::{hash_combine, hash}

///|
pub extend RenderParametersWireFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for RenderParametersWireFormat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RenderParametersWireFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RenderParametersWireFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsRenderParametersWireFormat {
  fn as_render_parameters_wire_format(Self) -> RenderParametersWireFormat
}

///|
pub impl IsRenderParametersWireFormat for RenderParametersWireFormat with fn as_render_parameters_wire_format(
  self,
) {
  self
}

///|
pub extend RenderParametersWireFormat with IsRenderParametersWireFormat::{
  as_render_parameters_wire_format,
}
