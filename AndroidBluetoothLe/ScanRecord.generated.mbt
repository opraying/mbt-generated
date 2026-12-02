/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord>
/// java: android.bluetooth.le.ScanRecord
pub struct ScanRecord(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ScanRecord with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ScanRecord with from_jobject(obj) {
  ScanRecord(obj)
}

pub impl @JniRuntime.JavaObject for ScanRecord with static_class_name() {
  Some(b"android/bluetooth/le/ScanRecord")
}

pub impl Eq for ScanRecord with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ScanRecord with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ScanRecord with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ScanRecord with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ScanRecord with Eq::{equal, not_equal}

pub extend ScanRecord with Hash::{hash_combine, hash}

pub extend ScanRecord with Show::{output, to_string}

pub impl @debug.Debug for ScanRecord with to_repr(self) {
  @debug.Repr::opaque_("ScanRecord", @debug.Repr::literal(self.0.to_string()))
}

pub extend ScanRecord with @debug.Debug::{to_repr}

pub(open) trait IsScanRecord {
  as_scan_record(Self) -> ScanRecord
}

pub impl IsScanRecord for ScanRecord with as_scan_record(self) {
  self
}

pub extend ScanRecord with IsScanRecord::{as_scan_record}

pub impl @JavaLang.IsObject for ScanRecord with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ScanRecord with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_3D_INFORMATION_DATA>
pub const ScanRecord_DATA_TYPE_3D_INFORMATION_DATA : Int = 61

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_ADVERTISING_INTERVAL>
pub const ScanRecord_DATA_TYPE_ADVERTISING_INTERVAL : Int = 26

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_ADVERTISING_INTERVAL_LONG>
pub const ScanRecord_DATA_TYPE_ADVERTISING_INTERVAL_LONG : Int = 47

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_APPEARANCE>
pub const ScanRecord_DATA_TYPE_APPEARANCE : Int = 25

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_BIG_INFO>
pub const ScanRecord_DATA_TYPE_BIG_INFO : Int = 44

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_BROADCAST_CODE>
pub const ScanRecord_DATA_TYPE_BROADCAST_CODE : Int = 45

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_CHANNEL_MAP_UPDATE_INDICATION>
pub const ScanRecord_DATA_TYPE_CHANNEL_MAP_UPDATE_INDICATION : Int = 40

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_CLASS_OF_DEVICE>
pub const ScanRecord_DATA_TYPE_CLASS_OF_DEVICE : Int = 13

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_DEVICE_ID>
pub const ScanRecord_DATA_TYPE_DEVICE_ID : Int = 16

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_FLAGS>
pub const ScanRecord_DATA_TYPE_FLAGS : Int = 1

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_INDOOR_POSITIONING>
pub const ScanRecord_DATA_TYPE_INDOOR_POSITIONING : Int = 37

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_LE_BLUETOOTH_DEVICE_ADDRESS>
pub const ScanRecord_DATA_TYPE_LE_BLUETOOTH_DEVICE_ADDRESS : Int = 27

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_LE_ROLE>
pub const ScanRecord_DATA_TYPE_LE_ROLE : Int = 28

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_LE_SECURE_CONNECTIONS_CONFIRMATION_VALUE>
pub const ScanRecord_DATA_TYPE_LE_SECURE_CONNECTIONS_CONFIRMATION_VALUE : Int = 34

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_LE_SECURE_CONNECTIONS_RANDOM_VALUE>
pub const ScanRecord_DATA_TYPE_LE_SECURE_CONNECTIONS_RANDOM_VALUE : Int = 35

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_LE_SUPPORTED_FEATURES>
pub const ScanRecord_DATA_TYPE_LE_SUPPORTED_FEATURES : Int = 39

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_LOCAL_NAME_COMPLETE>
pub const ScanRecord_DATA_TYPE_LOCAL_NAME_COMPLETE : Int = 9

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_LOCAL_NAME_SHORT>
pub const ScanRecord_DATA_TYPE_LOCAL_NAME_SHORT : Int = 8

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_MANUFACTURER_SPECIFIC_DATA>
pub const ScanRecord_DATA_TYPE_MANUFACTURER_SPECIFIC_DATA : Int = 255

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_MESH_BEACON>
pub const ScanRecord_DATA_TYPE_MESH_BEACON : Int = 43

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_MESH_MESSAGE>
pub const ScanRecord_DATA_TYPE_MESH_MESSAGE : Int = 42

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_NONE>
pub const ScanRecord_DATA_TYPE_NONE : Int = -1

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_PB_ADV>
pub const ScanRecord_DATA_TYPE_PB_ADV : Int = 41

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_PUBLIC_TARGET_ADDRESS>
pub const ScanRecord_DATA_TYPE_PUBLIC_TARGET_ADDRESS : Int = 23

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_RANDOM_TARGET_ADDRESS>
pub const ScanRecord_DATA_TYPE_RANDOM_TARGET_ADDRESS : Int = 24

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_RESOLVABLE_SET_IDENTIFIER>
pub const ScanRecord_DATA_TYPE_RESOLVABLE_SET_IDENTIFIER : Int = 46

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_SECURITY_MANAGER_OUT_OF_BAND_FLAGS>
pub const ScanRecord_DATA_TYPE_SECURITY_MANAGER_OUT_OF_BAND_FLAGS : Int = 17

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_SERVICE_DATA_128_BIT>
pub const ScanRecord_DATA_TYPE_SERVICE_DATA_128_BIT : Int = 33

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_SERVICE_DATA_16_BIT>
pub const ScanRecord_DATA_TYPE_SERVICE_DATA_16_BIT : Int = 22

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_SERVICE_DATA_32_BIT>
pub const ScanRecord_DATA_TYPE_SERVICE_DATA_32_BIT : Int = 32

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_SERVICE_SOLICITATION_UUIDS_128_BIT>
pub const ScanRecord_DATA_TYPE_SERVICE_SOLICITATION_UUIDS_128_BIT : Int = 21

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_SERVICE_SOLICITATION_UUIDS_16_BIT>
pub const ScanRecord_DATA_TYPE_SERVICE_SOLICITATION_UUIDS_16_BIT : Int = 20

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_SERVICE_SOLICITATION_UUIDS_32_BIT>
pub const ScanRecord_DATA_TYPE_SERVICE_SOLICITATION_UUIDS_32_BIT : Int = 31

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_SERVICE_UUIDS_128_BIT_COMPLETE>
pub const ScanRecord_DATA_TYPE_SERVICE_UUIDS_128_BIT_COMPLETE : Int = 7

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_SERVICE_UUIDS_128_BIT_PARTIAL>
pub const ScanRecord_DATA_TYPE_SERVICE_UUIDS_128_BIT_PARTIAL : Int = 6

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_SERVICE_UUIDS_16_BIT_COMPLETE>
pub const ScanRecord_DATA_TYPE_SERVICE_UUIDS_16_BIT_COMPLETE : Int = 3

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_SERVICE_UUIDS_16_BIT_PARTIAL>
pub const ScanRecord_DATA_TYPE_SERVICE_UUIDS_16_BIT_PARTIAL : Int = 2

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_SERVICE_UUIDS_32_BIT_COMPLETE>
pub const ScanRecord_DATA_TYPE_SERVICE_UUIDS_32_BIT_COMPLETE : Int = 5

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_SERVICE_UUIDS_32_BIT_PARTIAL>
pub const ScanRecord_DATA_TYPE_SERVICE_UUIDS_32_BIT_PARTIAL : Int = 4

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_SIMPLE_PAIRING_HASH_C>
pub const ScanRecord_DATA_TYPE_SIMPLE_PAIRING_HASH_C : Int = 14

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_SIMPLE_PAIRING_HASH_C_256>
pub const ScanRecord_DATA_TYPE_SIMPLE_PAIRING_HASH_C_256 : Int = 29

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_SIMPLE_PAIRING_RANDOMIZER_R>
pub const ScanRecord_DATA_TYPE_SIMPLE_PAIRING_RANDOMIZER_R : Int = 15

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_SIMPLE_PAIRING_RANDOMIZER_R_256>
pub const ScanRecord_DATA_TYPE_SIMPLE_PAIRING_RANDOMIZER_R_256 : Int = 30

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_SLAVE_CONNECTION_INTERVAL_RANGE>
pub const ScanRecord_DATA_TYPE_SLAVE_CONNECTION_INTERVAL_RANGE : Int = 18

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_TRANSPORT_DISCOVERY_DATA>
pub const ScanRecord_DATA_TYPE_TRANSPORT_DISCOVERY_DATA : Int = 38

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_TX_POWER_LEVEL>
pub const ScanRecord_DATA_TYPE_TX_POWER_LEVEL : Int = 10

/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#DATA_TYPE_URI>
pub const ScanRecord_DATA_TYPE_URI : Int = 36

let m_scan_record__advertise_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/bluetooth/le/ScanRecord", b"getAdvertiseFlags", b"()I", false)
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#getAdvertiseFlags()>
pub fn ScanRecord::advertise_flags(self : ScanRecord) -> Int {
  let value = m_scan_record__advertise_flags.invoke_i32_0(self.0)
  value
}

let m_scan_record__advertising_data_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/bluetooth/le/ScanRecord", b"getAdvertisingDataMap", b"()Ljava/util/Map;", false)
/// signature: ()Ljava/util/Map<Ljava/lang/Integer;[B>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#getAdvertisingDataMap()>
pub fn ScanRecord::advertising_data_map(self : ScanRecord) -> @JavaUtil.Map[@JavaLang.Integer, @JniRuntime.JObject] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_scan_record__advertising_data_map.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Map::from_jobject(obj)
  }
}
pub fn ScanRecord::advertising_data_map_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_scan_record__bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/bluetooth/le/ScanRecord", b"getBytes", b"()[B", false)
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#getBytes()>
pub fn ScanRecord::bytes(self : ScanRecord) -> @JniRuntime.JByteArray? {
  let value = m_scan_record__bytes.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

let m_scan_record__device_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/bluetooth/le/ScanRecord", b"getDeviceName", b"()Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#getDeviceName()>
pub fn ScanRecord::device_name(self : ScanRecord) -> String? {
  let value = m_scan_record__device_name.invoke_string_0(self.0)
  value
}

let m_scan_record__get_manufacturer_specific_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/bluetooth/le/ScanRecord", b"getManufacturerSpecificData", b"(I)[B", false)
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#getManufacturerSpecificData(int)>
pub fn ScanRecord::get_manufacturer_specific_data(self : ScanRecord, manufacturer_id : Int) -> @JniRuntime.JByteArray? {
  let value = m_scan_record__get_manufacturer_specific_data.invoke_obj_i32(self.0, manufacturer_id)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

let m_scan_record__get_service_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/bluetooth/le/ScanRecord", b"getServiceData", b"(Landroid/os/ParcelUuid;)[B", false)
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#getServiceData(android.os.ParcelUuid)>
pub fn[T : @AndroidOs.IsParcelUuid] ScanRecord::get_service_data(self : ScanRecord, service_data_uuid : T) -> @JniRuntime.JByteArray? {
  let value = m_scan_record__get_service_data.invoke_obj_obj(self.0, service_data_uuid.as_parcel_uuid().as_jobject())
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

let m_scan_record__manufacturer_specific_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/bluetooth/le/ScanRecord", b"getManufacturerSpecificData", b"()Landroid/util/SparseArray;", false)
/// signature: ()Landroid/util/SparseArray<[B>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#getManufacturerSpecificData()>
pub fn ScanRecord::manufacturer_specific_data(self : ScanRecord) -> @AndroidUtil.SparseArray[@JniRuntime.JObject]? {
  let value = m_scan_record__manufacturer_specific_data.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.SparseArray::from_jobject(obj))
  }
}

let m_scan_record__service_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/bluetooth/le/ScanRecord", b"getServiceData", b"()Ljava/util/Map;", false)
/// signature: ()Ljava/util/Map<Landroid/os/ParcelUuid;[B>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#getServiceData()>
pub fn ScanRecord::service_data(self : ScanRecord) -> @JavaUtil.Map[@AndroidOs.ParcelUuid, @JniRuntime.JObject]? {
  let value = m_scan_record__service_data.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Map::from_jobject(obj))
  }
}

let m_scan_record__service_solicitation_uuids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/bluetooth/le/ScanRecord", b"getServiceSolicitationUuids", b"()Ljava/util/List;", false)
/// signature: ()Ljava/util/List<Landroid/os/ParcelUuid;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#getServiceSolicitationUuids()>
pub fn ScanRecord::service_solicitation_uuids(self : ScanRecord) -> @JavaUtil.List[@AndroidOs.ParcelUuid] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_scan_record__service_solicitation_uuids.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}
pub fn ScanRecord::service_solicitation_uuids_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_scan_record__service_uuids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/bluetooth/le/ScanRecord", b"getServiceUuids", b"()Ljava/util/List;", false)
/// signature: ()Ljava/util/List<Landroid/os/ParcelUuid;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#getServiceUuids()>
pub fn ScanRecord::service_uuids(self : ScanRecord) -> @JavaUtil.List[@AndroidOs.ParcelUuid]? {
  let value = m_scan_record__service_uuids.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

let m_scan_record__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/bluetooth/le/ScanRecord", b"toString", b"()Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#toString()>
pub fn ScanRecord::to_string_(self : ScanRecord) -> String? {
  let value = m_scan_record__to_string_.invoke_string_0(self.0)
  value
}

let m_scan_record__tx_power_level : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/bluetooth/le/ScanRecord", b"getTxPowerLevel", b"()I", false)
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanRecord#getTxPowerLevel()>
pub fn ScanRecord::tx_power_level(self : ScanRecord) -> Int {
  let value = m_scan_record__tx_power_level.invoke_i32_0(self.0)
  value
}

pub fn[T : @JniRuntime.JavaObject] ScanRecord::cast(obj : T) -> ScanRecord? {
  @JniRuntime.cast(obj.as_jobject())
}

