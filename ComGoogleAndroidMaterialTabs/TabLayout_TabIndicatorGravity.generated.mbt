///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.TabIndicatorGravity>
/// java: com.google.android.material.tabs.TabLayout$TabIndicatorGravity
pub struct TabLayout_TabIndicatorGravity(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TabLayout_TabIndicatorGravity with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TabLayout_TabIndicatorGravity with fn from_jobject(
  obj,
) {
  TabLayout_TabIndicatorGravity(obj)
}

///|
pub impl @JniRuntime.JavaObject for TabLayout_TabIndicatorGravity with fn static_class_name() {
  Some(b"com/google/android/material/tabs/TabLayout$TabIndicatorGravity")
}

///|
pub impl Eq for TabLayout_TabIndicatorGravity with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TabLayout_TabIndicatorGravity with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TabLayout_TabIndicatorGravity with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TabLayout_TabIndicatorGravity with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TabLayout_TabIndicatorGravity with Eq::{equal, not_equal}

///|
pub extend TabLayout_TabIndicatorGravity with Hash::{hash_combine, hash}

///|
pub extend TabLayout_TabIndicatorGravity with Show::{output, to_string}

///|
pub impl @debug.Debug for TabLayout_TabIndicatorGravity with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TabLayout_TabIndicatorGravity",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TabLayout_TabIndicatorGravity with @debug.Debug::{to_repr}

///|
pub(open) trait IsTabLayout_TabIndicatorGravity {
  fn as_tab_layout_tab_indicator_gravity(Self) -> TabLayout_TabIndicatorGravity
}

///|
pub impl IsTabLayout_TabIndicatorGravity for TabLayout_TabIndicatorGravity with fn as_tab_layout_tab_indicator_gravity(
  self,
) {
  self
}

///|
pub extend TabLayout_TabIndicatorGravity with IsTabLayout_TabIndicatorGravity::{
  as_tab_layout_tab_indicator_gravity,
}

///|
pub impl @JavaLang.IsObject for TabLayout_TabIndicatorGravity with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TabLayout_TabIndicatorGravity with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for TabLayout_TabIndicatorGravity with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend TabLayout_TabIndicatorGravity with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] TabLayout_TabIndicatorGravity::cast(
  obj : T,
) -> TabLayout_TabIndicatorGravity? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `com.google.android.material.tabs.TabLayout$TabIndicatorGravity.annotationType`.
pub fn TabLayout_TabIndicatorGravity::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> TabLayout_TabIndicatorGravity raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"com/google/android/material/tabs/TabLayout$TabIndicatorGravity"],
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
  TabLayout_TabIndicatorGravity::from_jobject(__proxy)
}
