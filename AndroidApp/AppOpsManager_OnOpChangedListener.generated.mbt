///|
/// Callback for notification of changes to operation state.
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager.OnOpChangedListener>
/// java: android.app.AppOpsManager$OnOpChangedListener
pub struct AppOpsManager_OnOpChangedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AppOpsManager_OnOpChangedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AppOpsManager_OnOpChangedListener with fn from_jobject(
  obj,
) {
  AppOpsManager_OnOpChangedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for AppOpsManager_OnOpChangedListener with fn static_class_name() {
  Some(b"android/app/AppOpsManager$OnOpChangedListener")
}

///|
pub impl Eq for AppOpsManager_OnOpChangedListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AppOpsManager_OnOpChangedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AppOpsManager_OnOpChangedListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AppOpsManager_OnOpChangedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AppOpsManager_OnOpChangedListener with Eq::{equal, not_equal}

///|
pub extend AppOpsManager_OnOpChangedListener with Hash::{hash_combine, hash}

///|
pub extend AppOpsManager_OnOpChangedListener with Show::{output, to_string}

///|
pub impl @debug.Debug for AppOpsManager_OnOpChangedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AppOpsManager_OnOpChangedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AppOpsManager_OnOpChangedListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsAppOpsManager_OnOpChangedListener {
  fn as_app_ops_manager_on_op_changed_listener(Self) -> AppOpsManager_OnOpChangedListener
}

///|
pub impl IsAppOpsManager_OnOpChangedListener for AppOpsManager_OnOpChangedListener with fn as_app_ops_manager_on_op_changed_listener(
  self,
) {
  self
}

///|
pub extend AppOpsManager_OnOpChangedListener with IsAppOpsManager_OnOpChangedListener::{
  as_app_ops_manager_on_op_changed_listener,
}

///|
pub impl @JavaLang.IsObject for AppOpsManager_OnOpChangedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AppOpsManager_OnOpChangedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_app_ops_manager_on_op_changed_listener__on_op_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager$OnOpChangedListener", b"onOpChanged", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager.OnOpChangedListener#onOpChanged(java.lang.String,%20java.lang.String)>
pub fn AppOpsManager_OnOpChangedListener::on_op_changed(
  self : AppOpsManager_OnOpChangedListener,
  op : String,
  package_name : String,
) -> Unit {
  let args = m_app_ops_manager_on_op_changed_listener__on_op_changed.borrow_args(
    2,
  )
  args.set_string(0, op)
  args.set_string(1, package_name)
  m_app_ops_manager_on_op_changed_listener__on_op_changed.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_app_ops_manager_on_op_changed_listener__on_op_changed.release_args()
}

///|
let m_app_ops_manager_on_op_changed_listener__on_op_changed_int_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager$OnOpChangedListener", b"onOpChanged", b"(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V",
  false,
)

///|
/// Similar to `#onOpChanged(String, String, int)` but includes the device for which the op mode has changed.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager.OnOpChangedListener#onOpChanged(java.lang.String,%20java.lang.String,%20int,%20java.lang.String)>
pub fn AppOpsManager_OnOpChangedListener::on_op_changed_int_string(
  self : AppOpsManager_OnOpChangedListener,
  op : String,
  package_name : String,
  user_id : Int32,
  persistent_device_id : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_app_ops_manager_on_op_changed_listener__on_op_changed_int_string.borrow_args(
    4,
  )
  args.set_string(0, op)
  args.set_string(1, package_name)
  args.set_i32(2, user_id)
  args.set_string(3, persistent_device_id)
  m_app_ops_manager_on_op_changed_listener__on_op_changed_int_string.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_app_ops_manager_on_op_changed_listener__on_op_changed_int_string.release_args()
}

///|
pub fn AppOpsManager_OnOpChangedListener::on_op_changed_int_string_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] AppOpsManager_OnOpChangedListener::cast(
  obj : T,
) -> AppOpsManager_OnOpChangedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.app.AppOpsManager$OnOpChangedListener.onOpChanged`.
pub fn AppOpsManager_OnOpChangedListener::implement(
  on_op_changed : (String?, String?) -> Unit raise?,
) -> AppOpsManager_OnOpChangedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/app/AppOpsManager$OnOpChangedListener"],
    (__sig, __args) => {
      if __sig == "onOpChanged(Ljava/lang/String;Ljava/lang/String;)V" &&
        __args.length() >= 2 {
        let __a0 : String? = match __args[0] {
          None => None
          Some(obj) => Some(obj.as_string())
        }
        let __a1 : String? = match __args[1] {
          None => None
          Some(obj) => Some(obj.as_string())
        }
        on_op_changed(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  AppOpsManager_OnOpChangedListener::from_jobject(__proxy)
}
