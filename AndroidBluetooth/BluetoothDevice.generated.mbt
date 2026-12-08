///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice>
/// java: android.bluetooth.BluetoothDevice
pub struct BluetoothDevice(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothDevice with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothDevice with fn from_jobject(obj) {
  BluetoothDevice(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothDevice with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothDevice")
}

///|
pub impl Eq for BluetoothDevice with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothDevice with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothDevice with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothDevice with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothDevice with Eq::{equal, not_equal}

///|
pub extend BluetoothDevice with Hash::{hash_combine, hash}

///|
pub extend BluetoothDevice with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothDevice with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothDevice",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothDevice with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothDevice {
  fn as_bluetooth_device(Self) -> BluetoothDevice
}

///|
pub impl IsBluetoothDevice for BluetoothDevice with fn as_bluetooth_device(self) {
  self
}

///|
pub extend BluetoothDevice with IsBluetoothDevice::{as_bluetooth_device}

///|
pub impl @AndroidOs.IsParcelable for BluetoothDevice with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend BluetoothDevice with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for BluetoothDevice with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothDevice with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#ACTION_ACL_CONNECTED>
pub const BluetoothDevice_ACTION_ACL_CONNECTED : String = "android.bluetooth.device.action.ACL_CONNECTED"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#ACTION_ACL_DISCONNECTED>
pub const BluetoothDevice_ACTION_ACL_DISCONNECTED : String = "android.bluetooth.device.action.ACL_DISCONNECTED"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#ACTION_ACL_DISCONNECT_REQUESTED>
pub const BluetoothDevice_ACTION_ACL_DISCONNECT_REQUESTED : String = "android.bluetooth.device.action.ACL_DISCONNECT_REQUESTED"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#ACTION_ALIAS_CHANGED>
pub const BluetoothDevice_ACTION_ALIAS_CHANGED : String = "android.bluetooth.device.action.ALIAS_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#ACTION_BOND_STATE_CHANGED>
pub const BluetoothDevice_ACTION_BOND_STATE_CHANGED : String = "android.bluetooth.device.action.BOND_STATE_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#ACTION_CLASS_CHANGED>
pub const BluetoothDevice_ACTION_CLASS_CHANGED : String = "android.bluetooth.device.action.CLASS_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#ACTION_FOUND>
pub const BluetoothDevice_ACTION_FOUND : String = "android.bluetooth.device.action.FOUND"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#ACTION_NAME_CHANGED>
pub const BluetoothDevice_ACTION_NAME_CHANGED : String = "android.bluetooth.device.action.NAME_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#ACTION_PAIRING_REQUEST>
pub const BluetoothDevice_ACTION_PAIRING_REQUEST : String = "android.bluetooth.device.action.PAIRING_REQUEST"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#ACTION_UUID>
pub const BluetoothDevice_ACTION_UUID : String = "android.bluetooth.device.action.UUID"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#ADDRESS_TYPE_ANONYMOUS>
pub const BluetoothDevice_ADDRESS_TYPE_ANONYMOUS : Int32 = 255

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#ADDRESS_TYPE_PUBLIC>
pub const BluetoothDevice_ADDRESS_TYPE_PUBLIC : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#ADDRESS_TYPE_RANDOM>
pub const BluetoothDevice_ADDRESS_TYPE_RANDOM : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#ADDRESS_TYPE_UNKNOWN>
pub const BluetoothDevice_ADDRESS_TYPE_UNKNOWN : Int32 = 65535

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#BOND_BONDED>
pub const BluetoothDevice_BOND_BONDED : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#BOND_BONDING>
pub const BluetoothDevice_BOND_BONDING : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#BOND_NONE>
pub const BluetoothDevice_BOND_NONE : Int32 = 10

///|
let f_bluetooth_device__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothDevice", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/bluetooth/BluetoothDevice;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#CREATOR>
pub fn BluetoothDevice::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_bluetooth_device__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#DEVICE_TYPE_CLASSIC>
pub const BluetoothDevice_DEVICE_TYPE_CLASSIC : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#DEVICE_TYPE_DUAL>
pub const BluetoothDevice_DEVICE_TYPE_DUAL : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#DEVICE_TYPE_LE>
pub const BluetoothDevice_DEVICE_TYPE_LE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#DEVICE_TYPE_UNKNOWN>
pub const BluetoothDevice_DEVICE_TYPE_UNKNOWN : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#ERROR>
pub const BluetoothDevice_ERROR : Int32 = -2147483648

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#EXTRA_BOND_STATE>
pub const BluetoothDevice_EXTRA_BOND_STATE : String = "android.bluetooth.device.extra.BOND_STATE"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#EXTRA_CLASS>
pub const BluetoothDevice_EXTRA_CLASS : String = "android.bluetooth.device.extra.CLASS"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#EXTRA_DEVICE>
pub const BluetoothDevice_EXTRA_DEVICE : String = "android.bluetooth.device.extra.DEVICE"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#EXTRA_IS_COORDINATED_SET_MEMBER>
pub const BluetoothDevice_EXTRA_IS_COORDINATED_SET_MEMBER : String = "android.bluetooth.extra.IS_COORDINATED_SET_MEMBER"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#EXTRA_NAME>
pub const BluetoothDevice_EXTRA_NAME : String = "android.bluetooth.device.extra.NAME"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#EXTRA_PAIRING_KEY>
pub const BluetoothDevice_EXTRA_PAIRING_KEY : String = "android.bluetooth.device.extra.PAIRING_KEY"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#EXTRA_PAIRING_VARIANT>
pub const BluetoothDevice_EXTRA_PAIRING_VARIANT : String = "android.bluetooth.device.extra.PAIRING_VARIANT"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#EXTRA_PREVIOUS_BOND_STATE>
pub const BluetoothDevice_EXTRA_PREVIOUS_BOND_STATE : String = "android.bluetooth.device.extra.PREVIOUS_BOND_STATE"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#EXTRA_RSSI>
pub const BluetoothDevice_EXTRA_RSSI : String = "android.bluetooth.device.extra.RSSI"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#EXTRA_TRANSPORT>
pub const BluetoothDevice_EXTRA_TRANSPORT : String = "android.bluetooth.device.extra.TRANSPORT"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#EXTRA_UUID>
pub const BluetoothDevice_EXTRA_UUID : String = "android.bluetooth.device.extra.UUID"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#PAIRING_VARIANT_PASSKEY_CONFIRMATION>
pub const BluetoothDevice_PAIRING_VARIANT_PASSKEY_CONFIRMATION : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#PAIRING_VARIANT_PIN>
pub const BluetoothDevice_PAIRING_VARIANT_PIN : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#PHY_LE_1M>
pub const BluetoothDevice_PHY_LE_1M : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#PHY_LE_1M_MASK>
pub const BluetoothDevice_PHY_LE_1M_MASK : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#PHY_LE_2M>
pub const BluetoothDevice_PHY_LE_2M : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#PHY_LE_2M_MASK>
pub const BluetoothDevice_PHY_LE_2M_MASK : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#PHY_LE_CODED>
pub const BluetoothDevice_PHY_LE_CODED : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#PHY_LE_CODED_MASK>
pub const BluetoothDevice_PHY_LE_CODED_MASK : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#PHY_OPTION_NO_PREFERRED>
pub const BluetoothDevice_PHY_OPTION_NO_PREFERRED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#PHY_OPTION_S2>
pub const BluetoothDevice_PHY_OPTION_S2 : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#PHY_OPTION_S8>
pub const BluetoothDevice_PHY_OPTION_S8 : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#TRANSPORT_AUTO>
pub const BluetoothDevice_TRANSPORT_AUTO : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#TRANSPORT_BREDR>
pub const BluetoothDevice_TRANSPORT_BREDR : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#TRANSPORT_LE>
pub const BluetoothDevice_TRANSPORT_LE : Int32 = 2

///|
let m_bluetooth_device__address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothDevice", b"getAddress", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#getAddress()>
pub fn BluetoothDevice::address(self : BluetoothDevice) -> String? {
  let value = m_bluetooth_device__address.invoke_string_0(self.0)
  value
}

///|
let m_bluetooth_device__address_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothDevice", b"getAddressType", b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#getAddressType()>
pub fn BluetoothDevice::address_type(
  self : BluetoothDevice,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_bluetooth_device__address_type.invoke_i32_0(self.0)
  value
}

///|
pub fn BluetoothDevice::address_type_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_bluetooth_device__bluetooth_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothDevice", b"getBluetoothClass", b"()Landroid/bluetooth/BluetoothClass;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#getBluetoothClass()>
pub fn BluetoothDevice::bluetooth_class(
  self : BluetoothDevice,
) -> BluetoothClass? {
  let value = m_bluetooth_device__bluetooth_class.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(BluetoothClass::from_jobject(obj))
  }
}

///|
let m_bluetooth_device__bond_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothDevice", b"getBondState", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#getBondState()>
pub fn BluetoothDevice::bond_state(self : BluetoothDevice) -> Int32 {
  let value = m_bluetooth_device__bond_state.invoke_i32_0(self.0)
  value
}

///|
let m_bluetooth_device__connect_gatt : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothDevice", b"connectGatt", b"(Landroid/content/Context;ZLandroid/bluetooth/BluetoothGattCallback;)Landroid/bluetooth/BluetoothGatt;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#connectGatt(android.content.Context,%20boolean,%20android.bluetooth.BluetoothGattCallback)>
pub fn[T0 : @AndroidContent.IsContext, T2 : IsBluetoothGattCallback] BluetoothDevice::connect_gatt(
  self : BluetoothDevice,
  context : T0,
  auto_connect : Bool,
  callback : T2,
) -> BluetoothGatt? {
  let args = m_bluetooth_device__connect_gatt.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, auto_connect)
  let held2 = callback.as_bluetooth_gatt_callback().as_jobject()
  args.set_obj(2, held2)
  let value = m_bluetooth_device__connect_gatt.invoke_obj(self.0, args)
  m_bluetooth_device__connect_gatt.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(BluetoothGatt::from_jobject(obj))
  }
}

///|
let m_bluetooth_device__connect_gatt_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothDevice", b"connectGatt", b"(Landroid/content/Context;ZLandroid/bluetooth/BluetoothGattCallback;I)Landroid/bluetooth/BluetoothGatt;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#connectGatt(android.content.Context,%20boolean,%20android.bluetooth.BluetoothGattCallback,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T2 : IsBluetoothGattCallback] BluetoothDevice::connect_gatt_int(
  self : BluetoothDevice,
  context : T0,
  auto_connect : Bool,
  callback : T2,
  transport : Int32,
) -> BluetoothGatt? {
  let args = m_bluetooth_device__connect_gatt_int.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, auto_connect)
  let held2 = callback.as_bluetooth_gatt_callback().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, transport)
  let value = m_bluetooth_device__connect_gatt_int.invoke_obj(self.0, args)
  m_bluetooth_device__connect_gatt_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(BluetoothGatt::from_jobject(obj))
  }
}

///|
let m_bluetooth_device__connect_gatt_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothDevice", b"connectGatt", b"(Landroid/content/Context;ZLandroid/bluetooth/BluetoothGattCallback;II)Landroid/bluetooth/BluetoothGatt;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#connectGatt(android.content.Context,%20boolean,%20android.bluetooth.BluetoothGattCallback,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T2 : IsBluetoothGattCallback] BluetoothDevice::connect_gatt_int_int(
  self : BluetoothDevice,
  context : T0,
  auto_connect : Bool,
  callback : T2,
  transport : Int32,
  phy : Int32,
) -> BluetoothGatt? {
  let args = m_bluetooth_device__connect_gatt_int_int.borrow_args(5)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, auto_connect)
  let held2 = callback.as_bluetooth_gatt_callback().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, transport)
  args.set_i32(4, phy)
  let value = m_bluetooth_device__connect_gatt_int_int.invoke_obj(self.0, args)
  m_bluetooth_device__connect_gatt_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(BluetoothGatt::from_jobject(obj))
  }
}

///|
let m_bluetooth_device__connect_gatt_int_int_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothDevice", b"connectGatt", b"(Landroid/content/Context;ZLandroid/bluetooth/BluetoothGattCallback;IILandroid/os/Handler;)Landroid/bluetooth/BluetoothGatt;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#connectGatt(android.content.Context,%20boolean,%20android.bluetooth.BluetoothGattCallback,%20int,%20int,%20android.os.Handler)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T2 : IsBluetoothGattCallback,
  T5 : @AndroidOs.IsHandler,
] BluetoothDevice::connect_gatt_int_int_handler(
  self : BluetoothDevice,
  context : T0,
  auto_connect : Bool,
  callback : T2,
  transport : Int32,
  phy : Int32,
  handler : T5,
) -> BluetoothGatt? {
  let args = m_bluetooth_device__connect_gatt_int_int_handler.borrow_args(6)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, auto_connect)
  let held2 = callback.as_bluetooth_gatt_callback().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, transport)
  args.set_i32(4, phy)
  let held5 = handler.as_handler().as_jobject()
  args.set_obj(5, held5)
  let value = m_bluetooth_device__connect_gatt_int_int_handler.invoke_obj(
    self.0,
    args,
  )
  m_bluetooth_device__connect_gatt_int_int_handler.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held5)
  match value {
    None => None
    Some(obj) => Some(BluetoothGatt::from_jobject(obj))
  }
}

///|
let m_bluetooth_device__create_bond : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothDevice", b"createBond", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#createBond()>
pub fn BluetoothDevice::create_bond(self : BluetoothDevice) -> Bool {
  let value = m_bluetooth_device__create_bond.invoke_bool_0(self.0)
  value
}

///|
let m_bluetooth_device__create_insecure_l2cap_channel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothDevice", b"createInsecureL2capChannel", b"(I)Landroid/bluetooth/BluetoothSocket;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#createInsecureL2capChannel(int)>
pub fn BluetoothDevice::create_insecure_l2cap_channel(
  self : BluetoothDevice,
  psm : Int32,
) -> BluetoothSocket raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bluetooth_device__create_insecure_l2cap_channel.invoke_obj_i32(
    self.0,
    psm,
  )
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      BluetoothSocket::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BluetoothSocket::from_jobject(obj)
  }
}

///|
pub fn BluetoothDevice::create_insecure_l2cap_channel_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bluetooth_device__create_insecure_rfcomm_socket_to_service_record : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothDevice", b"createInsecureRfcommSocketToServiceRecord",
  b"(Ljava/util/UUID;)Landroid/bluetooth/BluetoothSocket;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#createInsecureRfcommSocketToServiceRecord(java.util.UUID)>
pub fn[T : @JavaUtil.IsUUID] BluetoothDevice::create_insecure_rfcomm_socket_to_service_record(
  self : BluetoothDevice,
  uuid : T,
) -> BluetoothSocket? raise @JniRuntime.JniError {
  let value = m_bluetooth_device__create_insecure_rfcomm_socket_to_service_record.invoke_obj_obj(
    self.0,
    uuid.as_uuid().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(BluetoothSocket::from_jobject(obj))
  }
}

///|
let m_bluetooth_device__create_l2cap_channel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothDevice", b"createL2capChannel", b"(I)Landroid/bluetooth/BluetoothSocket;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#createL2capChannel(int)>
pub fn BluetoothDevice::create_l2cap_channel(
  self : BluetoothDevice,
  psm : Int32,
) -> BluetoothSocket raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bluetooth_device__create_l2cap_channel.invoke_obj_i32(
    self.0,
    psm,
  )
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      BluetoothSocket::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BluetoothSocket::from_jobject(obj)
  }
}

///|
pub fn BluetoothDevice::create_l2cap_channel_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bluetooth_device__create_rfcomm_socket_to_service_record : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothDevice", b"createRfcommSocketToServiceRecord", b"(Ljava/util/UUID;)Landroid/bluetooth/BluetoothSocket;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#createRfcommSocketToServiceRecord(java.util.UUID)>
pub fn[T : @JavaUtil.IsUUID] BluetoothDevice::create_rfcomm_socket_to_service_record(
  self : BluetoothDevice,
  uuid : T,
) -> BluetoothSocket? raise @JniRuntime.JniError {
  let value = m_bluetooth_device__create_rfcomm_socket_to_service_record.invoke_obj_obj(
    self.0,
    uuid.as_uuid().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(BluetoothSocket::from_jobject(obj))
  }
}

///|
let m_bluetooth_device__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothDevice", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#describeContents()>
pub fn BluetoothDevice::describe_contents(self : BluetoothDevice) -> Int32 {
  let value = m_bluetooth_device__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_bluetooth_device__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothDevice", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] BluetoothDevice::equals(
  self : BluetoothDevice,
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_bluetooth_device__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_bluetooth_device__fetch_uuids_with_sdp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothDevice", b"fetchUuidsWithSdp", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#fetchUuidsWithSdp()>
pub fn BluetoothDevice::fetch_uuids_with_sdp(self : BluetoothDevice) -> Bool {
  let value = m_bluetooth_device__fetch_uuids_with_sdp.invoke_bool_0(self.0)
  value
}

///|
let m_bluetooth_device__get_alias : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothDevice", b"getAlias", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#getAlias()>
pub fn BluetoothDevice::get_alias(
  self : BluetoothDevice,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_bluetooth_device__get_alias.invoke_string_0(self.0)
  value
}

///|
pub fn BluetoothDevice::get_alias_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_bluetooth_device__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothDevice", b"getType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#getType()>
pub fn BluetoothDevice::get_type(self : BluetoothDevice) -> Int32 {
  let value = m_bluetooth_device__get_type.invoke_i32_0(self.0)
  value
}

///|
let m_bluetooth_device__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothDevice", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#hashCode()>
pub fn BluetoothDevice::hash_code(self : BluetoothDevice) -> Int32 {
  let value = m_bluetooth_device__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_bluetooth_device__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothDevice", b"getName", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#getName()>
pub fn BluetoothDevice::name(self : BluetoothDevice) -> String? {
  let value = m_bluetooth_device__name.invoke_string_0(self.0)
  value
}

///|
let m_bluetooth_device__set_alias : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothDevice", b"setAlias", b"(Ljava/lang/String;)I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#setAlias(java.lang.String)>
pub fn BluetoothDevice::set_alias(
  self : BluetoothDevice,
  alias_ : String?,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_bluetooth_device__set_alias.borrow_args(1)
  args.set_string_opt(0, alias_)
  let value = m_bluetooth_device__set_alias.invoke_i32(self.0, args)
  args.drop_locals()
  m_bluetooth_device__set_alias.release_args()
  value
}

///|
pub fn BluetoothDevice::set_alias_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_bluetooth_device__set_pairing_confirmation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothDevice", b"setPairingConfirmation", b"(Z)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#setPairingConfirmation(boolean)>
pub fn BluetoothDevice::set_pairing_confirmation(
  self : BluetoothDevice,
  confirm : Bool,
) -> Bool {
  let args = m_bluetooth_device__set_pairing_confirmation.borrow_args(1)
  args.set_bool(0, confirm)
  let value = m_bluetooth_device__set_pairing_confirmation.invoke_bool(
    self.0,
    args,
  )
  m_bluetooth_device__set_pairing_confirmation.release_args()
  value
}

///|
let m_bluetooth_device__set_pin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothDevice", b"setPin", b"([B)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#setPin(byte[])>
pub fn BluetoothDevice::set_pin(
  self : BluetoothDevice,
  pin : @JniRuntime.JByteArray,
) -> Bool {
  let value = m_bluetooth_device__set_pin.invoke_bool_obj(
    self.0,
    pin.as_jobject(),
  )
  value
}

///|
let m_bluetooth_device__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothDevice", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#toString()>
pub fn BluetoothDevice::to_string_(self : BluetoothDevice) -> String? {
  let value = m_bluetooth_device__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_bluetooth_device__uuids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothDevice", b"getUuids", b"()[Landroid/os/ParcelUuid;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#getUuids()>
pub fn BluetoothDevice::uuids(
  self : BluetoothDevice,
) -> @JniRuntime.JObjectArray[@AndroidOs.ParcelUuid]? {
  let value = m_bluetooth_device__uuids.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_bluetooth_device__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothDevice", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothDevice#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] BluetoothDevice::write_to_parcel(
  self : BluetoothDevice,
  out : T,
  flags : Int32,
) -> Unit {
  m_bluetooth_device__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothDevice::cast(
  obj : T,
) -> BluetoothDevice? {
  @JniRuntime.cast(obj.as_jobject())
}
