///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar.BaseCallback.DismissEvent>
/// java: com.google.android.material.snackbar.BaseTransientBottomBar$BaseCallback$DismissEvent
pub struct BaseTransientBottomBar_BaseCallback_DismissEvent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BaseTransientBottomBar_BaseCallback_DismissEvent with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BaseTransientBottomBar_BaseCallback_DismissEvent with fn from_jobject(
  obj,
) {
  BaseTransientBottomBar_BaseCallback_DismissEvent(obj)
}

///|
pub impl @JniRuntime.JavaObject for BaseTransientBottomBar_BaseCallback_DismissEvent with fn static_class_name() {
  Some(
    b"com/google/android/material/snackbar/BaseTransientBottomBar$BaseCallback$DismissEvent",
  )
}

///|
pub impl Eq for BaseTransientBottomBar_BaseCallback_DismissEvent with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for BaseTransientBottomBar_BaseCallback_DismissEvent with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BaseTransientBottomBar_BaseCallback_DismissEvent with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BaseTransientBottomBar_BaseCallback_DismissEvent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BaseTransientBottomBar_BaseCallback_DismissEvent with Eq::{
  equal,
  not_equal,
}

///|
pub extend BaseTransientBottomBar_BaseCallback_DismissEvent with Hash::{
  hash_combine,
  hash,
}

///|
pub extend BaseTransientBottomBar_BaseCallback_DismissEvent with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for BaseTransientBottomBar_BaseCallback_DismissEvent with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "BaseTransientBottomBar_BaseCallback_DismissEvent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BaseTransientBottomBar_BaseCallback_DismissEvent with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsBaseTransientBottomBar_BaseCallback_DismissEvent {
  fn as_base_transient_bottom_bar_base_callback_dismiss_event(Self) -> BaseTransientBottomBar_BaseCallback_DismissEvent
}

///|
pub impl IsBaseTransientBottomBar_BaseCallback_DismissEvent for BaseTransientBottomBar_BaseCallback_DismissEvent with fn as_base_transient_bottom_bar_base_callback_dismiss_event(
  self,
) {
  self
}

///|
pub extend BaseTransientBottomBar_BaseCallback_DismissEvent with IsBaseTransientBottomBar_BaseCallback_DismissEvent::{
  as_base_transient_bottom_bar_base_callback_dismiss_event,
}

///|
pub impl @JavaLang.IsObject for BaseTransientBottomBar_BaseCallback_DismissEvent with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BaseTransientBottomBar_BaseCallback_DismissEvent with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for BaseTransientBottomBar_BaseCallback_DismissEvent with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend BaseTransientBottomBar_BaseCallback_DismissEvent with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] BaseTransientBottomBar_BaseCallback_DismissEvent::cast(
  obj : T,
) -> BaseTransientBottomBar_BaseCallback_DismissEvent? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `com.google.android.material.snackbar.BaseTransientBottomBar$BaseCallback$DismissEvent.annotationType`.
pub fn BaseTransientBottomBar_BaseCallback_DismissEvent::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> BaseTransientBottomBar_BaseCallback_DismissEvent raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"com/google/android/material/snackbar/BaseTransientBottomBar$BaseCallback$DismissEvent",
    ],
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
  BaseTransientBottomBar_BaseCallback_DismissEvent::from_jobject(__proxy)
}
