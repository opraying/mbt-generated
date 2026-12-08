///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarView.LabelVisibility>
/// java: com.google.android.material.navigation.NavigationBarView$LabelVisibility
pub struct NavigationBarView_LabelVisibility(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NavigationBarView_LabelVisibility with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NavigationBarView_LabelVisibility with fn from_jobject(
  obj,
) {
  NavigationBarView_LabelVisibility(obj)
}

///|
pub impl @JniRuntime.JavaObject for NavigationBarView_LabelVisibility with fn static_class_name() {
  Some(
    b"com/google/android/material/navigation/NavigationBarView$LabelVisibility",
  )
}

///|
pub impl Eq for NavigationBarView_LabelVisibility with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NavigationBarView_LabelVisibility with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NavigationBarView_LabelVisibility with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NavigationBarView_LabelVisibility with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NavigationBarView_LabelVisibility with Eq::{equal, not_equal}

///|
pub extend NavigationBarView_LabelVisibility with Hash::{hash_combine, hash}

///|
pub extend NavigationBarView_LabelVisibility with Show::{output, to_string}

///|
pub impl @debug.Debug for NavigationBarView_LabelVisibility with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NavigationBarView_LabelVisibility",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NavigationBarView_LabelVisibility with @debug.Debug::{to_repr}

///|
pub(open) trait IsNavigationBarView_LabelVisibility {
  fn as_navigation_bar_view_label_visibility(Self) -> NavigationBarView_LabelVisibility
}

///|
pub impl IsNavigationBarView_LabelVisibility for NavigationBarView_LabelVisibility with fn as_navigation_bar_view_label_visibility(
  self,
) {
  self
}

///|
pub extend NavigationBarView_LabelVisibility with IsNavigationBarView_LabelVisibility::{
  as_navigation_bar_view_label_visibility,
}

///|
pub impl @JavaLang.IsObject for NavigationBarView_LabelVisibility with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NavigationBarView_LabelVisibility with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for NavigationBarView_LabelVisibility with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend NavigationBarView_LabelVisibility with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] NavigationBarView_LabelVisibility::cast(
  obj : T,
) -> NavigationBarView_LabelVisibility? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `com.google.android.material.navigation.NavigationBarView$LabelVisibility.annotationType`.
pub fn NavigationBarView_LabelVisibility::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> NavigationBarView_LabelVisibility raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"com/google/android/material/navigation/NavigationBarView$LabelVisibility",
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
  NavigationBarView_LabelVisibility::from_jobject(__proxy)
}
