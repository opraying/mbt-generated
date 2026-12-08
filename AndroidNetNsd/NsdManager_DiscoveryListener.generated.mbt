///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager.DiscoveryListener>
/// java: android.net.nsd.NsdManager$DiscoveryListener
pub struct NsdManager_DiscoveryListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NsdManager_DiscoveryListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NsdManager_DiscoveryListener with fn from_jobject(
  obj,
) {
  NsdManager_DiscoveryListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for NsdManager_DiscoveryListener with fn static_class_name() {
  Some(b"android/net/nsd/NsdManager$DiscoveryListener")
}

///|
pub impl Eq for NsdManager_DiscoveryListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NsdManager_DiscoveryListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NsdManager_DiscoveryListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NsdManager_DiscoveryListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NsdManager_DiscoveryListener with Eq::{equal, not_equal}

///|
pub extend NsdManager_DiscoveryListener with Hash::{hash_combine, hash}

///|
pub extend NsdManager_DiscoveryListener with Show::{output, to_string}

///|
pub impl @debug.Debug for NsdManager_DiscoveryListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NsdManager_DiscoveryListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NsdManager_DiscoveryListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsNsdManager_DiscoveryListener {
  fn as_nsd_manager_discovery_listener(Self) -> NsdManager_DiscoveryListener
}

///|
pub impl IsNsdManager_DiscoveryListener for NsdManager_DiscoveryListener with fn as_nsd_manager_discovery_listener(
  self,
) {
  self
}

///|
pub extend NsdManager_DiscoveryListener with IsNsdManager_DiscoveryListener::{
  as_nsd_manager_discovery_listener,
}

///|
pub impl @JavaLang.IsObject for NsdManager_DiscoveryListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NsdManager_DiscoveryListener with @JavaLang.IsObject::{as_object}

///|
let m_nsd_manager_discovery_listener__on_discovery_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdManager$DiscoveryListener", b"onDiscoveryStarted", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager.DiscoveryListener#onDiscoveryStarted(java.lang.String)>
pub fn NsdManager_DiscoveryListener::on_discovery_started(
  self : NsdManager_DiscoveryListener,
  arg0 : String,
) -> Unit {
  let args = m_nsd_manager_discovery_listener__on_discovery_started.borrow_args(
    1,
  )
  args.set_string(0, arg0)
  m_nsd_manager_discovery_listener__on_discovery_started.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_nsd_manager_discovery_listener__on_discovery_started.release_args()
}

///|
let m_nsd_manager_discovery_listener__on_discovery_stopped : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdManager$DiscoveryListener", b"onDiscoveryStopped", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager.DiscoveryListener#onDiscoveryStopped(java.lang.String)>
pub fn NsdManager_DiscoveryListener::on_discovery_stopped(
  self : NsdManager_DiscoveryListener,
  arg0 : String,
) -> Unit {
  let args = m_nsd_manager_discovery_listener__on_discovery_stopped.borrow_args(
    1,
  )
  args.set_string(0, arg0)
  m_nsd_manager_discovery_listener__on_discovery_stopped.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_nsd_manager_discovery_listener__on_discovery_stopped.release_args()
}

///|
let m_nsd_manager_discovery_listener__on_service_found : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdManager$DiscoveryListener", b"onServiceFound", b"(Landroid/net/nsd/NsdServiceInfo;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager.DiscoveryListener#onServiceFound(android.net.nsd.NsdServiceInfo)>
pub fn[T : IsNsdServiceInfo] NsdManager_DiscoveryListener::on_service_found(
  self : NsdManager_DiscoveryListener,
  arg0 : T,
) -> Unit {
  m_nsd_manager_discovery_listener__on_service_found.invoke_void_obj(
    self.0,
    arg0.as_nsd_service_info().as_jobject(),
  )
}

///|
let m_nsd_manager_discovery_listener__on_service_lost : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdManager$DiscoveryListener", b"onServiceLost", b"(Landroid/net/nsd/NsdServiceInfo;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager.DiscoveryListener#onServiceLost(android.net.nsd.NsdServiceInfo)>
pub fn[T : IsNsdServiceInfo] NsdManager_DiscoveryListener::on_service_lost(
  self : NsdManager_DiscoveryListener,
  arg0 : T,
) -> Unit {
  m_nsd_manager_discovery_listener__on_service_lost.invoke_void_obj(
    self.0,
    arg0.as_nsd_service_info().as_jobject(),
  )
}

///|
let m_nsd_manager_discovery_listener__on_start_discovery_failed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdManager$DiscoveryListener", b"onStartDiscoveryFailed", b"(Ljava/lang/String;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager.DiscoveryListener#onStartDiscoveryFailed(java.lang.String,%20int)>
pub fn NsdManager_DiscoveryListener::on_start_discovery_failed(
  self : NsdManager_DiscoveryListener,
  arg0 : String,
  arg1 : Int32,
) -> Unit {
  let args = m_nsd_manager_discovery_listener__on_start_discovery_failed.borrow_args(
    2,
  )
  args.set_string(0, arg0)
  args.set_i32(1, arg1)
  m_nsd_manager_discovery_listener__on_start_discovery_failed.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_nsd_manager_discovery_listener__on_start_discovery_failed.release_args()
}

///|
let m_nsd_manager_discovery_listener__on_stop_discovery_failed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdManager$DiscoveryListener", b"onStopDiscoveryFailed", b"(Ljava/lang/String;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager.DiscoveryListener#onStopDiscoveryFailed(java.lang.String,%20int)>
pub fn NsdManager_DiscoveryListener::on_stop_discovery_failed(
  self : NsdManager_DiscoveryListener,
  arg0 : String,
  arg1 : Int32,
) -> Unit {
  let args = m_nsd_manager_discovery_listener__on_stop_discovery_failed.borrow_args(
    2,
  )
  args.set_string(0, arg0)
  args.set_i32(1, arg1)
  m_nsd_manager_discovery_listener__on_stop_discovery_failed.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_nsd_manager_discovery_listener__on_stop_discovery_failed.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] NsdManager_DiscoveryListener::cast(
  obj : T,
) -> NsdManager_DiscoveryListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.net.nsd.NsdManager$DiscoveryListener`.
pub fn NsdManager_DiscoveryListener::implement(
  on_start_discovery_failed? : (String?, Int32) -> Unit raise?,
  on_stop_discovery_failed? : (String?, Int32) -> Unit raise?,
  on_discovery_started? : (String?) -> Unit raise?,
  on_discovery_stopped? : (String?) -> Unit raise?,
  on_service_found? : (NsdServiceInfo?) -> Unit raise?,
  on_service_lost? : (NsdServiceInfo?) -> Unit raise?,
) -> NsdManager_DiscoveryListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/net/nsd/NsdManager$DiscoveryListener"],
    (__sig, __args) => {
      if __sig == "onStartDiscoveryFailed(Ljava/lang/String;I)V" &&
        __args.length() >= 2 {
        match on_start_discovery_failed {
          None => None
          Some(__cb) => {
            let __a0 : String? = match __args[0] {
              None => None
              Some(obj) => Some(obj.as_string())
            }
            let __a1 = @JniRuntime.unbox_int(__args[1])
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig == "onStopDiscoveryFailed(Ljava/lang/String;I)V" &&
        __args.length() >= 2 {
        match on_stop_discovery_failed {
          None => None
          Some(__cb) => {
            let __a0 : String? = match __args[0] {
              None => None
              Some(obj) => Some(obj.as_string())
            }
            let __a1 = @JniRuntime.unbox_int(__args[1])
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig == "onDiscoveryStarted(Ljava/lang/String;)V" &&
        __args.length() >= 1 {
        match on_discovery_started {
          None => None
          Some(__cb) => {
            let __a0 : String? = match __args[0] {
              None => None
              Some(obj) => Some(obj.as_string())
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "onDiscoveryStopped(Ljava/lang/String;)V" &&
        __args.length() >= 1 {
        match on_discovery_stopped {
          None => None
          Some(__cb) => {
            let __a0 : String? = match __args[0] {
              None => None
              Some(obj) => Some(obj.as_string())
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "onServiceFound(Landroid/net/nsd/NsdServiceInfo;)V" &&
        __args.length() >= 1 {
        match on_service_found {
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
      } else if __sig == "onServiceLost(Landroid/net/nsd/NsdServiceInfo;)V" &&
        __args.length() >= 1 {
        match on_service_lost {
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
  NsdManager_DiscoveryListener::from_jobject(__proxy)
}
