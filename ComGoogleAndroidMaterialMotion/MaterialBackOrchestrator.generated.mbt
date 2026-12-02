/// java: com.google.android.material.motion.MaterialBackOrchestrator
/// shell: name only
pub struct MaterialBackOrchestrator(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for MaterialBackOrchestrator with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for MaterialBackOrchestrator with from_jobject(obj) {
  MaterialBackOrchestrator(obj)
}

pub impl @JniRuntime.JavaObject for MaterialBackOrchestrator with static_class_name() {
  Some(b"com/google/android/material/motion/MaterialBackOrchestrator")
}

pub impl Eq for MaterialBackOrchestrator with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for MaterialBackOrchestrator with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for MaterialBackOrchestrator with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend MaterialBackOrchestrator with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend MaterialBackOrchestrator with Eq::{equal, not_equal}

pub extend MaterialBackOrchestrator with Hash::{hash_combine, hash}

pub extend MaterialBackOrchestrator with Show::{output, to_string}

pub impl @debug.Debug for MaterialBackOrchestrator with to_repr(self) {
  @debug.Repr::opaque_("MaterialBackOrchestrator", @debug.Repr::literal(self.0.to_string()))
}

pub extend MaterialBackOrchestrator with @debug.Debug::{to_repr}

pub(open) trait IsMaterialBackOrchestrator {
  as_material_back_orchestrator(Self) -> MaterialBackOrchestrator
}

pub impl IsMaterialBackOrchestrator for MaterialBackOrchestrator with as_material_back_orchestrator(self) {
  self
}

pub extend MaterialBackOrchestrator with IsMaterialBackOrchestrator::{as_material_back_orchestrator}

