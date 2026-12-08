///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/PredictiveBackControl>
/// java: androidx.fragment.app.PredictiveBackControl
pub struct PredictiveBackControl(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PredictiveBackControl with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PredictiveBackControl with fn from_jobject(
  obj,
) {
  PredictiveBackControl(obj)
}

///|
pub impl @JniRuntime.JavaObject for PredictiveBackControl with fn static_class_name() {
  Some(b"androidx/fragment/app/PredictiveBackControl")
}

///|
pub impl Eq for PredictiveBackControl with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PredictiveBackControl with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PredictiveBackControl with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PredictiveBackControl with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PredictiveBackControl with Eq::{equal, not_equal}

///|
pub extend PredictiveBackControl with Hash::{hash_combine, hash}

///|
pub extend PredictiveBackControl with Show::{output, to_string}

///|
pub impl @debug.Debug for PredictiveBackControl with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PredictiveBackControl",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PredictiveBackControl with @debug.Debug::{to_repr}

///|
pub(open) trait IsPredictiveBackControl {
  fn as_predictive_back_control(Self) -> PredictiveBackControl
}

///|
pub impl IsPredictiveBackControl for PredictiveBackControl with fn as_predictive_back_control(
  self,
) {
  self
}

///|
pub extend PredictiveBackControl with IsPredictiveBackControl::{
  as_predictive_back_control,
}

///|
pub impl @JavaLang.IsObject for PredictiveBackControl with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PredictiveBackControl with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for PredictiveBackControl with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend PredictiveBackControl with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] PredictiveBackControl::cast(
  obj : T,
) -> PredictiveBackControl? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.fragment.app.PredictiveBackControl.annotationType`.
pub fn PredictiveBackControl::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> PredictiveBackControl raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/fragment/app/PredictiveBackControl"],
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
  PredictiveBackControl::from_jobject(__proxy)
}
