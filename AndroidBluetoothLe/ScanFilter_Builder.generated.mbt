///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter.Builder>
/// java: android.bluetooth.le.ScanFilter$Builder
pub struct ScanFilter_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ScanFilter_Builder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ScanFilter_Builder with fn from_jobject(obj) {
  ScanFilter_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ScanFilter_Builder with fn static_class_name() {
  Some(b"android/bluetooth/le/ScanFilter$Builder")
}

///|
pub impl Eq for ScanFilter_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ScanFilter_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ScanFilter_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ScanFilter_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ScanFilter_Builder with Eq::{equal, not_equal}

///|
pub extend ScanFilter_Builder with Hash::{hash_combine, hash}

///|
pub extend ScanFilter_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ScanFilter_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ScanFilter_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ScanFilter_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsScanFilter_Builder {
  fn as_scan_filter_builder(Self) -> ScanFilter_Builder
}

///|
pub impl IsScanFilter_Builder for ScanFilter_Builder with fn as_scan_filter_builder(
  self,
) {
  self
}

///|
pub extend ScanFilter_Builder with IsScanFilter_Builder::{
  as_scan_filter_builder,
}

///|
pub impl @JavaLang.IsObject for ScanFilter_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ScanFilter_Builder with @JavaLang.IsObject::{as_object}

///|
let m_scan_filter_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanFilter$Builder", b"build", b"()Landroid/bluetooth/le/ScanFilter;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter.Builder#build()>
pub fn ScanFilter_Builder::build(self : ScanFilter_Builder) -> ScanFilter? {
  let value = m_scan_filter_builder__build.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ScanFilter::from_jobject(obj))
  }
}

///|
let m_scan_filter_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanFilter$Builder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter.Builder#Builder()>
pub fn ScanFilter_Builder::new() -> ScanFilter_Builder {
  let made = m_scan_filter_builder__new.invoke_new_0()
  match made {
    Some(obj) => ScanFilter_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ScanFilter_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_scan_filter_builder__set_advertising_data_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanFilter$Builder", b"setAdvertisingDataType", b"(I)Landroid/bluetooth/le/ScanFilter$Builder;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter.Builder#setAdvertisingDataType(int)>
pub fn ScanFilter_Builder::set_advertising_data_type(
  self : ScanFilter_Builder,
  advertising_data_type : Int32,
) -> ScanFilter_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_scan_filter_builder__set_advertising_data_type.invoke_obj_i32(
    self.0,
    advertising_data_type,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ScanFilter_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ScanFilter_Builder::from_jobject(obj)
  }
}

///|
pub fn ScanFilter_Builder::set_advertising_data_type_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_scan_filter_builder__set_advertising_data_type_with_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanFilter$Builder", b"setAdvertisingDataTypeWithData",
  b"(I[B[B)Landroid/bluetooth/le/ScanFilter$Builder;", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter.Builder#setAdvertisingDataTypeWithData(int,%20byte[],%20byte[])>
pub fn ScanFilter_Builder::set_advertising_data_type_with_data(
  self : ScanFilter_Builder,
  advertising_data_type : Int32,
  advertising_data : @JniRuntime.JByteArray,
  advertising_data_mask : @JniRuntime.JByteArray,
) -> ScanFilter_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_scan_filter_builder__set_advertising_data_type_with_data.borrow_args(
    3,
  )
  args.set_i32(0, advertising_data_type)
  let held1 = advertising_data.as_jobject()
  args.set_obj(1, held1)
  let held2 = advertising_data_mask.as_jobject()
  args.set_obj(2, held2)
  let value = m_scan_filter_builder__set_advertising_data_type_with_data.invoke_obj(
    self.0,
    args,
  )
  m_scan_filter_builder__set_advertising_data_type_with_data.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      ScanFilter_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ScanFilter_Builder::from_jobject(obj)
  }
}

///|
pub fn ScanFilter_Builder::set_advertising_data_type_with_data_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_scan_filter_builder__set_device_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanFilter$Builder", b"setDeviceAddress", b"(Ljava/lang/String;)Landroid/bluetooth/le/ScanFilter$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter.Builder#setDeviceAddress(java.lang.String)>
pub fn ScanFilter_Builder::set_device_address(
  self : ScanFilter_Builder,
  device_address : String,
) -> ScanFilter_Builder {
  let args = m_scan_filter_builder__set_device_address.borrow_args(1)
  args.set_string(0, device_address)
  let value = m_scan_filter_builder__set_device_address.invoke_obj(self.0, args)
  args.drop_locals()
  m_scan_filter_builder__set_device_address.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ScanFilter_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ScanFilter_Builder::from_jobject(obj)
  }
}

///|
let m_scan_filter_builder__set_device_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanFilter$Builder", b"setDeviceName", b"(Ljava/lang/String;)Landroid/bluetooth/le/ScanFilter$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter.Builder#setDeviceName(java.lang.String)>
pub fn ScanFilter_Builder::set_device_name(
  self : ScanFilter_Builder,
  device_name : String,
) -> ScanFilter_Builder {
  let args = m_scan_filter_builder__set_device_name.borrow_args(1)
  args.set_string(0, device_name)
  let value = m_scan_filter_builder__set_device_name.invoke_obj(self.0, args)
  args.drop_locals()
  m_scan_filter_builder__set_device_name.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ScanFilter_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ScanFilter_Builder::from_jobject(obj)
  }
}

///|
let m_scan_filter_builder__set_manufacturer_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanFilter$Builder", b"setManufacturerData", b"(I[B)Landroid/bluetooth/le/ScanFilter$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter.Builder#setManufacturerData(int,%20byte[])>
pub fn ScanFilter_Builder::set_manufacturer_data(
  self : ScanFilter_Builder,
  manufacturer_id : Int32,
  manufacturer_data : @JniRuntime.JByteArray,
) -> ScanFilter_Builder {
  let value = m_scan_filter_builder__set_manufacturer_data.invoke_obj_i32_obj(
    self.0,
    manufacturer_id,
    manufacturer_data.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ScanFilter_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ScanFilter_Builder::from_jobject(obj)
  }
}

///|
let m_scan_filter_builder__set_manufacturer_data_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanFilter$Builder", b"setManufacturerData", b"(I[B[B)Landroid/bluetooth/le/ScanFilter$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter.Builder#setManufacturerData(int,%20byte[],%20byte[])>
pub fn ScanFilter_Builder::set_manufacturer_data_array_byte(
  self : ScanFilter_Builder,
  manufacturer_id : Int32,
  manufacturer_data : @JniRuntime.JByteArray,
  manufacturer_data_mask : @JniRuntime.JByteArray,
) -> ScanFilter_Builder {
  let args = m_scan_filter_builder__set_manufacturer_data_array_byte.borrow_args(
    3,
  )
  args.set_i32(0, manufacturer_id)
  let held1 = manufacturer_data.as_jobject()
  args.set_obj(1, held1)
  let held2 = manufacturer_data_mask.as_jobject()
  args.set_obj(2, held2)
  let value = m_scan_filter_builder__set_manufacturer_data_array_byte.invoke_obj(
    self.0,
    args,
  )
  m_scan_filter_builder__set_manufacturer_data_array_byte.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      ScanFilter_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ScanFilter_Builder::from_jobject(obj)
  }
}

///|
let m_scan_filter_builder__set_service_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanFilter$Builder", b"setServiceData", b"(Landroid/os/ParcelUuid;[B)Landroid/bluetooth/le/ScanFilter$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter.Builder#setServiceData(android.os.ParcelUuid,%20byte[])>
pub fn[T : @AndroidOs.IsParcelUuid] ScanFilter_Builder::set_service_data(
  self : ScanFilter_Builder,
  service_data_uuid : T,
  service_data : @JniRuntime.JByteArray,
) -> ScanFilter_Builder {
  let value = m_scan_filter_builder__set_service_data.invoke_obj_obj_obj(
    self.0,
    service_data_uuid.as_parcel_uuid().as_jobject(),
    service_data.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ScanFilter_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ScanFilter_Builder::from_jobject(obj)
  }
}

///|
let m_scan_filter_builder__set_service_data_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanFilter$Builder", b"setServiceData", b"(Landroid/os/ParcelUuid;[B[B)Landroid/bluetooth/le/ScanFilter$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter.Builder#setServiceData(android.os.ParcelUuid,%20byte[],%20byte[])>
pub fn[T : @AndroidOs.IsParcelUuid] ScanFilter_Builder::set_service_data_array_byte(
  self : ScanFilter_Builder,
  service_data_uuid : T,
  service_data : @JniRuntime.JByteArray,
  service_data_mask : @JniRuntime.JByteArray,
) -> ScanFilter_Builder {
  let args = m_scan_filter_builder__set_service_data_array_byte.borrow_args(3)
  let held0 = service_data_uuid.as_parcel_uuid().as_jobject()
  args.set_obj(0, held0)
  let held1 = service_data.as_jobject()
  args.set_obj(1, held1)
  let held2 = service_data_mask.as_jobject()
  args.set_obj(2, held2)
  let value = m_scan_filter_builder__set_service_data_array_byte.invoke_obj(
    self.0,
    args,
  )
  m_scan_filter_builder__set_service_data_array_byte.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      ScanFilter_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ScanFilter_Builder::from_jobject(obj)
  }
}

///|
let m_scan_filter_builder__set_service_solicitation_uuid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanFilter$Builder", b"setServiceSolicitationUuid", b"(Landroid/os/ParcelUuid;)Landroid/bluetooth/le/ScanFilter$Builder;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter.Builder#setServiceSolicitationUuid(android.os.ParcelUuid)>
pub fn[T : @AndroidOs.IsParcelUuid] ScanFilter_Builder::set_service_solicitation_uuid(
  self : ScanFilter_Builder,
  service_solicitation_uuid : T?,
) -> ScanFilter_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match service_solicitation_uuid {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_parcel_uuid().as_jobject()
  }
  let value = m_scan_filter_builder__set_service_solicitation_uuid.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ScanFilter_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ScanFilter_Builder::from_jobject(obj)
  }
}

///|
pub fn ScanFilter_Builder::set_service_solicitation_uuid_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_scan_filter_builder__set_service_solicitation_uuid_parcel_uuid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanFilter$Builder", b"setServiceSolicitationUuid", b"(Landroid/os/ParcelUuid;Landroid/os/ParcelUuid;)Landroid/bluetooth/le/ScanFilter$Builder;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter.Builder#setServiceSolicitationUuid(android.os.ParcelUuid,%20android.os.ParcelUuid)>
pub fn[T0 : @AndroidOs.IsParcelUuid, T1 : @AndroidOs.IsParcelUuid] ScanFilter_Builder::set_service_solicitation_uuid_parcel_uuid(
  self : ScanFilter_Builder,
  service_solicitation_uuid : T0?,
  solicitation_uuid_mask : T1?,
) -> ScanFilter_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match service_solicitation_uuid {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_parcel_uuid().as_jobject()
  }
  let held1 = match solicitation_uuid_mask {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_parcel_uuid().as_jobject()
  }
  let value = m_scan_filter_builder__set_service_solicitation_uuid_parcel_uuid.invoke_obj_obj_obj(
    self.0,
    held0,
    held1,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ScanFilter_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ScanFilter_Builder::from_jobject(obj)
  }
}

///|
pub fn ScanFilter_Builder::set_service_solicitation_uuid_parcel_uuid_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_scan_filter_builder__set_service_uuid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanFilter$Builder", b"setServiceUuid", b"(Landroid/os/ParcelUuid;)Landroid/bluetooth/le/ScanFilter$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter.Builder#setServiceUuid(android.os.ParcelUuid)>
pub fn[T : @AndroidOs.IsParcelUuid] ScanFilter_Builder::set_service_uuid(
  self : ScanFilter_Builder,
  service_uuid : T,
) -> ScanFilter_Builder {
  let value = m_scan_filter_builder__set_service_uuid.invoke_obj_obj(
    self.0,
    service_uuid.as_parcel_uuid().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ScanFilter_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ScanFilter_Builder::from_jobject(obj)
  }
}

///|
let m_scan_filter_builder__set_service_uuid_parcel_uuid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanFilter$Builder", b"setServiceUuid", b"(Landroid/os/ParcelUuid;Landroid/os/ParcelUuid;)Landroid/bluetooth/le/ScanFilter$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanFilter.Builder#setServiceUuid(android.os.ParcelUuid,%20android.os.ParcelUuid)>
pub fn[T0 : @AndroidOs.IsParcelUuid, T1 : @AndroidOs.IsParcelUuid] ScanFilter_Builder::set_service_uuid_parcel_uuid(
  self : ScanFilter_Builder,
  service_uuid : T0,
  uuid_mask : T1,
) -> ScanFilter_Builder {
  let value = m_scan_filter_builder__set_service_uuid_parcel_uuid.invoke_obj_obj_obj(
    self.0,
    service_uuid.as_parcel_uuid().as_jobject(),
    uuid_mask.as_parcel_uuid().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ScanFilter_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ScanFilter_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ScanFilter_Builder::cast(
  obj : T,
) -> ScanFilter_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
