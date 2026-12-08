///|
/// Interface for monitoring the state of an application service.
/// Docs: <https://developer.android.com/reference/android/content/ServiceConnection>
/// java: android.content.ServiceConnection
pub struct ServiceConnection(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ServiceConnection with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ServiceConnection with fn from_jobject(obj) {
  ServiceConnection(obj)
}

///|
pub impl @JniRuntime.JavaObject for ServiceConnection with fn static_class_name() {
  Some(b"android/content/ServiceConnection")
}

///|
pub impl Eq for ServiceConnection with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ServiceConnection with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ServiceConnection with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ServiceConnection with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ServiceConnection with Eq::{equal, not_equal}

///|
pub extend ServiceConnection with Hash::{hash_combine, hash}

///|
pub extend ServiceConnection with Show::{output, to_string}

///|
pub impl @debug.Debug for ServiceConnection with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ServiceConnection",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ServiceConnection with @debug.Debug::{to_repr}

///|
pub(open) trait IsServiceConnection {
  fn as_service_connection(Self) -> ServiceConnection
}

///|
pub impl IsServiceConnection for ServiceConnection with fn as_service_connection(
  self,
) {
  self
}

///|
pub extend ServiceConnection with IsServiceConnection::{as_service_connection}

///|
pub impl @JavaLang.IsObject for ServiceConnection with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ServiceConnection with @JavaLang.IsObject::{as_object}

///|
let m_service_connection__on_binding_died : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ServiceConnection", b"onBindingDied", b"(Landroid/content/ComponentName;)V",
  false,
)

///|
/// Called when the binding to this connection is dead.
/// Docs: <https://developer.android.com/reference/android/content/ServiceConnection#onBindingDied(android.content.ComponentName)>
pub fn[T : IsComponentName] ServiceConnection::on_binding_died(
  self : ServiceConnection,
  name : T,
) -> Unit {
  m_service_connection__on_binding_died.invoke_void_obj(
    self.0,
    name.as_component_name().as_jobject(),
  )
}

///|
let m_service_connection__on_null_binding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ServiceConnection", b"onNullBinding", b"(Landroid/content/ComponentName;)V",
  false,
)

///|
/// Called when the service being bound has returned `null` from its `android.app.Service#onBind(Intent) onBind()` method.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ServiceConnection#onNullBinding(android.content.ComponentName)>
pub fn[T : IsComponentName] ServiceConnection::on_null_binding(
  self : ServiceConnection,
  name : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_service_connection__on_null_binding.invoke_void_obj(
    self.0,
    name.as_component_name().as_jobject(),
  )
}

///|
pub fn ServiceConnection::on_null_binding_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_service_connection__on_service_connected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ServiceConnection", b"onServiceConnected", b"(Landroid/content/ComponentName;Landroid/os/IBinder;)V",
  false,
)

///|
/// Called when a connection to the Service has been established, with the `android.os.IBinder` of the communication channel to the Service.
/// Docs: <https://developer.android.com/reference/android/content/ServiceConnection#onServiceConnected(android.content.ComponentName,%20android.os.IBinder)>
pub fn[T0 : IsComponentName, T1 : @AndroidOs.IsIBinder] ServiceConnection::on_service_connected(
  self : ServiceConnection,
  name : T0,
  service : T1,
) -> Unit {
  m_service_connection__on_service_connected.invoke_void_obj_obj(
    self.0,
    name.as_component_name().as_jobject(),
    service.as_i_binder().as_jobject(),
  )
}

///|
let m_service_connection__on_service_disconnected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ServiceConnection", b"onServiceDisconnected", b"(Landroid/content/ComponentName;)V",
  false,
)

///|
/// Called when a connection to the Service has been lost.
/// Docs: <https://developer.android.com/reference/android/content/ServiceConnection#onServiceDisconnected(android.content.ComponentName)>
pub fn[T : IsComponentName] ServiceConnection::on_service_disconnected(
  self : ServiceConnection,
  name : T,
) -> Unit {
  m_service_connection__on_service_disconnected.invoke_void_obj(
    self.0,
    name.as_component_name().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ServiceConnection::cast(
  obj : T,
) -> ServiceConnection? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.content.ServiceConnection`.
pub fn ServiceConnection::implement(
  on_service_connected? : (ComponentName?, @AndroidOs.IBinder?) -> Unit raise?,
  on_service_disconnected? : (ComponentName?) -> Unit raise?,
) -> ServiceConnection raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/content/ServiceConnection"],
    (__sig, __args) => {
      if __sig ==
        "onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V" &&
        __args.length() >= 2 {
        match on_service_connected {
          None => None
          Some(__cb) => {
            let __a0 : ComponentName? = match __args[0] {
              None => None
              Some(obj) => Some(ComponentName::from_jobject(obj))
            }
            let __a1 : @AndroidOs.IBinder? = match __args[1] {
              None => None
              Some(obj) => Some(@AndroidOs.IBinder::from_jobject(obj))
            }
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig ==
        "onServiceDisconnected(Landroid/content/ComponentName;)V" &&
        __args.length() >= 1 {
        match on_service_disconnected {
          None => None
          Some(__cb) => {
            let __a0 : ComponentName? = match __args[0] {
              None => None
              Some(obj) => Some(ComponentName::from_jobject(obj))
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
  ServiceConnection::from_jobject(__proxy)
}
