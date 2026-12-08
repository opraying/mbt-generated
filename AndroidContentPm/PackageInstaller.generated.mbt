///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller>
/// java: android.content.pm.PackageInstaller
pub struct PackageInstaller(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PackageInstaller with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PackageInstaller with fn from_jobject(obj) {
  PackageInstaller(obj)
}

///|
pub impl @JniRuntime.JavaObject for PackageInstaller with fn static_class_name() {
  Some(b"android/content/pm/PackageInstaller")
}

///|
pub impl Eq for PackageInstaller with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PackageInstaller with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PackageInstaller with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PackageInstaller with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PackageInstaller with Eq::{equal, not_equal}

///|
pub extend PackageInstaller with Hash::{hash_combine, hash}

///|
pub extend PackageInstaller with Show::{output, to_string}

///|
pub impl @debug.Debug for PackageInstaller with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PackageInstaller",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PackageInstaller with @debug.Debug::{to_repr}

///|
pub(open) trait IsPackageInstaller {
  fn as_package_installer(Self) -> PackageInstaller
}

///|
pub impl IsPackageInstaller for PackageInstaller with fn as_package_installer(
  self,
) {
  self
}

///|
pub extend PackageInstaller with IsPackageInstaller::{as_package_installer}

///|
pub impl @JavaLang.IsObject for PackageInstaller with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PackageInstaller with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#ACTION_SESSION_COMMITTED>
pub const PackageInstaller_ACTION_SESSION_COMMITTED : String = "android.content.pm.action.SESSION_COMMITTED"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#ACTION_SESSION_DETAILS>
pub const PackageInstaller_ACTION_SESSION_DETAILS : String = "android.content.pm.action.SESSION_DETAILS"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#ACTION_SESSION_UPDATED>
pub const PackageInstaller_ACTION_SESSION_UPDATED : String = "android.content.pm.action.SESSION_UPDATED"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#EXTRA_INSTALL_CONSTRAINTS>
pub const PackageInstaller_EXTRA_INSTALL_CONSTRAINTS : String = "android.content.pm.extra.INSTALL_CONSTRAINTS"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#EXTRA_INSTALL_CONSTRAINTS_RESULT>
pub const PackageInstaller_EXTRA_INSTALL_CONSTRAINTS_RESULT : String = "android.content.pm.extra.INSTALL_CONSTRAINTS_RESULT"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#EXTRA_OTHER_PACKAGE_NAME>
pub const PackageInstaller_EXTRA_OTHER_PACKAGE_NAME : String = "android.content.pm.extra.OTHER_PACKAGE_NAME"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#EXTRA_PACKAGE_NAME>
pub const PackageInstaller_EXTRA_PACKAGE_NAME : String = "android.content.pm.extra.PACKAGE_NAME"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#EXTRA_PRE_APPROVAL>
pub const PackageInstaller_EXTRA_PRE_APPROVAL : String = "android.content.pm.extra.PRE_APPROVAL"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#EXTRA_SESSION>
pub const PackageInstaller_EXTRA_SESSION : String = "android.content.pm.extra.SESSION"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#EXTRA_SESSION_ID>
pub const PackageInstaller_EXTRA_SESSION_ID : String = "android.content.pm.extra.SESSION_ID"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#EXTRA_STATUS>
pub const PackageInstaller_EXTRA_STATUS : String = "android.content.pm.extra.STATUS"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#EXTRA_STATUS_MESSAGE>
pub const PackageInstaller_EXTRA_STATUS_MESSAGE : String = "android.content.pm.extra.STATUS_MESSAGE"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#EXTRA_STORAGE_PATH>
pub const PackageInstaller_EXTRA_STORAGE_PATH : String = "android.content.pm.extra.STORAGE_PATH"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#EXTRA_UNARCHIVE_ALL_USERS>
pub const PackageInstaller_EXTRA_UNARCHIVE_ALL_USERS : String = "android.content.pm.extra.UNARCHIVE_ALL_USERS"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#EXTRA_UNARCHIVE_ID>
pub const PackageInstaller_EXTRA_UNARCHIVE_ID : String = "android.content.pm.extra.UNARCHIVE_ID"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#EXTRA_UNARCHIVE_PACKAGE_NAME>
pub const PackageInstaller_EXTRA_UNARCHIVE_PACKAGE_NAME : String = "android.content.pm.extra.UNARCHIVE_PACKAGE_NAME"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#EXTRA_UNARCHIVE_STATUS>
pub const PackageInstaller_EXTRA_UNARCHIVE_STATUS : String = "android.content.pm.extra.UNARCHIVE_STATUS"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#PACKAGE_SOURCE_DOWNLOADED_FILE>
pub const PackageInstaller_PACKAGE_SOURCE_DOWNLOADED_FILE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#PACKAGE_SOURCE_LOCAL_FILE>
pub const PackageInstaller_PACKAGE_SOURCE_LOCAL_FILE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#PACKAGE_SOURCE_OTHER>
pub const PackageInstaller_PACKAGE_SOURCE_OTHER : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#PACKAGE_SOURCE_STORE>
pub const PackageInstaller_PACKAGE_SOURCE_STORE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#PACKAGE_SOURCE_UNSPECIFIED>
pub const PackageInstaller_PACKAGE_SOURCE_UNSPECIFIED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#STATUS_FAILURE>
pub const PackageInstaller_STATUS_FAILURE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#STATUS_FAILURE_ABORTED>
pub const PackageInstaller_STATUS_FAILURE_ABORTED : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#STATUS_FAILURE_BLOCKED>
pub const PackageInstaller_STATUS_FAILURE_BLOCKED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#STATUS_FAILURE_CONFLICT>
pub const PackageInstaller_STATUS_FAILURE_CONFLICT : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#STATUS_FAILURE_INCOMPATIBLE>
pub const PackageInstaller_STATUS_FAILURE_INCOMPATIBLE : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#STATUS_FAILURE_INVALID>
pub const PackageInstaller_STATUS_FAILURE_INVALID : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#STATUS_FAILURE_STORAGE>
pub const PackageInstaller_STATUS_FAILURE_STORAGE : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#STATUS_FAILURE_TIMEOUT>
pub const PackageInstaller_STATUS_FAILURE_TIMEOUT : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#STATUS_PENDING_USER_ACTION>
pub const PackageInstaller_STATUS_PENDING_USER_ACTION : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#STATUS_SUCCESS>
pub const PackageInstaller_STATUS_SUCCESS : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#UNARCHIVAL_ERROR_INSTALLER_DISABLED>
pub const PackageInstaller_UNARCHIVAL_ERROR_INSTALLER_DISABLED : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#UNARCHIVAL_ERROR_INSTALLER_UNINSTALLED>
pub const PackageInstaller_UNARCHIVAL_ERROR_INSTALLER_UNINSTALLED : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#UNARCHIVAL_ERROR_INSUFFICIENT_STORAGE>
pub const PackageInstaller_UNARCHIVAL_ERROR_INSUFFICIENT_STORAGE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#UNARCHIVAL_ERROR_NO_CONNECTIVITY>
pub const PackageInstaller_UNARCHIVAL_ERROR_NO_CONNECTIVITY : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#UNARCHIVAL_ERROR_USER_ACTION_NEEDED>
pub const PackageInstaller_UNARCHIVAL_ERROR_USER_ACTION_NEEDED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#UNARCHIVAL_GENERIC_ERROR>
pub const PackageInstaller_UNARCHIVAL_GENERIC_ERROR : Int32 = 100

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#UNARCHIVAL_OK>
pub const PackageInstaller_UNARCHIVAL_OK : Int32 = 0

///|
let m_package_installer__abandon_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller", b"abandonSession", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#abandonSession(int)>
pub fn PackageInstaller::abandon_session(
  self : PackageInstaller,
  session_id : Int32,
) -> Unit {
  m_package_installer__abandon_session.invoke_void_i32(self.0, session_id)
}

///|
let m_package_installer__active_staged_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller", b"getActiveStagedSession", b"()Landroid/content/pm/PackageInstaller$SessionInfo;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#getActiveStagedSession()>
pub fn PackageInstaller::active_staged_session(
  self : PackageInstaller,
) -> PackageInstaller_SessionInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_package_installer__active_staged_session.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(PackageInstaller_SessionInfo::from_jobject(obj))
  }
}

///|
pub fn PackageInstaller::active_staged_session_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_package_installer__active_staged_sessions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller", b"getActiveStagedSessions", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/content/pm/PackageInstaller$SessionInfo;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#getActiveStagedSessions()>
pub fn PackageInstaller::active_staged_sessions(
  self : PackageInstaller,
) -> @JavaUtil.List[PackageInstaller_SessionInfo] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_package_installer__active_staged_sessions.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn PackageInstaller::active_staged_sessions_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_package_installer__all_sessions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller", b"getAllSessions", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/content/pm/PackageInstaller$SessionInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#getAllSessions()>
pub fn PackageInstaller::all_sessions(
  self : PackageInstaller,
) -> @JavaUtil.List[PackageInstaller_SessionInfo] {
  let value = m_package_installer__all_sessions.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_package_installer__check_install_constraints : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller", b"checkInstallConstraints", b"(Ljava/util/List;Landroid/content/pm/PackageInstaller$InstallConstraints;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V",
  false,
)

///|
/// signature: (Ljava/util/List<Ljava/lang/String;>;Landroid/content/pm/PackageInstaller$InstallConstraints;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer<Landroid/content/pm/PackageInstaller$InstallConstraintsResult;>;)V
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#checkInstallConstraints(java.util.List,%20android.content.pm.PackageInstaller.InstallConstraints,%20java.util.concurrent.Executor,%20java.util.function.Consumer)>
pub fn[
  T0 : @JavaUtil.IsList,
  T1 : IsPackageInstaller_InstallConstraints,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : @JavaUtilFunction.IsConsumer,
] PackageInstaller::check_install_constraints(
  self : PackageInstaller,
  package_names : T0,
  constraints : T1,
  executor : T2,
  callback : T3,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_package_installer__check_install_constraints.borrow_args(4)
  let held0 = package_names.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = constraints
    .as_package_installer_install_constraints()
    .as_jobject()
  args.set_obj(1, held1)
  let held2 = executor.as_executor().as_jobject()
  args.set_obj(2, held2)
  let held3 = callback.as_consumer().as_jobject()
  args.set_obj(3, held3)
  m_package_installer__check_install_constraints.invoke_void(self.0, args)
  m_package_installer__check_install_constraints.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
pub fn PackageInstaller::check_install_constraints_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer__commit_session_after_install_constraints_are_met : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller", b"commitSessionAfterInstallConstraintsAreMet",
  b"(ILandroid/content/IntentSender;Landroid/content/pm/PackageInstaller$InstallConstraints;J)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#commitSessionAfterInstallConstraintsAreMet(int,%20android.content.IntentSender,%20android.content.pm.PackageInstaller.InstallConstraints,%20long)>
pub fn[
  T1 : @AndroidContent.IsIntentSender,
  T2 : IsPackageInstaller_InstallConstraints,
] PackageInstaller::commit_session_after_install_constraints_are_met(
  self : PackageInstaller,
  session_id : Int32,
  status_receiver : T1,
  constraints : T2,
  timeout_millis : Int64,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_package_installer__commit_session_after_install_constraints_are_met.borrow_args(
    4,
  )
  args.set_i32(0, session_id)
  let held1 = status_receiver.as_intent_sender().as_jobject()
  args.set_obj(1, held1)
  let held2 = constraints
    .as_package_installer_install_constraints()
    .as_jobject()
  args.set_obj(2, held2)
  args.set_i64(3, timeout_millis)
  m_package_installer__commit_session_after_install_constraints_are_met.invoke_void(
    self.0,
    args,
  )
  m_package_installer__commit_session_after_install_constraints_are_met.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn PackageInstaller::commit_session_after_install_constraints_are_met_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer__create_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller", b"createSession", b"(Landroid/content/pm/PackageInstaller$SessionParams;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#createSession(android.content.pm.PackageInstaller.SessionParams)>
pub fn[T : IsPackageInstaller_SessionParams] PackageInstaller::create_session(
  self : PackageInstaller,
  params : T,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_package_installer__create_session.invoke_i32_obj(
    self.0,
    params.as_package_installer_session_params().as_jobject(),
  )
  @JniRuntime.check_jni()
  value
}

///|
let m_package_installer__get_session_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller", b"getSessionInfo", b"(I)Landroid/content/pm/PackageInstaller$SessionInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#getSessionInfo(int)>
pub fn PackageInstaller::get_session_info(
  self : PackageInstaller,
  session_id : Int32,
) -> PackageInstaller_SessionInfo? {
  let value = m_package_installer__get_session_info.invoke_obj_i32(
    self.0,
    session_id,
  )
  match value {
    None => None
    Some(obj) => Some(PackageInstaller_SessionInfo::from_jobject(obj))
  }
}

///|
let m_package_installer__install_existing_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller", b"installExistingPackage", b"(Ljava/lang/String;ILandroid/content/IntentSender;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#installExistingPackage(java.lang.String,%20int,%20android.content.IntentSender)>
pub fn[T : @AndroidContent.IsIntentSender] PackageInstaller::install_existing_package(
  self : PackageInstaller,
  package_name : String,
  install_reason : Int32,
  status_receiver : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_package_installer__install_existing_package.borrow_args(3)
  args.set_string(0, package_name)
  args.set_i32(1, install_reason)
  let held2 = match status_receiver {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent_sender().as_jobject()
  }
  args.set_obj(2, held2)
  m_package_installer__install_existing_package.invoke_void(self.0, args)
  args.drop_locals()
  m_package_installer__install_existing_package.release_args()
  @JniRuntime.keepalive(held2)
}

///|
pub fn PackageInstaller::install_existing_package_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_package_installer__install_package_archived : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller", b"installPackageArchived", b"(Landroid/content/pm/ArchivedPackageInfo;Landroid/content/pm/PackageInstaller$SessionParams;Landroid/content/IntentSender;)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#installPackageArchived(android.content.pm.ArchivedPackageInfo,%20android.content.pm.PackageInstaller.SessionParams,%20android.content.IntentSender)>
pub fn[
  T0 : IsArchivedPackageInfo,
  T1 : IsPackageInstaller_SessionParams,
  T2 : @AndroidContent.IsIntentSender,
] PackageInstaller::install_package_archived(
  self : PackageInstaller,
  archived_package_info : T0,
  session_params : T1,
  status_receiver : T2,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_package_installer__install_package_archived.borrow_args(3)
  let held0 = archived_package_info.as_archived_package_info().as_jobject()
  args.set_obj(0, held0)
  let held1 = session_params.as_package_installer_session_params().as_jobject()
  args.set_obj(1, held1)
  let held2 = status_receiver.as_intent_sender().as_jobject()
  args.set_obj(2, held2)
  m_package_installer__install_package_archived.invoke_void(self.0, args)
  m_package_installer__install_package_archived.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn PackageInstaller::install_package_archived_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_package_installer__my_sessions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller", b"getMySessions", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/content/pm/PackageInstaller$SessionInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#getMySessions()>
pub fn PackageInstaller::my_sessions(
  self : PackageInstaller,
) -> @JavaUtil.List[PackageInstaller_SessionInfo] {
  let value = m_package_installer__my_sessions.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_package_installer__open_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller", b"openSession", b"(I)Landroid/content/pm/PackageInstaller$Session;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#openSession(int)>
pub fn PackageInstaller::open_session(
  self : PackageInstaller,
  session_id : Int32,
) -> PackageInstaller_Session raise @JniRuntime.JniError {
  let value = m_package_installer__open_session.invoke_obj_i32(
    self.0,
    session_id,
  )
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      PackageInstaller_Session::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PackageInstaller_Session::from_jobject(obj)
  }
}

///|
let m_package_installer__register_session_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller", b"registerSessionCallback", b"(Landroid/content/pm/PackageInstaller$SessionCallback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#registerSessionCallback(android.content.pm.PackageInstaller.SessionCallback)>
pub fn[T : IsPackageInstaller_SessionCallback] PackageInstaller::register_session_callback(
  self : PackageInstaller,
  callback : T,
) -> Unit {
  m_package_installer__register_session_callback.invoke_void_obj(
    self.0,
    callback.as_package_installer_session_callback().as_jobject(),
  )
}

///|
let m_package_installer__register_session_callback_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller", b"registerSessionCallback", b"(Landroid/content/pm/PackageInstaller$SessionCallback;Landroid/os/Handler;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#registerSessionCallback(android.content.pm.PackageInstaller.SessionCallback,%20android.os.Handler)>
pub fn[T0 : IsPackageInstaller_SessionCallback, T1 : @AndroidOs.IsHandler] PackageInstaller::register_session_callback_handler(
  self : PackageInstaller,
  callback : T0,
  handler : T1,
) -> Unit {
  m_package_installer__register_session_callback_handler.invoke_void_obj_obj(
    self.0,
    callback.as_package_installer_session_callback().as_jobject(),
    handler.as_handler().as_jobject(),
  )
}

///|
let m_package_installer__report_unarchival_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller", b"reportUnarchivalState", b"(Landroid/content/pm/PackageInstaller$UnarchivalState;)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#reportUnarchivalState(android.content.pm.PackageInstaller.UnarchivalState)>
pub fn[T : IsPackageInstaller_UnarchivalState] PackageInstaller::report_unarchival_state(
  self : PackageInstaller,
  unarchival_state : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_package_installer__report_unarchival_state.invoke_void_obj(
    self.0,
    unarchival_state.as_package_installer_unarchival_state().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
pub fn PackageInstaller::report_unarchival_state_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_package_installer__report_unarchival_status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller", b"reportUnarchivalStatus", b"(IIJLandroid/app/PendingIntent;)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#reportUnarchivalStatus(int,%20int,%20long,%20android.app.PendingIntent)>
pub fn PackageInstaller::report_unarchival_status(
  self : PackageInstaller,
  unarchive_id : Int32,
  status : Int32,
  required_storage_bytes : Int64,
  user_action_intent : @JniRuntime.JObject?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_package_installer__report_unarchival_status.borrow_args(4)
  args.set_i32(0, unarchive_id)
  args.set_i32(1, status)
  args.set_i64(2, required_storage_bytes)
  let held3 = match user_action_intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  args.set_obj(3, held3)
  m_package_installer__report_unarchival_status.invoke_void(self.0, args)
  m_package_installer__report_unarchival_status.release_args()
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
}

///|
pub fn PackageInstaller::report_unarchival_status_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_package_installer__request_archive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller", b"requestArchive", b"(Ljava/lang/String;Landroid/content/IntentSender;)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#requestArchive(java.lang.String,%20android.content.IntentSender)>
pub fn[T : @AndroidContent.IsIntentSender] PackageInstaller::request_archive(
  self : PackageInstaller,
  package_name : String,
  status_receiver : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_package_installer__request_archive.borrow_args(2)
  args.set_string(0, package_name)
  let held1 = status_receiver.as_intent_sender().as_jobject()
  args.set_obj(1, held1)
  m_package_installer__request_archive.invoke_void(self.0, args)
  args.drop_locals()
  m_package_installer__request_archive.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

///|
pub fn PackageInstaller::request_archive_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_package_installer__request_unarchive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller", b"requestUnarchive", b"(Ljava/lang/String;Landroid/content/IntentSender;)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#requestUnarchive(java.lang.String,%20android.content.IntentSender)>
pub fn[T : @AndroidContent.IsIntentSender] PackageInstaller::request_unarchive(
  self : PackageInstaller,
  package_name : String,
  status_receiver : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_package_installer__request_unarchive.borrow_args(2)
  args.set_string(0, package_name)
  let held1 = status_receiver.as_intent_sender().as_jobject()
  args.set_obj(1, held1)
  m_package_installer__request_unarchive.invoke_void(self.0, args)
  args.drop_locals()
  m_package_installer__request_unarchive.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

///|
pub fn PackageInstaller::request_unarchive_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_package_installer__staged_sessions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller", b"getStagedSessions", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/content/pm/PackageInstaller$SessionInfo;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#getStagedSessions()>
pub fn PackageInstaller::staged_sessions(
  self : PackageInstaller,
) -> @JavaUtil.List[PackageInstaller_SessionInfo] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_package_installer__staged_sessions.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn PackageInstaller::staged_sessions_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_package_installer__uninstall : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller", b"uninstall", b"(Ljava/lang/String;Landroid/content/IntentSender;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#uninstall(java.lang.String,%20android.content.IntentSender)>
pub fn[T : @AndroidContent.IsIntentSender] PackageInstaller::uninstall(
  self : PackageInstaller,
  package_name : String,
  status_receiver : T,
) -> Unit {
  let args = m_package_installer__uninstall.borrow_args(2)
  args.set_string(0, package_name)
  let held1 = status_receiver.as_intent_sender().as_jobject()
  args.set_obj(1, held1)
  m_package_installer__uninstall.invoke_void(self.0, args)
  args.drop_locals()
  m_package_installer__uninstall.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_package_installer__uninstall_existing_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller", b"uninstallExistingPackage", b"(Ljava/lang/String;Landroid/content/IntentSender;)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#uninstallExistingPackage(java.lang.String,%20android.content.IntentSender)>
pub fn[T : @AndroidContent.IsIntentSender] PackageInstaller::uninstall_existing_package(
  self : PackageInstaller,
  package_name : String,
  status_receiver : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_package_installer__uninstall_existing_package.borrow_args(2)
  args.set_string(0, package_name)
  let held1 = match status_receiver {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent_sender().as_jobject()
  }
  args.set_obj(1, held1)
  m_package_installer__uninstall_existing_package.invoke_void(self.0, args)
  args.drop_locals()
  m_package_installer__uninstall_existing_package.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn PackageInstaller::uninstall_existing_package_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_package_installer__uninstall_versioned_package_int_intent_sender : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller", b"uninstall", b"(Landroid/content/pm/VersionedPackage;ILandroid/content/IntentSender;)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#uninstall(android.content.pm.VersionedPackage,%20int,%20android.content.IntentSender)>
pub fn[T0 : IsVersionedPackage, T2 : @AndroidContent.IsIntentSender] PackageInstaller::uninstall_versioned_package_int_intent_sender(
  self : PackageInstaller,
  versioned_package : T0,
  flags : Int32,
  status_receiver : T2,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_package_installer__uninstall_versioned_package_int_intent_sender.borrow_args(
    3,
  )
  let held0 = versioned_package.as_versioned_package().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  let held2 = status_receiver.as_intent_sender().as_jobject()
  args.set_obj(2, held2)
  m_package_installer__uninstall_versioned_package_int_intent_sender.invoke_void(
    self.0,
    args,
  )
  m_package_installer__uninstall_versioned_package_int_intent_sender.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
pub fn PackageInstaller::uninstall_versioned_package_int_intent_sender_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer__uninstall_versioned_package_intent_sender : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller", b"uninstall", b"(Landroid/content/pm/VersionedPackage;Landroid/content/IntentSender;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#uninstall(android.content.pm.VersionedPackage,%20android.content.IntentSender)>
pub fn[T0 : IsVersionedPackage, T1 : @AndroidContent.IsIntentSender] PackageInstaller::uninstall_versioned_package_intent_sender(
  self : PackageInstaller,
  versioned_package : T0,
  status_receiver : T1,
) -> Unit {
  m_package_installer__uninstall_versioned_package_intent_sender.invoke_void_obj_obj(
    self.0,
    versioned_package.as_versioned_package().as_jobject(),
    status_receiver.as_intent_sender().as_jobject(),
  )
}

///|
let m_package_installer__unregister_session_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller", b"unregisterSessionCallback", b"(Landroid/content/pm/PackageInstaller$SessionCallback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#unregisterSessionCallback(android.content.pm.PackageInstaller.SessionCallback)>
pub fn[T : IsPackageInstaller_SessionCallback] PackageInstaller::unregister_session_callback(
  self : PackageInstaller,
  callback : T,
) -> Unit {
  m_package_installer__unregister_session_callback.invoke_void_obj(
    self.0,
    callback.as_package_installer_session_callback().as_jobject(),
  )
}

///|
let m_package_installer__update_session_app_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller", b"updateSessionAppIcon", b"(ILandroid/graphics/Bitmap;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#updateSessionAppIcon(int,%20android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] PackageInstaller::update_session_app_icon(
  self : PackageInstaller,
  session_id : Int32,
  app_icon : T?,
) -> Unit {
  let held1 = match app_icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bitmap().as_jobject()
  }
  m_package_installer__update_session_app_icon.invoke_void_i32_obj(
    self.0,
    session_id,
    held1,
  )
}

///|
let m_package_installer__update_session_app_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller", b"updateSessionAppLabel", b"(ILjava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#updateSessionAppLabel(int,%20java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] PackageInstaller::update_session_app_label(
  self : PackageInstaller,
  session_id : Int32,
  app_label : T,
) -> Unit {
  m_package_installer__update_session_app_label.invoke_void_i32_obj(
    self.0,
    session_id,
    app_label.to_char_sequence(),
  )
}

///|
let m_package_installer__wait_for_install_constraints : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller", b"waitForInstallConstraints", b"(Ljava/util/List;Landroid/content/pm/PackageInstaller$InstallConstraints;Landroid/content/IntentSender;J)V",
  false,
)

///|
/// signature: (Ljava/util/List<Ljava/lang/String;>;Landroid/content/pm/PackageInstaller$InstallConstraints;Landroid/content/IntentSender;J)V
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller#waitForInstallConstraints(java.util.List,%20android.content.pm.PackageInstaller.InstallConstraints,%20android.content.IntentSender,%20long)>
pub fn[
  T0 : @JavaUtil.IsList,
  T1 : IsPackageInstaller_InstallConstraints,
  T2 : @AndroidContent.IsIntentSender,
] PackageInstaller::wait_for_install_constraints(
  self : PackageInstaller,
  package_names : T0,
  constraints : T1,
  callback : T2,
  timeout_millis : Int64,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_package_installer__wait_for_install_constraints.borrow_args(4)
  let held0 = package_names.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = constraints
    .as_package_installer_install_constraints()
    .as_jobject()
  args.set_obj(1, held1)
  let held2 = callback.as_intent_sender().as_jobject()
  args.set_obj(2, held2)
  args.set_i64(3, timeout_millis)
  m_package_installer__wait_for_install_constraints.invoke_void(self.0, args)
  m_package_installer__wait_for_install_constraints.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn PackageInstaller::wait_for_install_constraints_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] PackageInstaller::cast(
  obj : T,
) -> PackageInstaller? {
  @JniRuntime.cast(obj.as_jobject())
}
