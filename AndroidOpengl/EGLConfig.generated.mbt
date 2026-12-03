/// java: android.opengl.EGLConfig
/// shell: name only
pub struct EGLConfig(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for EGLConfig with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for EGLConfig with from_jobject(obj) {
  EGLConfig(obj)
}

pub impl @JniRuntime.JavaObject for EGLConfig with static_class_name() {
  Some(b"android/opengl/EGLConfig")
}

pub impl Eq for EGLConfig with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for EGLConfig with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for EGLConfig with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend EGLConfig with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend EGLConfig with Eq::{equal, not_equal}

pub extend EGLConfig with Hash::{hash_combine, hash}

pub extend EGLConfig with Show::{output, to_string}

pub impl @debug.Debug for EGLConfig with to_repr(self) {
  @debug.Repr::opaque_("EGLConfig", @debug.Repr::literal(self.0.to_string()))
}

pub extend EGLConfig with @debug.Debug::{to_repr}

pub(open) trait IsEGLConfig {
  as_egl_config(Self) -> EGLConfig
}

pub impl IsEGLConfig for EGLConfig with as_egl_config(self) {
  self
}

pub extend EGLConfig with IsEGLConfig::{as_egl_config}

pub impl IsEGLObjectHandle for EGLConfig with as_egl_object_handle(self) {
  EGLObjectHandle::from_jobject(self.0)
}

pub extend EGLConfig with IsEGLObjectHandle::{as_egl_object_handle}

