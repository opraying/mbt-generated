///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate.NightMode>
/// java: androidx.appcompat.app.AppCompatDelegate$NightMode
pub struct AppCompatDelegate_NightMode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AppCompatDelegate_NightMode with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AppCompatDelegate_NightMode with fn from_jobject(
  obj,
) {
  AppCompatDelegate_NightMode(obj)
}

///|
pub impl @JniRuntime.JavaObject for AppCompatDelegate_NightMode with fn static_class_name() {
  Some(b"androidx/appcompat/app/AppCompatDelegate$NightMode")
}

///|
pub impl Eq for AppCompatDelegate_NightMode with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AppCompatDelegate_NightMode with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AppCompatDelegate_NightMode with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AppCompatDelegate_NightMode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AppCompatDelegate_NightMode with Eq::{equal, not_equal}

///|
pub extend AppCompatDelegate_NightMode with Hash::{hash_combine, hash}

///|
pub extend AppCompatDelegate_NightMode with Show::{output, to_string}

///|
pub impl @debug.Debug for AppCompatDelegate_NightMode with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AppCompatDelegate_NightMode",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AppCompatDelegate_NightMode with @debug.Debug::{to_repr}

///|
pub(open) trait IsAppCompatDelegate_NightMode {
  fn as_app_compat_delegate_night_mode(Self) -> AppCompatDelegate_NightMode
}

///|
pub impl IsAppCompatDelegate_NightMode for AppCompatDelegate_NightMode with fn as_app_compat_delegate_night_mode(
  self,
) {
  self
}

///|
pub extend AppCompatDelegate_NightMode with IsAppCompatDelegate_NightMode::{
  as_app_compat_delegate_night_mode,
}

///|
pub impl @JavaLang.IsObject for AppCompatDelegate_NightMode with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AppCompatDelegate_NightMode with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for AppCompatDelegate_NightMode with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend AppCompatDelegate_NightMode with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] AppCompatDelegate_NightMode::cast(
  obj : T,
) -> AppCompatDelegate_NightMode? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.appcompat.app.AppCompatDelegate$NightMode.annotationType`.
pub fn AppCompatDelegate_NightMode::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> AppCompatDelegate_NightMode raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/appcompat/app/AppCompatDelegate$NightMode"],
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
  AppCompatDelegate_NightMode::from_jobject(__proxy)
}
