///|
/// java: android.transition.Scene
/// shell: name only
pub struct Scene(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Scene with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Scene with fn from_jobject(obj) {
  Scene(obj)
}

///|
pub impl @JniRuntime.JavaObject for Scene with fn static_class_name() {
  Some(b"android/transition/Scene")
}

///|
pub impl Eq for Scene with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Scene with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Scene with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Scene with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Scene with Eq::{equal, not_equal}

///|
pub extend Scene with Hash::{hash_combine, hash}

///|
pub extend Scene with Show::{output, to_string}

///|
pub impl @debug.Debug for Scene with fn to_repr(self) {
  @debug.Repr::opaque_("Scene", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Scene with @debug.Debug::{to_repr}

///|
pub(open) trait IsScene {
  fn as_scene(Self) -> Scene
}

///|
pub impl IsScene for Scene with fn as_scene(self) {
  self
}

///|
pub extend Scene with IsScene::{as_scene}
