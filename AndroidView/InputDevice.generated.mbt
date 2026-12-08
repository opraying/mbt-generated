///|
/// Describes the capabilities of a particular input device.
/// Docs: <https://developer.android.com/reference/android/view/InputDevice>
/// java: android.view.InputDevice
pub struct InputDevice(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InputDevice with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InputDevice with fn from_jobject(obj) {
  InputDevice(obj)
}

///|
pub impl @JniRuntime.JavaObject for InputDevice with fn static_class_name() {
  Some(b"android/view/InputDevice")
}

///|
pub impl Eq for InputDevice with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InputDevice with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InputDevice with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InputDevice with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InputDevice with Eq::{equal, not_equal}

///|
pub extend InputDevice with Hash::{hash_combine, hash}

///|
pub extend InputDevice with Show::{output, to_string}

///|
pub impl @debug.Debug for InputDevice with fn to_repr(self) {
  @debug.Repr::opaque_("InputDevice", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend InputDevice with @debug.Debug::{to_repr}

///|
pub(open) trait IsInputDevice {
  fn as_input_device(Self) -> InputDevice
}

///|
pub impl IsInputDevice for InputDevice with fn as_input_device(self) {
  self
}

///|
pub extend InputDevice with IsInputDevice::{as_input_device}

///|
pub impl @AndroidOs.IsParcelable for InputDevice with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend InputDevice with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for InputDevice with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InputDevice with @JavaLang.IsObject::{as_object}

///|
let f_input_device__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/InputDevice", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/InputDevice;>;
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#CREATOR>
pub fn InputDevice::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_input_device__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#KEYBOARD_TYPE_ALPHABETIC>
pub const InputDevice_KEYBOARD_TYPE_ALPHABETIC : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#KEYBOARD_TYPE_NONE>
pub const InputDevice_KEYBOARD_TYPE_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#KEYBOARD_TYPE_NON_ALPHABETIC>
pub const InputDevice_KEYBOARD_TYPE_NON_ALPHABETIC : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#MOTION_RANGE_ORIENTATION>
pub const InputDevice_MOTION_RANGE_ORIENTATION : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#MOTION_RANGE_PRESSURE>
pub const InputDevice_MOTION_RANGE_PRESSURE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#MOTION_RANGE_SIZE>
pub const InputDevice_MOTION_RANGE_SIZE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#MOTION_RANGE_TOOL_MAJOR>
pub const InputDevice_MOTION_RANGE_TOOL_MAJOR : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#MOTION_RANGE_TOOL_MINOR>
pub const InputDevice_MOTION_RANGE_TOOL_MINOR : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#MOTION_RANGE_TOUCH_MAJOR>
pub const InputDevice_MOTION_RANGE_TOUCH_MAJOR : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#MOTION_RANGE_TOUCH_MINOR>
pub const InputDevice_MOTION_RANGE_TOUCH_MINOR : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#MOTION_RANGE_X>
pub const InputDevice_MOTION_RANGE_X : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#MOTION_RANGE_Y>
pub const InputDevice_MOTION_RANGE_Y : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#SOURCE_ANY>
pub const InputDevice_SOURCE_ANY : Int32 = -256

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#SOURCE_BLUETOOTH_STYLUS>
pub const InputDevice_SOURCE_BLUETOOTH_STYLUS : Int32 = 49154

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#SOURCE_CLASS_BUTTON>
pub const InputDevice_SOURCE_CLASS_BUTTON : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#SOURCE_CLASS_JOYSTICK>
pub const InputDevice_SOURCE_CLASS_JOYSTICK : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#SOURCE_CLASS_MASK>
pub const InputDevice_SOURCE_CLASS_MASK : Int32 = 255

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#SOURCE_CLASS_NONE>
pub const InputDevice_SOURCE_CLASS_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#SOURCE_CLASS_POINTER>
pub const InputDevice_SOURCE_CLASS_POINTER : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#SOURCE_CLASS_POSITION>
pub const InputDevice_SOURCE_CLASS_POSITION : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#SOURCE_CLASS_TRACKBALL>
pub const InputDevice_SOURCE_CLASS_TRACKBALL : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#SOURCE_DPAD>
pub const InputDevice_SOURCE_DPAD : Int32 = 513

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#SOURCE_GAMEPAD>
pub const InputDevice_SOURCE_GAMEPAD : Int32 = 1025

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#SOURCE_HDMI>
pub const InputDevice_SOURCE_HDMI : Int32 = 33554433

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#SOURCE_JOYSTICK>
pub const InputDevice_SOURCE_JOYSTICK : Int32 = 16777232

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#SOURCE_KEYBOARD>
pub const InputDevice_SOURCE_KEYBOARD : Int32 = 257

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#SOURCE_MOUSE>
pub const InputDevice_SOURCE_MOUSE : Int32 = 8194

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#SOURCE_MOUSE_RELATIVE>
pub const InputDevice_SOURCE_MOUSE_RELATIVE : Int32 = 131076

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#SOURCE_ROTARY_ENCODER>
pub const InputDevice_SOURCE_ROTARY_ENCODER : Int32 = 4194304

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#SOURCE_SENSOR>
pub const InputDevice_SOURCE_SENSOR : Int32 = 67108864

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#SOURCE_STYLUS>
pub const InputDevice_SOURCE_STYLUS : Int32 = 16386

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#SOURCE_TOUCHPAD>
pub const InputDevice_SOURCE_TOUCHPAD : Int32 = 1048584

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#SOURCE_TOUCHSCREEN>
pub const InputDevice_SOURCE_TOUCHSCREEN : Int32 = 4098

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#SOURCE_TOUCH_NAVIGATION>
pub const InputDevice_SOURCE_TOUCH_NAVIGATION : Int32 = 2097152

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#SOURCE_TRACKBALL>
pub const InputDevice_SOURCE_TRACKBALL : Int32 = 65540

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#SOURCE_UNKNOWN>
pub const InputDevice_SOURCE_UNKNOWN : Int32 = 0

///|
let m_input_device__battery_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice", b"getBatteryState", b"()Landroid/hardware/BatteryState;",
  false,
)

///|
/// Gets the battery state object associated with the device, if there is one.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#getBatteryState()>
pub fn InputDevice::battery_state(
  self : InputDevice,
) -> @AndroidHardware.BatteryState raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_input_device__battery_state.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidHardware.BatteryState::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidHardware.BatteryState::from_jobject(obj)
  }
}

///|
pub fn InputDevice::battery_state_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_input_device__controller_number : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice", b"getControllerNumber", b"()I", false,
)

///|
/// The controller number for a given input device.
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#getControllerNumber()>
pub fn InputDevice::controller_number(self : InputDevice) -> Int32 {
  let value = m_input_device__controller_number.invoke_i32_0(self.0)
  value
}

///|
let m_input_device__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#describeContents()>
pub fn InputDevice::describe_contents(self : InputDevice) -> Int32 {
  let value = m_input_device__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_input_device__descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice", b"getDescriptor", b"()Ljava/lang/String;", false,
)

///|
/// Gets the input device descriptor, which is a stable identifier for an input device.
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#getDescriptor()>
pub fn InputDevice::descriptor(self : InputDevice) -> String? {
  let value = m_input_device__descriptor.invoke_string_0(self.0)
  value
}

///|
let m_input_device__device_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice", b"getDeviceIds", b"()[I", true,
)

///|
/// Gets the ids of all input devices in the system.
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#getDeviceIds()>
pub fn InputDevice::device_ids() -> @JniRuntime.JIntArray? {
  let value = m_input_device__device_ids.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let m_input_device__get_device : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice", b"getDevice", b"(I)Landroid/view/InputDevice;", true,
)

///|
/// Gets information about the input device with the specified id.
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#getDevice(int)>
pub fn InputDevice::get_device(id : Int32) -> InputDevice? {
  let value = m_input_device__get_device.invoke_static_obj_i32(id)
  match value {
    None => None
    Some(obj) => Some(InputDevice::from_jobject(obj))
  }
}

///|
let m_input_device__get_key_code_for_key_location : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice", b"getKeyCodeForKeyLocation", b"(I)I", false,
)

///|
/// Gets the `android.view.KeyEvent key code` produced by the given location on a reference QWERTY keyboard layout.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#getKeyCodeForKeyLocation(int)>
pub fn InputDevice::get_key_code_for_key_location(
  self : InputDevice,
  location_key_code : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_input_device__get_key_code_for_key_location.invoke_i32_i32(
    self.0,
    location_key_code,
  )
  value
}

///|
pub fn InputDevice::get_key_code_for_key_location_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_input_device__get_motion_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice", b"getMotionRange", b"(I)Landroid/view/InputDevice$MotionRange;",
  false,
)

///|
/// Gets information about the range of values for a particular `MotionEvent` axis.
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#getMotionRange(int)>
pub fn InputDevice::get_motion_range(
  self : InputDevice,
  axis : Int32,
) -> InputDevice_MotionRange? {
  let value = m_input_device__get_motion_range.invoke_obj_i32(self.0, axis)
  match value {
    None => None
    Some(obj) => Some(InputDevice_MotionRange::from_jobject(obj))
  }
}

///|
let m_input_device__get_motion_range_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice", b"getMotionRange", b"(II)Landroid/view/InputDevice$MotionRange;",
  false,
)

///|
/// Gets information about the range of values for a particular `MotionEvent` axis used by a particular source on the device.
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#getMotionRange(int,%20int)>
pub fn InputDevice::get_motion_range_int(
  self : InputDevice,
  axis : Int32,
  source : Int32,
) -> InputDevice_MotionRange? {
  let value = m_input_device__get_motion_range_int.invoke_obj_i32_i32(
    self.0,
    axis,
    source,
  )
  match value {
    None => None
    Some(obj) => Some(InputDevice_MotionRange::from_jobject(obj))
  }
}

///|
let m_input_device__has_keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice", b"hasKeys", b"([I)[Z", false,
)

///|
/// Gets whether the device is capable of producing the list of keycodes.
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#hasKeys(int[])>
pub fn InputDevice::has_keys(
  self : InputDevice,
  keys : @JniRuntime.JIntArray,
) -> @JniRuntime.JBooleanArray? {
  let value = m_input_device__has_keys.invoke_obj_obj(self.0, keys.as_jobject())
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JBooleanArray::from_jobject(obj))
  }
}

///|
let m_input_device__has_microphone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice", b"hasMicrophone", b"()Z", false,
)

///|
/// Reports whether the device has a built-in microphone.
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#hasMicrophone()>
pub fn InputDevice::has_microphone(self : InputDevice) -> Bool {
  let value = m_input_device__has_microphone.invoke_bool_0(self.0)
  value
}

///|
let m_input_device__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice", b"getId", b"()I", false,
)

///|
/// Gets the input device id.
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#getId()>
pub fn InputDevice::id(self : InputDevice) -> Int32 {
  let value = m_input_device__id.invoke_i32_0(self.0)
  value
}

///|
let m_input_device__is_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice", b"isEnabled", b"()Z", false,
)

///|
/// Returns true if input device is enabled.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#isEnabled()>
pub fn InputDevice::is_enabled(
  self : InputDevice,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_input_device__is_enabled.invoke_bool_0(self.0)
  value
}

///|
pub fn InputDevice::is_enabled_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_input_device__is_external : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice", b"isExternal", b"()Z", false,
)

///|
/// Returns true if the device is external (connected to USB or Bluetooth or some other peripheral bus), otherwise it is built-in.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#isExternal()>
pub fn InputDevice::is_external(
  self : InputDevice,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_input_device__is_external.invoke_bool_0(self.0)
  value
}

///|
pub fn InputDevice::is_external_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_input_device__is_virtual : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice", b"isVirtual", b"()Z", false,
)

///|
/// Returns true if the device is a virtual input device rather than a real one, such as the virtual keyboard (see `KeyCharacterMap#VIRTUAL_KEYBOARD`).
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#isVirtual()>
pub fn InputDevice::is_virtual(self : InputDevice) -> Bool {
  let value = m_input_device__is_virtual.invoke_bool_0(self.0)
  value
}

///|
let m_input_device__key_character_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice", b"getKeyCharacterMap", b"()Landroid/view/KeyCharacterMap;",
  false,
)

///|
/// Gets the key character map associated with this input device.
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#getKeyCharacterMap()>
pub fn InputDevice::key_character_map(self : InputDevice) -> KeyCharacterMap? {
  let value = m_input_device__key_character_map.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(KeyCharacterMap::from_jobject(obj))
  }
}

///|
let m_input_device__keyboard_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice", b"getKeyboardType", b"()I", false,
)

///|
/// Gets the keyboard type.
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#getKeyboardType()>
pub fn InputDevice::keyboard_type(self : InputDevice) -> Int32 {
  let value = m_input_device__keyboard_type.invoke_i32_0(self.0)
  value
}

///|
let m_input_device__lights_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice", b"getLightsManager", b"()Landroid/hardware/lights/LightsManager;",
  false,
)

///|
/// Gets the lights manager associated with the device, if there is one.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#getLightsManager()>
pub fn InputDevice::lights_manager(
  self : InputDevice,
) -> @AndroidHardwareLights.LightsManager raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_input_device__lights_manager.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidHardwareLights.LightsManager::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidHardwareLights.LightsManager::from_jobject(obj)
  }
}

///|
pub fn InputDevice::lights_manager_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_input_device__motion_ranges : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice", b"getMotionRanges", b"()Ljava/util/List;", false,
)

///|
/// Gets the ranges for all axes supported by the device.
/// signature: ()Ljava/util/List<Landroid/view/InputDevice$MotionRange;>;
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#getMotionRanges()>
pub fn InputDevice::motion_ranges(
  self : InputDevice,
) -> @JavaUtil.List[InputDevice_MotionRange]? {
  let value = m_input_device__motion_ranges.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_input_device__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice", b"getName", b"()Ljava/lang/String;", false,
)

///|
/// Gets the name of this input device.
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#getName()>
pub fn InputDevice::name(self : InputDevice) -> String? {
  let value = m_input_device__name.invoke_string_0(self.0)
  value
}

///|
let m_input_device__product_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice", b"getProductId", b"()I", false,
)

///|
/// Gets the product id for the given device, if available.
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#getProductId()>
pub fn InputDevice::product_id(self : InputDevice) -> Int32 {
  let value = m_input_device__product_id.invoke_i32_0(self.0)
  value
}

///|
let m_input_device__sensor_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice", b"getSensorManager", b"()Landroid/hardware/SensorManager;",
  false,
)

///|
/// Gets the sensor manager service associated with the input device.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#getSensorManager()>
pub fn InputDevice::sensor_manager(
  self : InputDevice,
) -> @AndroidHardware.SensorManager raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_input_device__sensor_manager.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidHardware.SensorManager::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidHardware.SensorManager::from_jobject(obj)
  }
}

///|
pub fn InputDevice::sensor_manager_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_input_device__sources : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice", b"getSources", b"()I", false,
)

///|
/// Gets the input sources supported by this input device as a combined bitfield.
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#getSources()>
pub fn InputDevice::sources(self : InputDevice) -> Int32 {
  let value = m_input_device__sources.invoke_i32_0(self.0)
  value
}

///|
let m_input_device__supports_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice", b"supportsSource", b"(I)Z", false,
)

///|
/// Determines whether the input device supports the given source or sources.
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#supportsSource(int)>
pub fn InputDevice::supports_source(self : InputDevice, source : Int32) -> Bool {
  let value = m_input_device__supports_source.invoke_bool_i32(self.0, source)
  value
}

///|
let m_input_device__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#toString()>
pub fn InputDevice::to_string_(self : InputDevice) -> String? {
  let value = m_input_device__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_input_device__vendor_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice", b"getVendorId", b"()I", false,
)

///|
/// Gets the vendor id for the given device, if available.
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#getVendorId()>
pub fn InputDevice::vendor_id(self : InputDevice) -> Int32 {
  let value = m_input_device__vendor_id.invoke_i32_0(self.0)
  value
}

///|
let m_input_device__vibrator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice", b"getVibrator", b"()Landroid/os/Vibrator;", false,
)

///|
/// Gets the vibrator service associated with the device, if there is one.
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#getVibrator()>
pub fn InputDevice::vibrator(self : InputDevice) -> @AndroidOs.Vibrator? {
  let value = m_input_device__vibrator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Vibrator::from_jobject(obj))
  }
}

///|
let m_input_device__vibrator_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice", b"getVibratorManager", b"()Landroid/os/VibratorManager;",
  false,
)

///|
/// Gets the vibrator manager associated with the device.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#getVibratorManager()>
pub fn InputDevice::vibrator_manager(
  self : InputDevice,
) -> @AndroidOs.VibratorManager raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_input_device__vibrator_manager.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.VibratorManager::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.VibratorManager::from_jobject(obj)
  }
}

///|
pub fn InputDevice::vibrator_manager_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_input_device__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/InputDevice#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] InputDevice::write_to_parcel(
  self : InputDevice,
  out : T,
  flags : Int32,
) -> Unit {
  m_input_device__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] InputDevice::cast(obj : T) -> InputDevice? {
  @JniRuntime.cast(obj.as_jobject())
}
