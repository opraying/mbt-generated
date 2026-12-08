///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/ExperimentalPendingSession>
/// java: androidx.browser.customtabs.ExperimentalPendingSession
pub struct ExperimentalPendingSession(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ExperimentalPendingSession with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ExperimentalPendingSession with fn from_jobject(
  obj,
) {
  ExperimentalPendingSession(obj)
}

///|
pub impl @JniRuntime.JavaObject for ExperimentalPendingSession with fn static_class_name() {
  Some(b"androidx/browser/customtabs/ExperimentalPendingSession")
}

///|
pub impl Eq for ExperimentalPendingSession with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ExperimentalPendingSession with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ExperimentalPendingSession with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ExperimentalPendingSession with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ExperimentalPendingSession with Eq::{equal, not_equal}

///|
pub extend ExperimentalPendingSession with Hash::{hash_combine, hash}

///|
pub extend ExperimentalPendingSession with Show::{output, to_string}

///|
pub impl @debug.Debug for ExperimentalPendingSession with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ExperimentalPendingSession",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ExperimentalPendingSession with @debug.Debug::{to_repr}

///|
pub(open) trait IsExperimentalPendingSession {
  fn as_experimental_pending_session(Self) -> ExperimentalPendingSession
}

///|
pub impl IsExperimentalPendingSession for ExperimentalPendingSession with fn as_experimental_pending_session(
  self,
) {
  self
}

///|
pub extend ExperimentalPendingSession with IsExperimentalPendingSession::{
  as_experimental_pending_session,
}

///|
pub impl @JavaLang.IsObject for ExperimentalPendingSession with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ExperimentalPendingSession with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ExperimentalPendingSession with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ExperimentalPendingSession with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ExperimentalPendingSession::cast(
  obj : T,
) -> ExperimentalPendingSession? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.browser.customtabs.ExperimentalPendingSession.annotationType`.
pub fn ExperimentalPendingSession::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ExperimentalPendingSession raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/browser/customtabs/ExperimentalPendingSession"],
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
  ExperimentalPendingSession::from_jobject(__proxy)
}
