///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter>
/// java: android.bluetooth.BluetoothAdapter
pub struct BluetoothAdapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothAdapter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothAdapter with fn from_jobject(obj) {
  BluetoothAdapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothAdapter with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothAdapter")
}

///|
pub impl Eq for BluetoothAdapter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothAdapter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothAdapter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothAdapter with Eq::{equal, not_equal}

///|
pub extend BluetoothAdapter with Hash::{hash_combine, hash}

///|
pub extend BluetoothAdapter with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothAdapter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothAdapter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothAdapter {
  fn as_bluetooth_adapter(Self) -> BluetoothAdapter
}

///|
pub impl IsBluetoothAdapter for BluetoothAdapter with fn as_bluetooth_adapter(
  self,
) {
  self
}

///|
pub extend BluetoothAdapter with IsBluetoothAdapter::{as_bluetooth_adapter}

///|
pub impl @JavaLang.IsObject for BluetoothAdapter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothAdapter with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#ACTION_CONNECTION_STATE_CHANGED>
pub const BluetoothAdapter_ACTION_CONNECTION_STATE_CHANGED : String = "android.bluetooth.adapter.action.CONNECTION_STATE_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#ACTION_DISCOVERY_FINISHED>
pub const BluetoothAdapter_ACTION_DISCOVERY_FINISHED : String = "android.bluetooth.adapter.action.DISCOVERY_FINISHED"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#ACTION_DISCOVERY_STARTED>
pub const BluetoothAdapter_ACTION_DISCOVERY_STARTED : String = "android.bluetooth.adapter.action.DISCOVERY_STARTED"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#ACTION_LOCAL_NAME_CHANGED>
pub const BluetoothAdapter_ACTION_LOCAL_NAME_CHANGED : String = "android.bluetooth.adapter.action.LOCAL_NAME_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#ACTION_REQUEST_DISCOVERABLE>
pub const BluetoothAdapter_ACTION_REQUEST_DISCOVERABLE : String = "android.bluetooth.adapter.action.REQUEST_DISCOVERABLE"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#ACTION_REQUEST_ENABLE>
pub const BluetoothAdapter_ACTION_REQUEST_ENABLE : String = "android.bluetooth.adapter.action.REQUEST_ENABLE"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#ACTION_SCAN_MODE_CHANGED>
pub const BluetoothAdapter_ACTION_SCAN_MODE_CHANGED : String = "android.bluetooth.adapter.action.SCAN_MODE_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#ACTION_STATE_CHANGED>
pub const BluetoothAdapter_ACTION_STATE_CHANGED : String = "android.bluetooth.adapter.action.STATE_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#ERROR>
pub const BluetoothAdapter_ERROR : Int32 = -2147483648

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#EXTRA_CONNECTION_STATE>
pub const BluetoothAdapter_EXTRA_CONNECTION_STATE : String = "android.bluetooth.adapter.extra.CONNECTION_STATE"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#EXTRA_DISCOVERABLE_DURATION>
pub const BluetoothAdapter_EXTRA_DISCOVERABLE_DURATION : String = "android.bluetooth.adapter.extra.DISCOVERABLE_DURATION"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#EXTRA_LOCAL_NAME>
pub const BluetoothAdapter_EXTRA_LOCAL_NAME : String = "android.bluetooth.adapter.extra.LOCAL_NAME"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#EXTRA_PREVIOUS_CONNECTION_STATE>
pub const BluetoothAdapter_EXTRA_PREVIOUS_CONNECTION_STATE : String = "android.bluetooth.adapter.extra.PREVIOUS_CONNECTION_STATE"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#EXTRA_PREVIOUS_SCAN_MODE>
pub const BluetoothAdapter_EXTRA_PREVIOUS_SCAN_MODE : String = "android.bluetooth.adapter.extra.PREVIOUS_SCAN_MODE"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#EXTRA_PREVIOUS_STATE>
pub const BluetoothAdapter_EXTRA_PREVIOUS_STATE : String = "android.bluetooth.adapter.extra.PREVIOUS_STATE"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#EXTRA_SCAN_MODE>
pub const BluetoothAdapter_EXTRA_SCAN_MODE : String = "android.bluetooth.adapter.extra.SCAN_MODE"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#EXTRA_STATE>
pub const BluetoothAdapter_EXTRA_STATE : String = "android.bluetooth.adapter.extra.STATE"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#SCAN_MODE_CONNECTABLE>
pub const BluetoothAdapter_SCAN_MODE_CONNECTABLE : Int32 = 21

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#SCAN_MODE_CONNECTABLE_DISCOVERABLE>
pub const BluetoothAdapter_SCAN_MODE_CONNECTABLE_DISCOVERABLE : Int32 = 23

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#SCAN_MODE_NONE>
pub const BluetoothAdapter_SCAN_MODE_NONE : Int32 = 20

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#STATE_CONNECTED>
pub const BluetoothAdapter_STATE_CONNECTED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#STATE_CONNECTING>
pub const BluetoothAdapter_STATE_CONNECTING : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#STATE_DISCONNECTED>
pub const BluetoothAdapter_STATE_DISCONNECTED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#STATE_DISCONNECTING>
pub const BluetoothAdapter_STATE_DISCONNECTING : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#STATE_OFF>
pub const BluetoothAdapter_STATE_OFF : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#STATE_ON>
pub const BluetoothAdapter_STATE_ON : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#STATE_TURNING_OFF>
pub const BluetoothAdapter_STATE_TURNING_OFF : Int32 = 13

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#STATE_TURNING_ON>
pub const BluetoothAdapter_STATE_TURNING_ON : Int32 = 11

///|
let m_bluetooth_adapter__address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"getAddress", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#getAddress()>
pub fn BluetoothAdapter::address(self : BluetoothAdapter) -> String? {
  let value = m_bluetooth_adapter__address.invoke_string_0(self.0)
  value
}

///|
let m_bluetooth_adapter__bluetooth_le_advertiser : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"getBluetoothLeAdvertiser", b"()Landroid/bluetooth/le/BluetoothLeAdvertiser;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#getBluetoothLeAdvertiser()>
pub fn BluetoothAdapter::bluetooth_le_advertiser(
  self : BluetoothAdapter,
) -> @JniRuntime.JObject? {
  let value = m_bluetooth_adapter__bluetooth_le_advertiser.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_bluetooth_adapter__bluetooth_le_scanner : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"getBluetoothLeScanner", b"()Landroid/bluetooth/le/BluetoothLeScanner;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#getBluetoothLeScanner()>
pub fn BluetoothAdapter::bluetooth_le_scanner(
  self : BluetoothAdapter,
) -> @JniRuntime.JObject? {
  let value = m_bluetooth_adapter__bluetooth_le_scanner.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_bluetooth_adapter__bonded_devices : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"getBondedDevices", b"()Ljava/util/Set;",
  false,
)

///|
/// signature: ()Ljava/util/Set<Landroid/bluetooth/BluetoothDevice;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#getBondedDevices()>
pub fn BluetoothAdapter::bonded_devices(
  self : BluetoothAdapter,
) -> @JavaUtil.Set[BluetoothDevice]? {
  let value = m_bluetooth_adapter__bonded_devices.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
let m_bluetooth_adapter__cancel_discovery : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"cancelDiscovery", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#cancelDiscovery()>
pub fn BluetoothAdapter::cancel_discovery(self : BluetoothAdapter) -> Bool {
  let value = m_bluetooth_adapter__cancel_discovery.invoke_bool_0(self.0)
  value
}

///|
let m_bluetooth_adapter__check_bluetooth_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"checkBluetoothAddress", b"(Ljava/lang/String;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#checkBluetoothAddress(java.lang.String)>
pub fn BluetoothAdapter::check_bluetooth_address(address : String) -> Bool {
  let args = m_bluetooth_adapter__check_bluetooth_address.borrow_args(1)
  args.set_string(0, address)
  let value = m_bluetooth_adapter__check_bluetooth_address.invoke_static_bool(
    args,
  )
  args.drop_locals()
  m_bluetooth_adapter__check_bluetooth_address.release_args()
  value
}

///|
let m_bluetooth_adapter__close_profile_proxy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"closeProfileProxy", b"(ILandroid/bluetooth/BluetoothProfile;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#closeProfileProxy(int,%20android.bluetooth.BluetoothProfile)>
pub fn[T : IsBluetoothProfile] BluetoothAdapter::close_profile_proxy(
  self : BluetoothAdapter,
  unused_profile : Int32,
  proxy : T,
) -> Unit {
  m_bluetooth_adapter__close_profile_proxy.invoke_void_i32_obj(
    self.0,
    unused_profile,
    proxy.as_bluetooth_profile().as_jobject(),
  )
}

///|
let m_bluetooth_adapter__default_adapter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"getDefaultAdapter", b"()Landroid/bluetooth/BluetoothAdapter;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#getDefaultAdapter()>
pub fn BluetoothAdapter::default_adapter() -> BluetoothAdapter? {
  let value = m_bluetooth_adapter__default_adapter.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(BluetoothAdapter::from_jobject(obj))
  }
}

///|
let m_bluetooth_adapter__disable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"disable", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#disable()>
pub fn BluetoothAdapter::disable(self : BluetoothAdapter) -> Bool {
  let value = m_bluetooth_adapter__disable.invoke_bool_0(self.0)
  value
}

///|
let m_bluetooth_adapter__discoverable_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"getDiscoverableTimeout", b"()Ljava/time/Duration;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#getDiscoverableTimeout()>
pub fn BluetoothAdapter::discoverable_timeout(
  self : BluetoothAdapter,
) -> @JavaTime.Duration? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_adapter__discoverable_timeout.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaTime.Duration::from_jobject(obj))
  }
}

///|
pub fn BluetoothAdapter::discoverable_timeout_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_adapter__enable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"enable", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#enable()>
pub fn BluetoothAdapter::enable(self : BluetoothAdapter) -> Bool {
  let value = m_bluetooth_adapter__enable.invoke_bool_0(self.0)
  value
}

///|
let m_bluetooth_adapter__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#finalize()>
pub fn BluetoothAdapter::finalize(
  self : BluetoothAdapter,
) -> Unit raise @JniRuntime.JniError {
  m_bluetooth_adapter__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_bluetooth_adapter__get_profile_connection_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"getProfileConnectionState", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#getProfileConnectionState(int)>
pub fn BluetoothAdapter::get_profile_connection_state(
  self : BluetoothAdapter,
  profile : Int32,
) -> Int32 {
  let value = m_bluetooth_adapter__get_profile_connection_state.invoke_i32_i32(
    self.0,
    profile,
  )
  value
}

///|
let m_bluetooth_adapter__get_profile_proxy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"getProfileProxy", b"(Landroid/content/Context;Landroid/bluetooth/BluetoothProfile$ServiceListener;I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#getProfileProxy(android.content.Context,%20android.bluetooth.BluetoothProfile.ServiceListener,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : IsBluetoothProfile_ServiceListener] BluetoothAdapter::get_profile_proxy(
  self : BluetoothAdapter,
  context : T0,
  listener : T1,
  profile : Int32,
) -> Bool {
  let args = m_bluetooth_adapter__get_profile_proxy.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = listener.as_bluetooth_profile_service_listener().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, profile)
  let value = m_bluetooth_adapter__get_profile_proxy.invoke_bool(self.0, args)
  m_bluetooth_adapter__get_profile_proxy.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_bluetooth_adapter__get_remote_device : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"getRemoteDevice", b"(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#getRemoteDevice(java.lang.String)>
pub fn BluetoothAdapter::get_remote_device(
  self : BluetoothAdapter,
  address : String,
) -> BluetoothDevice? {
  let args = m_bluetooth_adapter__get_remote_device.borrow_args(1)
  args.set_string(0, address)
  let value = m_bluetooth_adapter__get_remote_device.invoke_obj(self.0, args)
  args.drop_locals()
  m_bluetooth_adapter__get_remote_device.release_args()
  match value {
    None => None
    Some(obj) => Some(BluetoothDevice::from_jobject(obj))
  }
}

///|
let m_bluetooth_adapter__get_remote_device_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"getRemoteDevice", b"([B)Landroid/bluetooth/BluetoothDevice;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#getRemoteDevice(byte[])>
pub fn BluetoothAdapter::get_remote_device_array_byte(
  self : BluetoothAdapter,
  address : @JniRuntime.JByteArray,
) -> BluetoothDevice? {
  let value = m_bluetooth_adapter__get_remote_device_array_byte.invoke_obj_obj(
    self.0,
    address.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(BluetoothDevice::from_jobject(obj))
  }
}

///|
let m_bluetooth_adapter__get_remote_le_device : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"getRemoteLeDevice", b"(Ljava/lang/String;I)Landroid/bluetooth/BluetoothDevice;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#getRemoteLeDevice(java.lang.String,%20int)>
pub fn BluetoothAdapter::get_remote_le_device(
  self : BluetoothAdapter,
  address : String,
  address_type : Int32,
) -> BluetoothDevice raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_bluetooth_adapter__get_remote_le_device.borrow_args(2)
  args.set_string(0, address)
  args.set_i32(1, address_type)
  let value = m_bluetooth_adapter__get_remote_le_device.invoke_obj(self.0, args)
  args.drop_locals()
  m_bluetooth_adapter__get_remote_le_device.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      BluetoothDevice::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BluetoothDevice::from_jobject(obj)
  }
}

///|
pub fn BluetoothAdapter::get_remote_le_device_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_adapter__is_discovering : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"isDiscovering", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#isDiscovering()>
pub fn BluetoothAdapter::is_discovering(self : BluetoothAdapter) -> Bool {
  let value = m_bluetooth_adapter__is_discovering.invoke_bool_0(self.0)
  value
}

///|
let m_bluetooth_adapter__is_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"isEnabled", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#isEnabled()>
pub fn BluetoothAdapter::is_enabled(self : BluetoothAdapter) -> Bool {
  let value = m_bluetooth_adapter__is_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_bluetooth_adapter__is_le2m_phy_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"isLe2MPhySupported", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#isLe2MPhySupported()>
pub fn BluetoothAdapter::is_le2m_phy_supported(self : BluetoothAdapter) -> Bool {
  let value = m_bluetooth_adapter__is_le2m_phy_supported.invoke_bool_0(self.0)
  value
}

///|
let m_bluetooth_adapter__is_le_audio_broadcast_assistant_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"isLeAudioBroadcastAssistantSupported",
  b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#isLeAudioBroadcastAssistantSupported()>
pub fn BluetoothAdapter::is_le_audio_broadcast_assistant_supported(
  self : BluetoothAdapter,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_adapter__is_le_audio_broadcast_assistant_supported.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn BluetoothAdapter::is_le_audio_broadcast_assistant_supported_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_adapter__is_le_audio_broadcast_source_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"isLeAudioBroadcastSourceSupported", b"()I",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#isLeAudioBroadcastSourceSupported()>
pub fn BluetoothAdapter::is_le_audio_broadcast_source_supported(
  self : BluetoothAdapter,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_adapter__is_le_audio_broadcast_source_supported.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn BluetoothAdapter::is_le_audio_broadcast_source_supported_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_adapter__is_le_audio_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"isLeAudioSupported", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#isLeAudioSupported()>
pub fn BluetoothAdapter::is_le_audio_supported(
  self : BluetoothAdapter,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_adapter__is_le_audio_supported.invoke_i32_0(self.0)
  value
}

///|
pub fn BluetoothAdapter::is_le_audio_supported_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_adapter__is_le_coded_phy_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"isLeCodedPhySupported", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#isLeCodedPhySupported()>
pub fn BluetoothAdapter::is_le_coded_phy_supported(
  self : BluetoothAdapter,
) -> Bool {
  let value = m_bluetooth_adapter__is_le_coded_phy_supported.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_bluetooth_adapter__is_le_extended_advertising_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"isLeExtendedAdvertisingSupported", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#isLeExtendedAdvertisingSupported()>
pub fn BluetoothAdapter::is_le_extended_advertising_supported(
  self : BluetoothAdapter,
) -> Bool {
  let value = m_bluetooth_adapter__is_le_extended_advertising_supported.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_bluetooth_adapter__is_le_periodic_advertising_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"isLePeriodicAdvertisingSupported", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#isLePeriodicAdvertisingSupported()>
pub fn BluetoothAdapter::is_le_periodic_advertising_supported(
  self : BluetoothAdapter,
) -> Bool {
  let value = m_bluetooth_adapter__is_le_periodic_advertising_supported.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_bluetooth_adapter__is_multiple_advertisement_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"isMultipleAdvertisementSupported", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#isMultipleAdvertisementSupported()>
pub fn BluetoothAdapter::is_multiple_advertisement_supported(
  self : BluetoothAdapter,
) -> Bool {
  let value = m_bluetooth_adapter__is_multiple_advertisement_supported.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_bluetooth_adapter__is_offloaded_filtering_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"isOffloadedFilteringSupported", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#isOffloadedFilteringSupported()>
pub fn BluetoothAdapter::is_offloaded_filtering_supported(
  self : BluetoothAdapter,
) -> Bool {
  let value = m_bluetooth_adapter__is_offloaded_filtering_supported.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_bluetooth_adapter__is_offloaded_scan_batching_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"isOffloadedScanBatchingSupported", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#isOffloadedScanBatchingSupported()>
pub fn BluetoothAdapter::is_offloaded_scan_batching_supported(
  self : BluetoothAdapter,
) -> Bool {
  let value = m_bluetooth_adapter__is_offloaded_scan_batching_supported.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_bluetooth_adapter__le_maximum_advertising_data_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"getLeMaximumAdvertisingDataLength", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#getLeMaximumAdvertisingDataLength()>
pub fn BluetoothAdapter::le_maximum_advertising_data_length(
  self : BluetoothAdapter,
) -> Int32 {
  let value = m_bluetooth_adapter__le_maximum_advertising_data_length.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_bluetooth_adapter__listen_using_insecure_l2cap_channel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"listenUsingInsecureL2capChannel", b"()Landroid/bluetooth/BluetoothServerSocket;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#listenUsingInsecureL2capChannel()>
pub fn BluetoothAdapter::listen_using_insecure_l2cap_channel(
  self : BluetoothAdapter,
) -> BluetoothServerSocket raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bluetooth_adapter__listen_using_insecure_l2cap_channel.invoke_obj_0(
    self.0,
  )
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      BluetoothServerSocket::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BluetoothServerSocket::from_jobject(obj)
  }
}

///|
pub fn BluetoothAdapter::listen_using_insecure_l2cap_channel_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bluetooth_adapter__listen_using_insecure_rfcomm_with_service_record : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"listenUsingInsecureRfcommWithServiceRecord",
  b"(Ljava/lang/String;Ljava/util/UUID;)Landroid/bluetooth/BluetoothServerSocket;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#listenUsingInsecureRfcommWithServiceRecord(java.lang.String,%20java.util.UUID)>
pub fn[T : @JavaUtil.IsUUID] BluetoothAdapter::listen_using_insecure_rfcomm_with_service_record(
  self : BluetoothAdapter,
  name : String,
  uuid : T,
) -> BluetoothServerSocket? raise @JniRuntime.JniError {
  let args = m_bluetooth_adapter__listen_using_insecure_rfcomm_with_service_record.borrow_args(
    2,
  )
  args.set_string(0, name)
  let held1 = uuid.as_uuid().as_jobject()
  args.set_obj(1, held1)
  let value = m_bluetooth_adapter__listen_using_insecure_rfcomm_with_service_record.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_bluetooth_adapter__listen_using_insecure_rfcomm_with_service_record.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(BluetoothServerSocket::from_jobject(obj))
  }
}

///|
let m_bluetooth_adapter__listen_using_l2cap_channel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"listenUsingL2capChannel", b"()Landroid/bluetooth/BluetoothServerSocket;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#listenUsingL2capChannel()>
pub fn BluetoothAdapter::listen_using_l2cap_channel(
  self : BluetoothAdapter,
) -> BluetoothServerSocket raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bluetooth_adapter__listen_using_l2cap_channel.invoke_obj_0(
    self.0,
  )
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      BluetoothServerSocket::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BluetoothServerSocket::from_jobject(obj)
  }
}

///|
pub fn BluetoothAdapter::listen_using_l2cap_channel_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bluetooth_adapter__listen_using_rfcomm_with_service_record : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"listenUsingRfcommWithServiceRecord", b"(Ljava/lang/String;Ljava/util/UUID;)Landroid/bluetooth/BluetoothServerSocket;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#listenUsingRfcommWithServiceRecord(java.lang.String,%20java.util.UUID)>
pub fn[T : @JavaUtil.IsUUID] BluetoothAdapter::listen_using_rfcomm_with_service_record(
  self : BluetoothAdapter,
  name : String,
  uuid : T,
) -> BluetoothServerSocket? raise @JniRuntime.JniError {
  let args = m_bluetooth_adapter__listen_using_rfcomm_with_service_record.borrow_args(
    2,
  )
  args.set_string(0, name)
  let held1 = uuid.as_uuid().as_jobject()
  args.set_obj(1, held1)
  let value = m_bluetooth_adapter__listen_using_rfcomm_with_service_record.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_bluetooth_adapter__listen_using_rfcomm_with_service_record.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(BluetoothServerSocket::from_jobject(obj))
  }
}

///|
let m_bluetooth_adapter__max_connected_audio_devices : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"getMaxConnectedAudioDevices", b"()I",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#getMaxConnectedAudioDevices()>
pub fn BluetoothAdapter::max_connected_audio_devices(
  self : BluetoothAdapter,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_adapter__max_connected_audio_devices.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn BluetoothAdapter::max_connected_audio_devices_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_adapter__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"getName", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#getName()>
pub fn BluetoothAdapter::name(self : BluetoothAdapter) -> String? {
  let value = m_bluetooth_adapter__name.invoke_string_0(self.0)
  value
}

///|
let m_bluetooth_adapter__scan_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"getScanMode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#getScanMode()>
pub fn BluetoothAdapter::scan_mode(self : BluetoothAdapter) -> Int32 {
  let value = m_bluetooth_adapter__scan_mode.invoke_i32_0(self.0)
  value
}

///|
let m_bluetooth_adapter__set_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"setName", b"(Ljava/lang/String;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#setName(java.lang.String)>
pub fn BluetoothAdapter::set_name(
  self : BluetoothAdapter,
  name : String,
) -> Bool {
  let args = m_bluetooth_adapter__set_name.borrow_args(1)
  args.set_string(0, name)
  let value = m_bluetooth_adapter__set_name.invoke_bool(self.0, args)
  args.drop_locals()
  m_bluetooth_adapter__set_name.release_args()
  value
}

///|
let m_bluetooth_adapter__start_discovery : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"startDiscovery", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#startDiscovery()>
pub fn BluetoothAdapter::start_discovery(self : BluetoothAdapter) -> Bool {
  let value = m_bluetooth_adapter__start_discovery.invoke_bool_0(self.0)
  value
}

///|
let m_bluetooth_adapter__start_le_scan : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"startLeScan", b"(Landroid/bluetooth/BluetoothAdapter$LeScanCallback;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#startLeScan(android.bluetooth.BluetoothAdapter.LeScanCallback)>
pub fn[T : IsBluetoothAdapter_LeScanCallback] BluetoothAdapter::start_le_scan(
  self : BluetoothAdapter,
  callback : T,
) -> Bool {
  let value = m_bluetooth_adapter__start_le_scan.invoke_bool_obj(
    self.0,
    callback.as_bluetooth_adapter_le_scan_callback().as_jobject(),
  )
  value
}

///|
let m_bluetooth_adapter__start_le_scan_array_uuid_le_scan_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"startLeScan", b"([Ljava/util/UUID;Landroid/bluetooth/BluetoothAdapter$LeScanCallback;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#startLeScan(java.util.UUID[],%20android.bluetooth.BluetoothAdapter.LeScanCallback)>
pub fn[T : IsBluetoothAdapter_LeScanCallback] BluetoothAdapter::start_le_scan_array_uuid_le_scan_callback(
  self : BluetoothAdapter,
  service_uuids : @JniRuntime.JObjectArray[@JavaUtil.UUID],
  callback : T,
) -> Bool {
  let args = m_bluetooth_adapter__start_le_scan_array_uuid_le_scan_callback.borrow_args(
    2,
  )
  let held0 = service_uuids.as_jobject()
  args.set_obj(0, held0)
  let held1 = callback.as_bluetooth_adapter_le_scan_callback().as_jobject()
  args.set_obj(1, held1)
  let value = m_bluetooth_adapter__start_le_scan_array_uuid_le_scan_callback.invoke_bool(
    self.0,
    args,
  )
  m_bluetooth_adapter__start_le_scan_array_uuid_le_scan_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_bluetooth_adapter__state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"getState", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#getState()>
pub fn BluetoothAdapter::state(self : BluetoothAdapter) -> Int32 {
  let value = m_bluetooth_adapter__state.invoke_i32_0(self.0)
  value
}

///|
let m_bluetooth_adapter__stop_le_scan : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter", b"stopLeScan", b"(Landroid/bluetooth/BluetoothAdapter$LeScanCallback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter#stopLeScan(android.bluetooth.BluetoothAdapter.LeScanCallback)>
pub fn[T : IsBluetoothAdapter_LeScanCallback] BluetoothAdapter::stop_le_scan(
  self : BluetoothAdapter,
  callback : T,
) -> Unit {
  m_bluetooth_adapter__stop_le_scan.invoke_void_obj(
    self.0,
    callback.as_bluetooth_adapter_le_scan_callback().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothAdapter::cast(
  obj : T,
) -> BluetoothAdapter? {
  @JniRuntime.cast(obj.as_jobject())
}
