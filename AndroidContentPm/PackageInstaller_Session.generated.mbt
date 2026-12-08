///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.Session>
/// java: android.content.pm.PackageInstaller$Session
pub struct PackageInstaller_Session(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PackageInstaller_Session with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PackageInstaller_Session with fn from_jobject(
  obj,
) {
  PackageInstaller_Session(obj)
}

///|
pub impl @JniRuntime.JavaObject for PackageInstaller_Session with fn static_class_name() {
  Some(b"android/content/pm/PackageInstaller$Session")
}

///|
pub impl Eq for PackageInstaller_Session with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PackageInstaller_Session with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PackageInstaller_Session with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PackageInstaller_Session with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PackageInstaller_Session with Eq::{equal, not_equal}

///|
pub extend PackageInstaller_Session with Hash::{hash_combine, hash}

///|
pub extend PackageInstaller_Session with Show::{output, to_string}

///|
pub impl @debug.Debug for PackageInstaller_Session with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PackageInstaller_Session",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PackageInstaller_Session with @debug.Debug::{to_repr}

///|
pub(open) trait IsPackageInstaller_Session {
  fn as_package_installer_session(Self) -> PackageInstaller_Session
}

///|
pub impl IsPackageInstaller_Session for PackageInstaller_Session with fn as_package_installer_session(
  self,
) {
  self
}

///|
pub extend PackageInstaller_Session with IsPackageInstaller_Session::{
  as_package_installer_session,
}

///|
pub impl @JavaIo.IsCloseable for PackageInstaller_Session with fn as_closeable(
  self,
) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend PackageInstaller_Session with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for PackageInstaller_Session with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend PackageInstaller_Session with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for PackageInstaller_Session with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PackageInstaller_Session with @JavaLang.IsObject::{as_object}

///|
let m_package_installer_session__abandon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$Session", b"abandon", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.Session#abandon()>
pub fn PackageInstaller_Session::abandon(
  self : PackageInstaller_Session,
) -> Unit {
  m_package_installer_session__abandon.invoke_void_0(self.0)
}

///|
let m_package_installer_session__add_child_session_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$Session", b"addChildSessionId", b"(I)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.Session#addChildSessionId(int)>
pub fn PackageInstaller_Session::add_child_session_id(
  self : PackageInstaller_Session,
  session_id : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_package_installer_session__add_child_session_id.invoke_void_i32(
    self.0,
    session_id,
  )
}

///|
pub fn PackageInstaller_Session::add_child_session_id_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_package_installer_session__app_metadata : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$Session", b"getAppMetadata", b"()Landroid/os/PersistableBundle;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.Session#getAppMetadata()>
pub fn PackageInstaller_Session::app_metadata(
  self : PackageInstaller_Session,
) -> @AndroidOs.PersistableBundle raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_package_installer_session__app_metadata.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.PersistableBundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.PersistableBundle::from_jobject(obj)
  }
}

///|
pub fn PackageInstaller_Session::app_metadata_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_session__child_session_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$Session", b"getChildSessionIds", b"()[I",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.Session#getChildSessionIds()>
pub fn PackageInstaller_Session::child_session_ids(
  self : PackageInstaller_Session,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_package_installer_session__child_session_ids.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
pub fn PackageInstaller_Session::child_session_ids_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_package_installer_session__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$Session", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.Session#close()>
pub fn PackageInstaller_Session::close(self : PackageInstaller_Session) -> Unit {
  m_package_installer_session__close.invoke_void_0(self.0)
}

///|
let m_package_installer_session__commit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$Session", b"commit", b"(Landroid/content/IntentSender;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.Session#commit(android.content.IntentSender)>
pub fn[T : @AndroidContent.IsIntentSender] PackageInstaller_Session::commit(
  self : PackageInstaller_Session,
  status_receiver : T,
) -> Unit {
  m_package_installer_session__commit.invoke_void_obj(
    self.0,
    status_receiver.as_intent_sender().as_jobject(),
  )
}

///|
let m_package_installer_session__fsync : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$Session", b"fsync", b"(Ljava/io/OutputStream;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.Session#fsync(java.io.OutputStream)>
pub fn[T : @JavaIo.IsOutputStream] PackageInstaller_Session::fsync(
  self : PackageInstaller_Session,
  out : T,
) -> Unit raise @JniRuntime.JniError {
  m_package_installer_session__fsync.invoke_void_obj(
    self.0,
    out.as_output_stream().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_package_installer_session__is_application_enabled_setting_persistent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$Session", b"isApplicationEnabledSettingPersistent",
  b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.Session#isApplicationEnabledSettingPersistent()>
pub fn PackageInstaller_Session::is_application_enabled_setting_persistent(
  self : PackageInstaller_Session,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_package_installer_session__is_application_enabled_setting_persistent.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn PackageInstaller_Session::is_application_enabled_setting_persistent_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_session__is_multi_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$Session", b"isMultiPackage", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.Session#isMultiPackage()>
pub fn PackageInstaller_Session::is_multi_package(
  self : PackageInstaller_Session,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_package_installer_session__is_multi_package.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn PackageInstaller_Session::is_multi_package_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_package_installer_session__is_request_update_ownership : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$Session", b"isRequestUpdateOwnership", b"()Z",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.Session#isRequestUpdateOwnership()>
pub fn PackageInstaller_Session::is_request_update_ownership(
  self : PackageInstaller_Session,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_package_installer_session__is_request_update_ownership.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn PackageInstaller_Session::is_request_update_ownership_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_session__is_staged : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$Session", b"isStaged", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.Session#isStaged()>
pub fn PackageInstaller_Session::is_staged(
  self : PackageInstaller_Session,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_package_installer_session__is_staged.invoke_bool_0(self.0)
  value
}

///|
pub fn PackageInstaller_Session::is_staged_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_package_installer_session__names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$Session", b"getNames", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.Session#getNames()>
pub fn PackageInstaller_Session::names(
  self : PackageInstaller_Session,
) -> @JniRuntime.JObjectArray[@JavaLang.JString] raise @JniRuntime.JniError {
  let value = m_package_installer_session__names.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_package_installer_session__open_read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$Session", b"openRead", b"(Ljava/lang/String;)Ljava/io/InputStream;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.Session#openRead(java.lang.String)>
pub fn PackageInstaller_Session::open_read(
  self : PackageInstaller_Session,
  name : String,
) -> @JavaIo.InputStream raise @JniRuntime.JniError {
  let args = m_package_installer_session__open_read.borrow_args(1)
  args.set_string(0, name)
  let value = m_package_installer_session__open_read.invoke_obj(self.0, args)
  args.drop_locals()
  m_package_installer_session__open_read.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaIo.InputStream::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaIo.InputStream::from_jobject(obj)
  }
}

///|
let m_package_installer_session__open_write : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$Session", b"openWrite", b"(Ljava/lang/String;JJ)Ljava/io/OutputStream;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.Session#openWrite(java.lang.String,%20long,%20long)>
pub fn PackageInstaller_Session::open_write(
  self : PackageInstaller_Session,
  name : String,
  offset_bytes : Int64,
  length_bytes : Int64,
) -> @JavaIo.OutputStream raise @JniRuntime.JniError {
  let args = m_package_installer_session__open_write.borrow_args(3)
  args.set_string(0, name)
  args.set_i64(1, offset_bytes)
  args.set_i64(2, length_bytes)
  let value = m_package_installer_session__open_write.invoke_obj(self.0, args)
  args.drop_locals()
  m_package_installer_session__open_write.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaIo.OutputStream::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaIo.OutputStream::from_jobject(obj)
  }
}

///|
let m_package_installer_session__parent_session_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$Session", b"getParentSessionId", b"()I",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.Session#getParentSessionId()>
pub fn PackageInstaller_Session::parent_session_id(
  self : PackageInstaller_Session,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_package_installer_session__parent_session_id.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn PackageInstaller_Session::parent_session_id_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_package_installer_session__remove_child_session_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$Session", b"removeChildSessionId", b"(I)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.Session#removeChildSessionId(int)>
pub fn PackageInstaller_Session::remove_child_session_id(
  self : PackageInstaller_Session,
  session_id : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_package_installer_session__remove_child_session_id.invoke_void_i32(
    self.0,
    session_id,
  )
}

///|
pub fn PackageInstaller_Session::remove_child_session_id_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_package_installer_session__remove_split : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$Session", b"removeSplit", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.Session#removeSplit(java.lang.String)>
pub fn PackageInstaller_Session::remove_split(
  self : PackageInstaller_Session,
  split_name : String,
) -> Unit raise @JniRuntime.JniError {
  let args = m_package_installer_session__remove_split.borrow_args(1)
  args.set_string(0, split_name)
  m_package_installer_session__remove_split.invoke_void(self.0, args)
  args.drop_locals()
  m_package_installer_session__remove_split.release_args()
  @JniRuntime.check_jni()
}

///|
let m_package_installer_session__request_checksums : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$Session", b"requestChecksums", b"(Ljava/lang/String;ILjava/util/List;Ljava/util/concurrent/Executor;Landroid/content/pm/PackageManager$OnChecksumsReadyListener;)V",
  false,
)

///|
/// signature: (Ljava/lang/String;ILjava/util/List<Ljava/security/cert/Certificate;>;Ljava/util/concurrent/Executor;Landroid/content/pm/PackageManager$OnChecksumsReadyListener;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.Session#requestChecksums(java.lang.String,%20int,%20java.util.List,%20java.util.concurrent.Executor,%20android.content.pm.PackageManager.OnChecksumsReadyListener)>
pub fn[
  T2 : @JavaUtil.IsList,
  T3 : @JavaUtilConcurrent.IsExecutor,
  T4 : IsPackageManager_OnChecksumsReadyListener,
] PackageInstaller_Session::request_checksums(
  self : PackageInstaller_Session,
  name : String,
  required : Int32,
  trusted_installers : T2,
  executor : T3,
  on_checksums_ready_listener : T4,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_package_installer_session__request_checksums.borrow_args(5)
  args.set_string(0, name)
  args.set_i32(1, required)
  let held2 = trusted_installers.as_list().as_jobject()
  args.set_obj(2, held2)
  let held3 = executor.as_executor().as_jobject()
  args.set_obj(3, held3)
  let held4 = on_checksums_ready_listener
    .as_package_manager_on_checksums_ready_listener()
    .as_jobject()
  args.set_obj(4, held4)
  m_package_installer_session__request_checksums.invoke_void(self.0, args)
  args.drop_locals()
  m_package_installer_session__request_checksums.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.check_jni()
}

///|
pub fn PackageInstaller_Session::request_checksums_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_package_installer_session__request_user_preapproval : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$Session", b"requestUserPreapproval", b"(Landroid/content/pm/PackageInstaller$PreapprovalDetails;Landroid/content/IntentSender;)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.Session#requestUserPreapproval(android.content.pm.PackageInstaller.PreapprovalDetails,%20android.content.IntentSender)>
pub fn[
  T0 : IsPackageInstaller_PreapprovalDetails,
  T1 : @AndroidContent.IsIntentSender,
] PackageInstaller_Session::request_user_preapproval(
  self : PackageInstaller_Session,
  details : T0,
  status_receiver : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_package_installer_session__request_user_preapproval.invoke_void_obj_obj(
    self.0,
    details.as_package_installer_preapproval_details().as_jobject(),
    status_receiver.as_intent_sender().as_jobject(),
  )
}

///|
pub fn PackageInstaller_Session::request_user_preapproval_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_session__set_app_metadata : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$Session", b"setAppMetadata", b"(Landroid/os/PersistableBundle;)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.Session#setAppMetadata(android.os.PersistableBundle)>
pub fn[T : @AndroidOs.IsPersistableBundle] PackageInstaller_Session::set_app_metadata(
  self : PackageInstaller_Session,
  data : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let held0 = match data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_persistable_bundle().as_jobject()
  }
  m_package_installer_session__set_app_metadata.invoke_void_obj(self.0, held0)
  @JniRuntime.check_jni()
}

///|
pub fn PackageInstaller_Session::set_app_metadata_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_session__set_checksums : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$Session", b"setChecksums", b"(Ljava/lang/String;Ljava/util/List;[B)V",
  false,
)

///|
/// signature: (Ljava/lang/String;Ljava/util/List<Landroid/content/pm/Checksum;>;[B)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.Session#setChecksums(java.lang.String,%20java.util.List,%20byte[])>
pub fn[T : @JavaUtil.IsList] PackageInstaller_Session::set_checksums(
  self : PackageInstaller_Session,
  name : String,
  checksums : T,
  signature : @JniRuntime.JByteArray?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_package_installer_session__set_checksums.borrow_args(3)
  args.set_string(0, name)
  let held1 = checksums.as_list().as_jobject()
  args.set_obj(1, held1)
  let held2 = match signature {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(2, held2)
  m_package_installer_session__set_checksums.invoke_void(self.0, args)
  args.drop_locals()
  m_package_installer_session__set_checksums.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
pub fn PackageInstaller_Session::set_checksums_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_package_installer_session__set_staging_progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$Session", b"setStagingProgress", b"(F)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.Session#setStagingProgress(float)>
pub fn PackageInstaller_Session::set_staging_progress(
  self : PackageInstaller_Session,
  progress : Float,
) -> Unit {
  m_package_installer_session__set_staging_progress.invoke_void_f32(
    self.0,
    progress,
  )
}

///|
let m_package_installer_session__transfer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$Session", b"transfer", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.Session#transfer(java.lang.String)>
pub fn PackageInstaller_Session::transfer(
  self : PackageInstaller_Session,
  package_name : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let args = m_package_installer_session__transfer.borrow_args(1)
  args.set_string(0, package_name)
  m_package_installer_session__transfer.invoke_void(self.0, args)
  args.drop_locals()
  m_package_installer_session__transfer.release_args()
  @JniRuntime.check_jni()
}

///|
pub fn PackageInstaller_Session::transfer_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
pub fn[T : @JniRuntime.JavaObject] PackageInstaller_Session::cast(
  obj : T,
) -> PackageInstaller_Session? {
  @JniRuntime.cast(obj.as_jobject())
}
