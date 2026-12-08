///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar.Duration>
/// java: com.google.android.material.snackbar.BaseTransientBottomBar$Duration
pub struct BaseTransientBottomBar_Duration(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BaseTransientBottomBar_Duration with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BaseTransientBottomBar_Duration with fn from_jobject(
  obj,
) {
  BaseTransientBottomBar_Duration(obj)
}

///|
pub impl @JniRuntime.JavaObject for BaseTransientBottomBar_Duration with fn static_class_name() {
  Some(b"com/google/android/material/snackbar/BaseTransientBottomBar$Duration")
}

///|
pub impl Eq for BaseTransientBottomBar_Duration with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BaseTransientBottomBar_Duration with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BaseTransientBottomBar_Duration with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BaseTransientBottomBar_Duration with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BaseTransientBottomBar_Duration with Eq::{equal, not_equal}

///|
pub extend BaseTransientBottomBar_Duration with Hash::{hash_combine, hash}

///|
pub extend BaseTransientBottomBar_Duration with Show::{output, to_string}

///|
pub impl @debug.Debug for BaseTransientBottomBar_Duration with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BaseTransientBottomBar_Duration",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BaseTransientBottomBar_Duration with @debug.Debug::{to_repr}

///|
pub(open) trait IsBaseTransientBottomBar_Duration {
  fn as_base_transient_bottom_bar_duration(Self) -> BaseTransientBottomBar_Duration
}

///|
pub impl IsBaseTransientBottomBar_Duration for BaseTransientBottomBar_Duration with fn as_base_transient_bottom_bar_duration(
  self,
) {
  self
}

///|
pub extend BaseTransientBottomBar_Duration with IsBaseTransientBottomBar_Duration::{
  as_base_transient_bottom_bar_duration,
}

///|
pub impl @JavaLang.IsObject for BaseTransientBottomBar_Duration with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BaseTransientBottomBar_Duration with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for BaseTransientBottomBar_Duration with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend BaseTransientBottomBar_Duration with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] BaseTransientBottomBar_Duration::cast(
  obj : T,
) -> BaseTransientBottomBar_Duration? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `com.google.android.material.snackbar.BaseTransientBottomBar$Duration.annotationType`.
pub fn BaseTransientBottomBar_Duration::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> BaseTransientBottomBar_Duration raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"com/google/android/material/snackbar/BaseTransientBottomBar$Duration"],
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
  BaseTransientBottomBar_Duration::from_jobject(__proxy)
}
