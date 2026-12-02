/// java: com.google.android.material.motion.MaterialBackHandler
/// shell: name only
pub struct MaterialBackHandler(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for MaterialBackHandler with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for MaterialBackHandler with from_jobject(obj) {
  MaterialBackHandler(obj)
}

pub impl @JniRuntime.JavaObject for MaterialBackHandler with static_class_name() {
  Some(b"com/google/android/material/motion/MaterialBackHandler")
}

pub impl Eq for MaterialBackHandler with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for MaterialBackHandler with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for MaterialBackHandler with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend MaterialBackHandler with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend MaterialBackHandler with Eq::{equal, not_equal}

pub extend MaterialBackHandler with Hash::{hash_combine, hash}

pub extend MaterialBackHandler with Show::{output, to_string}

pub impl @debug.Debug for MaterialBackHandler with to_repr(self) {
  @debug.Repr::opaque_("MaterialBackHandler", @debug.Repr::literal(self.0.to_string()))
}

pub extend MaterialBackHandler with @debug.Debug::{to_repr}

pub(open) trait IsMaterialBackHandler {
  as_material_back_handler(Self) -> MaterialBackHandler
}

pub impl IsMaterialBackHandler for MaterialBackHandler with as_material_back_handler(self) {
  self
}

pub extend MaterialBackHandler with IsMaterialBackHandler::{as_material_back_handler}

