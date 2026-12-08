///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDeviceAppSdpSettings>
/// java: android.bluetooth.BluetoothHidDeviceAppSdpSettings
pub struct BluetoothHidDeviceAppSdpSettings(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothHidDeviceAppSdpSettings with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothHidDeviceAppSdpSettings with fn from_jobject(
  obj,
) {
  BluetoothHidDeviceAppSdpSettings(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothHidDeviceAppSdpSettings with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothHidDeviceAppSdpSettings")
}

///|
pub impl Eq for BluetoothHidDeviceAppSdpSettings with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothHidDeviceAppSdpSettings with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothHidDeviceAppSdpSettings with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothHidDeviceAppSdpSettings with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothHidDeviceAppSdpSettings with Eq::{equal, not_equal}

///|
pub extend BluetoothHidDeviceAppSdpSettings with Hash::{hash_combine, hash}

///|
pub extend BluetoothHidDeviceAppSdpSettings with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothHidDeviceAppSdpSettings with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothHidDeviceAppSdpSettings",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothHidDeviceAppSdpSettings with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothHidDeviceAppSdpSettings {
  fn as_bluetooth_hid_device_app_sdp_settings(Self) -> BluetoothHidDeviceAppSdpSettings
}

///|
pub impl IsBluetoothHidDeviceAppSdpSettings for BluetoothHidDeviceAppSdpSettings with fn as_bluetooth_hid_device_app_sdp_settings(
  self,
) {
  self
}

///|
pub extend BluetoothHidDeviceAppSdpSettings with IsBluetoothHidDeviceAppSdpSettings::{
  as_bluetooth_hid_device_app_sdp_settings,
}

///|
pub impl @AndroidOs.IsParcelable for BluetoothHidDeviceAppSdpSettings with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend BluetoothHidDeviceAppSdpSettings with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for BluetoothHidDeviceAppSdpSettings with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothHidDeviceAppSdpSettings with @JavaLang.IsObject::{as_object}

///|
let f_bluetooth_hid_device_app_sdp_settings__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothHidDeviceAppSdpSettings", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/bluetooth/BluetoothHidDeviceAppSdpSettings;>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDeviceAppSdpSettings#CREATOR>
pub fn BluetoothHidDeviceAppSdpSettings::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match f_bluetooth_hid_device_app_sdp_settings__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn BluetoothHidDeviceAppSdpSettings::creator_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bluetooth_hid_device_app_sdp_settings__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHidDeviceAppSdpSettings", b"describeContents", b"()I",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDeviceAppSdpSettings#describeContents()>
pub fn BluetoothHidDeviceAppSdpSettings::describe_contents(
  self : BluetoothHidDeviceAppSdpSettings,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_bluetooth_hid_device_app_sdp_settings__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn BluetoothHidDeviceAppSdpSettings::describe_contents_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bluetooth_hid_device_app_sdp_settings__description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHidDeviceAppSdpSettings", b"getDescription", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDeviceAppSdpSettings#getDescription()>
pub fn BluetoothHidDeviceAppSdpSettings::description(
  self : BluetoothHidDeviceAppSdpSettings,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_bluetooth_hid_device_app_sdp_settings__description.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn BluetoothHidDeviceAppSdpSettings::description_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bluetooth_hid_device_app_sdp_settings__descriptors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHidDeviceAppSdpSettings", b"getDescriptors", b"()[B",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDeviceAppSdpSettings#getDescriptors()>
pub fn BluetoothHidDeviceAppSdpSettings::descriptors(
  self : BluetoothHidDeviceAppSdpSettings,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_bluetooth_hid_device_app_sdp_settings__descriptors.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn BluetoothHidDeviceAppSdpSettings::descriptors_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bluetooth_hid_device_app_sdp_settings__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHidDeviceAppSdpSettings", b"getName", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDeviceAppSdpSettings#getName()>
pub fn BluetoothHidDeviceAppSdpSettings::name(
  self : BluetoothHidDeviceAppSdpSettings,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_bluetooth_hid_device_app_sdp_settings__name.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn BluetoothHidDeviceAppSdpSettings::name_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bluetooth_hid_device_app_sdp_settings__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHidDeviceAppSdpSettings", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;B[B)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDeviceAppSdpSettings#BluetoothHidDeviceAppSdpSettings(java.lang.String,%20java.lang.String,%20java.lang.String,%20byte,%20byte[])>
pub fn BluetoothHidDeviceAppSdpSettings::new(
  name : String,
  description : String,
  provider : String,
  subclass : Byte,
  descriptors : @JniRuntime.JByteArray,
) -> BluetoothHidDeviceAppSdpSettings raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_bluetooth_hid_device_app_sdp_settings__new.borrow_args(5)
  args.set_string(0, name)
  args.set_string(1, description)
  args.set_string(2, provider)
  args.set_byte(3, subclass)
  let held4 = descriptors.as_jobject()
  args.set_obj(4, held4)
  let made = m_bluetooth_hid_device_app_sdp_settings__new.invoke_new(args)
  args.drop_locals()
  m_bluetooth_hid_device_app_sdp_settings__new.release_args()
  @JniRuntime.keepalive(held4)
  match made {
    Some(obj) => BluetoothHidDeviceAppSdpSettings::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BluetoothHidDeviceAppSdpSettings::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn BluetoothHidDeviceAppSdpSettings::new_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bluetooth_hid_device_app_sdp_settings__provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHidDeviceAppSdpSettings", b"getProvider", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDeviceAppSdpSettings#getProvider()>
pub fn BluetoothHidDeviceAppSdpSettings::provider(
  self : BluetoothHidDeviceAppSdpSettings,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_bluetooth_hid_device_app_sdp_settings__provider.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn BluetoothHidDeviceAppSdpSettings::provider_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bluetooth_hid_device_app_sdp_settings__subclass : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHidDeviceAppSdpSettings", b"getSubclass", b"()B",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDeviceAppSdpSettings#getSubclass()>
pub fn BluetoothHidDeviceAppSdpSettings::subclass(
  self : BluetoothHidDeviceAppSdpSettings,
) -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_bluetooth_hid_device_app_sdp_settings__subclass.invoke_byte_0(
    self.0,
  )
  value
}

///|
pub fn BluetoothHidDeviceAppSdpSettings::subclass_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bluetooth_hid_device_app_sdp_settings__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHidDeviceAppSdpSettings", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDeviceAppSdpSettings#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] BluetoothHidDeviceAppSdpSettings::write_to_parcel(
  self : BluetoothHidDeviceAppSdpSettings,
  out : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_bluetooth_hid_device_app_sdp_settings__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn BluetoothHidDeviceAppSdpSettings::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothHidDeviceAppSdpSettings::cast(
  obj : T,
) -> BluetoothHidDeviceAppSdpSettings? {
  @JniRuntime.cast(obj.as_jobject())
}
