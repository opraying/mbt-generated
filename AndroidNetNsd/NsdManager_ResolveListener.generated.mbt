///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager.ResolveListener>
/// java: android.net.nsd.NsdManager$ResolveListener
pub struct NsdManager_ResolveListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NsdManager_ResolveListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NsdManager_ResolveListener with fn from_jobject(
  obj,
) {
  NsdManager_ResolveListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for NsdManager_ResolveListener with fn static_class_name() {
  Some(b"android/net/nsd/NsdManager$ResolveListener")
}

///|
pub impl Eq for NsdManager_ResolveListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NsdManager_ResolveListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NsdManager_ResolveListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NsdManager_ResolveListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NsdManager_ResolveListener with Eq::{equal, not_equal}

///|
pub extend NsdManager_ResolveListener with Hash::{hash_combine, hash}

///|
pub extend NsdManager_ResolveListener with Show::{output, to_string}

///|
pub impl @debug.Debug for NsdManager_ResolveListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NsdManager_ResolveListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NsdManager_ResolveListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsNsdManager_ResolveListener {
  fn as_nsd_manager_resolve_listener(Self) -> NsdManager_ResolveListener
}

///|
pub impl IsNsdManager_ResolveListener for NsdManager_ResolveListener with fn as_nsd_manager_resolve_listener(
  self,
) {
  self
}

///|
pub extend NsdManager_ResolveListener with IsNsdManager_ResolveListener::{
  as_nsd_manager_resolve_listener,
}

///|
pub impl @JavaLang.IsObject for NsdManager_ResolveListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NsdManager_ResolveListener with @JavaLang.IsObject::{as_object}

///|
let m_nsd_manager_resolve_listener__on_resolution_stopped : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdManager$ResolveListener", b"onResolutionStopped", b"(Landroid/net/nsd/NsdServiceInfo;)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager.ResolveListener#onResolutionStopped(android.net.nsd.NsdServiceInfo)>
pub fn[T : IsNsdServiceInfo] NsdManager_ResolveListener::on_resolution_stopped(
  self : NsdManager_ResolveListener,
  service_info : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_nsd_manager_resolve_listener__on_resolution_stopped.invoke_void_obj(
    self.0,
    service_info.as_nsd_service_info().as_jobject(),
  )
}

///|
pub fn NsdManager_ResolveListener::on_resolution_stopped_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_nsd_manager_resolve_listener__on_resolve_failed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdManager$ResolveListener", b"onResolveFailed", b"(Landroid/net/nsd/NsdServiceInfo;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager.ResolveListener#onResolveFailed(android.net.nsd.NsdServiceInfo,%20int)>
pub fn[T : IsNsdServiceInfo] NsdManager_ResolveListener::on_resolve_failed(
  self : NsdManager_ResolveListener,
  arg0 : T,
  arg1 : Int32,
) -> Unit {
  m_nsd_manager_resolve_listener__on_resolve_failed.invoke_void_obj_i32(
    self.0,
    arg0.as_nsd_service_info().as_jobject(),
    arg1,
  )
}

///|
let m_nsd_manager_resolve_listener__on_service_resolved : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdManager$ResolveListener", b"onServiceResolved", b"(Landroid/net/nsd/NsdServiceInfo;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager.ResolveListener#onServiceResolved(android.net.nsd.NsdServiceInfo)>
pub fn[T : IsNsdServiceInfo] NsdManager_ResolveListener::on_service_resolved(
  self : NsdManager_ResolveListener,
  arg0 : T,
) -> Unit {
  m_nsd_manager_resolve_listener__on_service_resolved.invoke_void_obj(
    self.0,
    arg0.as_nsd_service_info().as_jobject(),
  )
}

///|
let m_nsd_manager_resolve_listener__on_stop_resolution_failed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdManager$ResolveListener", b"onStopResolutionFailed", b"(Landroid/net/nsd/NsdServiceInfo;I)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager.ResolveListener#onStopResolutionFailed(android.net.nsd.NsdServiceInfo,%20int)>
pub fn[T : IsNsdServiceInfo] NsdManager_ResolveListener::on_stop_resolution_failed(
  self : NsdManager_ResolveListener,
  service_info : T,
  error_code : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_nsd_manager_resolve_listener__on_stop_resolution_failed.invoke_void_obj_i32(
    self.0,
    service_info.as_nsd_service_info().as_jobject(),
    error_code,
  )
}

///|
pub fn NsdManager_ResolveListener::on_stop_resolution_failed_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] NsdManager_ResolveListener::cast(
  obj : T,
) -> NsdManager_ResolveListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.net.nsd.NsdManager$ResolveListener`.
pub fn NsdManager_ResolveListener::implement(
  on_resolve_failed? : (NsdServiceInfo?, Int32) -> Unit raise?,
  on_service_resolved? : (NsdServiceInfo?) -> Unit raise?,
) -> NsdManager_ResolveListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/net/nsd/NsdManager$ResolveListener"],
    (__sig, __args) => {
      if __sig == "onResolveFailed(Landroid/net/nsd/NsdServiceInfo;I)V" &&
        __args.length() >= 2 {
        match on_resolve_failed {
          None => None
          Some(__cb) => {
            let __a0 : NsdServiceInfo? = match __args[0] {
              None => None
              Some(obj) => Some(NsdServiceInfo::from_jobject(obj))
            }
            let __a1 = @JniRuntime.unbox_int(__args[1])
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig == "onServiceResolved(Landroid/net/nsd/NsdServiceInfo;)V" &&
        __args.length() >= 1 {
        match on_service_resolved {
          None => None
          Some(__cb) => {
            let __a0 : NsdServiceInfo? = match __args[0] {
              None => None
              Some(obj) => Some(NsdServiceInfo::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else {
        None
      }
    },
  )
  NsdManager_ResolveListener::from_jobject(__proxy)
}
