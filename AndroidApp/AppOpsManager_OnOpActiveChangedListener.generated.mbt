///|
/// Callback for notification of changes to operation active state.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager.OnOpActiveChangedListener>
/// java: android.app.AppOpsManager$OnOpActiveChangedListener
pub struct AppOpsManager_OnOpActiveChangedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AppOpsManager_OnOpActiveChangedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AppOpsManager_OnOpActiveChangedListener with fn from_jobject(
  obj,
) {
  AppOpsManager_OnOpActiveChangedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for AppOpsManager_OnOpActiveChangedListener with fn static_class_name() {
  Some(b"android/app/AppOpsManager$OnOpActiveChangedListener")
}

///|
pub impl Eq for AppOpsManager_OnOpActiveChangedListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AppOpsManager_OnOpActiveChangedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AppOpsManager_OnOpActiveChangedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AppOpsManager_OnOpActiveChangedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AppOpsManager_OnOpActiveChangedListener with Eq::{equal, not_equal}

///|
pub extend AppOpsManager_OnOpActiveChangedListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AppOpsManager_OnOpActiveChangedListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AppOpsManager_OnOpActiveChangedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AppOpsManager_OnOpActiveChangedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AppOpsManager_OnOpActiveChangedListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsAppOpsManager_OnOpActiveChangedListener {
  fn as_app_ops_manager_on_op_active_changed_listener(Self) -> AppOpsManager_OnOpActiveChangedListener
}

///|
pub impl IsAppOpsManager_OnOpActiveChangedListener for AppOpsManager_OnOpActiveChangedListener with fn as_app_ops_manager_on_op_active_changed_listener(
  self,
) {
  self
}

///|
pub extend AppOpsManager_OnOpActiveChangedListener with IsAppOpsManager_OnOpActiveChangedListener::{
  as_app_ops_manager_on_op_active_changed_listener,
}

///|
pub impl @JavaLang.IsObject for AppOpsManager_OnOpActiveChangedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AppOpsManager_OnOpActiveChangedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_app_ops_manager_on_op_active_changed_listener__on_op_active_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager$OnOpActiveChangedListener", b"onOpActiveChanged", b"(Ljava/lang/String;ILjava/lang/String;Z)V",
  false,
)

///|
/// Called when the active state of an app-op changes.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager.OnOpActiveChangedListener#onOpActiveChanged(java.lang.String,%20int,%20java.lang.String,%20boolean)>
pub fn AppOpsManager_OnOpActiveChangedListener::on_op_active_changed(
  self : AppOpsManager_OnOpActiveChangedListener,
  op : String,
  uid : Int32,
  package_name : String,
  active : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_app_ops_manager_on_op_active_changed_listener__on_op_active_changed.borrow_args(
    4,
  )
  args.set_string(0, op)
  args.set_i32(1, uid)
  args.set_string(2, package_name)
  args.set_bool(3, active)
  m_app_ops_manager_on_op_active_changed_listener__on_op_active_changed.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_app_ops_manager_on_op_active_changed_listener__on_op_active_changed.release_args()
}

///|
pub fn AppOpsManager_OnOpActiveChangedListener::on_op_active_changed_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_app_ops_manager_on_op_active_changed_listener__on_op_active_changed_string_int_bool_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager$OnOpActiveChangedListener", b"onOpActiveChanged", b"(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;IZII)V",
  false,
)

///|
/// Similar to `#onOpActiveChanged(String, int, String, String, boolean, int, int)`, but also includes the virtual device id of the op is now active or inactive.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager.OnOpActiveChangedListener#onOpActiveChanged(java.lang.String,%20int,%20java.lang.String,%20java.lang.String,%20int,%20boolean,%20int,%20int)>
pub fn AppOpsManager_OnOpActiveChangedListener::on_op_active_changed_string_int_bool_int_int(
  self : AppOpsManager_OnOpActiveChangedListener,
  op : String,
  uid : Int32,
  package_name : String,
  attribution_tag : String?,
  virtual_device_id : Int32,
  active : Bool,
  attribution_flags : Int32,
  attribution_chain_id : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_app_ops_manager_on_op_active_changed_listener__on_op_active_changed_string_int_bool_int_int.borrow_args(
    8,
  )
  args.set_string(0, op)
  args.set_i32(1, uid)
  args.set_string(2, package_name)
  args.set_string_opt(3, attribution_tag)
  args.set_i32(4, virtual_device_id)
  args.set_bool(5, active)
  args.set_i32(6, attribution_flags)
  args.set_i32(7, attribution_chain_id)
  m_app_ops_manager_on_op_active_changed_listener__on_op_active_changed_string_int_bool_int_int.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_app_ops_manager_on_op_active_changed_listener__on_op_active_changed_string_int_bool_int_int.release_args()
}

///|
pub fn AppOpsManager_OnOpActiveChangedListener::on_op_active_changed_string_int_bool_int_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] AppOpsManager_OnOpActiveChangedListener::cast(
  obj : T,
) -> AppOpsManager_OnOpActiveChangedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.app.AppOpsManager$OnOpActiveChangedListener.onOpActiveChanged`.
pub fn AppOpsManager_OnOpActiveChangedListener::implement(
  on_op_active_changed : (String, Int32, String, Bool) -> Unit raise?,
) -> AppOpsManager_OnOpActiveChangedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/app/AppOpsManager$OnOpActiveChangedListener"],
    (__sig, __args) => {
      if __sig == "onOpActiveChanged(Ljava/lang/String;ILjava/lang/String;Z)V" &&
        __args.length() >= 4 {
        let __a0 : String = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            ""
          }
          Some(obj) => obj.as_string()
        }
        let __a1 = @JniRuntime.unbox_int(__args[1])
        let __a2 : String = match __args[2] {
          None => {
            @JniRuntime.abort_null()
            ""
          }
          Some(obj) => obj.as_string()
        }
        let __a3 = @JniRuntime.unbox_bool(__args[3])
        on_op_active_changed(__a0, __a1, __a2, __a3)
        None
      } else {
        None
      }
    },
  )
  AppOpsManager_OnOpActiveChangedListener::from_jobject(__proxy)
}
