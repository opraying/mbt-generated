///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionCallback>
/// java: android.content.pm.PackageInstaller$SessionCallback
pub struct PackageInstaller_SessionCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PackageInstaller_SessionCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PackageInstaller_SessionCallback with fn from_jobject(
  obj,
) {
  PackageInstaller_SessionCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for PackageInstaller_SessionCallback with fn static_class_name() {
  Some(b"android/content/pm/PackageInstaller$SessionCallback")
}

///|
pub impl Eq for PackageInstaller_SessionCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PackageInstaller_SessionCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PackageInstaller_SessionCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PackageInstaller_SessionCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PackageInstaller_SessionCallback with Eq::{equal, not_equal}

///|
pub extend PackageInstaller_SessionCallback with Hash::{hash_combine, hash}

///|
pub extend PackageInstaller_SessionCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for PackageInstaller_SessionCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PackageInstaller_SessionCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PackageInstaller_SessionCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsPackageInstaller_SessionCallback {
  fn as_package_installer_session_callback(Self) -> PackageInstaller_SessionCallback
}

///|
pub impl IsPackageInstaller_SessionCallback for PackageInstaller_SessionCallback with fn as_package_installer_session_callback(
  self,
) {
  self
}

///|
pub extend PackageInstaller_SessionCallback with IsPackageInstaller_SessionCallback::{
  as_package_installer_session_callback,
}

///|
pub impl @JavaLang.IsObject for PackageInstaller_SessionCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PackageInstaller_SessionCallback with @JavaLang.IsObject::{as_object}

///|
let m_package_installer_session_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionCallback", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionCallback#SessionCallback()>
pub fn PackageInstaller_SessionCallback::new() -> PackageInstaller_SessionCallback {
  let made = m_package_installer_session_callback__new.invoke_new_0()
  match made {
    Some(obj) => PackageInstaller_SessionCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PackageInstaller_SessionCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_package_installer_session_callback__on_active_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionCallback", b"onActiveChanged", b"(IZ)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionCallback#onActiveChanged(int,%20boolean)>
pub fn PackageInstaller_SessionCallback::on_active_changed(
  self : PackageInstaller_SessionCallback,
  arg0 : Int32,
  arg1 : Bool,
) -> Unit {
  let args = m_package_installer_session_callback__on_active_changed.borrow_args(
    2,
  )
  args.set_i32(0, arg0)
  args.set_bool(1, arg1)
  m_package_installer_session_callback__on_active_changed.invoke_void(
    self.0,
    args,
  )
  m_package_installer_session_callback__on_active_changed.release_args()
}

///|
let m_package_installer_session_callback__on_badging_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionCallback", b"onBadgingChanged", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionCallback#onBadgingChanged(int)>
pub fn PackageInstaller_SessionCallback::on_badging_changed(
  self : PackageInstaller_SessionCallback,
  arg0 : Int32,
) -> Unit {
  m_package_installer_session_callback__on_badging_changed.invoke_void_i32(
    self.0,
    arg0,
  )
}

///|
let m_package_installer_session_callback__on_created : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionCallback", b"onCreated", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionCallback#onCreated(int)>
pub fn PackageInstaller_SessionCallback::on_created(
  self : PackageInstaller_SessionCallback,
  arg0 : Int32,
) -> Unit {
  m_package_installer_session_callback__on_created.invoke_void_i32(self.0, arg0)
}

///|
let m_package_installer_session_callback__on_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionCallback", b"onFinished", b"(IZ)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionCallback#onFinished(int,%20boolean)>
pub fn PackageInstaller_SessionCallback::on_finished(
  self : PackageInstaller_SessionCallback,
  arg0 : Int32,
  arg1 : Bool,
) -> Unit {
  let args = m_package_installer_session_callback__on_finished.borrow_args(2)
  args.set_i32(0, arg0)
  args.set_bool(1, arg1)
  m_package_installer_session_callback__on_finished.invoke_void(self.0, args)
  m_package_installer_session_callback__on_finished.release_args()
}

///|
let m_package_installer_session_callback__on_progress_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionCallback", b"onProgressChanged", b"(IF)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionCallback#onProgressChanged(int,%20float)>
pub fn PackageInstaller_SessionCallback::on_progress_changed(
  self : PackageInstaller_SessionCallback,
  arg0 : Int32,
  arg1 : Float,
) -> Unit {
  m_package_installer_session_callback__on_progress_changed.invoke_void_i32_f32(
    self.0,
    arg0,
    arg1,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] PackageInstaller_SessionCallback::cast(
  obj : T,
) -> PackageInstaller_SessionCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
