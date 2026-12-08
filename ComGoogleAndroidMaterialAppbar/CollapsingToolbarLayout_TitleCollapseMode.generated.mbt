///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout.TitleCollapseMode>
/// java: com.google.android.material.appbar.CollapsingToolbarLayout$TitleCollapseMode
pub struct CollapsingToolbarLayout_TitleCollapseMode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CollapsingToolbarLayout_TitleCollapseMode with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CollapsingToolbarLayout_TitleCollapseMode with fn from_jobject(
  obj,
) {
  CollapsingToolbarLayout_TitleCollapseMode(obj)
}

///|
pub impl @JniRuntime.JavaObject for CollapsingToolbarLayout_TitleCollapseMode with fn static_class_name() {
  Some(
    b"com/google/android/material/appbar/CollapsingToolbarLayout$TitleCollapseMode",
  )
}

///|
pub impl Eq for CollapsingToolbarLayout_TitleCollapseMode with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for CollapsingToolbarLayout_TitleCollapseMode with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CollapsingToolbarLayout_TitleCollapseMode with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CollapsingToolbarLayout_TitleCollapseMode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CollapsingToolbarLayout_TitleCollapseMode with Eq::{equal, not_equal}

///|
pub extend CollapsingToolbarLayout_TitleCollapseMode with Hash::{
  hash_combine,
  hash,
}

///|
pub extend CollapsingToolbarLayout_TitleCollapseMode with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for CollapsingToolbarLayout_TitleCollapseMode with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CollapsingToolbarLayout_TitleCollapseMode",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CollapsingToolbarLayout_TitleCollapseMode with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsCollapsingToolbarLayout_TitleCollapseMode {
  fn as_collapsing_toolbar_layout_title_collapse_mode(Self) -> CollapsingToolbarLayout_TitleCollapseMode
}

///|
pub impl IsCollapsingToolbarLayout_TitleCollapseMode for CollapsingToolbarLayout_TitleCollapseMode with fn as_collapsing_toolbar_layout_title_collapse_mode(
  self,
) {
  self
}

///|
pub extend CollapsingToolbarLayout_TitleCollapseMode with IsCollapsingToolbarLayout_TitleCollapseMode::{
  as_collapsing_toolbar_layout_title_collapse_mode,
}

///|
pub impl @JavaLang.IsObject for CollapsingToolbarLayout_TitleCollapseMode with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CollapsingToolbarLayout_TitleCollapseMode with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for CollapsingToolbarLayout_TitleCollapseMode with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend CollapsingToolbarLayout_TitleCollapseMode with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] CollapsingToolbarLayout_TitleCollapseMode::cast(
  obj : T,
) -> CollapsingToolbarLayout_TitleCollapseMode? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `com.google.android.material.appbar.CollapsingToolbarLayout$TitleCollapseMode.annotationType`.
pub fn CollapsingToolbarLayout_TitleCollapseMode::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> CollapsingToolbarLayout_TitleCollapseMode raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"com/google/android/material/appbar/CollapsingToolbarLayout$TitleCollapseMode",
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
  CollapsingToolbarLayout_TitleCollapseMode::from_jobject(__proxy)
}
