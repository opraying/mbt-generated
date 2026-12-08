///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/ServiceCompat.StopForegroundFlags>
/// java: androidx.core.app.ServiceCompat$StopForegroundFlags
pub struct ServiceCompat_StopForegroundFlags(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ServiceCompat_StopForegroundFlags with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ServiceCompat_StopForegroundFlags with fn from_jobject(
  obj,
) {
  ServiceCompat_StopForegroundFlags(obj)
}

///|
pub impl @JniRuntime.JavaObject for ServiceCompat_StopForegroundFlags with fn static_class_name() {
  Some(b"androidx/core/app/ServiceCompat$StopForegroundFlags")
}

///|
pub impl Eq for ServiceCompat_StopForegroundFlags with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ServiceCompat_StopForegroundFlags with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ServiceCompat_StopForegroundFlags with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ServiceCompat_StopForegroundFlags with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ServiceCompat_StopForegroundFlags with Eq::{equal, not_equal}

///|
pub extend ServiceCompat_StopForegroundFlags with Hash::{hash_combine, hash}

///|
pub extend ServiceCompat_StopForegroundFlags with Show::{output, to_string}

///|
pub impl @debug.Debug for ServiceCompat_StopForegroundFlags with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ServiceCompat_StopForegroundFlags",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ServiceCompat_StopForegroundFlags with @debug.Debug::{to_repr}

///|
pub(open) trait IsServiceCompat_StopForegroundFlags {
  fn as_service_compat_stop_foreground_flags(Self) -> ServiceCompat_StopForegroundFlags
}

///|
pub impl IsServiceCompat_StopForegroundFlags for ServiceCompat_StopForegroundFlags with fn as_service_compat_stop_foreground_flags(
  self,
) {
  self
}

///|
pub extend ServiceCompat_StopForegroundFlags with IsServiceCompat_StopForegroundFlags::{
  as_service_compat_stop_foreground_flags,
}

///|
pub impl @JavaLang.IsObject for ServiceCompat_StopForegroundFlags with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ServiceCompat_StopForegroundFlags with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ServiceCompat_StopForegroundFlags with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ServiceCompat_StopForegroundFlags with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ServiceCompat_StopForegroundFlags::cast(
  obj : T,
) -> ServiceCompat_StopForegroundFlags? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.app.ServiceCompat$StopForegroundFlags.annotationType`.
pub fn ServiceCompat_StopForegroundFlags::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ServiceCompat_StopForegroundFlags raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/app/ServiceCompat$StopForegroundFlags"],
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
  ServiceCompat_StopForegroundFlags::from_jobject(__proxy)
}
