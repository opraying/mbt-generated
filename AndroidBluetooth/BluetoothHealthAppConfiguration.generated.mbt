///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHealthAppConfiguration>
/// java: android.bluetooth.BluetoothHealthAppConfiguration
pub struct BluetoothHealthAppConfiguration(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothHealthAppConfiguration with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothHealthAppConfiguration with fn from_jobject(
  obj,
) {
  BluetoothHealthAppConfiguration(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothHealthAppConfiguration with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothHealthAppConfiguration")
}

///|
pub impl Eq for BluetoothHealthAppConfiguration with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothHealthAppConfiguration with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothHealthAppConfiguration with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothHealthAppConfiguration with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothHealthAppConfiguration with Eq::{equal, not_equal}

///|
pub extend BluetoothHealthAppConfiguration with Hash::{hash_combine, hash}

///|
pub extend BluetoothHealthAppConfiguration with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothHealthAppConfiguration with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothHealthAppConfiguration",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothHealthAppConfiguration with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothHealthAppConfiguration {
  fn as_bluetooth_health_app_configuration(Self) -> BluetoothHealthAppConfiguration
}

///|
pub impl IsBluetoothHealthAppConfiguration for BluetoothHealthAppConfiguration with fn as_bluetooth_health_app_configuration(
  self,
) {
  self
}

///|
pub extend BluetoothHealthAppConfiguration with IsBluetoothHealthAppConfiguration::{
  as_bluetooth_health_app_configuration,
}

///|
pub impl @AndroidOs.IsParcelable for BluetoothHealthAppConfiguration with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend BluetoothHealthAppConfiguration with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for BluetoothHealthAppConfiguration with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothHealthAppConfiguration with @JavaLang.IsObject::{as_object}

///|
let f_bluetooth_health_app_configuration__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothHealthAppConfiguration", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/bluetooth/BluetoothHealthAppConfiguration;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHealthAppConfiguration#CREATOR>
pub fn BluetoothHealthAppConfiguration::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_bluetooth_health_app_configuration__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_bluetooth_health_app_configuration__data_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHealthAppConfiguration", b"getDataType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHealthAppConfiguration#getDataType()>
pub fn BluetoothHealthAppConfiguration::data_type(
  self : BluetoothHealthAppConfiguration,
) -> Int32 {
  let value = m_bluetooth_health_app_configuration__data_type.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_bluetooth_health_app_configuration__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHealthAppConfiguration", b"describeContents", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHealthAppConfiguration#describeContents()>
pub fn BluetoothHealthAppConfiguration::describe_contents(
  self : BluetoothHealthAppConfiguration,
) -> Int32 {
  let value = m_bluetooth_health_app_configuration__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_bluetooth_health_app_configuration__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHealthAppConfiguration", b"getName", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHealthAppConfiguration#getName()>
pub fn BluetoothHealthAppConfiguration::name(
  self : BluetoothHealthAppConfiguration,
) -> String? {
  let value = m_bluetooth_health_app_configuration__name.invoke_string_0(self.0)
  value
}

///|
let m_bluetooth_health_app_configuration__role : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHealthAppConfiguration", b"getRole", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHealthAppConfiguration#getRole()>
pub fn BluetoothHealthAppConfiguration::role(
  self : BluetoothHealthAppConfiguration,
) -> Int32 {
  let value = m_bluetooth_health_app_configuration__role.invoke_i32_0(self.0)
  value
}

///|
let m_bluetooth_health_app_configuration__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHealthAppConfiguration", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHealthAppConfiguration#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] BluetoothHealthAppConfiguration::write_to_parcel(
  self : BluetoothHealthAppConfiguration,
  out : T,
  flags : Int32,
) -> Unit {
  m_bluetooth_health_app_configuration__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothHealthAppConfiguration::cast(
  obj : T,
) -> BluetoothHealthAppConfiguration? {
  @JniRuntime.cast(obj.as_jobject())
}
