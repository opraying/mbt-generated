///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseData.Builder>
/// java: android.bluetooth.le.AdvertiseData$Builder
pub struct AdvertiseData_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AdvertiseData_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AdvertiseData_Builder with fn from_jobject(
  obj,
) {
  AdvertiseData_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for AdvertiseData_Builder with fn static_class_name() {
  Some(b"android/bluetooth/le/AdvertiseData$Builder")
}

///|
pub impl Eq for AdvertiseData_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AdvertiseData_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AdvertiseData_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AdvertiseData_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AdvertiseData_Builder with Eq::{equal, not_equal}

///|
pub extend AdvertiseData_Builder with Hash::{hash_combine, hash}

///|
pub extend AdvertiseData_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for AdvertiseData_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AdvertiseData_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AdvertiseData_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsAdvertiseData_Builder {
  fn as_advertise_data_builder(Self) -> AdvertiseData_Builder
}

///|
pub impl IsAdvertiseData_Builder for AdvertiseData_Builder with fn as_advertise_data_builder(
  self,
) {
  self
}

///|
pub extend AdvertiseData_Builder with IsAdvertiseData_Builder::{
  as_advertise_data_builder,
}

///|
pub impl @JavaLang.IsObject for AdvertiseData_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AdvertiseData_Builder with @JavaLang.IsObject::{as_object}

///|
let m_advertise_data_builder__add_manufacturer_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseData$Builder", b"addManufacturerData", b"(I[B)Landroid/bluetooth/le/AdvertiseData$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseData.Builder#addManufacturerData(int,%20byte[])>
pub fn AdvertiseData_Builder::add_manufacturer_data(
  self : AdvertiseData_Builder,
  manufacturer_id : Int32,
  manufacturer_specific_data : @JniRuntime.JByteArray,
) -> AdvertiseData_Builder {
  let value = m_advertise_data_builder__add_manufacturer_data.invoke_obj_i32_obj(
    self.0,
    manufacturer_id,
    manufacturer_specific_data.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AdvertiseData_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AdvertiseData_Builder::from_jobject(obj)
  }
}

///|
let m_advertise_data_builder__add_service_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseData$Builder", b"addServiceData", b"(Landroid/os/ParcelUuid;[B)Landroid/bluetooth/le/AdvertiseData$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseData.Builder#addServiceData(android.os.ParcelUuid,%20byte[])>
pub fn[T : @AndroidOs.IsParcelUuid] AdvertiseData_Builder::add_service_data(
  self : AdvertiseData_Builder,
  service_data_uuid : T,
  service_data : @JniRuntime.JByteArray,
) -> AdvertiseData_Builder {
  let value = m_advertise_data_builder__add_service_data.invoke_obj_obj_obj(
    self.0,
    service_data_uuid.as_parcel_uuid().as_jobject(),
    service_data.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AdvertiseData_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AdvertiseData_Builder::from_jobject(obj)
  }
}

///|
let m_advertise_data_builder__add_service_solicitation_uuid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseData$Builder", b"addServiceSolicitationUuid", b"(Landroid/os/ParcelUuid;)Landroid/bluetooth/le/AdvertiseData$Builder;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseData.Builder#addServiceSolicitationUuid(android.os.ParcelUuid)>
pub fn[T : @AndroidOs.IsParcelUuid] AdvertiseData_Builder::add_service_solicitation_uuid(
  self : AdvertiseData_Builder,
  service_solicitation_uuid : T,
) -> AdvertiseData_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_advertise_data_builder__add_service_solicitation_uuid.invoke_obj_obj(
    self.0,
    service_solicitation_uuid.as_parcel_uuid().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AdvertiseData_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AdvertiseData_Builder::from_jobject(obj)
  }
}

///|
pub fn AdvertiseData_Builder::add_service_solicitation_uuid_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_advertise_data_builder__add_service_uuid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseData$Builder", b"addServiceUuid", b"(Landroid/os/ParcelUuid;)Landroid/bluetooth/le/AdvertiseData$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseData.Builder#addServiceUuid(android.os.ParcelUuid)>
pub fn[T : @AndroidOs.IsParcelUuid] AdvertiseData_Builder::add_service_uuid(
  self : AdvertiseData_Builder,
  service_uuid : T,
) -> AdvertiseData_Builder {
  let value = m_advertise_data_builder__add_service_uuid.invoke_obj_obj(
    self.0,
    service_uuid.as_parcel_uuid().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AdvertiseData_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AdvertiseData_Builder::from_jobject(obj)
  }
}

///|
let m_advertise_data_builder__add_transport_discovery_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseData$Builder", b"addTransportDiscoveryData", b"(Landroid/bluetooth/le/TransportDiscoveryData;)Landroid/bluetooth/le/AdvertiseData$Builder;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseData.Builder#addTransportDiscoveryData(android.bluetooth.le.TransportDiscoveryData)>
pub fn[T : IsTransportDiscoveryData] AdvertiseData_Builder::add_transport_discovery_data(
  self : AdvertiseData_Builder,
  transport_discovery_data : T,
) -> AdvertiseData_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_advertise_data_builder__add_transport_discovery_data.invoke_obj_obj(
    self.0,
    transport_discovery_data.as_transport_discovery_data().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AdvertiseData_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AdvertiseData_Builder::from_jobject(obj)
  }
}

///|
pub fn AdvertiseData_Builder::add_transport_discovery_data_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_advertise_data_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseData$Builder", b"build", b"()Landroid/bluetooth/le/AdvertiseData;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseData.Builder#build()>
pub fn AdvertiseData_Builder::build(
  self : AdvertiseData_Builder,
) -> AdvertiseData? {
  let value = m_advertise_data_builder__build.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AdvertiseData::from_jobject(obj))
  }
}

///|
let m_advertise_data_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseData$Builder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseData.Builder#Builder()>
pub fn AdvertiseData_Builder::new() -> AdvertiseData_Builder {
  let made = m_advertise_data_builder__new.invoke_new_0()
  match made {
    Some(obj) => AdvertiseData_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AdvertiseData_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_advertise_data_builder__set_include_device_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseData$Builder", b"setIncludeDeviceName", b"(Z)Landroid/bluetooth/le/AdvertiseData$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseData.Builder#setIncludeDeviceName(boolean)>
pub fn AdvertiseData_Builder::set_include_device_name(
  self : AdvertiseData_Builder,
  include_device_name : Bool,
) -> AdvertiseData_Builder {
  let args = m_advertise_data_builder__set_include_device_name.borrow_args(1)
  args.set_bool(0, include_device_name)
  let value = m_advertise_data_builder__set_include_device_name.invoke_obj(
    self.0,
    args,
  )
  m_advertise_data_builder__set_include_device_name.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AdvertiseData_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AdvertiseData_Builder::from_jobject(obj)
  }
}

///|
let m_advertise_data_builder__set_include_tx_power_level : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseData$Builder", b"setIncludeTxPowerLevel", b"(Z)Landroid/bluetooth/le/AdvertiseData$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseData.Builder#setIncludeTxPowerLevel(boolean)>
pub fn AdvertiseData_Builder::set_include_tx_power_level(
  self : AdvertiseData_Builder,
  include_tx_power_level : Bool,
) -> AdvertiseData_Builder {
  let args = m_advertise_data_builder__set_include_tx_power_level.borrow_args(1)
  args.set_bool(0, include_tx_power_level)
  let value = m_advertise_data_builder__set_include_tx_power_level.invoke_obj(
    self.0,
    args,
  )
  m_advertise_data_builder__set_include_tx_power_level.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AdvertiseData_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AdvertiseData_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AdvertiseData_Builder::cast(
  obj : T,
) -> AdvertiseData_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
