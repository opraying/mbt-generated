///|
/// Helper for accessing features in `PackageManager`.
/// Docs: <https://developer.android.com/reference/androidx/core/content/PackageManagerCompat>
/// java: androidx.core.content.PackageManagerCompat
pub struct PackageManagerCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PackageManagerCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PackageManagerCompat with fn from_jobject(
  obj,
) {
  PackageManagerCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for PackageManagerCompat with fn static_class_name() {
  Some(b"androidx/core/content/PackageManagerCompat")
}

///|
pub impl Eq for PackageManagerCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PackageManagerCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PackageManagerCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PackageManagerCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PackageManagerCompat with Eq::{equal, not_equal}

///|
pub extend PackageManagerCompat with Hash::{hash_combine, hash}

///|
pub extend PackageManagerCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for PackageManagerCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PackageManagerCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PackageManagerCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsPackageManagerCompat {
  fn as_package_manager_compat(Self) -> PackageManagerCompat
}

///|
pub impl IsPackageManagerCompat for PackageManagerCompat with fn as_package_manager_compat(
  self,
) {
  self
}

///|
pub extend PackageManagerCompat with IsPackageManagerCompat::{
  as_package_manager_compat,
}

///|
pub impl @JavaLang.IsObject for PackageManagerCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PackageManagerCompat with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/content/PackageManagerCompat#ACTION_PERMISSION_REVOCATION_SETTINGS>
pub const PackageManagerCompat_ACTION_PERMISSION_REVOCATION_SETTINGS : String = "android.intent.action.AUTO_REVOKE_PERMISSIONS"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/content/PackageManagerCompat#LOG_TAG>
pub const PackageManagerCompat_LOG_TAG : String = "PackageManagerCompat"

///|
let m_package_manager_compat__are_unused_app_restrictions_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/PackageManagerCompat", b"areUnusedAppRestrictionsAvailable",
  b"(Landroid/content/pm/PackageManager;)Z", true,
)

///|
/// Returns whether any Unused App Restrictions are available on the device.
/// Docs: <https://developer.android.com/reference/androidx/core/content/PackageManagerCompat#areUnusedAppRestrictionsAvailable(android.content.pm.PackageManager)>
pub fn[T : @AndroidContentPm.IsPackageManager] PackageManagerCompat::are_unused_app_restrictions_available(
  package_manager : T,
) -> Bool {
  let value = m_package_manager_compat__are_unused_app_restrictions_available.invoke_static_bool_obj(
    package_manager.as_package_manager().as_jobject(),
  )
  value
}

///|
let m_package_manager_compat__get_permission_revocation_verifier_app : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/PackageManagerCompat", b"getPermissionRevocationVerifierApp",
  b"(Landroid/content/pm/PackageManager;)Ljava/lang/String;", true,
)

///|
/// Returns the package name of the one and only Verifier on the device that can support permission revocation.
/// Docs: <https://developer.android.com/reference/androidx/core/content/PackageManagerCompat#getPermissionRevocationVerifierApp(android.content.pm.PackageManager)>
pub fn[T : @AndroidContentPm.IsPackageManager] PackageManagerCompat::get_permission_revocation_verifier_app(
  package_manager : T,
) -> String? {
  let value = m_package_manager_compat__get_permission_revocation_verifier_app.invoke_static_string_obj(
    package_manager.as_package_manager().as_jobject(),
  )
  value
}

///|
let m_package_manager_compat__get_unused_app_restrictions_status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/PackageManagerCompat", b"getUnusedAppRestrictionsStatus",
  b"(Landroid/content/Context;)Lcom/google/common/util/concurrent/ListenableFuture;",
  true,
)

///|
/// Returns the status of Unused App Restrictions for the current application.
/// signature: (Landroid/content/Context;)Lcom/google/common/util/concurrent/ListenableFuture<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/androidx/core/content/PackageManagerCompat#getUnusedAppRestrictionsStatus(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] PackageManagerCompat::get_unused_app_restrictions_status(
  context : T,
) -> @ComGoogleCommonUtilConcurrent.ListenableFuture[@JavaLang.Integer] {
  let value = m_package_manager_compat__get_unused_app_restrictions_status.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @ComGoogleCommonUtilConcurrent.ListenableFuture::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @ComGoogleCommonUtilConcurrent.ListenableFuture::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PackageManagerCompat::cast(
  obj : T,
) -> PackageManagerCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
