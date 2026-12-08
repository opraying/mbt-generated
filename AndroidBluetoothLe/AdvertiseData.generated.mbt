///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseData>
/// java: android.bluetooth.le.AdvertiseData
pub struct AdvertiseData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AdvertiseData with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AdvertiseData with fn from_jobject(obj) {
  AdvertiseData(obj)
}

///|
pub impl @JniRuntime.JavaObject for AdvertiseData with fn static_class_name() {
  Some(b"android/bluetooth/le/AdvertiseData")
}

///|
pub impl Eq for AdvertiseData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AdvertiseData with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AdvertiseData with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AdvertiseData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AdvertiseData with Eq::{equal, not_equal}

///|
pub extend AdvertiseData with Hash::{hash_combine, hash}

///|
pub extend AdvertiseData with Show::{output, to_string}

///|
pub impl @debug.Debug for AdvertiseData with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AdvertiseData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AdvertiseData with @debug.Debug::{to_repr}

///|
pub(open) trait IsAdvertiseData {
  fn as_advertise_data(Self) -> AdvertiseData
}

///|
pub impl IsAdvertiseData for AdvertiseData with fn as_advertise_data(self) {
  self
}

///|
pub extend AdvertiseData with IsAdvertiseData::{as_advertise_data}

///|
pub impl @AndroidOs.IsParcelable for AdvertiseData with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend AdvertiseData with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for AdvertiseData with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AdvertiseData with @JavaLang.IsObject::{as_object}

///|
let f_advertise_data__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/le/AdvertiseData", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/bluetooth/le/AdvertiseData;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseData#CREATOR>
pub fn AdvertiseData::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_advertise_data__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_advertise_data__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseData", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseData#describeContents()>
pub fn AdvertiseData::describe_contents(self : AdvertiseData) -> Int32 {
  let value = m_advertise_data__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_advertise_data__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseData", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseData#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AdvertiseData::equals(
  self : AdvertiseData,
  obj : T?,
) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_advertise_data__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_advertise_data__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseData", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseData#hashCode()>
pub fn AdvertiseData::hash_code(self : AdvertiseData) -> Int32 {
  let value = m_advertise_data__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_advertise_data__include_device_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseData", b"getIncludeDeviceName", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseData#getIncludeDeviceName()>
pub fn AdvertiseData::include_device_name(self : AdvertiseData) -> Bool {
  let value = m_advertise_data__include_device_name.invoke_bool_0(self.0)
  value
}

///|
let m_advertise_data__include_tx_power_level : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseData", b"getIncludeTxPowerLevel", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseData#getIncludeTxPowerLevel()>
pub fn AdvertiseData::include_tx_power_level(self : AdvertiseData) -> Bool {
  let value = m_advertise_data__include_tx_power_level.invoke_bool_0(self.0)
  value
}

///|
let m_advertise_data__manufacturer_specific_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseData", b"getManufacturerSpecificData", b"()Landroid/util/SparseArray;",
  false,
)

///|
/// signature: ()Landroid/util/SparseArray<[B>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseData#getManufacturerSpecificData()>
pub fn AdvertiseData::manufacturer_specific_data(
  self : AdvertiseData,
) -> @AndroidUtil.SparseArray[@JniRuntime.JObject]? {
  let value = m_advertise_data__manufacturer_specific_data.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.SparseArray::from_jobject(obj))
  }
}

///|
let m_advertise_data__service_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseData", b"getServiceData", b"()Ljava/util/Map;",
  false,
)

///|
/// signature: ()Ljava/util/Map<Landroid/os/ParcelUuid;[B>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseData#getServiceData()>
pub fn AdvertiseData::service_data(
  self : AdvertiseData,
) -> @JavaUtil.Map[@AndroidOs.ParcelUuid, @JniRuntime.JObject]? {
  let value = m_advertise_data__service_data.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Map::from_jobject(obj))
  }
}

///|
let m_advertise_data__service_solicitation_uuids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseData", b"getServiceSolicitationUuids", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/os/ParcelUuid;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseData#getServiceSolicitationUuids()>
pub fn AdvertiseData::service_solicitation_uuids(
  self : AdvertiseData,
) -> @JavaUtil.List[@AndroidOs.ParcelUuid] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_advertise_data__service_solicitation_uuids.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn AdvertiseData::service_solicitation_uuids_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_advertise_data__service_uuids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseData", b"getServiceUuids", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/os/ParcelUuid;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseData#getServiceUuids()>
pub fn AdvertiseData::service_uuids(
  self : AdvertiseData,
) -> @JavaUtil.List[@AndroidOs.ParcelUuid]? {
  let value = m_advertise_data__service_uuids.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_advertise_data__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseData", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseData#toString()>
pub fn AdvertiseData::to_string_(self : AdvertiseData) -> String? {
  let value = m_advertise_data__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_advertise_data__transport_discovery_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseData", b"getTransportDiscoveryData", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/bluetooth/le/TransportDiscoveryData;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseData#getTransportDiscoveryData()>
pub fn AdvertiseData::transport_discovery_data(
  self : AdvertiseData,
) -> @JavaUtil.List[TransportDiscoveryData] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_advertise_data__transport_discovery_data.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn AdvertiseData::transport_discovery_data_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_advertise_data__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseData", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseData#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] AdvertiseData::write_to_parcel(
  self : AdvertiseData,
  dest : T,
  flags : Int32,
) -> Unit {
  m_advertise_data__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AdvertiseData::cast(
  obj : T,
) -> AdvertiseData? {
  @JniRuntime.cast(obj.as_jobject())
}
