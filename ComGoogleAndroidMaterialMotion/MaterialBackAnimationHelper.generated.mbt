/// java: com.google.android.material.motion.MaterialBackAnimationHelper
/// shell: name only
pub struct MaterialBackAnimationHelper[V](@JniRuntime.JObject)

pub impl[V] @JniRuntime.JavaObject for MaterialBackAnimationHelper[V] with as_jobject(self) {
  self.0
}

pub impl[V] @JniRuntime.JavaObject for MaterialBackAnimationHelper[V] with from_jobject(obj) {
  MaterialBackAnimationHelper(obj)
}

pub impl[V] @JniRuntime.JavaObject for MaterialBackAnimationHelper[V] with static_class_name() {
  Some(b"com/google/android/material/motion/MaterialBackAnimationHelper")
}

pub impl[V] Eq for MaterialBackAnimationHelper[V] with equal(self, other) {
  self.0 == other.0
}

pub impl[V] Hash for MaterialBackAnimationHelper[V] with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl[V] Show for MaterialBackAnimationHelper[V] with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend MaterialBackAnimationHelper with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend MaterialBackAnimationHelper with Eq::{equal, not_equal}

pub extend MaterialBackAnimationHelper with Hash::{hash_combine, hash}

pub extend MaterialBackAnimationHelper with Show::{output, to_string}

pub impl[V] @debug.Debug for MaterialBackAnimationHelper[V] with to_repr(self) {
  @debug.Repr::opaque_("MaterialBackAnimationHelper", @debug.Repr::literal(self.0.to_string()))
}

pub extend MaterialBackAnimationHelper with @debug.Debug::{to_repr}

pub(open) trait IsMaterialBackAnimationHelper {
  as_material_back_animation_helper(Self) -> MaterialBackAnimationHelper[@JniRuntime.JObject]
}

pub impl[V] IsMaterialBackAnimationHelper for MaterialBackAnimationHelper[V] with as_material_back_animation_helper(self) {
  MaterialBackAnimationHelper::from_jobject(self.0)
}

pub extend MaterialBackAnimationHelper with IsMaterialBackAnimationHelper::{as_material_back_animation_helper}

