///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCsipSetCoordinator>
/// java: android.bluetooth.BluetoothCsipSetCoordinator
pub struct BluetoothCsipSetCoordinator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothCsipSetCoordinator with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothCsipSetCoordinator with fn from_jobject(
  obj,
) {
  BluetoothCsipSetCoordinator(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothCsipSetCoordinator with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothCsipSetCoordinator")
}

///|
pub impl Eq for BluetoothCsipSetCoordinator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothCsipSetCoordinator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothCsipSetCoordinator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothCsipSetCoordinator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothCsipSetCoordinator with Eq::{equal, not_equal}

///|
pub extend BluetoothCsipSetCoordinator with Hash::{hash_combine, hash}

///|
pub extend BluetoothCsipSetCoordinator with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothCsipSetCoordinator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothCsipSetCoordinator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothCsipSetCoordinator with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothCsipSetCoordinator {
  fn as_bluetooth_csip_set_coordinator(Self) -> BluetoothCsipSetCoordinator
}

///|
pub impl IsBluetoothCsipSetCoordinator for BluetoothCsipSetCoordinator with fn as_bluetooth_csip_set_coordinator(
  self,
) {
  self
}

///|
pub extend BluetoothCsipSetCoordinator with IsBluetoothCsipSetCoordinator::{
  as_bluetooth_csip_set_coordinator,
}

///|
pub impl IsBluetoothProfile for BluetoothCsipSetCoordinator with fn as_bluetooth_profile(
  self,
) {
  BluetoothProfile::from_jobject(self.0)
}

///|
pub extend BluetoothCsipSetCoordinator with IsBluetoothProfile::{
  as_bluetooth_profile,
}

///|
pub impl @JavaLang.IsAutoCloseable for BluetoothCsipSetCoordinator with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend BluetoothCsipSetCoordinator with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for BluetoothCsipSetCoordinator with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothCsipSetCoordinator with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCsipSetCoordinator#ACTION_CSIS_CONNECTION_STATE_CHANGED>
pub const BluetoothCsipSetCoordinator_ACTION_CSIS_CONNECTION_STATE_CHANGED : String = "android.bluetooth.action.CSIS_CONNECTION_STATE_CHANGED"

///|
let m_bluetooth_csip_set_coordinator__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCsipSetCoordinator", b"close", b"()V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCsipSetCoordinator#close()>
pub fn BluetoothCsipSetCoordinator::close(
  self : BluetoothCsipSetCoordinator,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_bluetooth_csip_set_coordinator__close.invoke_void_0(self.0)
}

///|
pub fn BluetoothCsipSetCoordinator::close_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_csip_set_coordinator__connected_devices : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCsipSetCoordinator", b"getConnectedDevices", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/bluetooth/BluetoothDevice;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCsipSetCoordinator#getConnectedDevices()>
pub fn BluetoothCsipSetCoordinator::connected_devices(
  self : BluetoothCsipSetCoordinator,
) -> @JavaUtil.List[BluetoothDevice] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_csip_set_coordinator__connected_devices.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn BluetoothCsipSetCoordinator::connected_devices_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_csip_set_coordinator__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCsipSetCoordinator", b"finalize", b"()V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCsipSetCoordinator#finalize()>
pub fn BluetoothCsipSetCoordinator::finalize(
  self : BluetoothCsipSetCoordinator,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_bluetooth_csip_set_coordinator__finalize.invoke_void_0(self.0)
}

///|
pub fn BluetoothCsipSetCoordinator::finalize_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_csip_set_coordinator__get_connection_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCsipSetCoordinator", b"getConnectionState", b"(Landroid/bluetooth/BluetoothDevice;)I",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCsipSetCoordinator#getConnectionState(android.bluetooth.BluetoothDevice)>
pub fn[T : IsBluetoothDevice] BluetoothCsipSetCoordinator::get_connection_state(
  self : BluetoothCsipSetCoordinator,
  device : T?,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let held0 = match device {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bluetooth_device().as_jobject()
  }
  let value = m_bluetooth_csip_set_coordinator__get_connection_state.invoke_i32_obj(
    self.0,
    held0,
  )
  value
}

///|
pub fn BluetoothCsipSetCoordinator::get_connection_state_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_csip_set_coordinator__get_devices_matching_connection_states : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCsipSetCoordinator", b"getDevicesMatchingConnectionStates",
  b"([I)Ljava/util/List;", false,
)

///|
/// signature: ([I)Ljava/util/List<Landroid/bluetooth/BluetoothDevice;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCsipSetCoordinator#getDevicesMatchingConnectionStates(int[])>
pub fn BluetoothCsipSetCoordinator::get_devices_matching_connection_states(
  self : BluetoothCsipSetCoordinator,
  states : @JniRuntime.JIntArray,
) -> @JavaUtil.List[BluetoothDevice] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_csip_set_coordinator__get_devices_matching_connection_states.invoke_obj_obj(
    self.0,
    states.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn BluetoothCsipSetCoordinator::get_devices_matching_connection_states_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothCsipSetCoordinator::cast(
  obj : T,
) -> BluetoothCsipSetCoordinator? {
  @JniRuntime.cast(obj.as_jobject())
}
