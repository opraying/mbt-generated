/// java: android.transition.Scene
/// shell: name only
pub struct Scene(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Scene with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Scene with from_jobject(obj) {
  Scene(obj)
}

pub impl @JniRuntime.JavaObject for Scene with static_class_name() {
  Some(b"android/transition/Scene")
}

pub impl Eq for Scene with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Scene with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Scene with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Scene with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Scene with Eq::{equal, not_equal}

pub extend Scene with Hash::{hash_combine, hash}

pub extend Scene with Show::{output, to_string}

pub impl @debug.Debug for Scene with to_repr(self) {
  @debug.Repr::opaque_("Scene", @debug.Repr::literal(self.0.to_string()))
}

pub extend Scene with @debug.Debug::{to_repr}

pub(open) trait IsScene {
  as_scene(Self) -> Scene
}

pub impl IsScene for Scene with as_scene(self) {
  self
}

pub extend Scene with IsScene::{as_scene}

