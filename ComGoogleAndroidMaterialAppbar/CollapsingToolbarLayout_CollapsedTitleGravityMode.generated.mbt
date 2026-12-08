///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout.CollapsedTitleGravityMode>
/// java: com.google.android.material.appbar.CollapsingToolbarLayout$CollapsedTitleGravityMode
pub struct CollapsingToolbarLayout_CollapsedTitleGravityMode(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for CollapsingToolbarLayout_CollapsedTitleGravityMode with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CollapsingToolbarLayout_CollapsedTitleGravityMode with fn from_jobject(
  obj,
) {
  CollapsingToolbarLayout_CollapsedTitleGravityMode(obj)
}

///|
pub impl @JniRuntime.JavaObject for CollapsingToolbarLayout_CollapsedTitleGravityMode with fn static_class_name() {
  Some(
    b"com/google/android/material/appbar/CollapsingToolbarLayout$CollapsedTitleGravityMode",
  )
}

///|
pub impl Eq for CollapsingToolbarLayout_CollapsedTitleGravityMode with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for CollapsingToolbarLayout_CollapsedTitleGravityMode with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CollapsingToolbarLayout_CollapsedTitleGravityMode with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CollapsingToolbarLayout_CollapsedTitleGravityMode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CollapsingToolbarLayout_CollapsedTitleGravityMode with Eq::{
  equal,
  not_equal,
}

///|
pub extend CollapsingToolbarLayout_CollapsedTitleGravityMode with Hash::{
  hash_combine,
  hash,
}

///|
pub extend CollapsingToolbarLayout_CollapsedTitleGravityMode with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for CollapsingToolbarLayout_CollapsedTitleGravityMode with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CollapsingToolbarLayout_CollapsedTitleGravityMode",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CollapsingToolbarLayout_CollapsedTitleGravityMode with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsCollapsingToolbarLayout_CollapsedTitleGravityMode {
  fn as_collapsing_toolbar_layout_collapsed_title_gravity_mode(Self) -> CollapsingToolbarLayout_CollapsedTitleGravityMode
}

///|
pub impl IsCollapsingToolbarLayout_CollapsedTitleGravityMode for CollapsingToolbarLayout_CollapsedTitleGravityMode with fn as_collapsing_toolbar_layout_collapsed_title_gravity_mode(
  self,
) {
  self
}

///|
pub extend CollapsingToolbarLayout_CollapsedTitleGravityMode with IsCollapsingToolbarLayout_CollapsedTitleGravityMode::{
  as_collapsing_toolbar_layout_collapsed_title_gravity_mode,
}

///|
pub impl @JavaLang.IsObject for CollapsingToolbarLayout_CollapsedTitleGravityMode with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CollapsingToolbarLayout_CollapsedTitleGravityMode with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for CollapsingToolbarLayout_CollapsedTitleGravityMode with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend CollapsingToolbarLayout_CollapsedTitleGravityMode with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] CollapsingToolbarLayout_CollapsedTitleGravityMode::cast(
  obj : T,
) -> CollapsingToolbarLayout_CollapsedTitleGravityMode? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `com.google.android.material.appbar.CollapsingToolbarLayout$CollapsedTitleGravityMode.annotationType`.
pub fn CollapsingToolbarLayout_CollapsedTitleGravityMode::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> CollapsingToolbarLayout_CollapsedTitleGravityMode raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"com/google/android/material/appbar/CollapsingToolbarLayout$CollapsedTitleGravityMode",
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
  CollapsingToolbarLayout_CollapsedTitleGravityMode::from_jobject(__proxy)
}
