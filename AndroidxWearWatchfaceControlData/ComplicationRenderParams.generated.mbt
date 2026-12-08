///|
/// java: androidx.wear.watchface.control.data.ComplicationRenderParams
/// shell: name only
pub struct ComplicationRenderParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComplicationRenderParams with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComplicationRenderParams with fn from_jobject(
  obj,
) {
  ComplicationRenderParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComplicationRenderParams with fn static_class_name() {
  Some(b"androidx/wear/watchface/control/data/ComplicationRenderParams")
}

///|
pub impl Eq for ComplicationRenderParams with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComplicationRenderParams with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComplicationRenderParams with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationRenderParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationRenderParams with Eq::{equal, not_equal}

///|
pub extend ComplicationRenderParams with Hash::{hash_combine, hash}

///|
pub extend ComplicationRenderParams with Show::{output, to_string}

///|
pub impl @debug.Debug for ComplicationRenderParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComplicationRenderParams",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationRenderParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsComplicationRenderParams {
  fn as_complication_render_params(Self) -> ComplicationRenderParams
}

///|
pub impl IsComplicationRenderParams for ComplicationRenderParams with fn as_complication_render_params(
  self,
) {
  self
}

///|
pub extend ComplicationRenderParams with IsComplicationRenderParams::{
  as_complication_render_params,
}
