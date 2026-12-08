///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothProfile.ServiceListener>
/// java: android.bluetooth.BluetoothProfile$ServiceListener
pub struct BluetoothProfile_ServiceListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothProfile_ServiceListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothProfile_ServiceListener with fn from_jobject(
  obj,
) {
  BluetoothProfile_ServiceListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothProfile_ServiceListener with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothProfile$ServiceListener")
}

///|
pub impl Eq for BluetoothProfile_ServiceListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothProfile_ServiceListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothProfile_ServiceListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothProfile_ServiceListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothProfile_ServiceListener with Eq::{equal, not_equal}

///|
pub extend BluetoothProfile_ServiceListener with Hash::{hash_combine, hash}

///|
pub extend BluetoothProfile_ServiceListener with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothProfile_ServiceListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothProfile_ServiceListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothProfile_ServiceListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothProfile_ServiceListener {
  fn as_bluetooth_profile_service_listener(Self) -> BluetoothProfile_ServiceListener
}

///|
pub impl IsBluetoothProfile_ServiceListener for BluetoothProfile_ServiceListener with fn as_bluetooth_profile_service_listener(
  self,
) {
  self
}

///|
pub extend BluetoothProfile_ServiceListener with IsBluetoothProfile_ServiceListener::{
  as_bluetooth_profile_service_listener,
}

///|
pub impl @JavaLang.IsObject for BluetoothProfile_ServiceListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothProfile_ServiceListener with @JavaLang.IsObject::{as_object}

///|
let m_bluetooth_profile_service_listener__on_service_connected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothProfile$ServiceListener", b"onServiceConnected", b"(ILandroid/bluetooth/BluetoothProfile;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothProfile.ServiceListener#onServiceConnected(int,%20android.bluetooth.BluetoothProfile)>
pub fn[T : IsBluetoothProfile] BluetoothProfile_ServiceListener::on_service_connected(
  self : BluetoothProfile_ServiceListener,
  arg0 : Int32,
  arg1 : T,
) -> Unit {
  m_bluetooth_profile_service_listener__on_service_connected.invoke_void_i32_obj(
    self.0,
    arg0,
    arg1.as_bluetooth_profile().as_jobject(),
  )
}

///|
let m_bluetooth_profile_service_listener__on_service_disconnected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothProfile$ServiceListener", b"onServiceDisconnected",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothProfile.ServiceListener#onServiceDisconnected(int)>
pub fn BluetoothProfile_ServiceListener::on_service_disconnected(
  self : BluetoothProfile_ServiceListener,
  arg0 : Int32,
) -> Unit {
  m_bluetooth_profile_service_listener__on_service_disconnected.invoke_void_i32(
    self.0,
    arg0,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothProfile_ServiceListener::cast(
  obj : T,
) -> BluetoothProfile_ServiceListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.bluetooth.BluetoothProfile$ServiceListener`.
pub fn BluetoothProfile_ServiceListener::implement(
  on_service_connected? : (Int32, BluetoothProfile?) -> Unit raise?,
  on_service_disconnected? : (Int32) -> Unit raise?,
) -> BluetoothProfile_ServiceListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/bluetooth/BluetoothProfile$ServiceListener"],
    (__sig, __args) => {
      if __sig == "onServiceConnected(ILandroid/bluetooth/BluetoothProfile;)V" &&
        __args.length() >= 2 {
        match on_service_connected {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            let __a1 : BluetoothProfile? = match __args[1] {
              None => None
              Some(obj) => Some(BluetoothProfile::from_jobject(obj))
            }
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig == "onServiceDisconnected(I)V" && __args.length() >= 1 {
        match on_service_disconnected {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            __cb(__a0)
            None
          }
        }
      } else {
        None
      }
    },
  )
  BluetoothProfile_ServiceListener::from_jobject(__proxy)
}
