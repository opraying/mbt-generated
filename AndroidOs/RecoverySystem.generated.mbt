///|
/// RecoverySystem contains methods for interacting with the Android recovery system (the separate partition that can be used to install system updates, wipe user data, etc.)
/// Docs: <https://developer.android.com/reference/android/os/RecoverySystem>
/// java: android.os.RecoverySystem
pub struct RecoverySystem(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecoverySystem with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecoverySystem with fn from_jobject(obj) {
  RecoverySystem(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecoverySystem with fn static_class_name() {
  Some(b"android/os/RecoverySystem")
}

///|
pub impl Eq for RecoverySystem with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RecoverySystem with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecoverySystem with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecoverySystem with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecoverySystem with Eq::{equal, not_equal}

///|
pub extend RecoverySystem with Hash::{hash_combine, hash}

///|
pub extend RecoverySystem with Show::{output, to_string}

///|
pub impl @debug.Debug for RecoverySystem with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RecoverySystem",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecoverySystem with @debug.Debug::{to_repr}

///|
pub(open) trait IsRecoverySystem {
  fn as_recovery_system(Self) -> RecoverySystem
}

///|
pub impl IsRecoverySystem for RecoverySystem with fn as_recovery_system(self) {
  self
}

///|
pub extend RecoverySystem with IsRecoverySystem::{as_recovery_system}

///|
pub impl @JavaLang.IsObject for RecoverySystem with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecoverySystem with @JavaLang.IsObject::{as_object}

///|
let m_recovery_system__install_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/RecoverySystem", b"installPackage", b"(Landroid/content/Context;Ljava/io/File;)V",
  true,
)

///|
/// Reboots the device in order to install the given update package.
/// Docs: <https://developer.android.com/reference/android/os/RecoverySystem#installPackage(android.content.Context,%20java.io.File)>
pub fn[T : @JavaIo.IsFile] RecoverySystem::install_package(
  context : @JniRuntime.JObject,
  package_file : T,
) -> Unit raise @JniRuntime.JniError {
  let args = m_recovery_system__install_package.borrow_args(2)
  let held0 = context.as_jobject()
  args.set_obj(0, held0)
  let held1 = package_file.as_file().as_jobject()
  args.set_obj(1, held1)
  m_recovery_system__install_package.invoke_static_void(args)
  m_recovery_system__install_package.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

///|
let m_recovery_system__reboot_wipe_cache : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/RecoverySystem", b"rebootWipeCache", b"(Landroid/content/Context;)V",
  true,
)

///|
/// Reboot into the recovery system to wipe the /cache partition.
/// Docs: <https://developer.android.com/reference/android/os/RecoverySystem#rebootWipeCache(android.content.Context)>
pub fn RecoverySystem::reboot_wipe_cache(
  context : @JniRuntime.JObject,
) -> Unit raise @JniRuntime.JniError {
  m_recovery_system__reboot_wipe_cache.invoke_static_void_obj(
    context.as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_recovery_system__reboot_wipe_user_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/RecoverySystem", b"rebootWipeUserData", b"(Landroid/content/Context;)V",
  true,
)

///|
/// Reboots the device and wipes the user data and cache partitions.
/// Docs: <https://developer.android.com/reference/android/os/RecoverySystem#rebootWipeUserData(android.content.Context)>
pub fn RecoverySystem::reboot_wipe_user_data(
  context : @JniRuntime.JObject,
) -> Unit raise @JniRuntime.JniError {
  m_recovery_system__reboot_wipe_user_data.invoke_static_void_obj(
    context.as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_recovery_system__verify_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/RecoverySystem", b"verifyPackage", b"(Ljava/io/File;Landroid/os/RecoverySystem$ProgressListener;Ljava/io/File;)V",
  true,
)

///|
/// Verify the cryptographic signature of a system update package before installing it.
/// Docs: <https://developer.android.com/reference/android/os/RecoverySystem#verifyPackage(java.io.File,%20android.os.RecoverySystem.ProgressListener,%20java.io.File)>
pub fn[
  T0 : @JavaIo.IsFile,
  T1 : IsRecoverySystem_ProgressListener,
  T2 : @JavaIo.IsFile,
] RecoverySystem::verify_package(
  package_file : T0,
  listener : T1,
  device_certs_zip_file : T2,
) -> Unit raise @JniRuntime.JniError {
  let args = m_recovery_system__verify_package.borrow_args(3)
  let held0 = package_file.as_file().as_jobject()
  args.set_obj(0, held0)
  let held1 = listener.as_recovery_system_progress_listener().as_jobject()
  args.set_obj(1, held1)
  let held2 = device_certs_zip_file.as_file().as_jobject()
  args.set_obj(2, held2)
  m_recovery_system__verify_package.invoke_static_void(args)
  m_recovery_system__verify_package.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] RecoverySystem::cast(
  obj : T,
) -> RecoverySystem? {
  @JniRuntime.cast(obj.as_jobject())
}
