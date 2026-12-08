///|
/// java: com.google.android.material.motion.MaterialBackOrchestrator
/// shell: name only
pub struct MaterialBackOrchestrator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MaterialBackOrchestrator with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MaterialBackOrchestrator with fn from_jobject(
  obj,
) {
  MaterialBackOrchestrator(obj)
}

///|
pub impl @JniRuntime.JavaObject for MaterialBackOrchestrator with fn static_class_name() {
  Some(b"com/google/android/material/motion/MaterialBackOrchestrator")
}

///|
pub impl Eq for MaterialBackOrchestrator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MaterialBackOrchestrator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MaterialBackOrchestrator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MaterialBackOrchestrator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MaterialBackOrchestrator with Eq::{equal, not_equal}

///|
pub extend MaterialBackOrchestrator with Hash::{hash_combine, hash}

///|
pub extend MaterialBackOrchestrator with Show::{output, to_string}

///|
pub impl @debug.Debug for MaterialBackOrchestrator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MaterialBackOrchestrator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MaterialBackOrchestrator with @debug.Debug::{to_repr}

///|
pub(open) trait IsMaterialBackOrchestrator {
  fn as_material_back_orchestrator(Self) -> MaterialBackOrchestrator
}

///|
pub impl IsMaterialBackOrchestrator for MaterialBackOrchestrator with fn as_material_back_orchestrator(
  self,
) {
  self
}

///|
pub extend MaterialBackOrchestrator with IsMaterialBackOrchestrator::{
  as_material_back_orchestrator,
}
