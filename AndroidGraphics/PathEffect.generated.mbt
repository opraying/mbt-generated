///|
/// PathEffect is the base class for objects in the Paint that affect the geometry of a drawing primitive before it is transformed by the canvas' matrix and drawn.
/// Docs: <https://developer.android.com/reference/android/graphics/PathEffect>
/// java: android.graphics.PathEffect
pub struct PathEffect(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PathEffect with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PathEffect with fn from_jobject(obj) {
  PathEffect(obj)
}

///|
pub impl @JniRuntime.JavaObject for PathEffect with fn static_class_name() {
  Some(b"android/graphics/PathEffect")
}

///|
pub impl Eq for PathEffect with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PathEffect with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PathEffect with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PathEffect with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PathEffect with Eq::{equal, not_equal}

///|
pub extend PathEffect with Hash::{hash_combine, hash}

///|
pub extend PathEffect with Show::{output, to_string}

///|
pub impl @debug.Debug for PathEffect with fn to_repr(self) {
  @debug.Repr::opaque_("PathEffect", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend PathEffect with @debug.Debug::{to_repr}

///|
pub(open) trait IsPathEffect {
  fn as_path_effect(Self) -> PathEffect
}

///|
pub impl IsPathEffect for PathEffect with fn as_path_effect(self) {
  self
}

///|
pub extend PathEffect with IsPathEffect::{as_path_effect}

///|
pub impl @JavaLang.IsObject for PathEffect with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PathEffect with @JavaLang.IsObject::{as_object}

///|
let m_path_effect__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PathEffect", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PathEffect#finalize()>
pub fn PathEffect::finalize(
  self : PathEffect,
) -> Unit raise @JniRuntime.JniError {
  m_path_effect__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_path_effect__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PathEffect", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PathEffect#PathEffect()>
pub fn PathEffect::new() -> PathEffect {
  let made = m_path_effect__new.invoke_new_0()
  match made {
    Some(obj) => PathEffect::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PathEffect::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PathEffect::cast(obj : T) -> PathEffect? {
  @JniRuntime.cast(obj.as_jobject())
}
