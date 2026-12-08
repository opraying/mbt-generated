///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass>
/// java: android.bluetooth.BluetoothClass
pub struct BluetoothClass(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothClass with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothClass with fn from_jobject(obj) {
  BluetoothClass(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothClass with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothClass")
}

///|
pub impl Eq for BluetoothClass with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothClass with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothClass with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothClass with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothClass with Eq::{equal, not_equal}

///|
pub extend BluetoothClass with Hash::{hash_combine, hash}

///|
pub extend BluetoothClass with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothClass with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothClass",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothClass with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothClass {
  fn as_bluetooth_class(Self) -> BluetoothClass
}

///|
pub impl IsBluetoothClass for BluetoothClass with fn as_bluetooth_class(self) {
  self
}

///|
pub extend BluetoothClass with IsBluetoothClass::{as_bluetooth_class}

///|
pub impl @AndroidOs.IsParcelable for BluetoothClass with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend BluetoothClass with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for BluetoothClass with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothClass with @JavaLang.IsObject::{as_object}

///|
let f_bluetooth_class__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothClass", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/bluetooth/BluetoothClass;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass#CREATOR>
pub fn BluetoothClass::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_bluetooth_class__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass#PROFILE_A2DP>
pub const BluetoothClass_PROFILE_A2DP : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass#PROFILE_HEADSET>
pub const BluetoothClass_PROFILE_HEADSET : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass#PROFILE_HID>
pub const BluetoothClass_PROFILE_HID : Int32 = 3

///|
let m_bluetooth_class__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothClass", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass#describeContents()>
pub fn BluetoothClass::describe_contents(self : BluetoothClass) -> Int32 {
  let value = m_bluetooth_class__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_bluetooth_class__device_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothClass", b"getDeviceClass", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass#getDeviceClass()>
pub fn BluetoothClass::device_class(self : BluetoothClass) -> Int32 {
  let value = m_bluetooth_class__device_class.invoke_i32_0(self.0)
  value
}

///|
let m_bluetooth_class__does_class_match : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothClass", b"doesClassMatch", b"(I)Z", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass#doesClassMatch(int)>
pub fn BluetoothClass::does_class_match(
  self : BluetoothClass,
  profile : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_class__does_class_match.invoke_bool_i32(
    self.0,
    profile,
  )
  value
}

///|
pub fn BluetoothClass::does_class_match_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_class__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothClass", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] BluetoothClass::equals(
  self : BluetoothClass,
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_bluetooth_class__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_bluetooth_class__has_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothClass", b"hasService", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass#hasService(int)>
pub fn BluetoothClass::has_service(
  self : BluetoothClass,
  service : Int32,
) -> Bool {
  let value = m_bluetooth_class__has_service.invoke_bool_i32(self.0, service)
  value
}

///|
let m_bluetooth_class__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothClass", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass#hashCode()>
pub fn BluetoothClass::hash_code(self : BluetoothClass) -> Int32 {
  let value = m_bluetooth_class__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_bluetooth_class__major_device_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothClass", b"getMajorDeviceClass", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass#getMajorDeviceClass()>
pub fn BluetoothClass::major_device_class(self : BluetoothClass) -> Int32 {
  let value = m_bluetooth_class__major_device_class.invoke_i32_0(self.0)
  value
}

///|
let m_bluetooth_class__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothClass", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass#toString()>
pub fn BluetoothClass::to_string_(self : BluetoothClass) -> String? {
  let value = m_bluetooth_class__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_bluetooth_class__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothClass", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] BluetoothClass::write_to_parcel(
  self : BluetoothClass,
  out : T,
  flags : Int32,
) -> Unit {
  m_bluetooth_class__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothClass::cast(
  obj : T,
) -> BluetoothClass? {
  @JniRuntime.cast(obj.as_jobject())
}
