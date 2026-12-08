///|
/// java: android.opengl.EGLDisplay
/// shell: name only
pub struct EGLDisplay(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EGLDisplay with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EGLDisplay with fn from_jobject(obj) {
  EGLDisplay(obj)
}

///|
pub impl @JniRuntime.JavaObject for EGLDisplay with fn static_class_name() {
  Some(b"android/opengl/EGLDisplay")
}

///|
pub impl Eq for EGLDisplay with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EGLDisplay with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EGLDisplay with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EGLDisplay with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EGLDisplay with Eq::{equal, not_equal}

///|
pub extend EGLDisplay with Hash::{hash_combine, hash}

///|
pub extend EGLDisplay with Show::{output, to_string}

///|
pub impl @debug.Debug for EGLDisplay with fn to_repr(self) {
  @debug.Repr::opaque_("EGLDisplay", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend EGLDisplay with @debug.Debug::{to_repr}

///|
pub(open) trait IsEGLDisplay {
  fn as_egl_display(Self) -> EGLDisplay
}

///|
pub impl IsEGLDisplay for EGLDisplay with fn as_egl_display(self) {
  self
}

///|
pub extend EGLDisplay with IsEGLDisplay::{as_egl_display}

///|
pub impl IsEGLObjectHandle for EGLDisplay with fn as_egl_object_handle(self) {
  EGLObjectHandle::from_jobject(self.0)
}

///|
pub extend EGLDisplay with IsEGLObjectHandle::{as_egl_object_handle}
