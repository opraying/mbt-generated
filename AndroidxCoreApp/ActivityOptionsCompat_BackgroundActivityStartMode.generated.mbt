///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityOptionsCompat.BackgroundActivityStartMode>
/// java: androidx.core.app.ActivityOptionsCompat$BackgroundActivityStartMode
pub struct ActivityOptionsCompat_BackgroundActivityStartMode(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for ActivityOptionsCompat_BackgroundActivityStartMode with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityOptionsCompat_BackgroundActivityStartMode with fn from_jobject(
  obj,
) {
  ActivityOptionsCompat_BackgroundActivityStartMode(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityOptionsCompat_BackgroundActivityStartMode with fn static_class_name() {
  Some(b"androidx/core/app/ActivityOptionsCompat$BackgroundActivityStartMode")
}

///|
pub impl Eq for ActivityOptionsCompat_BackgroundActivityStartMode with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityOptionsCompat_BackgroundActivityStartMode with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityOptionsCompat_BackgroundActivityStartMode with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityOptionsCompat_BackgroundActivityStartMode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityOptionsCompat_BackgroundActivityStartMode with Eq::{
  equal,
  not_equal,
}

///|
pub extend ActivityOptionsCompat_BackgroundActivityStartMode with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ActivityOptionsCompat_BackgroundActivityStartMode with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ActivityOptionsCompat_BackgroundActivityStartMode with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActivityOptionsCompat_BackgroundActivityStartMode",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityOptionsCompat_BackgroundActivityStartMode with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsActivityOptionsCompat_BackgroundActivityStartMode {
  fn as_activity_options_compat_background_activity_start_mode(Self) -> ActivityOptionsCompat_BackgroundActivityStartMode
}

///|
pub impl IsActivityOptionsCompat_BackgroundActivityStartMode for ActivityOptionsCompat_BackgroundActivityStartMode with fn as_activity_options_compat_background_activity_start_mode(
  self,
) {
  self
}

///|
pub extend ActivityOptionsCompat_BackgroundActivityStartMode with IsActivityOptionsCompat_BackgroundActivityStartMode::{
  as_activity_options_compat_background_activity_start_mode,
}

///|
pub impl @JavaLang.IsObject for ActivityOptionsCompat_BackgroundActivityStartMode with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityOptionsCompat_BackgroundActivityStartMode with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ActivityOptionsCompat_BackgroundActivityStartMode with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ActivityOptionsCompat_BackgroundActivityStartMode with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityOptionsCompat_BackgroundActivityStartMode::cast(
  obj : T,
) -> ActivityOptionsCompat_BackgroundActivityStartMode? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.app.ActivityOptionsCompat$BackgroundActivityStartMode.annotationType`.
pub fn ActivityOptionsCompat_BackgroundActivityStartMode::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ActivityOptionsCompat_BackgroundActivityStartMode raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/app/ActivityOptionsCompat$BackgroundActivityStartMode"],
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
  ActivityOptionsCompat_BackgroundActivityStartMode::from_jobject(__proxy)
}
