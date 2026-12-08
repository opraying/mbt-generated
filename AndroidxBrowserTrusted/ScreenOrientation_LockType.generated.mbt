///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/ScreenOrientation.LockType>
/// java: androidx.browser.trusted.ScreenOrientation$LockType
pub struct ScreenOrientation_LockType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ScreenOrientation_LockType with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ScreenOrientation_LockType with fn from_jobject(
  obj,
) {
  ScreenOrientation_LockType(obj)
}

///|
pub impl @JniRuntime.JavaObject for ScreenOrientation_LockType with fn static_class_name() {
  Some(b"androidx/browser/trusted/ScreenOrientation$LockType")
}

///|
pub impl Eq for ScreenOrientation_LockType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ScreenOrientation_LockType with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ScreenOrientation_LockType with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ScreenOrientation_LockType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ScreenOrientation_LockType with Eq::{equal, not_equal}

///|
pub extend ScreenOrientation_LockType with Hash::{hash_combine, hash}

///|
pub extend ScreenOrientation_LockType with Show::{output, to_string}

///|
pub impl @debug.Debug for ScreenOrientation_LockType with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ScreenOrientation_LockType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ScreenOrientation_LockType with @debug.Debug::{to_repr}

///|
pub(open) trait IsScreenOrientation_LockType {
  fn as_screen_orientation_lock_type(Self) -> ScreenOrientation_LockType
}

///|
pub impl IsScreenOrientation_LockType for ScreenOrientation_LockType with fn as_screen_orientation_lock_type(
  self,
) {
  self
}

///|
pub extend ScreenOrientation_LockType with IsScreenOrientation_LockType::{
  as_screen_orientation_lock_type,
}

///|
pub impl @JavaLang.IsObject for ScreenOrientation_LockType with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ScreenOrientation_LockType with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ScreenOrientation_LockType with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ScreenOrientation_LockType with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ScreenOrientation_LockType::cast(
  obj : T,
) -> ScreenOrientation_LockType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.browser.trusted.ScreenOrientation$LockType.annotationType`.
pub fn ScreenOrientation_LockType::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ScreenOrientation_LockType raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/browser/trusted/ScreenOrientation$LockType"],
    (__sig, _args) => {
      if __sig == "annotationType()Ljava/lang/Class;" {
        match annotation_type() {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  ScreenOrientation_LockType::from_jobject(__proxy)
}
