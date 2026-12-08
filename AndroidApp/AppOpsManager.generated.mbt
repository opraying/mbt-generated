///|
/// App-ops are used for two purposes: Access control and tracking.
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager>
/// java: android.app.AppOpsManager
pub struct AppOpsManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AppOpsManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AppOpsManager with fn from_jobject(obj) {
  AppOpsManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for AppOpsManager with fn static_class_name() {
  Some(b"android/app/AppOpsManager")
}

///|
pub impl Eq for AppOpsManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AppOpsManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AppOpsManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AppOpsManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AppOpsManager with Eq::{equal, not_equal}

///|
pub extend AppOpsManager with Hash::{hash_combine, hash}

///|
pub extend AppOpsManager with Show::{output, to_string}

///|
pub impl @debug.Debug for AppOpsManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AppOpsManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AppOpsManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsAppOpsManager {
  fn as_app_ops_manager(Self) -> AppOpsManager
}

///|
pub impl IsAppOpsManager for AppOpsManager with fn as_app_ops_manager(self) {
  self
}

///|
pub extend AppOpsManager with IsAppOpsManager::{as_app_ops_manager}

///|
pub impl @JavaLang.IsObject for AppOpsManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AppOpsManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#MODE_ALLOWED>
pub const AppOpsManager_MODE_ALLOWED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#MODE_DEFAULT>
pub const AppOpsManager_MODE_DEFAULT : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#MODE_ERRORED>
pub const AppOpsManager_MODE_ERRORED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#MODE_FOREGROUND>
pub const AppOpsManager_MODE_FOREGROUND : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#MODE_IGNORED>
pub const AppOpsManager_MODE_IGNORED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#OPSTR_ADD_VOICEMAIL>
pub const AppOpsManager_OPSTR_ADD_VOICEMAIL : String = "android:add_voicemail"

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#OPSTR_ANSWER_PHONE_CALLS>
pub const AppOpsManager_OPSTR_ANSWER_PHONE_CALLS : String = "android:answer_phone_calls"

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#OPSTR_BODY_SENSORS>
pub const AppOpsManager_OPSTR_BODY_SENSORS : String = "android:body_sensors"

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#OPSTR_CALL_PHONE>
pub const AppOpsManager_OPSTR_CALL_PHONE : String = "android:call_phone"

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#OPSTR_CAMERA>
pub const AppOpsManager_OPSTR_CAMERA : String = "android:camera"

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#OPSTR_COARSE_LOCATION>
pub const AppOpsManager_OPSTR_COARSE_LOCATION : String = "android:coarse_location"

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#OPSTR_FINE_LOCATION>
pub const AppOpsManager_OPSTR_FINE_LOCATION : String = "android:fine_location"

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#OPSTR_GET_USAGE_STATS>
pub const AppOpsManager_OPSTR_GET_USAGE_STATS : String = "android:get_usage_stats"

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#OPSTR_MOCK_LOCATION>
pub const AppOpsManager_OPSTR_MOCK_LOCATION : String = "android:mock_location"

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#OPSTR_MONITOR_HIGH_POWER_LOCATION>
pub const AppOpsManager_OPSTR_MONITOR_HIGH_POWER_LOCATION : String = "android:monitor_location_high_power"

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#OPSTR_MONITOR_LOCATION>
pub const AppOpsManager_OPSTR_MONITOR_LOCATION : String = "android:monitor_location"

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#OPSTR_PICTURE_IN_PICTURE>
pub const AppOpsManager_OPSTR_PICTURE_IN_PICTURE : String = "android:picture_in_picture"

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#OPSTR_PROCESS_OUTGOING_CALLS>
pub const AppOpsManager_OPSTR_PROCESS_OUTGOING_CALLS : String = "android:process_outgoing_calls"

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#OPSTR_READ_CALENDAR>
pub const AppOpsManager_OPSTR_READ_CALENDAR : String = "android:read_calendar"

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#OPSTR_READ_CALL_LOG>
pub const AppOpsManager_OPSTR_READ_CALL_LOG : String = "android:read_call_log"

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#OPSTR_READ_CELL_BROADCASTS>
pub const AppOpsManager_OPSTR_READ_CELL_BROADCASTS : String = "android:read_cell_broadcasts"

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#OPSTR_READ_CONTACTS>
pub const AppOpsManager_OPSTR_READ_CONTACTS : String = "android:read_contacts"

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#OPSTR_READ_EXTERNAL_STORAGE>
pub const AppOpsManager_OPSTR_READ_EXTERNAL_STORAGE : String = "android:read_external_storage"

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#OPSTR_READ_PHONE_NUMBERS>
pub const AppOpsManager_OPSTR_READ_PHONE_NUMBERS : String = "android:read_phone_numbers"

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#OPSTR_READ_PHONE_STATE>
pub const AppOpsManager_OPSTR_READ_PHONE_STATE : String = "android:read_phone_state"

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#OPSTR_READ_SMS>
pub const AppOpsManager_OPSTR_READ_SMS : String = "android:read_sms"

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#OPSTR_RECEIVE_MMS>
pub const AppOpsManager_OPSTR_RECEIVE_MMS : String = "android:receive_mms"

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#OPSTR_RECEIVE_SMS>
pub const AppOpsManager_OPSTR_RECEIVE_SMS : String = "android:receive_sms"

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#OPSTR_RECEIVE_WAP_PUSH>
pub const AppOpsManager_OPSTR_RECEIVE_WAP_PUSH : String = "android:receive_wap_push"

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#OPSTR_RECORD_AUDIO>
pub const AppOpsManager_OPSTR_RECORD_AUDIO : String = "android:record_audio"

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#OPSTR_SEND_SMS>
pub const AppOpsManager_OPSTR_SEND_SMS : String = "android:send_sms"

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#OPSTR_SYSTEM_ALERT_WINDOW>
pub const AppOpsManager_OPSTR_SYSTEM_ALERT_WINDOW : String = "android:system_alert_window"

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#OPSTR_USE_FINGERPRINT>
pub const AppOpsManager_OPSTR_USE_FINGERPRINT : String = "android:use_fingerprint"

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#OPSTR_USE_SIP>
pub const AppOpsManager_OPSTR_USE_SIP : String = "android:use_sip"

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#OPSTR_WRITE_CALENDAR>
pub const AppOpsManager_OPSTR_WRITE_CALENDAR : String = "android:write_calendar"

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#OPSTR_WRITE_CALL_LOG>
pub const AppOpsManager_OPSTR_WRITE_CALL_LOG : String = "android:write_call_log"

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#OPSTR_WRITE_CONTACTS>
pub const AppOpsManager_OPSTR_WRITE_CONTACTS : String = "android:write_contacts"

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#OPSTR_WRITE_EXTERNAL_STORAGE>
pub const AppOpsManager_OPSTR_WRITE_EXTERNAL_STORAGE : String = "android:write_external_storage"

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#OPSTR_WRITE_SETTINGS>
pub const AppOpsManager_OPSTR_WRITE_SETTINGS : String = "android:write_settings"

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#WATCH_FOREGROUND_CHANGES>
pub const AppOpsManager_WATCH_FOREGROUND_CHANGES : Int32 = 1

///|
let m_app_ops_manager__check_op : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager", b"checkOp", b"(Ljava/lang/String;ILjava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#checkOp(java.lang.String,%20int,%20java.lang.String)>
pub fn AppOpsManager::check_op(
  self : AppOpsManager,
  op : String,
  uid : Int32,
  package_name : String,
) -> Int32 {
  let args = m_app_ops_manager__check_op.borrow_args(3)
  args.set_string(0, op)
  args.set_i32(1, uid)
  args.set_string(2, package_name)
  let value = m_app_ops_manager__check_op.invoke_i32(self.0, args)
  args.drop_locals()
  m_app_ops_manager__check_op.release_args()
  value
}

///|
let m_app_ops_manager__check_op_no_throw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager", b"checkOpNoThrow", b"(Ljava/lang/String;ILjava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#checkOpNoThrow(java.lang.String,%20int,%20java.lang.String)>
pub fn AppOpsManager::check_op_no_throw(
  self : AppOpsManager,
  op : String,
  uid : Int32,
  package_name : String,
) -> Int32 {
  let args = m_app_ops_manager__check_op_no_throw.borrow_args(3)
  args.set_string(0, op)
  args.set_i32(1, uid)
  args.set_string(2, package_name)
  let value = m_app_ops_manager__check_op_no_throw.invoke_i32(self.0, args)
  args.drop_locals()
  m_app_ops_manager__check_op_no_throw.release_args()
  value
}

///|
let m_app_ops_manager__check_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager", b"checkPackage", b"(ILjava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#checkPackage(int,%20java.lang.String)>
pub fn AppOpsManager::check_package(
  self : AppOpsManager,
  uid : Int32,
  package_name : String,
) -> Unit {
  let args = m_app_ops_manager__check_package.borrow_args(2)
  args.set_i32(0, uid)
  args.set_string(1, package_name)
  m_app_ops_manager__check_package.invoke_void(self.0, args)
  args.drop_locals()
  m_app_ops_manager__check_package.release_args()
}

///|
let m_app_ops_manager__finish_op : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager", b"finishOp", b"(Ljava/lang/String;ILjava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#finishOp(java.lang.String,%20int,%20java.lang.String)>
pub fn AppOpsManager::finish_op(
  self : AppOpsManager,
  op : String,
  uid : Int32,
  package_name : String,
) -> Unit {
  let args = m_app_ops_manager__finish_op.borrow_args(3)
  args.set_string(0, op)
  args.set_i32(1, uid)
  args.set_string(2, package_name)
  m_app_ops_manager__finish_op.invoke_void(self.0, args)
  args.drop_locals()
  m_app_ops_manager__finish_op.release_args()
}

///|
let m_app_ops_manager__finish_op_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager", b"finishOp", b"(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Report that an application is no longer performing an operation that had previously been started with `#startOp(String, int, String, String, String)`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#finishOp(java.lang.String,%20int,%20java.lang.String,%20java.lang.String)>
pub fn AppOpsManager::finish_op_string(
  self : AppOpsManager,
  op : String,
  uid : Int32,
  package_name : String,
  attribution_tag : String?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_app_ops_manager__finish_op_string.borrow_args(4)
  args.set_string(0, op)
  args.set_i32(1, uid)
  args.set_string(2, package_name)
  args.set_string_opt(3, attribution_tag)
  m_app_ops_manager__finish_op_string.invoke_void(self.0, args)
  args.drop_locals()
  m_app_ops_manager__finish_op_string.release_args()
}

///|
pub fn AppOpsManager::finish_op_string_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_app_ops_manager__finish_proxy_op : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager", b"finishProxyOp", b"(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Report that an application is no longer performing an operation that had previously been started with `#startProxyOp(String, int, String, String, String)`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#finishProxyOp(java.lang.String,%20int,%20java.lang.String,%20java.lang.String)>
pub fn AppOpsManager::finish_proxy_op(
  self : AppOpsManager,
  op : String,
  proxied_uid : Int32,
  proxied_package_name : String,
  proxied_attribution_tag : String?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_app_ops_manager__finish_proxy_op.borrow_args(4)
  args.set_string(0, op)
  args.set_i32(1, proxied_uid)
  args.set_string(2, proxied_package_name)
  args.set_string_opt(3, proxied_attribution_tag)
  m_app_ops_manager__finish_proxy_op.invoke_void(self.0, args)
  args.drop_locals()
  m_app_ops_manager__finish_proxy_op.release_args()
}

///|
pub fn AppOpsManager::finish_proxy_op_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_app_ops_manager__is_op_active : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager", b"isOpActive", b"(Ljava/lang/String;ILjava/lang/String;)Z",
  false,
)

///|
/// Checks whether the given op for a package is active, i.e.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#isOpActive(java.lang.String,%20int,%20java.lang.String)>
pub fn AppOpsManager::is_op_active(
  self : AppOpsManager,
  op : String,
  uid : Int32,
  package_name : String,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_app_ops_manager__is_op_active.borrow_args(3)
  args.set_string(0, op)
  args.set_i32(1, uid)
  args.set_string(2, package_name)
  let value = m_app_ops_manager__is_op_active.invoke_bool(self.0, args)
  args.drop_locals()
  m_app_ops_manager__is_op_active.release_args()
  value
}

///|
pub fn AppOpsManager::is_op_active_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_app_ops_manager__note_op : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager", b"noteOp", b"(Ljava/lang/String;ILjava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#noteOp(java.lang.String,%20int,%20java.lang.String)>
pub fn AppOpsManager::note_op(
  self : AppOpsManager,
  op : String,
  uid : Int32,
  package_name : String,
) -> Int32 {
  let args = m_app_ops_manager__note_op.borrow_args(3)
  args.set_string(0, op)
  args.set_i32(1, uid)
  args.set_string(2, package_name)
  let value = m_app_ops_manager__note_op.invoke_i32(self.0, args)
  args.drop_locals()
  m_app_ops_manager__note_op.release_args()
  value
}

///|
let m_app_ops_manager__note_op_no_throw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager", b"noteOpNoThrow", b"(Ljava/lang/String;ILjava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#noteOpNoThrow(java.lang.String,%20int,%20java.lang.String)>
pub fn AppOpsManager::note_op_no_throw(
  self : AppOpsManager,
  op : String,
  uid : Int32,
  package_name : String,
) -> Int32 {
  let args = m_app_ops_manager__note_op_no_throw.borrow_args(3)
  args.set_string(0, op)
  args.set_i32(1, uid)
  args.set_string(2, package_name)
  let value = m_app_ops_manager__note_op_no_throw.invoke_i32(self.0, args)
  args.drop_locals()
  m_app_ops_manager__note_op_no_throw.release_args()
  value
}

///|
let m_app_ops_manager__note_op_no_throw_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager", b"noteOpNoThrow", b"(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)I",
  false,
)

///|
/// Like `#noteOp(String, int, String, String, String)` but instead of throwing a `SecurityException` it returns `#MODE_ERRORED`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#noteOpNoThrow(java.lang.String,%20int,%20java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn AppOpsManager::note_op_no_throw_string_string(
  self : AppOpsManager,
  op : String,
  uid : Int32,
  package_name : String,
  attribution_tag : String?,
  message : String?,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_app_ops_manager__note_op_no_throw_string_string.borrow_args(5)
  args.set_string(0, op)
  args.set_i32(1, uid)
  args.set_string(2, package_name)
  args.set_string_opt(3, attribution_tag)
  args.set_string_opt(4, message)
  let value = m_app_ops_manager__note_op_no_throw_string_string.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_app_ops_manager__note_op_no_throw_string_string.release_args()
  value
}

///|
pub fn AppOpsManager::note_op_no_throw_string_string_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_app_ops_manager__note_op_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager", b"noteOp", b"(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)I",
  false,
)

///|
/// Make note of an application performing an operation and check if the application is allowed to perform it.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#noteOp(java.lang.String,%20int,%20java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn AppOpsManager::note_op_string_string(
  self : AppOpsManager,
  op : String,
  uid : Int32,
  package_name : String?,
  attribution_tag : String?,
  message : String?,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_app_ops_manager__note_op_string_string.borrow_args(5)
  args.set_string(0, op)
  args.set_i32(1, uid)
  args.set_string_opt(2, package_name)
  args.set_string_opt(3, attribution_tag)
  args.set_string_opt(4, message)
  let value = m_app_ops_manager__note_op_string_string.invoke_i32(self.0, args)
  args.drop_locals()
  m_app_ops_manager__note_op_string_string.release_args()
  value
}

///|
pub fn AppOpsManager::note_op_string_string_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_app_ops_manager__note_proxy_op : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager", b"noteProxyOp", b"(Ljava/lang/String;Ljava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#noteProxyOp(java.lang.String,%20java.lang.String)>
pub fn AppOpsManager::note_proxy_op(
  self : AppOpsManager,
  op : String,
  proxied_package_name : String,
) -> Int32 {
  let args = m_app_ops_manager__note_proxy_op.borrow_args(2)
  args.set_string(0, op)
  args.set_string(1, proxied_package_name)
  let value = m_app_ops_manager__note_proxy_op.invoke_i32(self.0, args)
  args.drop_locals()
  m_app_ops_manager__note_proxy_op.release_args()
  value
}

///|
let m_app_ops_manager__note_proxy_op_int_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager", b"noteProxyOp", b"(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)I",
  false,
)

///|
/// Make note of an application performing an operation on behalf of another application when handling an IPC.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#noteProxyOp(java.lang.String,%20java.lang.String,%20int,%20java.lang.String,%20java.lang.String)>
pub fn AppOpsManager::note_proxy_op_int_string_string(
  self : AppOpsManager,
  op : String,
  proxied_package_name : String?,
  proxied_uid : Int32,
  proxied_attribution_tag : String?,
  message : String?,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_app_ops_manager__note_proxy_op_int_string_string.borrow_args(5)
  args.set_string(0, op)
  args.set_string_opt(1, proxied_package_name)
  args.set_i32(2, proxied_uid)
  args.set_string_opt(3, proxied_attribution_tag)
  args.set_string_opt(4, message)
  let value = m_app_ops_manager__note_proxy_op_int_string_string.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_app_ops_manager__note_proxy_op_int_string_string.release_args()
  value
}

///|
pub fn AppOpsManager::note_proxy_op_int_string_string_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_app_ops_manager__note_proxy_op_no_throw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager", b"noteProxyOpNoThrow", b"(Ljava/lang/String;Ljava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#noteProxyOpNoThrow(java.lang.String,%20java.lang.String)>
pub fn AppOpsManager::note_proxy_op_no_throw(
  self : AppOpsManager,
  op : String,
  proxied_package_name : String,
) -> Int32 {
  let args = m_app_ops_manager__note_proxy_op_no_throw.borrow_args(2)
  args.set_string(0, op)
  args.set_string(1, proxied_package_name)
  let value = m_app_ops_manager__note_proxy_op_no_throw.invoke_i32(self.0, args)
  args.drop_locals()
  m_app_ops_manager__note_proxy_op_no_throw.release_args()
  value
}

///|
let m_app_ops_manager__note_proxy_op_no_throw_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager", b"noteProxyOpNoThrow", b"(Ljava/lang/String;Ljava/lang/String;I)I",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#noteProxyOpNoThrow(java.lang.String,%20java.lang.String,%20int)>
pub fn AppOpsManager::note_proxy_op_no_throw_int(
  self : AppOpsManager,
  op : String,
  proxied_package_name : String?,
  proxied_uid : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_app_ops_manager__note_proxy_op_no_throw_int.borrow_args(3)
  args.set_string(0, op)
  args.set_string_opt(1, proxied_package_name)
  args.set_i32(2, proxied_uid)
  let value = m_app_ops_manager__note_proxy_op_no_throw_int.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_app_ops_manager__note_proxy_op_no_throw_int.release_args()
  value
}

///|
pub fn AppOpsManager::note_proxy_op_no_throw_int_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_app_ops_manager__note_proxy_op_no_throw_int_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager", b"noteProxyOpNoThrow", b"(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)I",
  false,
)

///|
/// Like `#noteProxyOp(String, String, int, String, String)` but instead of throwing a `SecurityException` it returns `#MODE_ERRORED`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#noteProxyOpNoThrow(java.lang.String,%20java.lang.String,%20int,%20java.lang.String,%20java.lang.String)>
pub fn AppOpsManager::note_proxy_op_no_throw_int_string_string(
  self : AppOpsManager,
  op : String,
  proxied_package_name : String?,
  proxied_uid : Int32,
  proxied_attribution_tag : String?,
  message : String?,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_app_ops_manager__note_proxy_op_no_throw_int_string_string.borrow_args(
    5,
  )
  args.set_string(0, op)
  args.set_string_opt(1, proxied_package_name)
  args.set_i32(2, proxied_uid)
  args.set_string_opt(3, proxied_attribution_tag)
  args.set_string_opt(4, message)
  let value = m_app_ops_manager__note_proxy_op_no_throw_int_string_string.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_app_ops_manager__note_proxy_op_no_throw_int_string_string.release_args()
  value
}

///|
pub fn AppOpsManager::note_proxy_op_no_throw_int_string_string_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_app_ops_manager__permission_to_op : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager", b"permissionToOp", b"(Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Gets the app-op name associated with a given permission.
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#permissionToOp(java.lang.String)>
pub fn AppOpsManager::permission_to_op(permission : String) -> String? {
  let args = m_app_ops_manager__permission_to_op.borrow_args(1)
  args.set_string(0, permission)
  let value = m_app_ops_manager__permission_to_op.invoke_static_string(args)
  args.drop_locals()
  m_app_ops_manager__permission_to_op.release_args()
  value
}

///|
let m_app_ops_manager__set_on_op_noted_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager", b"setOnOpNotedCallback", b"(Ljava/util/concurrent/Executor;Landroid/app/AppOpsManager$OnOpNotedCallback;)V",
  false,
)

///|
/// Set a new `OnOpNotedCallback`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#setOnOpNotedCallback(java.util.concurrent.Executor,%20android.app.AppOpsManager.OnOpNotedCallback)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : IsAppOpsManager_OnOpNotedCallback,
] AppOpsManager::set_on_op_noted_callback(
  self : AppOpsManager,
  async_executor : T0?,
  callback : T1?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match async_executor {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_executor().as_jobject()
  }
  let held1 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_app_ops_manager_on_op_noted_callback().as_jobject()
  }
  m_app_ops_manager__set_on_op_noted_callback.invoke_void_obj_obj(
    self.0,
    held0,
    held1,
  )
}

///|
pub fn AppOpsManager::set_on_op_noted_callback_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_app_ops_manager__start_op : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager", b"startOp", b"(Ljava/lang/String;ILjava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#startOp(java.lang.String,%20int,%20java.lang.String)>
pub fn AppOpsManager::start_op(
  self : AppOpsManager,
  op : String,
  uid : Int32,
  package_name : String,
) -> Int32 {
  let args = m_app_ops_manager__start_op.borrow_args(3)
  args.set_string(0, op)
  args.set_i32(1, uid)
  args.set_string(2, package_name)
  let value = m_app_ops_manager__start_op.invoke_i32(self.0, args)
  args.drop_locals()
  m_app_ops_manager__start_op.release_args()
  value
}

///|
let m_app_ops_manager__start_op_no_throw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager", b"startOpNoThrow", b"(Ljava/lang/String;ILjava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#startOpNoThrow(java.lang.String,%20int,%20java.lang.String)>
pub fn AppOpsManager::start_op_no_throw(
  self : AppOpsManager,
  op : String,
  uid : Int32,
  package_name : String,
) -> Int32 {
  let args = m_app_ops_manager__start_op_no_throw.borrow_args(3)
  args.set_string(0, op)
  args.set_i32(1, uid)
  args.set_string(2, package_name)
  let value = m_app_ops_manager__start_op_no_throw.invoke_i32(self.0, args)
  args.drop_locals()
  m_app_ops_manager__start_op_no_throw.release_args()
  value
}

///|
let m_app_ops_manager__start_op_no_throw_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager", b"startOpNoThrow", b"(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)I",
  false,
)

///|
/// Like `#startOp(String, int, String, String, String)` but instead of throwing a `SecurityException` it returns `#MODE_ERRORED`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#startOpNoThrow(java.lang.String,%20int,%20java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn AppOpsManager::start_op_no_throw_string_string(
  self : AppOpsManager,
  op : String,
  uid : Int32,
  package_name : String,
  attribution_tag : String?,
  message : String?,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_app_ops_manager__start_op_no_throw_string_string.borrow_args(5)
  args.set_string(0, op)
  args.set_i32(1, uid)
  args.set_string(2, package_name)
  args.set_string_opt(3, attribution_tag)
  args.set_string_opt(4, message)
  let value = m_app_ops_manager__start_op_no_throw_string_string.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_app_ops_manager__start_op_no_throw_string_string.release_args()
  value
}

///|
pub fn AppOpsManager::start_op_no_throw_string_string_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_app_ops_manager__start_op_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager", b"startOp", b"(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)I",
  false,
)

///|
/// Report that an application has started executing a long-running operation.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#startOp(java.lang.String,%20int,%20java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn AppOpsManager::start_op_string_string(
  self : AppOpsManager,
  op : String,
  uid : Int32,
  package_name : String?,
  attribution_tag : String?,
  message : String?,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_app_ops_manager__start_op_string_string.borrow_args(5)
  args.set_string(0, op)
  args.set_i32(1, uid)
  args.set_string_opt(2, package_name)
  args.set_string_opt(3, attribution_tag)
  args.set_string_opt(4, message)
  let value = m_app_ops_manager__start_op_string_string.invoke_i32(self.0, args)
  args.drop_locals()
  m_app_ops_manager__start_op_string_string.release_args()
  value
}

///|
pub fn AppOpsManager::start_op_string_string_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_app_ops_manager__start_proxy_op : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager", b"startProxyOp", b"(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)I",
  false,
)

///|
/// Report that an application has started executing a long-running operation on behalf of another application when handling an IPC.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#startProxyOp(java.lang.String,%20int,%20java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn AppOpsManager::start_proxy_op(
  self : AppOpsManager,
  op : String,
  proxied_uid : Int32,
  proxied_package_name : String,
  proxied_attribution_tag : String?,
  message : String?,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_app_ops_manager__start_proxy_op.borrow_args(5)
  args.set_string(0, op)
  args.set_i32(1, proxied_uid)
  args.set_string(2, proxied_package_name)
  args.set_string_opt(3, proxied_attribution_tag)
  args.set_string_opt(4, message)
  let value = m_app_ops_manager__start_proxy_op.invoke_i32(self.0, args)
  args.drop_locals()
  m_app_ops_manager__start_proxy_op.release_args()
  value
}

///|
pub fn AppOpsManager::start_proxy_op_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_app_ops_manager__start_proxy_op_no_throw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager", b"startProxyOpNoThrow", b"(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)I",
  false,
)

///|
/// Like `#startProxyOp(String, int, String, String, String)` but instead of throwing a `SecurityException` it returns `#MODE_ERRORED`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#startProxyOpNoThrow(java.lang.String,%20int,%20java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn AppOpsManager::start_proxy_op_no_throw(
  self : AppOpsManager,
  op : String,
  proxied_uid : Int32,
  proxied_package_name : String,
  proxied_attribution_tag : String?,
  message : String?,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_app_ops_manager__start_proxy_op_no_throw.borrow_args(5)
  args.set_string(0, op)
  args.set_i32(1, proxied_uid)
  args.set_string(2, proxied_package_name)
  args.set_string_opt(3, proxied_attribution_tag)
  args.set_string_opt(4, message)
  let value = m_app_ops_manager__start_proxy_op_no_throw.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_app_ops_manager__start_proxy_op_no_throw.release_args()
  value
}

///|
pub fn AppOpsManager::start_proxy_op_no_throw_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_app_ops_manager__start_watching_active : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager", b"startWatchingActive", b"([Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/app/AppOpsManager$OnOpActiveChangedListener;)V",
  false,
)

///|
/// Start watching for changes to the active state of app-ops.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#startWatchingActive(java.lang.String[],%20java.util.concurrent.Executor,%20android.app.AppOpsManager.OnOpActiveChangedListener)>
pub fn[
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : IsAppOpsManager_OnOpActiveChangedListener,
] AppOpsManager::start_watching_active(
  self : AppOpsManager,
  ops : @JniRuntime.JObjectArray[@JavaLang.JString],
  executor : T1,
  callback : T2,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_app_ops_manager__start_watching_active.borrow_args(3)
  let held0 = ops.as_jobject()
  args.set_obj(0, held0)
  let held1 = executor.as_executor().as_jobject()
  args.set_obj(1, held1)
  let held2 = callback
    .as_app_ops_manager_on_op_active_changed_listener()
    .as_jobject()
  args.set_obj(2, held2)
  m_app_ops_manager__start_watching_active.invoke_void(self.0, args)
  m_app_ops_manager__start_watching_active.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn AppOpsManager::start_watching_active_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_app_ops_manager__start_watching_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager", b"startWatchingMode", b"(Ljava/lang/String;Ljava/lang/String;Landroid/app/AppOpsManager$OnOpChangedListener;)V",
  false,
)

///|
/// Monitor for changes to the operating mode for the given op in the given app package.
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#startWatchingMode(java.lang.String,%20java.lang.String,%20android.app.AppOpsManager.OnOpChangedListener)>
pub fn[T : IsAppOpsManager_OnOpChangedListener] AppOpsManager::start_watching_mode(
  self : AppOpsManager,
  op : String,
  package_name : String?,
  callback : T,
) -> Unit {
  let args = m_app_ops_manager__start_watching_mode.borrow_args(3)
  args.set_string(0, op)
  args.set_string_opt(1, package_name)
  let held2 = callback.as_app_ops_manager_on_op_changed_listener().as_jobject()
  args.set_obj(2, held2)
  m_app_ops_manager__start_watching_mode.invoke_void(self.0, args)
  args.drop_locals()
  m_app_ops_manager__start_watching_mode.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_app_ops_manager__start_watching_mode_int_on_op_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager", b"startWatchingMode", b"(Ljava/lang/String;Ljava/lang/String;ILandroid/app/AppOpsManager$OnOpChangedListener;)V",
  false,
)

///|
/// Monitor for changes to the operating mode for the given op in the given app package.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#startWatchingMode(java.lang.String,%20java.lang.String,%20int,%20android.app.AppOpsManager.OnOpChangedListener)>
pub fn[T : IsAppOpsManager_OnOpChangedListener] AppOpsManager::start_watching_mode_int_on_op_changed_listener(
  self : AppOpsManager,
  op : String,
  package_name : String?,
  flags : Int32,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_app_ops_manager__start_watching_mode_int_on_op_changed_listener.borrow_args(
    4,
  )
  args.set_string(0, op)
  args.set_string_opt(1, package_name)
  args.set_i32(2, flags)
  let held3 = callback.as_app_ops_manager_on_op_changed_listener().as_jobject()
  args.set_obj(3, held3)
  m_app_ops_manager__start_watching_mode_int_on_op_changed_listener.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_app_ops_manager__start_watching_mode_int_on_op_changed_listener.release_args()
  @JniRuntime.keepalive(held3)
}

///|
pub fn AppOpsManager::start_watching_mode_int_on_op_changed_listener_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_app_ops_manager__stop_watching_active : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager", b"stopWatchingActive", b"(Landroid/app/AppOpsManager$OnOpActiveChangedListener;)V",
  false,
)

///|
/// Stop watching for changes to the active state of an app-op.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#stopWatchingActive(android.app.AppOpsManager.OnOpActiveChangedListener)>
pub fn[T : IsAppOpsManager_OnOpActiveChangedListener] AppOpsManager::stop_watching_active(
  self : AppOpsManager,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_app_ops_manager__stop_watching_active.invoke_void_obj(
    self.0,
    callback.as_app_ops_manager_on_op_active_changed_listener().as_jobject(),
  )
}

///|
pub fn AppOpsManager::stop_watching_active_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_app_ops_manager__stop_watching_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager", b"stopWatchingMode", b"(Landroid/app/AppOpsManager$OnOpChangedListener;)V",
  false,
)

///|
/// Stop monitoring that was previously started with `#startWatchingMode`.
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#stopWatchingMode(android.app.AppOpsManager.OnOpChangedListener)>
pub fn[T : IsAppOpsManager_OnOpChangedListener] AppOpsManager::stop_watching_mode(
  self : AppOpsManager,
  callback : T,
) -> Unit {
  m_app_ops_manager__stop_watching_mode.invoke_void_obj(
    self.0,
    callback.as_app_ops_manager_on_op_changed_listener().as_jobject(),
  )
}

///|
let m_app_ops_manager__unsafe_check_op : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager", b"unsafeCheckOp", b"(Ljava/lang/String;ILjava/lang/String;)I",
  false,
)

///|
/// Do a quick check for whether an application might be able to perform an operation.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#unsafeCheckOp(java.lang.String,%20int,%20java.lang.String)>
pub fn AppOpsManager::unsafe_check_op(
  self : AppOpsManager,
  op : String,
  uid : Int32,
  package_name : String,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_app_ops_manager__unsafe_check_op.borrow_args(3)
  args.set_string(0, op)
  args.set_i32(1, uid)
  args.set_string(2, package_name)
  let value = m_app_ops_manager__unsafe_check_op.invoke_i32(self.0, args)
  args.drop_locals()
  m_app_ops_manager__unsafe_check_op.release_args()
  value
}

///|
pub fn AppOpsManager::unsafe_check_op_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_app_ops_manager__unsafe_check_op_no_throw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager", b"unsafeCheckOpNoThrow", b"(Ljava/lang/String;ILjava/lang/String;)I",
  false,
)

///|
/// Like `#checkOp` but instead of throwing a `SecurityException` it returns `#MODE_ERRORED`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#unsafeCheckOpNoThrow(java.lang.String,%20int,%20java.lang.String)>
pub fn AppOpsManager::unsafe_check_op_no_throw(
  self : AppOpsManager,
  op : String,
  uid : Int32,
  package_name : String,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_app_ops_manager__unsafe_check_op_no_throw.borrow_args(3)
  args.set_string(0, op)
  args.set_i32(1, uid)
  args.set_string(2, package_name)
  let value = m_app_ops_manager__unsafe_check_op_no_throw.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_app_ops_manager__unsafe_check_op_no_throw.release_args()
  value
}

///|
pub fn AppOpsManager::unsafe_check_op_no_throw_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_app_ops_manager__unsafe_check_op_raw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager", b"unsafeCheckOpRaw", b"(Ljava/lang/String;ILjava/lang/String;)I",
  false,
)

///|
/// Like `#checkOp` but returns the raw mode associated with the op.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#unsafeCheckOpRaw(java.lang.String,%20int,%20java.lang.String)>
pub fn AppOpsManager::unsafe_check_op_raw(
  self : AppOpsManager,
  op : String,
  uid : Int32,
  package_name : String,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_app_ops_manager__unsafe_check_op_raw.borrow_args(3)
  args.set_string(0, op)
  args.set_i32(1, uid)
  args.set_string(2, package_name)
  let value = m_app_ops_manager__unsafe_check_op_raw.invoke_i32(self.0, args)
  args.drop_locals()
  m_app_ops_manager__unsafe_check_op_raw.release_args()
  value
}

///|
pub fn AppOpsManager::unsafe_check_op_raw_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_app_ops_manager__unsafe_check_op_raw_no_throw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager", b"unsafeCheckOpRawNoThrow", b"(Ljava/lang/String;ILjava/lang/String;)I",
  false,
)

///|
/// Like `#unsafeCheckOpNoThrow(String, int, String)` but returns the raw mode associated with the op.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager#unsafeCheckOpRawNoThrow(java.lang.String,%20int,%20java.lang.String)>
pub fn AppOpsManager::unsafe_check_op_raw_no_throw(
  self : AppOpsManager,
  op : String,
  uid : Int32,
  package_name : String,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_app_ops_manager__unsafe_check_op_raw_no_throw.borrow_args(3)
  args.set_string(0, op)
  args.set_i32(1, uid)
  args.set_string(2, package_name)
  let value = m_app_ops_manager__unsafe_check_op_raw_no_throw.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_app_ops_manager__unsafe_check_op_raw_no_throw.release_args()
  value
}

///|
pub fn AppOpsManager::unsafe_check_op_raw_no_throw_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] AppOpsManager::cast(
  obj : T,
) -> AppOpsManager? {
  @JniRuntime.cast(obj.as_jobject())
}
