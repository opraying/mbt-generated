///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationCompat.Callback.DispatchMode>
/// java: androidx.core.view.WindowInsetsAnimationCompat$Callback$DispatchMode
pub struct WindowInsetsAnimationCompat_Callback_DispatchMode(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for WindowInsetsAnimationCompat_Callback_DispatchMode with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsAnimationCompat_Callback_DispatchMode with fn from_jobject(
  obj,
) {
  WindowInsetsAnimationCompat_Callback_DispatchMode(obj)
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsAnimationCompat_Callback_DispatchMode with fn static_class_name() {
  Some(b"androidx/core/view/WindowInsetsAnimationCompat$Callback$DispatchMode")
}

///|
pub impl Eq for WindowInsetsAnimationCompat_Callback_DispatchMode with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for WindowInsetsAnimationCompat_Callback_DispatchMode with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WindowInsetsAnimationCompat_Callback_DispatchMode with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WindowInsetsAnimationCompat_Callback_DispatchMode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WindowInsetsAnimationCompat_Callback_DispatchMode with Eq::{
  equal,
  not_equal,
}

///|
pub extend WindowInsetsAnimationCompat_Callback_DispatchMode with Hash::{
  hash_combine,
  hash,
}

///|
pub extend WindowInsetsAnimationCompat_Callback_DispatchMode with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for WindowInsetsAnimationCompat_Callback_DispatchMode with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WindowInsetsAnimationCompat_Callback_DispatchMode",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WindowInsetsAnimationCompat_Callback_DispatchMode with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsWindowInsetsAnimationCompat_Callback_DispatchMode {
  fn as_window_insets_animation_compat_callback_dispatch_mode(Self) -> WindowInsetsAnimationCompat_Callback_DispatchMode
}

///|
pub impl IsWindowInsetsAnimationCompat_Callback_DispatchMode for WindowInsetsAnimationCompat_Callback_DispatchMode with fn as_window_insets_animation_compat_callback_dispatch_mode(
  self,
) {
  self
}

///|
pub extend WindowInsetsAnimationCompat_Callback_DispatchMode with IsWindowInsetsAnimationCompat_Callback_DispatchMode::{
  as_window_insets_animation_compat_callback_dispatch_mode,
}

///|
pub impl @JavaLang.IsObject for WindowInsetsAnimationCompat_Callback_DispatchMode with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WindowInsetsAnimationCompat_Callback_DispatchMode with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for WindowInsetsAnimationCompat_Callback_DispatchMode with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend WindowInsetsAnimationCompat_Callback_DispatchMode with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] WindowInsetsAnimationCompat_Callback_DispatchMode::cast(
  obj : T,
) -> WindowInsetsAnimationCompat_Callback_DispatchMode? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.view.WindowInsetsAnimationCompat$Callback$DispatchMode.annotationType`.
pub fn WindowInsetsAnimationCompat_Callback_DispatchMode::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> WindowInsetsAnimationCompat_Callback_DispatchMode raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/view/WindowInsetsAnimationCompat$Callback$DispatchMode"],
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
  WindowInsetsAnimationCompat_Callback_DispatchMode::from_jobject(__proxy)
}
