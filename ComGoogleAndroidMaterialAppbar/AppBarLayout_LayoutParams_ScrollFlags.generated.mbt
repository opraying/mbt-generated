///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.LayoutParams.ScrollFlags>
/// java: com.google.android.material.appbar.AppBarLayout$LayoutParams$ScrollFlags
pub struct AppBarLayout_LayoutParams_ScrollFlags(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AppBarLayout_LayoutParams_ScrollFlags with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AppBarLayout_LayoutParams_ScrollFlags with fn from_jobject(
  obj,
) {
  AppBarLayout_LayoutParams_ScrollFlags(obj)
}

///|
pub impl @JniRuntime.JavaObject for AppBarLayout_LayoutParams_ScrollFlags with fn static_class_name() {
  Some(
    b"com/google/android/material/appbar/AppBarLayout$LayoutParams$ScrollFlags",
  )
}

///|
pub impl Eq for AppBarLayout_LayoutParams_ScrollFlags with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AppBarLayout_LayoutParams_ScrollFlags with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AppBarLayout_LayoutParams_ScrollFlags with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AppBarLayout_LayoutParams_ScrollFlags with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AppBarLayout_LayoutParams_ScrollFlags with Eq::{equal, not_equal}

///|
pub extend AppBarLayout_LayoutParams_ScrollFlags with Hash::{hash_combine, hash}

///|
pub extend AppBarLayout_LayoutParams_ScrollFlags with Show::{output, to_string}

///|
pub impl @debug.Debug for AppBarLayout_LayoutParams_ScrollFlags with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AppBarLayout_LayoutParams_ScrollFlags",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AppBarLayout_LayoutParams_ScrollFlags with @debug.Debug::{to_repr}

///|
pub(open) trait IsAppBarLayout_LayoutParams_ScrollFlags {
  fn as_app_bar_layout_layout_params_scroll_flags(Self) -> AppBarLayout_LayoutParams_ScrollFlags
}

///|
pub impl IsAppBarLayout_LayoutParams_ScrollFlags for AppBarLayout_LayoutParams_ScrollFlags with fn as_app_bar_layout_layout_params_scroll_flags(
  self,
) {
  self
}

///|
pub extend AppBarLayout_LayoutParams_ScrollFlags with IsAppBarLayout_LayoutParams_ScrollFlags::{
  as_app_bar_layout_layout_params_scroll_flags,
}

///|
pub impl @JavaLang.IsObject for AppBarLayout_LayoutParams_ScrollFlags with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AppBarLayout_LayoutParams_ScrollFlags with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for AppBarLayout_LayoutParams_ScrollFlags with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend AppBarLayout_LayoutParams_ScrollFlags with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] AppBarLayout_LayoutParams_ScrollFlags::cast(
  obj : T,
) -> AppBarLayout_LayoutParams_ScrollFlags? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `com.google.android.material.appbar.AppBarLayout$LayoutParams$ScrollFlags.annotationType`.
pub fn AppBarLayout_LayoutParams_ScrollFlags::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> AppBarLayout_LayoutParams_ScrollFlags raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"com/google/android/material/appbar/AppBarLayout$LayoutParams$ScrollFlags",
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
  AppBarLayout_LayoutParams_ScrollFlags::from_jobject(__proxy)
}
