///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager.RegistrationListener>
/// java: android.net.nsd.NsdManager$RegistrationListener
pub struct NsdManager_RegistrationListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NsdManager_RegistrationListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NsdManager_RegistrationListener with fn from_jobject(
  obj,
) {
  NsdManager_RegistrationListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for NsdManager_RegistrationListener with fn static_class_name() {
  Some(b"android/net/nsd/NsdManager$RegistrationListener")
}

///|
pub impl Eq for NsdManager_RegistrationListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NsdManager_RegistrationListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NsdManager_RegistrationListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NsdManager_RegistrationListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NsdManager_RegistrationListener with Eq::{equal, not_equal}

///|
pub extend NsdManager_RegistrationListener with Hash::{hash_combine, hash}

///|
pub extend NsdManager_RegistrationListener with Show::{output, to_string}

///|
pub impl @debug.Debug for NsdManager_RegistrationListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NsdManager_RegistrationListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NsdManager_RegistrationListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsNsdManager_RegistrationListener {
  fn as_nsd_manager_registration_listener(Self) -> NsdManager_RegistrationListener
}

///|
pub impl IsNsdManager_RegistrationListener for NsdManager_RegistrationListener with fn as_nsd_manager_registration_listener(
  self,
) {
  self
}

///|
pub extend NsdManager_RegistrationListener with IsNsdManager_RegistrationListener::{
  as_nsd_manager_registration_listener,
}

///|
pub impl @JavaLang.IsObject for NsdManager_RegistrationListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NsdManager_RegistrationListener with @JavaLang.IsObject::{as_object}

///|
let m_nsd_manager_registration_listener__on_registration_failed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdManager$RegistrationListener", b"onRegistrationFailed", b"(Landroid/net/nsd/NsdServiceInfo;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager.RegistrationListener#onRegistrationFailed(android.net.nsd.NsdServiceInfo,%20int)>
pub fn[T : IsNsdServiceInfo] NsdManager_RegistrationListener::on_registration_failed(
  self : NsdManager_RegistrationListener,
  arg0 : T,
  arg1 : Int32,
) -> Unit {
  m_nsd_manager_registration_listener__on_registration_failed.invoke_void_obj_i32(
    self.0,
    arg0.as_nsd_service_info().as_jobject(),
    arg1,
  )
}

///|
let m_nsd_manager_registration_listener__on_service_registered : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdManager$RegistrationListener", b"onServiceRegistered", b"(Landroid/net/nsd/NsdServiceInfo;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager.RegistrationListener#onServiceRegistered(android.net.nsd.NsdServiceInfo)>
pub fn[T : IsNsdServiceInfo] NsdManager_RegistrationListener::on_service_registered(
  self : NsdManager_RegistrationListener,
  arg0 : T,
) -> Unit {
  m_nsd_manager_registration_listener__on_service_registered.invoke_void_obj(
    self.0,
    arg0.as_nsd_service_info().as_jobject(),
  )
}

///|
let m_nsd_manager_registration_listener__on_service_unregistered : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdManager$RegistrationListener", b"onServiceUnregistered", b"(Landroid/net/nsd/NsdServiceInfo;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager.RegistrationListener#onServiceUnregistered(android.net.nsd.NsdServiceInfo)>
pub fn[T : IsNsdServiceInfo] NsdManager_RegistrationListener::on_service_unregistered(
  self : NsdManager_RegistrationListener,
  arg0 : T,
) -> Unit {
  m_nsd_manager_registration_listener__on_service_unregistered.invoke_void_obj(
    self.0,
    arg0.as_nsd_service_info().as_jobject(),
  )
}

///|
let m_nsd_manager_registration_listener__on_unregistration_failed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdManager$RegistrationListener", b"onUnregistrationFailed",
  b"(Landroid/net/nsd/NsdServiceInfo;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager.RegistrationListener#onUnregistrationFailed(android.net.nsd.NsdServiceInfo,%20int)>
pub fn[T : IsNsdServiceInfo] NsdManager_RegistrationListener::on_unregistration_failed(
  self : NsdManager_RegistrationListener,
  arg0 : T,
  arg1 : Int32,
) -> Unit {
  m_nsd_manager_registration_listener__on_unregistration_failed.invoke_void_obj_i32(
    self.0,
    arg0.as_nsd_service_info().as_jobject(),
    arg1,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] NsdManager_RegistrationListener::cast(
  obj : T,
) -> NsdManager_RegistrationListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.net.nsd.NsdManager$RegistrationListener`.
pub fn NsdManager_RegistrationListener::implement(
  on_registration_failed? : (NsdServiceInfo?, Int32) -> Unit raise?,
  on_unregistration_failed? : (NsdServiceInfo?, Int32) -> Unit raise?,
  on_service_registered? : (NsdServiceInfo?) -> Unit raise?,
  on_service_unregistered? : (NsdServiceInfo?) -> Unit raise?,
) -> NsdManager_RegistrationListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/net/nsd/NsdManager$RegistrationListener"],
    (__sig, __args) => {
      if __sig == "onRegistrationFailed(Landroid/net/nsd/NsdServiceInfo;I)V" &&
        __args.length() >= 2 {
        match on_registration_failed {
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
      } else if __sig ==
        "onUnregistrationFailed(Landroid/net/nsd/NsdServiceInfo;I)V" &&
        __args.length() >= 2 {
        match on_unregistration_failed {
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
      } else if __sig ==
        "onServiceRegistered(Landroid/net/nsd/NsdServiceInfo;)V" &&
        __args.length() >= 1 {
        match on_service_registered {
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
      } else if __sig ==
        "onServiceUnregistered(Landroid/net/nsd/NsdServiceInfo;)V" &&
        __args.length() >= 1 {
        match on_service_unregistered {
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
  NsdManager_RegistrationListener::from_jobject(__proxy)
}
