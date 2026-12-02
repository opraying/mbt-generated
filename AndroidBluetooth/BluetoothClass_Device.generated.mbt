/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device>
/// java: android.bluetooth.BluetoothClass$Device
pub struct BluetoothClass_Device(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for BluetoothClass_Device with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for BluetoothClass_Device with from_jobject(obj) {
  BluetoothClass_Device(obj)
}

pub impl @JniRuntime.JavaObject for BluetoothClass_Device with static_class_name() {
  Some(b"android/bluetooth/BluetoothClass$Device")
}

pub impl Eq for BluetoothClass_Device with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for BluetoothClass_Device with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for BluetoothClass_Device with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend BluetoothClass_Device with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend BluetoothClass_Device with Eq::{equal, not_equal}

pub extend BluetoothClass_Device with Hash::{hash_combine, hash}

pub extend BluetoothClass_Device with Show::{output, to_string}

pub impl @debug.Debug for BluetoothClass_Device with to_repr(self) {
  @debug.Repr::opaque_("BluetoothClass_Device", @debug.Repr::literal(self.0.to_string()))
}

pub extend BluetoothClass_Device with @debug.Debug::{to_repr}

pub(open) trait IsBluetoothClass_Device {
  as_bluetooth_class_device(Self) -> BluetoothClass_Device
}

pub impl IsBluetoothClass_Device for BluetoothClass_Device with as_bluetooth_class_device(self) {
  self
}

pub extend BluetoothClass_Device with IsBluetoothClass_Device::{as_bluetooth_class_device}

pub impl @JavaLang.IsObject for BluetoothClass_Device with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend BluetoothClass_Device with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#AUDIO_VIDEO_CAMCORDER>
pub const BluetoothClass_Device_AUDIO_VIDEO_CAMCORDER : Int = 1076

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#AUDIO_VIDEO_CAR_AUDIO>
pub const BluetoothClass_Device_AUDIO_VIDEO_CAR_AUDIO : Int = 1056

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#AUDIO_VIDEO_HANDSFREE>
pub const BluetoothClass_Device_AUDIO_VIDEO_HANDSFREE : Int = 1032

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#AUDIO_VIDEO_HEADPHONES>
pub const BluetoothClass_Device_AUDIO_VIDEO_HEADPHONES : Int = 1048

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#AUDIO_VIDEO_HIFI_AUDIO>
pub const BluetoothClass_Device_AUDIO_VIDEO_HIFI_AUDIO : Int = 1064

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#AUDIO_VIDEO_LOUDSPEAKER>
pub const BluetoothClass_Device_AUDIO_VIDEO_LOUDSPEAKER : Int = 1044

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#AUDIO_VIDEO_MICROPHONE>
pub const BluetoothClass_Device_AUDIO_VIDEO_MICROPHONE : Int = 1040

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#AUDIO_VIDEO_PORTABLE_AUDIO>
pub const BluetoothClass_Device_AUDIO_VIDEO_PORTABLE_AUDIO : Int = 1052

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#AUDIO_VIDEO_SET_TOP_BOX>
pub const BluetoothClass_Device_AUDIO_VIDEO_SET_TOP_BOX : Int = 1060

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#AUDIO_VIDEO_UNCATEGORIZED>
pub const BluetoothClass_Device_AUDIO_VIDEO_UNCATEGORIZED : Int = 1024

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#AUDIO_VIDEO_VCR>
pub const BluetoothClass_Device_AUDIO_VIDEO_VCR : Int = 1068

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#AUDIO_VIDEO_VIDEO_CAMERA>
pub const BluetoothClass_Device_AUDIO_VIDEO_VIDEO_CAMERA : Int = 1072

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#AUDIO_VIDEO_VIDEO_CONFERENCING>
pub const BluetoothClass_Device_AUDIO_VIDEO_VIDEO_CONFERENCING : Int = 1088

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#AUDIO_VIDEO_VIDEO_DISPLAY_AND_LOUDSPEAKER>
pub const BluetoothClass_Device_AUDIO_VIDEO_VIDEO_DISPLAY_AND_LOUDSPEAKER : Int = 1084

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#AUDIO_VIDEO_VIDEO_GAMING_TOY>
pub const BluetoothClass_Device_AUDIO_VIDEO_VIDEO_GAMING_TOY : Int = 1096

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#AUDIO_VIDEO_VIDEO_MONITOR>
pub const BluetoothClass_Device_AUDIO_VIDEO_VIDEO_MONITOR : Int = 1080

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#AUDIO_VIDEO_WEARABLE_HEADSET>
pub const BluetoothClass_Device_AUDIO_VIDEO_WEARABLE_HEADSET : Int = 1028

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#COMPUTER_DESKTOP>
pub const BluetoothClass_Device_COMPUTER_DESKTOP : Int = 260

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#COMPUTER_HANDHELD_PC_PDA>
pub const BluetoothClass_Device_COMPUTER_HANDHELD_PC_PDA : Int = 272

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#COMPUTER_LAPTOP>
pub const BluetoothClass_Device_COMPUTER_LAPTOP : Int = 268

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#COMPUTER_PALM_SIZE_PC_PDA>
pub const BluetoothClass_Device_COMPUTER_PALM_SIZE_PC_PDA : Int = 276

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#COMPUTER_SERVER>
pub const BluetoothClass_Device_COMPUTER_SERVER : Int = 264

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#COMPUTER_UNCATEGORIZED>
pub const BluetoothClass_Device_COMPUTER_UNCATEGORIZED : Int = 256

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#COMPUTER_WEARABLE>
pub const BluetoothClass_Device_COMPUTER_WEARABLE : Int = 280

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#HEALTH_BLOOD_PRESSURE>
pub const BluetoothClass_Device_HEALTH_BLOOD_PRESSURE : Int = 2308

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#HEALTH_DATA_DISPLAY>
pub const BluetoothClass_Device_HEALTH_DATA_DISPLAY : Int = 2332

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#HEALTH_GLUCOSE>
pub const BluetoothClass_Device_HEALTH_GLUCOSE : Int = 2320

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#HEALTH_PULSE_OXIMETER>
pub const BluetoothClass_Device_HEALTH_PULSE_OXIMETER : Int = 2324

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#HEALTH_PULSE_RATE>
pub const BluetoothClass_Device_HEALTH_PULSE_RATE : Int = 2328

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#HEALTH_THERMOMETER>
pub const BluetoothClass_Device_HEALTH_THERMOMETER : Int = 2312

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#HEALTH_UNCATEGORIZED>
pub const BluetoothClass_Device_HEALTH_UNCATEGORIZED : Int = 2304

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#HEALTH_WEIGHING>
pub const BluetoothClass_Device_HEALTH_WEIGHING : Int = 2316

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#PERIPHERAL_KEYBOARD>
pub const BluetoothClass_Device_PERIPHERAL_KEYBOARD : Int = 1344

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#PERIPHERAL_KEYBOARD_POINTING>
pub const BluetoothClass_Device_PERIPHERAL_KEYBOARD_POINTING : Int = 1472

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#PERIPHERAL_NON_KEYBOARD_NON_POINTING>
pub const BluetoothClass_Device_PERIPHERAL_NON_KEYBOARD_NON_POINTING : Int = 1280

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#PERIPHERAL_POINTING>
pub const BluetoothClass_Device_PERIPHERAL_POINTING : Int = 1408

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#PHONE_CELLULAR>
pub const BluetoothClass_Device_PHONE_CELLULAR : Int = 516

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#PHONE_CORDLESS>
pub const BluetoothClass_Device_PHONE_CORDLESS : Int = 520

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#PHONE_ISDN>
pub const BluetoothClass_Device_PHONE_ISDN : Int = 532

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#PHONE_MODEM_OR_GATEWAY>
pub const BluetoothClass_Device_PHONE_MODEM_OR_GATEWAY : Int = 528

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#PHONE_SMART>
pub const BluetoothClass_Device_PHONE_SMART : Int = 524

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#PHONE_UNCATEGORIZED>
pub const BluetoothClass_Device_PHONE_UNCATEGORIZED : Int = 512

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#TOY_CONTROLLER>
pub const BluetoothClass_Device_TOY_CONTROLLER : Int = 2064

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#TOY_DOLL_ACTION_FIGURE>
pub const BluetoothClass_Device_TOY_DOLL_ACTION_FIGURE : Int = 2060

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#TOY_GAME>
pub const BluetoothClass_Device_TOY_GAME : Int = 2068

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#TOY_ROBOT>
pub const BluetoothClass_Device_TOY_ROBOT : Int = 2052

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#TOY_UNCATEGORIZED>
pub const BluetoothClass_Device_TOY_UNCATEGORIZED : Int = 2048

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#TOY_VEHICLE>
pub const BluetoothClass_Device_TOY_VEHICLE : Int = 2056

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#WEARABLE_GLASSES>
pub const BluetoothClass_Device_WEARABLE_GLASSES : Int = 1812

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#WEARABLE_HELMET>
pub const BluetoothClass_Device_WEARABLE_HELMET : Int = 1808

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#WEARABLE_JACKET>
pub const BluetoothClass_Device_WEARABLE_JACKET : Int = 1804

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#WEARABLE_PAGER>
pub const BluetoothClass_Device_WEARABLE_PAGER : Int = 1800

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#WEARABLE_UNCATEGORIZED>
pub const BluetoothClass_Device_WEARABLE_UNCATEGORIZED : Int = 1792

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#WEARABLE_WRIST_WATCH>
pub const BluetoothClass_Device_WEARABLE_WRIST_WATCH : Int = 1796

let m_bluetooth_class_device__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/bluetooth/BluetoothClass$Device", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device#Device()>
pub fn BluetoothClass_Device::new() -> BluetoothClass_Device {
  let made = m_bluetooth_class_device__new.invoke_new_0()
  match made {
    Some(obj) => BluetoothClass_Device::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BluetoothClass_Device::from_jobject(@JniRuntime.null_object())
    }
  }
}

pub fn[T : @JniRuntime.JavaObject] BluetoothClass_Device::cast(obj : T) -> BluetoothClass_Device? {
  @JniRuntime.cast(obj.as_jobject())
}

