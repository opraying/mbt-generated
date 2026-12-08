///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.ShareState>
/// java: androidx.browser.customtabs.CustomTabsIntent$ShareState
pub struct CustomTabsIntent_ShareState(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CustomTabsIntent_ShareState with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsIntent_ShareState with fn from_jobject(
  obj,
) {
  CustomTabsIntent_ShareState(obj)
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsIntent_ShareState with fn static_class_name() {
  Some(b"androidx/browser/customtabs/CustomTabsIntent$ShareState")
}

///|
pub impl Eq for CustomTabsIntent_ShareState with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CustomTabsIntent_ShareState with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CustomTabsIntent_ShareState with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CustomTabsIntent_ShareState with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CustomTabsIntent_ShareState with Eq::{equal, not_equal}

///|
pub extend CustomTabsIntent_ShareState with Hash::{hash_combine, hash}

///|
pub extend CustomTabsIntent_ShareState with Show::{output, to_string}

///|
pub impl @debug.Debug for CustomTabsIntent_ShareState with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CustomTabsIntent_ShareState",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CustomTabsIntent_ShareState with @debug.Debug::{to_repr}

///|
pub(open) trait IsCustomTabsIntent_ShareState {
  fn as_custom_tabs_intent_share_state(Self) -> CustomTabsIntent_ShareState
}

///|
pub impl IsCustomTabsIntent_ShareState for CustomTabsIntent_ShareState with fn as_custom_tabs_intent_share_state(
  self,
) {
  self
}

///|
pub extend CustomTabsIntent_ShareState with IsCustomTabsIntent_ShareState::{
  as_custom_tabs_intent_share_state,
}

///|
pub impl @JavaLang.IsObject for CustomTabsIntent_ShareState with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CustomTabsIntent_ShareState with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for CustomTabsIntent_ShareState with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend CustomTabsIntent_ShareState with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] CustomTabsIntent_ShareState::cast(
  obj : T,
) -> CustomTabsIntent_ShareState? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.browser.customtabs.CustomTabsIntent$ShareState.annotationType`.
pub fn CustomTabsIntent_ShareState::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> CustomTabsIntent_ShareState raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/browser/customtabs/CustomTabsIntent$ShareState"],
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
  CustomTabsIntent_ShareState::from_jobject(__proxy)
}
