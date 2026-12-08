///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.LabelVisibility>
/// java: com.google.android.material.tabs.TabLayout$LabelVisibility
pub struct TabLayout_LabelVisibility(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TabLayout_LabelVisibility with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TabLayout_LabelVisibility with fn from_jobject(
  obj,
) {
  TabLayout_LabelVisibility(obj)
}

///|
pub impl @JniRuntime.JavaObject for TabLayout_LabelVisibility with fn static_class_name() {
  Some(b"com/google/android/material/tabs/TabLayout$LabelVisibility")
}

///|
pub impl Eq for TabLayout_LabelVisibility with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TabLayout_LabelVisibility with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TabLayout_LabelVisibility with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TabLayout_LabelVisibility with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TabLayout_LabelVisibility with Eq::{equal, not_equal}

///|
pub extend TabLayout_LabelVisibility with Hash::{hash_combine, hash}

///|
pub extend TabLayout_LabelVisibility with Show::{output, to_string}

///|
pub impl @debug.Debug for TabLayout_LabelVisibility with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TabLayout_LabelVisibility",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TabLayout_LabelVisibility with @debug.Debug::{to_repr}

///|
pub(open) trait IsTabLayout_LabelVisibility {
  fn as_tab_layout_label_visibility(Self) -> TabLayout_LabelVisibility
}

///|
pub impl IsTabLayout_LabelVisibility for TabLayout_LabelVisibility with fn as_tab_layout_label_visibility(
  self,
) {
  self
}

///|
pub extend TabLayout_LabelVisibility with IsTabLayout_LabelVisibility::{
  as_tab_layout_label_visibility,
}

///|
pub impl @JavaLang.IsObject for TabLayout_LabelVisibility with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TabLayout_LabelVisibility with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for TabLayout_LabelVisibility with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend TabLayout_LabelVisibility with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] TabLayout_LabelVisibility::cast(
  obj : T,
) -> TabLayout_LabelVisibility? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `com.google.android.material.tabs.TabLayout$LabelVisibility.annotationType`.
pub fn TabLayout_LabelVisibility::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> TabLayout_LabelVisibility raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"com/google/android/material/tabs/TabLayout$LabelVisibility"],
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
  TabLayout_LabelVisibility::from_jobject(__proxy)
}
