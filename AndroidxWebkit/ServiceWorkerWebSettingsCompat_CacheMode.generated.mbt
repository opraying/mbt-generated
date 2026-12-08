///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/ServiceWorkerWebSettingsCompat.CacheMode>
/// java: androidx.webkit.ServiceWorkerWebSettingsCompat$CacheMode
pub struct ServiceWorkerWebSettingsCompat_CacheMode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ServiceWorkerWebSettingsCompat_CacheMode with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ServiceWorkerWebSettingsCompat_CacheMode with fn from_jobject(
  obj,
) {
  ServiceWorkerWebSettingsCompat_CacheMode(obj)
}

///|
pub impl @JniRuntime.JavaObject for ServiceWorkerWebSettingsCompat_CacheMode with fn static_class_name() {
  Some(b"androidx/webkit/ServiceWorkerWebSettingsCompat$CacheMode")
}

///|
pub impl Eq for ServiceWorkerWebSettingsCompat_CacheMode with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ServiceWorkerWebSettingsCompat_CacheMode with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ServiceWorkerWebSettingsCompat_CacheMode with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ServiceWorkerWebSettingsCompat_CacheMode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ServiceWorkerWebSettingsCompat_CacheMode with Eq::{equal, not_equal}

///|
pub extend ServiceWorkerWebSettingsCompat_CacheMode with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ServiceWorkerWebSettingsCompat_CacheMode with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ServiceWorkerWebSettingsCompat_CacheMode with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ServiceWorkerWebSettingsCompat_CacheMode",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ServiceWorkerWebSettingsCompat_CacheMode with @debug.Debug::{to_repr}

///|
pub(open) trait IsServiceWorkerWebSettingsCompat_CacheMode {
  fn as_service_worker_web_settings_compat_cache_mode(Self) -> ServiceWorkerWebSettingsCompat_CacheMode
}

///|
pub impl IsServiceWorkerWebSettingsCompat_CacheMode for ServiceWorkerWebSettingsCompat_CacheMode with fn as_service_worker_web_settings_compat_cache_mode(
  self,
) {
  self
}

///|
pub extend ServiceWorkerWebSettingsCompat_CacheMode with IsServiceWorkerWebSettingsCompat_CacheMode::{
  as_service_worker_web_settings_compat_cache_mode,
}

///|
pub impl @JavaLang.IsObject for ServiceWorkerWebSettingsCompat_CacheMode with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ServiceWorkerWebSettingsCompat_CacheMode with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ServiceWorkerWebSettingsCompat_CacheMode with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ServiceWorkerWebSettingsCompat_CacheMode with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ServiceWorkerWebSettingsCompat_CacheMode::cast(
  obj : T,
) -> ServiceWorkerWebSettingsCompat_CacheMode? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.webkit.ServiceWorkerWebSettingsCompat$CacheMode.annotationType`.
pub fn ServiceWorkerWebSettingsCompat_CacheMode::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ServiceWorkerWebSettingsCompat_CacheMode raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/webkit/ServiceWorkerWebSettingsCompat$CacheMode"],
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
  ServiceWorkerWebSettingsCompat_CacheMode::from_jobject(__proxy)
}
