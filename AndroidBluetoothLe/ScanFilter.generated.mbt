///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter>
/// java: android.bluetooth.le.ScanFilter
pub struct ScanFilter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ScanFilter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ScanFilter with fn from_jobject(obj) {
  ScanFilter(obj)
}

///|
pub impl @JniRuntime.JavaObject for ScanFilter with fn static_class_name() {
  Some(b"android/bluetooth/le/ScanFilter")
}

///|
pub impl Eq for ScanFilter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ScanFilter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ScanFilter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ScanFilter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ScanFilter with Eq::{equal, not_equal}

///|
pub extend ScanFilter with Hash::{hash_combine, hash}

///|
pub extend ScanFilter with Show::{output, to_string}

///|
pub impl @debug.Debug for ScanFilter with fn to_repr(self) {
  @debug.Repr::opaque_("ScanFilter", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ScanFilter with @debug.Debug::{to_repr}

///|
pub(open) trait IsScanFilter {
  fn as_scan_filter(Self) -> ScanFilter
}

///|
pub impl IsScanFilter for ScanFilter with fn as_scan_filter(self) {
  self
}

///|
pub extend ScanFilter with IsScanFilter::{as_scan_filter}

///|
pub impl @AndroidOs.IsParcelable for ScanFilter with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ScanFilter with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for ScanFilter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ScanFilter with @JavaLang.IsObject::{as_object}

///|
let f_scan_filter__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/le/ScanFilter", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/bluetooth/le/ScanFilter;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter#CREATOR>
pub fn ScanFilter::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_scan_filter__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_scan_filter__advertising_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanFilter", b"getAdvertisingData", b"()[B", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter#getAdvertisingData()>
pub fn ScanFilter::advertising_data(
  self : ScanFilter,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_scan_filter__advertising_data.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn ScanFilter::advertising_data_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_scan_filter__advertising_data_mask : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanFilter", b"getAdvertisingDataMask", b"()[B", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter#getAdvertisingDataMask()>
pub fn ScanFilter::advertising_data_mask(
  self : ScanFilter,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_scan_filter__advertising_data_mask.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn ScanFilter::advertising_data_mask_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_scan_filter__advertising_data_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanFilter", b"getAdvertisingDataType", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter#getAdvertisingDataType()>
pub fn ScanFilter::advertising_data_type(
  self : ScanFilter,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_scan_filter__advertising_data_type.invoke_i32_0(self.0)
  value
}

///|
pub fn ScanFilter::advertising_data_type_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_scan_filter__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanFilter", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter#describeContents()>
pub fn ScanFilter::describe_contents(self : ScanFilter) -> Int32 {
  let value = m_scan_filter__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_scan_filter__device_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanFilter", b"getDeviceAddress", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter#getDeviceAddress()>
pub fn ScanFilter::device_address(self : ScanFilter) -> String? {
  let value = m_scan_filter__device_address.invoke_string_0(self.0)
  value
}

///|
let m_scan_filter__device_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanFilter", b"getDeviceName", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter#getDeviceName()>
pub fn ScanFilter::device_name(self : ScanFilter) -> String? {
  let value = m_scan_filter__device_name.invoke_string_0(self.0)
  value
}

///|
let m_scan_filter__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanFilter", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ScanFilter::equals(
  self : ScanFilter,
  obj : T?,
) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_scan_filter__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_scan_filter__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanFilter", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter#hashCode()>
pub fn ScanFilter::hash_code(self : ScanFilter) -> Int32 {
  let value = m_scan_filter__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_scan_filter__manufacturer_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanFilter", b"getManufacturerData", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter#getManufacturerData()>
pub fn ScanFilter::manufacturer_data(
  self : ScanFilter,
) -> @JniRuntime.JByteArray? {
  let value = m_scan_filter__manufacturer_data.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_scan_filter__manufacturer_data_mask : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanFilter", b"getManufacturerDataMask", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter#getManufacturerDataMask()>
pub fn ScanFilter::manufacturer_data_mask(
  self : ScanFilter,
) -> @JniRuntime.JByteArray? {
  let value = m_scan_filter__manufacturer_data_mask.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_scan_filter__manufacturer_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanFilter", b"getManufacturerId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter#getManufacturerId()>
pub fn ScanFilter::manufacturer_id(self : ScanFilter) -> Int32 {
  let value = m_scan_filter__manufacturer_id.invoke_i32_0(self.0)
  value
}

///|
let m_scan_filter__matches : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanFilter", b"matches", b"(Landroid/bluetooth/le/ScanResult;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter#matches(android.bluetooth.le.ScanResult)>
pub fn[T : IsScanResult] ScanFilter::matches(
  self : ScanFilter,
  scan_result : T,
) -> Bool {
  let value = m_scan_filter__matches.invoke_bool_obj(
    self.0,
    scan_result.as_scan_result().as_jobject(),
  )
  value
}

///|
let m_scan_filter__service_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanFilter", b"getServiceData", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter#getServiceData()>
pub fn ScanFilter::service_data(self : ScanFilter) -> @JniRuntime.JByteArray? {
  let value = m_scan_filter__service_data.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_scan_filter__service_data_mask : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanFilter", b"getServiceDataMask", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter#getServiceDataMask()>
pub fn ScanFilter::service_data_mask(
  self : ScanFilter,
) -> @JniRuntime.JByteArray? {
  let value = m_scan_filter__service_data_mask.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_scan_filter__service_data_uuid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanFilter", b"getServiceDataUuid", b"()Landroid/os/ParcelUuid;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter#getServiceDataUuid()>
pub fn ScanFilter::service_data_uuid(
  self : ScanFilter,
) -> @AndroidOs.ParcelUuid? {
  let value = m_scan_filter__service_data_uuid.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.ParcelUuid::from_jobject(obj))
  }
}

///|
let m_scan_filter__service_solicitation_uuid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanFilter", b"getServiceSolicitationUuid", b"()Landroid/os/ParcelUuid;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter#getServiceSolicitationUuid()>
pub fn ScanFilter::service_solicitation_uuid(
  self : ScanFilter,
) -> @AndroidOs.ParcelUuid? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_scan_filter__service_solicitation_uuid.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.ParcelUuid::from_jobject(obj))
  }
}

///|
pub fn ScanFilter::service_solicitation_uuid_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_scan_filter__service_solicitation_uuid_mask : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanFilter", b"getServiceSolicitationUuidMask", b"()Landroid/os/ParcelUuid;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter#getServiceSolicitationUuidMask()>
pub fn ScanFilter::service_solicitation_uuid_mask(
  self : ScanFilter,
) -> @AndroidOs.ParcelUuid? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_scan_filter__service_solicitation_uuid_mask.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.ParcelUuid::from_jobject(obj))
  }
}

///|
pub fn ScanFilter::service_solicitation_uuid_mask_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_scan_filter__service_uuid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanFilter", b"getServiceUuid", b"()Landroid/os/ParcelUuid;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter#getServiceUuid()>
pub fn ScanFilter::service_uuid(self : ScanFilter) -> @AndroidOs.ParcelUuid? {
  let value = m_scan_filter__service_uuid.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.ParcelUuid::from_jobject(obj))
  }
}

///|
let m_scan_filter__service_uuid_mask : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanFilter", b"getServiceUuidMask", b"()Landroid/os/ParcelUuid;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter#getServiceUuidMask()>
pub fn ScanFilter::service_uuid_mask(
  self : ScanFilter,
) -> @AndroidOs.ParcelUuid? {
  let value = m_scan_filter__service_uuid_mask.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.ParcelUuid::from_jobject(obj))
  }
}

///|
let m_scan_filter__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanFilter", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter#toString()>
pub fn ScanFilter::to_string_(self : ScanFilter) -> String? {
  let value = m_scan_filter__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_scan_filter__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanFilter", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ScanFilter::write_to_parcel(
  self : ScanFilter,
  dest : T,
  flags : Int32,
) -> Unit {
  m_scan_filter__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ScanFilter::cast(obj : T) -> ScanFilter? {
  @JniRuntime.cast(obj.as_jobject())
}
