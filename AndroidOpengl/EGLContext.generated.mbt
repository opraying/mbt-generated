///|
/// java: android.opengl.EGLContext
/// shell: name only
pub struct EGLContext(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EGLContext with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EGLContext with fn from_jobject(obj) {
  EGLContext(obj)
}

///|
pub impl @JniRuntime.JavaObject for EGLContext with fn static_class_name() {
  Some(b"android/opengl/EGLContext")
}

///|
pub impl Eq for EGLContext with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EGLContext with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EGLContext with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EGLContext with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EGLContext with Eq::{equal, not_equal}

///|
pub extend EGLContext with Hash::{hash_combine, hash}

///|
pub extend EGLContext with Show::{output, to_string}

///|
pub impl @debug.Debug for EGLContext with fn to_repr(self) {
  @debug.Repr::opaque_("EGLContext", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend EGLContext with @debug.Debug::{to_repr}

///|
pub(open) trait IsEGLContext {
  fn as_egl_context(Self) -> EGLContext
}

///|
pub impl IsEGLContext for EGLContext with fn as_egl_context(self) {
  self
}

///|
pub extend EGLContext with IsEGLContext::{as_egl_context}

///|
pub impl IsEGLObjectHandle for EGLContext with fn as_egl_object_handle(self) {
  EGLObjectHandle::from_jobject(self.0)
}

///|
pub extend EGLContext with IsEGLObjectHandle::{as_egl_object_handle}
