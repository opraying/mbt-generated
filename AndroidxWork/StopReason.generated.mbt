///|
/// Docs: <https://developer.android.com/reference/androidx/work/StopReason>
/// java: androidx.work.StopReason
pub struct StopReason(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StopReason with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StopReason with fn from_jobject(obj) {
  StopReason(obj)
}

///|
pub impl @JniRuntime.JavaObject for StopReason with fn static_class_name() {
  Some(b"androidx/work/StopReason")
}

///|
pub impl Eq for StopReason with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StopReason with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StopReason with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StopReason with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StopReason with Eq::{equal, not_equal}

///|
pub extend StopReason with Hash::{hash_combine, hash}

///|
pub extend StopReason with Show::{output, to_string}

///|
pub impl @debug.Debug for StopReason with fn to_repr(self) {
  @debug.Repr::opaque_("StopReason", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend StopReason with @debug.Debug::{to_repr}

///|
pub(open) trait IsStopReason {
  fn as_stop_reason(Self) -> StopReason
}

///|
pub impl IsStopReason for StopReason with fn as_stop_reason(self) {
  self
}

///|
pub extend StopReason with IsStopReason::{as_stop_reason}

///|
pub impl @JavaLang.IsObject for StopReason with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StopReason with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for StopReason with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend StopReason with @JavaLangAnnotation.IsAnnotation::{as_annotation}

///|
pub fn[T : @JniRuntime.JavaObject] StopReason::cast(obj : T) -> StopReason? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.work.StopReason.annotationType`.
pub fn StopReason::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> StopReason raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"androidx/work/StopReason"], (
    __sig,
    _args,
  ) => {
    if __sig == "annotationType()Ljava/lang/Class;" {
      match annotation_type() {
        None => None
        Some(__v) => Some(__v.as_jobject())
      }
    } else {
      None
    }
  })
  StopReason::from_jobject(__proxy)
}
