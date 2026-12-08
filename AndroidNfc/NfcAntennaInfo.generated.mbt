///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAntennaInfo>
/// java: android.nfc.NfcAntennaInfo
pub struct NfcAntennaInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NfcAntennaInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NfcAntennaInfo with fn from_jobject(obj) {
  NfcAntennaInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for NfcAntennaInfo with fn static_class_name() {
  Some(b"android/nfc/NfcAntennaInfo")
}

///|
pub impl Eq for NfcAntennaInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NfcAntennaInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NfcAntennaInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NfcAntennaInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NfcAntennaInfo with Eq::{equal, not_equal}

///|
pub extend NfcAntennaInfo with Hash::{hash_combine, hash}

///|
pub extend NfcAntennaInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for NfcAntennaInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NfcAntennaInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NfcAntennaInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsNfcAntennaInfo {
  fn as_nfc_antenna_info(Self) -> NfcAntennaInfo
}

///|
pub impl IsNfcAntennaInfo for NfcAntennaInfo with fn as_nfc_antenna_info(self) {
  self
}

///|
pub extend NfcAntennaInfo with IsNfcAntennaInfo::{as_nfc_antenna_info}

///|
pub impl @AndroidOs.IsParcelable for NfcAntennaInfo with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend NfcAntennaInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for NfcAntennaInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NfcAntennaInfo with @JavaLang.IsObject::{as_object}

///|
let f_nfc_antenna_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/nfc/NfcAntennaInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/nfc/NfcAntennaInfo;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAntennaInfo#CREATOR>
pub fn NfcAntennaInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_nfc_antenna_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn NfcAntennaInfo::creator_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_nfc_antenna_info__available_nfc_antennas : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NfcAntennaInfo", b"getAvailableNfcAntennas", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/nfc/AvailableNfcAntenna;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAntennaInfo#getAvailableNfcAntennas()>
pub fn NfcAntennaInfo::available_nfc_antennas(
  self : NfcAntennaInfo,
) -> @JavaUtil.List[AvailableNfcAntenna] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_nfc_antenna_info__available_nfc_antennas.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn NfcAntennaInfo::available_nfc_antennas_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_nfc_antenna_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NfcAntennaInfo", b"describeContents", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAntennaInfo#describeContents()>
pub fn NfcAntennaInfo::describe_contents(
  self : NfcAntennaInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_nfc_antenna_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn NfcAntennaInfo::describe_contents_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_nfc_antenna_info__device_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NfcAntennaInfo", b"getDeviceHeight", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAntennaInfo#getDeviceHeight()>
pub fn NfcAntennaInfo::device_height(
  self : NfcAntennaInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_nfc_antenna_info__device_height.invoke_i32_0(self.0)
  value
}

///|
pub fn NfcAntennaInfo::device_height_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_nfc_antenna_info__device_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NfcAntennaInfo", b"getDeviceWidth", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAntennaInfo#getDeviceWidth()>
pub fn NfcAntennaInfo::device_width(
  self : NfcAntennaInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_nfc_antenna_info__device_width.invoke_i32_0(self.0)
  value
}

///|
pub fn NfcAntennaInfo::device_width_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_nfc_antenna_info__is_device_foldable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NfcAntennaInfo", b"isDeviceFoldable", b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAntennaInfo#isDeviceFoldable()>
pub fn NfcAntennaInfo::is_device_foldable(
  self : NfcAntennaInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_nfc_antenna_info__is_device_foldable.invoke_bool_0(self.0)
  value
}

///|
pub fn NfcAntennaInfo::is_device_foldable_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_nfc_antenna_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NfcAntennaInfo", b"<init>", b"(IIZLjava/util/List;)V", false,
)

///|
/// signature: (IIZLjava/util/List<Landroid/nfc/AvailableNfcAntenna;>;)V
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAntennaInfo#NfcAntennaInfo(int,%20int,%20boolean,%20java.util.List)>
pub fn[T : @JavaUtil.IsList] NfcAntennaInfo::new(
  device_width : Int32,
  device_height : Int32,
  device_foldable : Bool,
  available_nfc_antennas : T,
) -> NfcAntennaInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_nfc_antenna_info__new.borrow_args(4)
  args.set_i32(0, device_width)
  args.set_i32(1, device_height)
  args.set_bool(2, device_foldable)
  let held3 = available_nfc_antennas.as_list().as_jobject()
  args.set_obj(3, held3)
  let made = m_nfc_antenna_info__new.invoke_new(args)
  m_nfc_antenna_info__new.release_args()
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => NfcAntennaInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NfcAntennaInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn NfcAntennaInfo::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_nfc_antenna_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NfcAntennaInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAntennaInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] NfcAntennaInfo::write_to_parcel(
  self : NfcAntennaInfo,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_nfc_antenna_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn NfcAntennaInfo::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] NfcAntennaInfo::cast(
  obj : T,
) -> NfcAntennaInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
