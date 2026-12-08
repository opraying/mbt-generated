///|
/// java: android.opengl.EGLSurface
/// shell: name only
pub struct EGLSurface(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EGLSurface with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EGLSurface with fn from_jobject(obj) {
  EGLSurface(obj)
}

///|
pub impl @JniRuntime.JavaObject for EGLSurface with fn static_class_name() {
  Some(b"android/opengl/EGLSurface")
}

///|
pub impl Eq for EGLSurface with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EGLSurface with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EGLSurface with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EGLSurface with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EGLSurface with Eq::{equal, not_equal}

///|
pub extend EGLSurface with Hash::{hash_combine, hash}

///|
pub extend EGLSurface with Show::{output, to_string}

///|
pub impl @debug.Debug for EGLSurface with fn to_repr(self) {
  @debug.Repr::opaque_("EGLSurface", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend EGLSurface with @debug.Debug::{to_repr}

///|
pub(open) trait IsEGLSurface {
  fn as_egl_surface(Self) -> EGLSurface
}

///|
pub impl IsEGLSurface for EGLSurface with fn as_egl_surface(self) {
  self
}

///|
pub extend EGLSurface with IsEGLSurface::{as_egl_surface}

///|
pub impl IsEGLObjectHandle for EGLSurface with fn as_egl_object_handle(self) {
  EGLObjectHandle::from_jobject(self.0)
}

///|
pub extend EGLSurface with IsEGLObjectHandle::{as_egl_object_handle}
