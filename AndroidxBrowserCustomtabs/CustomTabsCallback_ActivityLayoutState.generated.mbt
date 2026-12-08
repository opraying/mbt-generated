///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsCallback.ActivityLayoutState>
/// java: androidx.browser.customtabs.CustomTabsCallback$ActivityLayoutState
pub struct CustomTabsCallback_ActivityLayoutState(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CustomTabsCallback_ActivityLayoutState with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsCallback_ActivityLayoutState with fn from_jobject(
  obj,
) {
  CustomTabsCallback_ActivityLayoutState(obj)
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsCallback_ActivityLayoutState with fn static_class_name() {
  Some(b"androidx/browser/customtabs/CustomTabsCallback$ActivityLayoutState")
}

///|
pub impl Eq for CustomTabsCallback_ActivityLayoutState with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for CustomTabsCallback_ActivityLayoutState with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CustomTabsCallback_ActivityLayoutState with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CustomTabsCallback_ActivityLayoutState with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CustomTabsCallback_ActivityLayoutState with Eq::{equal, not_equal}

///|
pub extend CustomTabsCallback_ActivityLayoutState with Hash::{
  hash_combine,
  hash,
}

///|
pub extend CustomTabsCallback_ActivityLayoutState with Show::{output, to_string}

///|
pub impl @debug.Debug for CustomTabsCallback_ActivityLayoutState with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CustomTabsCallback_ActivityLayoutState",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CustomTabsCallback_ActivityLayoutState with @debug.Debug::{to_repr}

///|
pub(open) trait IsCustomTabsCallback_ActivityLayoutState {
  fn as_custom_tabs_callback_activity_layout_state(Self) -> CustomTabsCallback_ActivityLayoutState
}

///|
pub impl IsCustomTabsCallback_ActivityLayoutState for CustomTabsCallback_ActivityLayoutState with fn as_custom_tabs_callback_activity_layout_state(
  self,
) {
  self
}

///|
pub extend CustomTabsCallback_ActivityLayoutState with IsCustomTabsCallback_ActivityLayoutState::{
  as_custom_tabs_callback_activity_layout_state,
}

///|
pub impl @JavaLang.IsObject for CustomTabsCallback_ActivityLayoutState with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CustomTabsCallback_ActivityLayoutState with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for CustomTabsCallback_ActivityLayoutState with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend CustomTabsCallback_ActivityLayoutState with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] CustomTabsCallback_ActivityLayoutState::cast(
  obj : T,
) -> CustomTabsCallback_ActivityLayoutState? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.browser.customtabs.CustomTabsCallback$ActivityLayoutState.annotationType`.
pub fn CustomTabsCallback_ActivityLayoutState::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> CustomTabsCallback_ActivityLayoutState raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/browser/customtabs/CustomTabsCallback$ActivityLayoutState"],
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
  CustomTabsCallback_ActivityLayoutState::from_jobject(__proxy)
}
