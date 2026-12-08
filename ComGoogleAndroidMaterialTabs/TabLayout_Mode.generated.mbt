///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.Mode>
/// java: com.google.android.material.tabs.TabLayout$Mode
pub struct TabLayout_Mode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TabLayout_Mode with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TabLayout_Mode with fn from_jobject(obj) {
  TabLayout_Mode(obj)
}

///|
pub impl @JniRuntime.JavaObject for TabLayout_Mode with fn static_class_name() {
  Some(b"com/google/android/material/tabs/TabLayout$Mode")
}

///|
pub impl Eq for TabLayout_Mode with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TabLayout_Mode with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TabLayout_Mode with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TabLayout_Mode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TabLayout_Mode with Eq::{equal, not_equal}

///|
pub extend TabLayout_Mode with Hash::{hash_combine, hash}

///|
pub extend TabLayout_Mode with Show::{output, to_string}

///|
pub impl @debug.Debug for TabLayout_Mode with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TabLayout_Mode",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TabLayout_Mode with @debug.Debug::{to_repr}

///|
pub(open) trait IsTabLayout_Mode {
  fn as_tab_layout_mode(Self) -> TabLayout_Mode
}

///|
pub impl IsTabLayout_Mode for TabLayout_Mode with fn as_tab_layout_mode(self) {
  self
}

///|
pub extend TabLayout_Mode with IsTabLayout_Mode::{as_tab_layout_mode}

///|
pub impl @JavaLang.IsObject for TabLayout_Mode with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TabLayout_Mode with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for TabLayout_Mode with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend TabLayout_Mode with @JavaLangAnnotation.IsAnnotation::{as_annotation}

///|
pub fn[T : @JniRuntime.JavaObject] TabLayout_Mode::cast(
  obj : T,
) -> TabLayout_Mode? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `com.google.android.material.tabs.TabLayout$Mode.annotationType`.
pub fn TabLayout_Mode::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> TabLayout_Mode raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"com/google/android/material/tabs/TabLayout$Mode"],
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
  TabLayout_Mode::from_jobject(__proxy)
}
