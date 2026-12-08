///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice>
/// java: android.bluetooth.BluetoothHidDevice
pub struct BluetoothHidDevice(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothHidDevice with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothHidDevice with fn from_jobject(obj) {
  BluetoothHidDevice(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothHidDevice with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothHidDevice")
}

///|
pub impl Eq for BluetoothHidDevice with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothHidDevice with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothHidDevice with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothHidDevice with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothHidDevice with Eq::{equal, not_equal}

///|
pub extend BluetoothHidDevice with Hash::{hash_combine, hash}

///|
pub extend BluetoothHidDevice with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothHidDevice with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothHidDevice",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothHidDevice with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothHidDevice {
  fn as_bluetooth_hid_device(Self) -> BluetoothHidDevice
}

///|
pub impl IsBluetoothHidDevice for BluetoothHidDevice with fn as_bluetooth_hid_device(
  self,
) {
  self
}

///|
pub extend BluetoothHidDevice with IsBluetoothHidDevice::{
  as_bluetooth_hid_device,
}

///|
pub impl IsBluetoothProfile for BluetoothHidDevice with fn as_bluetooth_profile(
  self,
) {
  BluetoothProfile::from_jobject(self.0)
}

///|
pub extend BluetoothHidDevice with IsBluetoothProfile::{as_bluetooth_profile}

///|
pub impl @JavaLang.IsObject for BluetoothHidDevice with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothHidDevice with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice#ACTION_CONNECTION_STATE_CHANGED>
pub const BluetoothHidDevice_ACTION_CONNECTION_STATE_CHANGED : String = "android.bluetooth.hiddevice.profile.action.CONNECTION_STATE_CHANGED"

///|
let f_bluetooth_hid_device__error_rsp_invalid_param : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothHidDevice", b"ERROR_RSP_INVALID_PARAM", b"B", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice#ERROR_RSP_INVALID_PARAM>
pub fn BluetoothHidDevice::get_error_rsp_invalid_param() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  f_bluetooth_hid_device__error_rsp_invalid_param.get_static_byte()
}

///|
pub fn BluetoothHidDevice::error_rsp_invalid_param_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_bluetooth_hid_device__error_rsp_invalid_rpt_id : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothHidDevice", b"ERROR_RSP_INVALID_RPT_ID", b"B", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice#ERROR_RSP_INVALID_RPT_ID>
pub fn BluetoothHidDevice::get_error_rsp_invalid_rpt_id() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  f_bluetooth_hid_device__error_rsp_invalid_rpt_id.get_static_byte()
}

///|
pub fn BluetoothHidDevice::error_rsp_invalid_rpt_id_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_bluetooth_hid_device__error_rsp_not_ready : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothHidDevice", b"ERROR_RSP_NOT_READY", b"B", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice#ERROR_RSP_NOT_READY>
pub fn BluetoothHidDevice::get_error_rsp_not_ready() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  f_bluetooth_hid_device__error_rsp_not_ready.get_static_byte()
}

///|
pub fn BluetoothHidDevice::error_rsp_not_ready_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_bluetooth_hid_device__error_rsp_success : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothHidDevice", b"ERROR_RSP_SUCCESS", b"B", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice#ERROR_RSP_SUCCESS>
pub fn BluetoothHidDevice::get_error_rsp_success() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  f_bluetooth_hid_device__error_rsp_success.get_static_byte()
}

///|
pub fn BluetoothHidDevice::error_rsp_success_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_bluetooth_hid_device__error_rsp_unknown : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothHidDevice", b"ERROR_RSP_UNKNOWN", b"B", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice#ERROR_RSP_UNKNOWN>
pub fn BluetoothHidDevice::get_error_rsp_unknown() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  f_bluetooth_hid_device__error_rsp_unknown.get_static_byte()
}

///|
pub fn BluetoothHidDevice::error_rsp_unknown_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_bluetooth_hid_device__error_rsp_unsupported_req : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothHidDevice", b"ERROR_RSP_UNSUPPORTED_REQ", b"B", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice#ERROR_RSP_UNSUPPORTED_REQ>
pub fn BluetoothHidDevice::get_error_rsp_unsupported_req() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  f_bluetooth_hid_device__error_rsp_unsupported_req.get_static_byte()
}

///|
pub fn BluetoothHidDevice::error_rsp_unsupported_req_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_bluetooth_hid_device__protocol_boot_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothHidDevice", b"PROTOCOL_BOOT_MODE", b"B", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice#PROTOCOL_BOOT_MODE>
pub fn BluetoothHidDevice::get_protocol_boot_mode() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  f_bluetooth_hid_device__protocol_boot_mode.get_static_byte()
}

///|
pub fn BluetoothHidDevice::protocol_boot_mode_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_bluetooth_hid_device__protocol_report_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothHidDevice", b"PROTOCOL_REPORT_MODE", b"B", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice#PROTOCOL_REPORT_MODE>
pub fn BluetoothHidDevice::get_protocol_report_mode() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  f_bluetooth_hid_device__protocol_report_mode.get_static_byte()
}

///|
pub fn BluetoothHidDevice::protocol_report_mode_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_bluetooth_hid_device__report_type_feature : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothHidDevice", b"REPORT_TYPE_FEATURE", b"B", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice#REPORT_TYPE_FEATURE>
pub fn BluetoothHidDevice::get_report_type_feature() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  f_bluetooth_hid_device__report_type_feature.get_static_byte()
}

///|
pub fn BluetoothHidDevice::report_type_feature_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_bluetooth_hid_device__report_type_input : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothHidDevice", b"REPORT_TYPE_INPUT", b"B", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice#REPORT_TYPE_INPUT>
pub fn BluetoothHidDevice::get_report_type_input() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  f_bluetooth_hid_device__report_type_input.get_static_byte()
}

///|
pub fn BluetoothHidDevice::report_type_input_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_bluetooth_hid_device__report_type_output : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothHidDevice", b"REPORT_TYPE_OUTPUT", b"B", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice#REPORT_TYPE_OUTPUT>
pub fn BluetoothHidDevice::get_report_type_output() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  f_bluetooth_hid_device__report_type_output.get_static_byte()
}

///|
pub fn BluetoothHidDevice::report_type_output_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_bluetooth_hid_device__subclass1_combo : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothHidDevice", b"SUBCLASS1_COMBO", b"B", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice#SUBCLASS1_COMBO>
pub fn BluetoothHidDevice::get_subclass1_combo() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  f_bluetooth_hid_device__subclass1_combo.get_static_byte()
}

///|
pub fn BluetoothHidDevice::subclass1_combo_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_bluetooth_hid_device__subclass1_keyboard : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothHidDevice", b"SUBCLASS1_KEYBOARD", b"B", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice#SUBCLASS1_KEYBOARD>
pub fn BluetoothHidDevice::get_subclass1_keyboard() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  f_bluetooth_hid_device__subclass1_keyboard.get_static_byte()
}

///|
pub fn BluetoothHidDevice::subclass1_keyboard_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_bluetooth_hid_device__subclass1_mouse : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothHidDevice", b"SUBCLASS1_MOUSE", b"B", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice#SUBCLASS1_MOUSE>
pub fn BluetoothHidDevice::get_subclass1_mouse() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  f_bluetooth_hid_device__subclass1_mouse.get_static_byte()
}

///|
pub fn BluetoothHidDevice::subclass1_mouse_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_bluetooth_hid_device__subclass1_none : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothHidDevice", b"SUBCLASS1_NONE", b"B", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice#SUBCLASS1_NONE>
pub fn BluetoothHidDevice::get_subclass1_none() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  f_bluetooth_hid_device__subclass1_none.get_static_byte()
}

///|
pub fn BluetoothHidDevice::subclass1_none_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_bluetooth_hid_device__subclass2_card_reader : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothHidDevice", b"SUBCLASS2_CARD_READER", b"B", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice#SUBCLASS2_CARD_READER>
pub fn BluetoothHidDevice::get_subclass2_card_reader() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  f_bluetooth_hid_device__subclass2_card_reader.get_static_byte()
}

///|
pub fn BluetoothHidDevice::subclass2_card_reader_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_bluetooth_hid_device__subclass2_digitizer_tablet : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothHidDevice", b"SUBCLASS2_DIGITIZER_TABLET", b"B", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice#SUBCLASS2_DIGITIZER_TABLET>
pub fn BluetoothHidDevice::get_subclass2_digitizer_tablet() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  f_bluetooth_hid_device__subclass2_digitizer_tablet.get_static_byte()
}

///|
pub fn BluetoothHidDevice::subclass2_digitizer_tablet_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_bluetooth_hid_device__subclass2_gamepad : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothHidDevice", b"SUBCLASS2_GAMEPAD", b"B", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice#SUBCLASS2_GAMEPAD>
pub fn BluetoothHidDevice::get_subclass2_gamepad() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  f_bluetooth_hid_device__subclass2_gamepad.get_static_byte()
}

///|
pub fn BluetoothHidDevice::subclass2_gamepad_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_bluetooth_hid_device__subclass2_joystick : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothHidDevice", b"SUBCLASS2_JOYSTICK", b"B", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice#SUBCLASS2_JOYSTICK>
pub fn BluetoothHidDevice::get_subclass2_joystick() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  f_bluetooth_hid_device__subclass2_joystick.get_static_byte()
}

///|
pub fn BluetoothHidDevice::subclass2_joystick_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_bluetooth_hid_device__subclass2_remote_control : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothHidDevice", b"SUBCLASS2_REMOTE_CONTROL", b"B", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice#SUBCLASS2_REMOTE_CONTROL>
pub fn BluetoothHidDevice::get_subclass2_remote_control() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  f_bluetooth_hid_device__subclass2_remote_control.get_static_byte()
}

///|
pub fn BluetoothHidDevice::subclass2_remote_control_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_bluetooth_hid_device__subclass2_sensing_device : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothHidDevice", b"SUBCLASS2_SENSING_DEVICE", b"B", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice#SUBCLASS2_SENSING_DEVICE>
pub fn BluetoothHidDevice::get_subclass2_sensing_device() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  f_bluetooth_hid_device__subclass2_sensing_device.get_static_byte()
}

///|
pub fn BluetoothHidDevice::subclass2_sensing_device_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_bluetooth_hid_device__subclass2_uncategorized : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothHidDevice", b"SUBCLASS2_UNCATEGORIZED", b"B", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice#SUBCLASS2_UNCATEGORIZED>
pub fn BluetoothHidDevice::get_subclass2_uncategorized() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  f_bluetooth_hid_device__subclass2_uncategorized.get_static_byte()
}

///|
pub fn BluetoothHidDevice::subclass2_uncategorized_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bluetooth_hid_device__connect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHidDevice", b"connect", b"(Landroid/bluetooth/BluetoothDevice;)Z",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice#connect(android.bluetooth.BluetoothDevice)>
pub fn[T : IsBluetoothDevice] BluetoothHidDevice::connect(
  self : BluetoothHidDevice,
  device : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_bluetooth_hid_device__connect.invoke_bool_obj(
    self.0,
    device.as_bluetooth_device().as_jobject(),
  )
  value
}

///|
pub fn BluetoothHidDevice::connect_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bluetooth_hid_device__connected_devices : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHidDevice", b"getConnectedDevices", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/bluetooth/BluetoothDevice;>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice#getConnectedDevices()>
pub fn BluetoothHidDevice::connected_devices(
  self : BluetoothHidDevice,
) -> @JavaUtil.List[BluetoothDevice]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_bluetooth_hid_device__connected_devices.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
pub fn BluetoothHidDevice::connected_devices_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bluetooth_hid_device__disconnect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHidDevice", b"disconnect", b"(Landroid/bluetooth/BluetoothDevice;)Z",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice#disconnect(android.bluetooth.BluetoothDevice)>
pub fn[T : IsBluetoothDevice] BluetoothHidDevice::disconnect(
  self : BluetoothHidDevice,
  device : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_bluetooth_hid_device__disconnect.invoke_bool_obj(
    self.0,
    device.as_bluetooth_device().as_jobject(),
  )
  value
}

///|
pub fn BluetoothHidDevice::disconnect_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bluetooth_hid_device__get_connection_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHidDevice", b"getConnectionState", b"(Landroid/bluetooth/BluetoothDevice;)I",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice#getConnectionState(android.bluetooth.BluetoothDevice)>
pub fn[T : IsBluetoothDevice] BluetoothHidDevice::get_connection_state(
  self : BluetoothHidDevice,
  device : T,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_bluetooth_hid_device__get_connection_state.invoke_i32_obj(
    self.0,
    device.as_bluetooth_device().as_jobject(),
  )
  value
}

///|
pub fn BluetoothHidDevice::get_connection_state_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bluetooth_hid_device__get_devices_matching_connection_states : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHidDevice", b"getDevicesMatchingConnectionStates",
  b"([I)Ljava/util/List;", false,
)

///|
/// signature: ([I)Ljava/util/List<Landroid/bluetooth/BluetoothDevice;>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice#getDevicesMatchingConnectionStates(int[])>
pub fn BluetoothHidDevice::get_devices_matching_connection_states(
  self : BluetoothHidDevice,
  states : @JniRuntime.JIntArray,
) -> @JavaUtil.List[BluetoothDevice]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_bluetooth_hid_device__get_devices_matching_connection_states.invoke_obj_obj(
    self.0,
    states.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
pub fn BluetoothHidDevice::get_devices_matching_connection_states_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bluetooth_hid_device__register_app : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHidDevice", b"registerApp", b"(Landroid/bluetooth/BluetoothHidDeviceAppSdpSettings;Landroid/bluetooth/BluetoothHidDeviceAppQosSettings;Landroid/bluetooth/BluetoothHidDeviceAppQosSettings;Ljava/util/concurrent/Executor;Landroid/bluetooth/BluetoothHidDevice$Callback;)Z",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice#registerApp(android.bluetooth.BluetoothHidDeviceAppSdpSettings,%20android.bluetooth.BluetoothHidDeviceAppQosSettings,%20android.bluetooth.BluetoothHidDeviceAppQosSettings,%20java.util.concurrent.Executor,%20android.bluetooth.BluetoothHidDevice.Callback)>
pub fn[
  T0 : IsBluetoothHidDeviceAppSdpSettings,
  T1 : IsBluetoothHidDeviceAppQosSettings,
  T2 : IsBluetoothHidDeviceAppQosSettings,
  T3 : @JavaUtilConcurrent.IsExecutor,
  T4 : IsBluetoothHidDevice_Callback,
] BluetoothHidDevice::register_app(
  self : BluetoothHidDevice,
  sdp : T0,
  in_qos : T1,
  out_qos : T2,
  executor : T3,
  callback : T4,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_bluetooth_hid_device__register_app.borrow_args(5)
  let held0 = sdp.as_bluetooth_hid_device_app_sdp_settings().as_jobject()
  args.set_obj(0, held0)
  let held1 = in_qos.as_bluetooth_hid_device_app_qos_settings().as_jobject()
  args.set_obj(1, held1)
  let held2 = out_qos.as_bluetooth_hid_device_app_qos_settings().as_jobject()
  args.set_obj(2, held2)
  let held3 = executor.as_executor().as_jobject()
  args.set_obj(3, held3)
  let held4 = callback.as_bluetooth_hid_device_callback().as_jobject()
  args.set_obj(4, held4)
  let value = m_bluetooth_hid_device__register_app.invoke_bool(self.0, args)
  m_bluetooth_hid_device__register_app.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  value
}

///|
pub fn BluetoothHidDevice::register_app_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bluetooth_hid_device__reply_report : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHidDevice", b"replyReport", b"(Landroid/bluetooth/BluetoothDevice;BB[B)Z",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice#replyReport(android.bluetooth.BluetoothDevice,%20byte,%20byte,%20byte[])>
pub fn[T : IsBluetoothDevice] BluetoothHidDevice::reply_report(
  self : BluetoothHidDevice,
  device : T,
  type_ : Byte,
  id : Byte,
  data : @JniRuntime.JByteArray,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_bluetooth_hid_device__reply_report.borrow_args(4)
  let held0 = device.as_bluetooth_device().as_jobject()
  args.set_obj(0, held0)
  args.set_byte(1, type_)
  args.set_byte(2, id)
  let held3 = data.as_jobject()
  args.set_obj(3, held3)
  let value = m_bluetooth_hid_device__reply_report.invoke_bool(self.0, args)
  m_bluetooth_hid_device__reply_report.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn BluetoothHidDevice::reply_report_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bluetooth_hid_device__report_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHidDevice", b"reportError", b"(Landroid/bluetooth/BluetoothDevice;B)Z",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice#reportError(android.bluetooth.BluetoothDevice,%20byte)>
pub fn[T : IsBluetoothDevice] BluetoothHidDevice::report_error(
  self : BluetoothHidDevice,
  device : T,
  error : Byte,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_bluetooth_hid_device__report_error.borrow_args(2)
  let held0 = device.as_bluetooth_device().as_jobject()
  args.set_obj(0, held0)
  args.set_byte(1, error)
  let value = m_bluetooth_hid_device__report_error.invoke_bool(self.0, args)
  m_bluetooth_hid_device__report_error.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn BluetoothHidDevice::report_error_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bluetooth_hid_device__send_report : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHidDevice", b"sendReport", b"(Landroid/bluetooth/BluetoothDevice;I[B)Z",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice#sendReport(android.bluetooth.BluetoothDevice,%20int,%20byte[])>
pub fn[T : IsBluetoothDevice] BluetoothHidDevice::send_report(
  self : BluetoothHidDevice,
  device : T,
  id : Int32,
  data : @JniRuntime.JByteArray,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_bluetooth_hid_device__send_report.borrow_args(3)
  let held0 = device.as_bluetooth_device().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, id)
  let held2 = data.as_jobject()
  args.set_obj(2, held2)
  let value = m_bluetooth_hid_device__send_report.invoke_bool(self.0, args)
  m_bluetooth_hid_device__send_report.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn BluetoothHidDevice::send_report_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bluetooth_hid_device__unregister_app : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHidDevice", b"unregisterApp", b"()Z", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice#unregisterApp()>
pub fn BluetoothHidDevice::unregister_app(
  self : BluetoothHidDevice,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_bluetooth_hid_device__unregister_app.invoke_bool_0(self.0)
  value
}

///|
pub fn BluetoothHidDevice::unregister_app_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothHidDevice::cast(
  obj : T,
) -> BluetoothHidDevice? {
  @JniRuntime.cast(obj.as_jobject())
}
