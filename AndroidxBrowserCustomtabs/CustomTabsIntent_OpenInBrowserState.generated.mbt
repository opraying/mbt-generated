///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.OpenInBrowserState>
/// java: androidx.browser.customtabs.CustomTabsIntent$OpenInBrowserState
pub struct CustomTabsIntent_OpenInBrowserState(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CustomTabsIntent_OpenInBrowserState with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsIntent_OpenInBrowserState with fn from_jobject(
  obj,
) {
  CustomTabsIntent_OpenInBrowserState(obj)
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsIntent_OpenInBrowserState with fn static_class_name() {
  Some(b"androidx/browser/customtabs/CustomTabsIntent$OpenInBrowserState")
}

///|
pub impl Eq for CustomTabsIntent_OpenInBrowserState with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CustomTabsIntent_OpenInBrowserState with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CustomTabsIntent_OpenInBrowserState with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CustomTabsIntent_OpenInBrowserState with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CustomTabsIntent_OpenInBrowserState with Eq::{equal, not_equal}

///|
pub extend CustomTabsIntent_OpenInBrowserState with Hash::{hash_combine, hash}

///|
pub extend CustomTabsIntent_OpenInBrowserState with Show::{output, to_string}

///|
pub impl @debug.Debug for CustomTabsIntent_OpenInBrowserState with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CustomTabsIntent_OpenInBrowserState",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CustomTabsIntent_OpenInBrowserState with @debug.Debug::{to_repr}

///|
pub(open) trait IsCustomTabsIntent_OpenInBrowserState {
  fn as_custom_tabs_intent_open_in_browser_state(Self) -> CustomTabsIntent_OpenInBrowserState
}

///|
pub impl IsCustomTabsIntent_OpenInBrowserState for CustomTabsIntent_OpenInBrowserState with fn as_custom_tabs_intent_open_in_browser_state(
  self,
) {
  self
}

///|
pub extend CustomTabsIntent_OpenInBrowserState with IsCustomTabsIntent_OpenInBrowserState::{
  as_custom_tabs_intent_open_in_browser_state,
}

///|
pub impl @JavaLang.IsObject for CustomTabsIntent_OpenInBrowserState with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CustomTabsIntent_OpenInBrowserState with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for CustomTabsIntent_OpenInBrowserState with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend CustomTabsIntent_OpenInBrowserState with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] CustomTabsIntent_OpenInBrowserState::cast(
  obj : T,
) -> CustomTabsIntent_OpenInBrowserState? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.browser.customtabs.CustomTabsIntent$OpenInBrowserState.annotationType`.
pub fn CustomTabsIntent_OpenInBrowserState::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> CustomTabsIntent_OpenInBrowserState raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/browser/customtabs/CustomTabsIntent$OpenInBrowserState"],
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
  CustomTabsIntent_OpenInBrowserState::from_jobject(__proxy)
}
