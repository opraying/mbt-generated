/// java: android.opengl.EGLObjectHandle
/// shell: name only
pub struct EGLObjectHandle(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for EGLObjectHandle with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for EGLObjectHandle with from_jobject(obj) {
  EGLObjectHandle(obj)
}

pub impl @JniRuntime.JavaObject for EGLObjectHandle with static_class_name() {
  Some(b"android/opengl/EGLObjectHandle")
}

pub impl Eq for EGLObjectHandle with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for EGLObjectHandle with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for EGLObjectHandle with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend EGLObjectHandle with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend EGLObjectHandle with Eq::{equal, not_equal}

pub extend EGLObjectHandle with Hash::{hash_combine, hash}

pub extend EGLObjectHandle with Show::{output, to_string}

pub impl @debug.Debug for EGLObjectHandle with to_repr(self) {
  @debug.Repr::opaque_("EGLObjectHandle", @debug.Repr::literal(self.0.to_string()))
}

pub extend EGLObjectHandle with @debug.Debug::{to_repr}

pub(open) trait IsEGLObjectHandle {
  as_egl_object_handle(Self) -> EGLObjectHandle
}

pub impl IsEGLObjectHandle for EGLObjectHandle with as_egl_object_handle(self) {
  self
}

pub extend EGLObjectHandle with IsEGLObjectHandle::{as_egl_object_handle}

