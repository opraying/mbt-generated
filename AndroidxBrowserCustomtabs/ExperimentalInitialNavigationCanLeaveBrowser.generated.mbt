///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/ExperimentalInitialNavigationCanLeaveBrowser>
/// java: androidx.browser.customtabs.ExperimentalInitialNavigationCanLeaveBrowser
pub struct ExperimentalInitialNavigationCanLeaveBrowser(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ExperimentalInitialNavigationCanLeaveBrowser with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ExperimentalInitialNavigationCanLeaveBrowser with fn from_jobject(
  obj,
) {
  ExperimentalInitialNavigationCanLeaveBrowser(obj)
}

///|
pub impl @JniRuntime.JavaObject for ExperimentalInitialNavigationCanLeaveBrowser with fn static_class_name() {
  Some(
    b"androidx/browser/customtabs/ExperimentalInitialNavigationCanLeaveBrowser",
  )
}

///|
pub impl Eq for ExperimentalInitialNavigationCanLeaveBrowser with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ExperimentalInitialNavigationCanLeaveBrowser with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ExperimentalInitialNavigationCanLeaveBrowser with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ExperimentalInitialNavigationCanLeaveBrowser with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ExperimentalInitialNavigationCanLeaveBrowser with Eq::{
  equal,
  not_equal,
}

///|
pub extend ExperimentalInitialNavigationCanLeaveBrowser with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ExperimentalInitialNavigationCanLeaveBrowser with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ExperimentalInitialNavigationCanLeaveBrowser with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ExperimentalInitialNavigationCanLeaveBrowser",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ExperimentalInitialNavigationCanLeaveBrowser with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsExperimentalInitialNavigationCanLeaveBrowser {
  fn as_experimental_initial_navigation_can_leave_browser(Self) -> ExperimentalInitialNavigationCanLeaveBrowser
}

///|
pub impl IsExperimentalInitialNavigationCanLeaveBrowser for ExperimentalInitialNavigationCanLeaveBrowser with fn as_experimental_initial_navigation_can_leave_browser(
  self,
) {
  self
}

///|
pub extend ExperimentalInitialNavigationCanLeaveBrowser with IsExperimentalInitialNavigationCanLeaveBrowser::{
  as_experimental_initial_navigation_can_leave_browser,
}

///|
pub impl @JavaLang.IsObject for ExperimentalInitialNavigationCanLeaveBrowser with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ExperimentalInitialNavigationCanLeaveBrowser with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ExperimentalInitialNavigationCanLeaveBrowser with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ExperimentalInitialNavigationCanLeaveBrowser with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ExperimentalInitialNavigationCanLeaveBrowser::cast(
  obj : T,
) -> ExperimentalInitialNavigationCanLeaveBrowser? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.browser.customtabs.ExperimentalInitialNavigationCanLeaveBrowser.annotationType`.
pub fn ExperimentalInitialNavigationCanLeaveBrowser::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ExperimentalInitialNavigationCanLeaveBrowser raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"androidx/browser/customtabs/ExperimentalInitialNavigationCanLeaveBrowser",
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
  ExperimentalInitialNavigationCanLeaveBrowser::from_jobject(__proxy)
}
