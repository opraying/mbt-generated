///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager.ServiceInfoCallback>
/// java: android.net.nsd.NsdManager$ServiceInfoCallback
pub struct NsdManager_ServiceInfoCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NsdManager_ServiceInfoCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NsdManager_ServiceInfoCallback with fn from_jobject(
  obj,
) {
  NsdManager_ServiceInfoCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for NsdManager_ServiceInfoCallback with fn static_class_name() {
  Some(b"android/net/nsd/NsdManager$ServiceInfoCallback")
}

///|
pub impl Eq for NsdManager_ServiceInfoCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NsdManager_ServiceInfoCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NsdManager_ServiceInfoCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NsdManager_ServiceInfoCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NsdManager_ServiceInfoCallback with Eq::{equal, not_equal}

///|
pub extend NsdManager_ServiceInfoCallback with Hash::{hash_combine, hash}

///|
pub extend NsdManager_ServiceInfoCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for NsdManager_ServiceInfoCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NsdManager_ServiceInfoCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NsdManager_ServiceInfoCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsNsdManager_ServiceInfoCallback {
  fn as_nsd_manager_service_info_callback(Self) -> NsdManager_ServiceInfoCallback
}

///|
pub impl IsNsdManager_ServiceInfoCallback for NsdManager_ServiceInfoCallback with fn as_nsd_manager_service_info_callback(
  self,
) {
  self
}

///|
pub extend NsdManager_ServiceInfoCallback with IsNsdManager_ServiceInfoCallback::{
  as_nsd_manager_service_info_callback,
}

///|
pub impl @JavaLang.IsObject for NsdManager_ServiceInfoCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NsdManager_ServiceInfoCallback with @JavaLang.IsObject::{as_object}

///|
let m_nsd_manager_service_info_callback__on_service_info_callback_registration_failed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdManager$ServiceInfoCallback", b"onServiceInfoCallbackRegistrationFailed",
  b"(I)V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager.ServiceInfoCallback#onServiceInfoCallbackRegistrationFailed(int)>
pub fn NsdManager_ServiceInfoCallback::on_service_info_callback_registration_failed(
  self : NsdManager_ServiceInfoCallback,
  arg0 : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_nsd_manager_service_info_callback__on_service_info_callback_registration_failed.invoke_void_i32(
    self.0,
    arg0,
  )
}

///|
pub fn NsdManager_ServiceInfoCallback::on_service_info_callback_registration_failed_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_nsd_manager_service_info_callback__on_service_info_callback_unregistered : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdManager$ServiceInfoCallback", b"onServiceInfoCallbackUnregistered",
  b"()V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager.ServiceInfoCallback#onServiceInfoCallbackUnregistered()>
pub fn NsdManager_ServiceInfoCallback::on_service_info_callback_unregistered(
  self : NsdManager_ServiceInfoCallback,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_nsd_manager_service_info_callback__on_service_info_callback_unregistered.invoke_void_0(
    self.0,
  )
}

///|
pub fn NsdManager_ServiceInfoCallback::on_service_info_callback_unregistered_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_nsd_manager_service_info_callback__on_service_lost : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdManager$ServiceInfoCallback", b"onServiceLost", b"()V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager.ServiceInfoCallback#onServiceLost()>
pub fn NsdManager_ServiceInfoCallback::on_service_lost(
  self : NsdManager_ServiceInfoCallback,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_nsd_manager_service_info_callback__on_service_lost.invoke_void_0(self.0)
}

///|
pub fn NsdManager_ServiceInfoCallback::on_service_lost_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_nsd_manager_service_info_callback__on_service_updated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdManager$ServiceInfoCallback", b"onServiceUpdated", b"(Landroid/net/nsd/NsdServiceInfo;)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager.ServiceInfoCallback#onServiceUpdated(android.net.nsd.NsdServiceInfo)>
pub fn[T : IsNsdServiceInfo] NsdManager_ServiceInfoCallback::on_service_updated(
  self : NsdManager_ServiceInfoCallback,
  arg0 : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_nsd_manager_service_info_callback__on_service_updated.invoke_void_obj(
    self.0,
    arg0.as_nsd_service_info().as_jobject(),
  )
}

///|
pub fn NsdManager_ServiceInfoCallback::on_service_updated_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] NsdManager_ServiceInfoCallback::cast(
  obj : T,
) -> NsdManager_ServiceInfoCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.net.nsd.NsdManager$ServiceInfoCallback`.
pub fn NsdManager_ServiceInfoCallback::implement(
  on_service_info_callback_registration_failed? : (Int32) -> Unit raise?,
  on_service_updated? : (NsdServiceInfo) -> Unit raise?,
  on_service_lost? : () -> Unit raise?,
  on_service_info_callback_unregistered? : () -> Unit raise?,
) -> NsdManager_ServiceInfoCallback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/net/nsd/NsdManager$ServiceInfoCallback"],
    (__sig, __args) => {
      if __sig == "onServiceInfoCallbackRegistrationFailed(I)V" &&
        __args.length() >= 1 {
        match on_service_info_callback_registration_failed {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            __cb(__a0)
            None
          }
        }
      } else if __sig == "onServiceUpdated(Landroid/net/nsd/NsdServiceInfo;)V" &&
        __args.length() >= 1 {
        match on_service_updated {
          None => None
          Some(__cb) => {
            let __a0 : NsdServiceInfo = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                NsdServiceInfo::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => NsdServiceInfo::from_jobject(obj)
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "onServiceLost()V" {
        match on_service_lost {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig == "onServiceInfoCallbackUnregistered()V" {
        match on_service_info_callback_unregistered {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else {
        None
      }
    },
  )
  NsdManager_ServiceInfoCallback::from_jobject(__proxy)
}
