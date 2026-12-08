///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager.ComponentInfoFlags>
/// java: android.content.pm.PackageManager$ComponentInfoFlags
pub struct PackageManager_ComponentInfoFlags(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PackageManager_ComponentInfoFlags with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PackageManager_ComponentInfoFlags with fn from_jobject(
  obj,
) {
  PackageManager_ComponentInfoFlags(obj)
}

///|
pub impl @JniRuntime.JavaObject for PackageManager_ComponentInfoFlags with fn static_class_name() {
  Some(b"android/content/pm/PackageManager$ComponentInfoFlags")
}

///|
pub impl Eq for PackageManager_ComponentInfoFlags with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PackageManager_ComponentInfoFlags with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PackageManager_ComponentInfoFlags with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PackageManager_ComponentInfoFlags with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PackageManager_ComponentInfoFlags with Eq::{equal, not_equal}

///|
pub extend PackageManager_ComponentInfoFlags with Hash::{hash_combine, hash}

///|
pub extend PackageManager_ComponentInfoFlags with Show::{output, to_string}

///|
pub impl @debug.Debug for PackageManager_ComponentInfoFlags with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PackageManager_ComponentInfoFlags",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PackageManager_ComponentInfoFlags with @debug.Debug::{to_repr}

///|
pub(open) trait IsPackageManager_ComponentInfoFlags {
  fn as_package_manager_component_info_flags(Self) -> PackageManager_ComponentInfoFlags
}

///|
pub impl IsPackageManager_ComponentInfoFlags for PackageManager_ComponentInfoFlags with fn as_package_manager_component_info_flags(
  self,
) {
  self
}

///|
pub extend PackageManager_ComponentInfoFlags with IsPackageManager_ComponentInfoFlags::{
  as_package_manager_component_info_flags,
}

///|
pub impl @JavaLang.IsObject for PackageManager_ComponentInfoFlags with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PackageManager_ComponentInfoFlags with @JavaLang.IsObject::{
  as_object,
}

///|
let m_package_manager_component_info_flags__of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager$ComponentInfoFlags", b"of", b"(J)Landroid/content/pm/PackageManager$ComponentInfoFlags;",
  true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager.ComponentInfoFlags#of(long)>
pub fn PackageManager_ComponentInfoFlags::of(
  value : Int64,
) -> PackageManager_ComponentInfoFlags raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_package_manager_component_info_flags__of.borrow_args(1)
  args.set_i64(0, value)
  let value = m_package_manager_component_info_flags__of.invoke_static_obj(args)
  m_package_manager_component_info_flags__of.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      PackageManager_ComponentInfoFlags::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PackageManager_ComponentInfoFlags::from_jobject(obj)
  }
}

///|
pub fn PackageManager_ComponentInfoFlags::of_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_package_manager_component_info_flags__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager$ComponentInfoFlags", b"getValue", b"()J", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager.ComponentInfoFlags#getValue()>
pub fn PackageManager_ComponentInfoFlags::value(
  self : PackageManager_ComponentInfoFlags,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_package_manager_component_info_flags__value.invoke_i64_0(self.0)
  value
}

///|
pub fn PackageManager_ComponentInfoFlags::value_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] PackageManager_ComponentInfoFlags::cast(
  obj : T,
) -> PackageManager_ComponentInfoFlags? {
  @JniRuntime.cast(obj.as_jobject())
}
