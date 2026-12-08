///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsCallback.NavigationEvent>
/// java: androidx.browser.customtabs.CustomTabsCallback$NavigationEvent
pub struct CustomTabsCallback_NavigationEvent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CustomTabsCallback_NavigationEvent with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsCallback_NavigationEvent with fn from_jobject(
  obj,
) {
  CustomTabsCallback_NavigationEvent(obj)
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsCallback_NavigationEvent with fn static_class_name() {
  Some(b"androidx/browser/customtabs/CustomTabsCallback$NavigationEvent")
}

///|
pub impl Eq for CustomTabsCallback_NavigationEvent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CustomTabsCallback_NavigationEvent with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CustomTabsCallback_NavigationEvent with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CustomTabsCallback_NavigationEvent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CustomTabsCallback_NavigationEvent with Eq::{equal, not_equal}

///|
pub extend CustomTabsCallback_NavigationEvent with Hash::{hash_combine, hash}

///|
pub extend CustomTabsCallback_NavigationEvent with Show::{output, to_string}

///|
pub impl @debug.Debug for CustomTabsCallback_NavigationEvent with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CustomTabsCallback_NavigationEvent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CustomTabsCallback_NavigationEvent with @debug.Debug::{to_repr}

///|
pub(open) trait IsCustomTabsCallback_NavigationEvent {
  fn as_custom_tabs_callback_navigation_event(Self) -> CustomTabsCallback_NavigationEvent
}

///|
pub impl IsCustomTabsCallback_NavigationEvent for CustomTabsCallback_NavigationEvent with fn as_custom_tabs_callback_navigation_event(
  self,
) {
  self
}

///|
pub extend CustomTabsCallback_NavigationEvent with IsCustomTabsCallback_NavigationEvent::{
  as_custom_tabs_callback_navigation_event,
}

///|
pub impl @JavaLang.IsObject for CustomTabsCallback_NavigationEvent with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CustomTabsCallback_NavigationEvent with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for CustomTabsCallback_NavigationEvent with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend CustomTabsCallback_NavigationEvent with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] CustomTabsCallback_NavigationEvent::cast(
  obj : T,
) -> CustomTabsCallback_NavigationEvent? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.browser.customtabs.CustomTabsCallback$NavigationEvent.annotationType`.
pub fn CustomTabsCallback_NavigationEvent::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> CustomTabsCallback_NavigationEvent raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/browser/customtabs/CustomTabsCallback$NavigationEvent"],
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
  CustomTabsCallback_NavigationEvent::from_jobject(__proxy)
}
