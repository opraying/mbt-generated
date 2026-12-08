///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHealth>
/// java: android.bluetooth.BluetoothHealth
pub struct BluetoothHealth(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothHealth with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothHealth with fn from_jobject(obj) {
  BluetoothHealth(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothHealth with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothHealth")
}

///|
pub impl Eq for BluetoothHealth with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothHealth with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothHealth with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothHealth with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothHealth with Eq::{equal, not_equal}

///|
pub extend BluetoothHealth with Hash::{hash_combine, hash}

///|
pub extend BluetoothHealth with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothHealth with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothHealth",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothHealth with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothHealth {
  fn as_bluetooth_health(Self) -> BluetoothHealth
}

///|
pub impl IsBluetoothHealth for BluetoothHealth with fn as_bluetooth_health(self) {
  self
}

///|
pub extend BluetoothHealth with IsBluetoothHealth::{as_bluetooth_health}

///|
pub impl IsBluetoothProfile for BluetoothHealth with fn as_bluetooth_profile(
  self,
) {
  BluetoothProfile::from_jobject(self.0)
}

///|
pub extend BluetoothHealth with IsBluetoothProfile::{as_bluetooth_profile}

///|
pub impl @JavaLang.IsObject for BluetoothHealth with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothHealth with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHealth#APP_CONFIG_REGISTRATION_FAILURE>
pub const BluetoothHealth_APP_CONFIG_REGISTRATION_FAILURE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHealth#APP_CONFIG_REGISTRATION_SUCCESS>
pub const BluetoothHealth_APP_CONFIG_REGISTRATION_SUCCESS : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHealth#APP_CONFIG_UNREGISTRATION_FAILURE>
pub const BluetoothHealth_APP_CONFIG_UNREGISTRATION_FAILURE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHealth#APP_CONFIG_UNREGISTRATION_SUCCESS>
pub const BluetoothHealth_APP_CONFIG_UNREGISTRATION_SUCCESS : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHealth#CHANNEL_TYPE_RELIABLE>
pub const BluetoothHealth_CHANNEL_TYPE_RELIABLE : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHealth#CHANNEL_TYPE_STREAMING>
pub const BluetoothHealth_CHANNEL_TYPE_STREAMING : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHealth#SINK_ROLE>
pub const BluetoothHealth_SINK_ROLE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHealth#SOURCE_ROLE>
pub const BluetoothHealth_SOURCE_ROLE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHealth#STATE_CHANNEL_CONNECTED>
pub const BluetoothHealth_STATE_CHANNEL_CONNECTED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHealth#STATE_CHANNEL_CONNECTING>
pub const BluetoothHealth_STATE_CHANNEL_CONNECTING : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHealth#STATE_CHANNEL_DISCONNECTED>
pub const BluetoothHealth_STATE_CHANNEL_DISCONNECTED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHealth#STATE_CHANNEL_DISCONNECTING>
pub const BluetoothHealth_STATE_CHANNEL_DISCONNECTING : Int32 = 3

///|
let m_bluetooth_health__connect_channel_to_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHealth", b"connectChannelToSource", b"(Landroid/bluetooth/BluetoothDevice;Landroid/bluetooth/BluetoothHealthAppConfiguration;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHealth#connectChannelToSource(android.bluetooth.BluetoothDevice,%20android.bluetooth.BluetoothHealthAppConfiguration)>
pub fn[T0 : IsBluetoothDevice, T1 : IsBluetoothHealthAppConfiguration] BluetoothHealth::connect_channel_to_source(
  self : BluetoothHealth,
  device : T0,
  config : T1,
) -> Bool {
  let args = m_bluetooth_health__connect_channel_to_source.borrow_args(2)
  let held0 = device.as_bluetooth_device().as_jobject()
  args.set_obj(0, held0)
  let held1 = config.as_bluetooth_health_app_configuration().as_jobject()
  args.set_obj(1, held1)
  let value = m_bluetooth_health__connect_channel_to_source.invoke_bool(
    self.0,
    args,
  )
  m_bluetooth_health__connect_channel_to_source.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_bluetooth_health__connected_devices : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHealth", b"getConnectedDevices", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/bluetooth/BluetoothDevice;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHealth#getConnectedDevices()>
pub fn BluetoothHealth::connected_devices(
  self : BluetoothHealth,
) -> @JavaUtil.List[BluetoothDevice]? {
  let value = m_bluetooth_health__connected_devices.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_bluetooth_health__disconnect_channel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHealth", b"disconnectChannel", b"(Landroid/bluetooth/BluetoothDevice;Landroid/bluetooth/BluetoothHealthAppConfiguration;I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHealth#disconnectChannel(android.bluetooth.BluetoothDevice,%20android.bluetooth.BluetoothHealthAppConfiguration,%20int)>
pub fn[T0 : IsBluetoothDevice, T1 : IsBluetoothHealthAppConfiguration] BluetoothHealth::disconnect_channel(
  self : BluetoothHealth,
  device : T0,
  config : T1,
  channel_id : Int32,
) -> Bool {
  let args = m_bluetooth_health__disconnect_channel.borrow_args(3)
  let held0 = device.as_bluetooth_device().as_jobject()
  args.set_obj(0, held0)
  let held1 = config.as_bluetooth_health_app_configuration().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, channel_id)
  let value = m_bluetooth_health__disconnect_channel.invoke_bool(self.0, args)
  m_bluetooth_health__disconnect_channel.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_bluetooth_health__get_connection_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHealth", b"getConnectionState", b"(Landroid/bluetooth/BluetoothDevice;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHealth#getConnectionState(android.bluetooth.BluetoothDevice)>
pub fn[T : IsBluetoothDevice] BluetoothHealth::get_connection_state(
  self : BluetoothHealth,
  device : T,
) -> Int32 {
  let value = m_bluetooth_health__get_connection_state.invoke_i32_obj(
    self.0,
    device.as_bluetooth_device().as_jobject(),
  )
  value
}

///|
let m_bluetooth_health__get_devices_matching_connection_states : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHealth", b"getDevicesMatchingConnectionStates", b"([I)Ljava/util/List;",
  false,
)

///|
/// signature: ([I)Ljava/util/List<Landroid/bluetooth/BluetoothDevice;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHealth#getDevicesMatchingConnectionStates(int[])>
pub fn BluetoothHealth::get_devices_matching_connection_states(
  self : BluetoothHealth,
  states : @JniRuntime.JIntArray,
) -> @JavaUtil.List[BluetoothDevice]? {
  let value = m_bluetooth_health__get_devices_matching_connection_states.invoke_obj_obj(
    self.0,
    states.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_bluetooth_health__get_main_channel_fd : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHealth", b"getMainChannelFd", b"(Landroid/bluetooth/BluetoothDevice;Landroid/bluetooth/BluetoothHealthAppConfiguration;)Landroid/os/ParcelFileDescriptor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHealth#getMainChannelFd(android.bluetooth.BluetoothDevice,%20android.bluetooth.BluetoothHealthAppConfiguration)>
pub fn[T0 : IsBluetoothDevice, T1 : IsBluetoothHealthAppConfiguration] BluetoothHealth::get_main_channel_fd(
  self : BluetoothHealth,
  device : T0,
  config : T1,
) -> @AndroidOs.ParcelFileDescriptor? {
  let value = m_bluetooth_health__get_main_channel_fd.invoke_obj_obj_obj(
    self.0,
    device.as_bluetooth_device().as_jobject(),
    config.as_bluetooth_health_app_configuration().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.ParcelFileDescriptor::from_jobject(obj))
  }
}

///|
let m_bluetooth_health__register_sink_app_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHealth", b"registerSinkAppConfiguration", b"(Ljava/lang/String;ILandroid/bluetooth/BluetoothHealthCallback;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHealth#registerSinkAppConfiguration(java.lang.String,%20int,%20android.bluetooth.BluetoothHealthCallback)>
pub fn[T : IsBluetoothHealthCallback] BluetoothHealth::register_sink_app_configuration(
  self : BluetoothHealth,
  name : String,
  data_type : Int32,
  callback : T,
) -> Bool {
  let args = m_bluetooth_health__register_sink_app_configuration.borrow_args(3)
  args.set_string(0, name)
  args.set_i32(1, data_type)
  let held2 = callback.as_bluetooth_health_callback().as_jobject()
  args.set_obj(2, held2)
  let value = m_bluetooth_health__register_sink_app_configuration.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_bluetooth_health__register_sink_app_configuration.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_bluetooth_health__unregister_app_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHealth", b"unregisterAppConfiguration", b"(Landroid/bluetooth/BluetoothHealthAppConfiguration;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHealth#unregisterAppConfiguration(android.bluetooth.BluetoothHealthAppConfiguration)>
pub fn[T : IsBluetoothHealthAppConfiguration] BluetoothHealth::unregister_app_configuration(
  self : BluetoothHealth,
  config : T,
) -> Bool {
  let value = m_bluetooth_health__unregister_app_configuration.invoke_bool_obj(
    self.0,
    config.as_bluetooth_health_app_configuration().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothHealth::cast(
  obj : T,
) -> BluetoothHealth? {
  @JniRuntime.cast(obj.as_jobject())
}
