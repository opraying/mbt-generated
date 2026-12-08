///|
/// Docs: <https://developer.android.com/reference/androidx/core/content/PackageManagerCompat.UnusedAppRestrictionsStatus>
/// java: androidx.core.content.PackageManagerCompat$UnusedAppRestrictionsStatus
pub struct PackageManagerCompat_UnusedAppRestrictionsStatus(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PackageManagerCompat_UnusedAppRestrictionsStatus with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PackageManagerCompat_UnusedAppRestrictionsStatus with fn from_jobject(
  obj,
) {
  PackageManagerCompat_UnusedAppRestrictionsStatus(obj)
}

///|
pub impl @JniRuntime.JavaObject for PackageManagerCompat_UnusedAppRestrictionsStatus with fn static_class_name() {
  Some(
    b"androidx/core/content/PackageManagerCompat$UnusedAppRestrictionsStatus",
  )
}

///|
pub impl Eq for PackageManagerCompat_UnusedAppRestrictionsStatus with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for PackageManagerCompat_UnusedAppRestrictionsStatus with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PackageManagerCompat_UnusedAppRestrictionsStatus with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PackageManagerCompat_UnusedAppRestrictionsStatus with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PackageManagerCompat_UnusedAppRestrictionsStatus with Eq::{
  equal,
  not_equal,
}

///|
pub extend PackageManagerCompat_UnusedAppRestrictionsStatus with Hash::{
  hash_combine,
  hash,
}

///|
pub extend PackageManagerCompat_UnusedAppRestrictionsStatus with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for PackageManagerCompat_UnusedAppRestrictionsStatus with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PackageManagerCompat_UnusedAppRestrictionsStatus",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PackageManagerCompat_UnusedAppRestrictionsStatus with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsPackageManagerCompat_UnusedAppRestrictionsStatus {
  fn as_package_manager_compat_unused_app_restrictions_status(Self) -> PackageManagerCompat_UnusedAppRestrictionsStatus
}

///|
pub impl IsPackageManagerCompat_UnusedAppRestrictionsStatus for PackageManagerCompat_UnusedAppRestrictionsStatus with fn as_package_manager_compat_unused_app_restrictions_status(
  self,
) {
  self
}

///|
pub extend PackageManagerCompat_UnusedAppRestrictionsStatus with IsPackageManagerCompat_UnusedAppRestrictionsStatus::{
  as_package_manager_compat_unused_app_restrictions_status,
}

///|
pub impl @JavaLang.IsObject for PackageManagerCompat_UnusedAppRestrictionsStatus with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PackageManagerCompat_UnusedAppRestrictionsStatus with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for PackageManagerCompat_UnusedAppRestrictionsStatus with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend PackageManagerCompat_UnusedAppRestrictionsStatus with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] PackageManagerCompat_UnusedAppRestrictionsStatus::cast(
  obj : T,
) -> PackageManagerCompat_UnusedAppRestrictionsStatus? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.content.PackageManagerCompat$UnusedAppRestrictionsStatus.annotationType`.
pub fn PackageManagerCompat_UnusedAppRestrictionsStatus::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> PackageManagerCompat_UnusedAppRestrictionsStatus raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/content/PackageManagerCompat$UnusedAppRestrictionsStatus"],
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
  PackageManagerCompat_UnusedAppRestrictionsStatus::from_jobject(__proxy)
}
