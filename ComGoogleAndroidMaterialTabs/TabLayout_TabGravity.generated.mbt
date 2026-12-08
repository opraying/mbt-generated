///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.TabGravity>
/// java: com.google.android.material.tabs.TabLayout$TabGravity
pub struct TabLayout_TabGravity(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TabLayout_TabGravity with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TabLayout_TabGravity with fn from_jobject(
  obj,
) {
  TabLayout_TabGravity(obj)
}

///|
pub impl @JniRuntime.JavaObject for TabLayout_TabGravity with fn static_class_name() {
  Some(b"com/google/android/material/tabs/TabLayout$TabGravity")
}

///|
pub impl Eq for TabLayout_TabGravity with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TabLayout_TabGravity with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TabLayout_TabGravity with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TabLayout_TabGravity with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TabLayout_TabGravity with Eq::{equal, not_equal}

///|
pub extend TabLayout_TabGravity with Hash::{hash_combine, hash}

///|
pub extend TabLayout_TabGravity with Show::{output, to_string}

///|
pub impl @debug.Debug for TabLayout_TabGravity with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TabLayout_TabGravity",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TabLayout_TabGravity with @debug.Debug::{to_repr}

///|
pub(open) trait IsTabLayout_TabGravity {
  fn as_tab_layout_tab_gravity(Self) -> TabLayout_TabGravity
}

///|
pub impl IsTabLayout_TabGravity for TabLayout_TabGravity with fn as_tab_layout_tab_gravity(
  self,
) {
  self
}

///|
pub extend TabLayout_TabGravity with IsTabLayout_TabGravity::{
  as_tab_layout_tab_gravity,
}

///|
pub impl @JavaLang.IsObject for TabLayout_TabGravity with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TabLayout_TabGravity with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for TabLayout_TabGravity with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend TabLayout_TabGravity with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] TabLayout_TabGravity::cast(
  obj : T,
) -> TabLayout_TabGravity? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `com.google.android.material.tabs.TabLayout$TabGravity.annotationType`.
pub fn TabLayout_TabGravity::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> TabLayout_TabGravity raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"com/google/android/material/tabs/TabLayout$TabGravity"],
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
  TabLayout_TabGravity::from_jobject(__proxy)
}
