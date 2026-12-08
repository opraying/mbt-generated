///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device.Major>
/// java: android.bluetooth.BluetoothClass$Device$Major
pub struct BluetoothClass_Device_Major(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothClass_Device_Major with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothClass_Device_Major with fn from_jobject(
  obj,
) {
  BluetoothClass_Device_Major(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothClass_Device_Major with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothClass$Device$Major")
}

///|
pub impl Eq for BluetoothClass_Device_Major with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothClass_Device_Major with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothClass_Device_Major with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothClass_Device_Major with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothClass_Device_Major with Eq::{equal, not_equal}

///|
pub extend BluetoothClass_Device_Major with Hash::{hash_combine, hash}

///|
pub extend BluetoothClass_Device_Major with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothClass_Device_Major with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothClass_Device_Major",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothClass_Device_Major with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothClass_Device_Major {
  fn as_bluetooth_class_device_major(Self) -> BluetoothClass_Device_Major
}

///|
pub impl IsBluetoothClass_Device_Major for BluetoothClass_Device_Major with fn as_bluetooth_class_device_major(
  self,
) {
  self
}

///|
pub extend BluetoothClass_Device_Major with IsBluetoothClass_Device_Major::{
  as_bluetooth_class_device_major,
}

///|
pub impl @JavaLang.IsObject for BluetoothClass_Device_Major with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothClass_Device_Major with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device.Major#AUDIO_VIDEO>
pub const BluetoothClass_Device_Major_AUDIO_VIDEO : Int32 = 1024

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device.Major#COMPUTER>
pub const BluetoothClass_Device_Major_COMPUTER : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device.Major#HEALTH>
pub const BluetoothClass_Device_Major_HEALTH : Int32 = 2304

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device.Major#IMAGING>
pub const BluetoothClass_Device_Major_IMAGING : Int32 = 1536

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device.Major#MISC>
pub const BluetoothClass_Device_Major_MISC : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device.Major#NETWORKING>
pub const BluetoothClass_Device_Major_NETWORKING : Int32 = 768

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device.Major#PERIPHERAL>
pub const BluetoothClass_Device_Major_PERIPHERAL : Int32 = 1280

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device.Major#PHONE>
pub const BluetoothClass_Device_Major_PHONE : Int32 = 512

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device.Major#TOY>
pub const BluetoothClass_Device_Major_TOY : Int32 = 2048

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device.Major#UNCATEGORIZED>
pub const BluetoothClass_Device_Major_UNCATEGORIZED : Int32 = 7936

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device.Major#WEARABLE>
pub const BluetoothClass_Device_Major_WEARABLE : Int32 = 1792

///|
let m_bluetooth_class_device_major__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothClass$Device$Major", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Device.Major#Major()>
pub fn BluetoothClass_Device_Major::new() -> BluetoothClass_Device_Major {
  let made = m_bluetooth_class_device_major__new.invoke_new_0()
  match made {
    Some(obj) => BluetoothClass_Device_Major::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BluetoothClass_Device_Major::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothClass_Device_Major::cast(
  obj : T,
) -> BluetoothClass_Device_Major? {
  @JniRuntime.cast(obj.as_jobject())
}
