///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.TabIndicatorAnimationMode>
/// java: com.google.android.material.tabs.TabLayout$TabIndicatorAnimationMode
pub struct TabLayout_TabIndicatorAnimationMode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TabLayout_TabIndicatorAnimationMode with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TabLayout_TabIndicatorAnimationMode with fn from_jobject(
  obj,
) {
  TabLayout_TabIndicatorAnimationMode(obj)
}

///|
pub impl @JniRuntime.JavaObject for TabLayout_TabIndicatorAnimationMode with fn static_class_name() {
  Some(b"com/google/android/material/tabs/TabLayout$TabIndicatorAnimationMode")
}

///|
pub impl Eq for TabLayout_TabIndicatorAnimationMode with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TabLayout_TabIndicatorAnimationMode with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TabLayout_TabIndicatorAnimationMode with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TabLayout_TabIndicatorAnimationMode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TabLayout_TabIndicatorAnimationMode with Eq::{equal, not_equal}

///|
pub extend TabLayout_TabIndicatorAnimationMode with Hash::{hash_combine, hash}

///|
pub extend TabLayout_TabIndicatorAnimationMode with Show::{output, to_string}

///|
pub impl @debug.Debug for TabLayout_TabIndicatorAnimationMode with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TabLayout_TabIndicatorAnimationMode",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TabLayout_TabIndicatorAnimationMode with @debug.Debug::{to_repr}

///|
pub(open) trait IsTabLayout_TabIndicatorAnimationMode {
  fn as_tab_layout_tab_indicator_animation_mode(Self) -> TabLayout_TabIndicatorAnimationMode
}

///|
pub impl IsTabLayout_TabIndicatorAnimationMode for TabLayout_TabIndicatorAnimationMode with fn as_tab_layout_tab_indicator_animation_mode(
  self,
) {
  self
}

///|
pub extend TabLayout_TabIndicatorAnimationMode with IsTabLayout_TabIndicatorAnimationMode::{
  as_tab_layout_tab_indicator_animation_mode,
}

///|
pub impl @JavaLang.IsObject for TabLayout_TabIndicatorAnimationMode with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TabLayout_TabIndicatorAnimationMode with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for TabLayout_TabIndicatorAnimationMode with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend TabLayout_TabIndicatorAnimationMode with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] TabLayout_TabIndicatorAnimationMode::cast(
  obj : T,
) -> TabLayout_TabIndicatorAnimationMode? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `com.google.android.material.tabs.TabLayout$TabIndicatorAnimationMode.annotationType`.
pub fn TabLayout_TabIndicatorAnimationMode::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> TabLayout_TabIndicatorAnimationMode raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"com/google/android/material/tabs/TabLayout$TabIndicatorAnimationMode"],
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
  TabLayout_TabIndicatorAnimationMode::from_jobject(__proxy)
}
