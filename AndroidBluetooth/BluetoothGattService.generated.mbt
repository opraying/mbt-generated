///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattService>
/// java: android.bluetooth.BluetoothGattService
pub struct BluetoothGattService(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothGattService with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothGattService with fn from_jobject(
  obj,
) {
  BluetoothGattService(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothGattService with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothGattService")
}

///|
pub impl Eq for BluetoothGattService with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothGattService with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothGattService with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothGattService with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothGattService with Eq::{equal, not_equal}

///|
pub extend BluetoothGattService with Hash::{hash_combine, hash}

///|
pub extend BluetoothGattService with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothGattService with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothGattService",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothGattService with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothGattService {
  fn as_bluetooth_gatt_service(Self) -> BluetoothGattService
}

///|
pub impl IsBluetoothGattService for BluetoothGattService with fn as_bluetooth_gatt_service(
  self,
) {
  self
}

///|
pub extend BluetoothGattService with IsBluetoothGattService::{
  as_bluetooth_gatt_service,
}

///|
pub impl @AndroidOs.IsParcelable for BluetoothGattService with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend BluetoothGattService with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for BluetoothGattService with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothGattService with @JavaLang.IsObject::{as_object}

///|
let f_bluetooth_gatt_service__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothGattService", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/bluetooth/BluetoothGattService;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattService#CREATOR>
pub fn BluetoothGattService::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_bluetooth_gatt_service__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattService#SERVICE_TYPE_PRIMARY>
pub const BluetoothGattService_SERVICE_TYPE_PRIMARY : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattService#SERVICE_TYPE_SECONDARY>
pub const BluetoothGattService_SERVICE_TYPE_SECONDARY : Int32 = 1

///|
let f_bluetooth_gatt_service__m_characteristics : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothGattService", b"mCharacteristics", b"Ljava/util/List;",
  false,
)

///|
/// signature: Ljava/util/List<Landroid/bluetooth/BluetoothGattCharacteristic;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattService#mCharacteristics>
pub fn BluetoothGattService::get_m_characteristics(
  self : BluetoothGattService,
) -> @JavaUtil.List[@JniRuntime.JObject]? {
  match f_bluetooth_gatt_service__m_characteristics.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
pub fn BluetoothGattService::set_m_characteristics(
  self : BluetoothGattService,
  value : @JavaUtil.List[@JniRuntime.JObject],
) -> Unit {
  f_bluetooth_gatt_service__m_characteristics.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_bluetooth_gatt_service__m_included_services : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothGattService", b"mIncludedServices", b"Ljava/util/List;",
  false,
)

///|
/// signature: Ljava/util/List<Landroid/bluetooth/BluetoothGattService;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattService#mIncludedServices>
pub fn BluetoothGattService::get_m_included_services(
  self : BluetoothGattService,
) -> @JavaUtil.List[@JniRuntime.JObject]? {
  match f_bluetooth_gatt_service__m_included_services.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
pub fn BluetoothGattService::set_m_included_services(
  self : BluetoothGattService,
  value : @JavaUtil.List[@JniRuntime.JObject],
) -> Unit {
  f_bluetooth_gatt_service__m_included_services.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let m_bluetooth_gatt_service__add_characteristic : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattService", b"addCharacteristic", b"(Landroid/bluetooth/BluetoothGattCharacteristic;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattService#addCharacteristic(android.bluetooth.BluetoothGattCharacteristic)>
pub fn[T : IsBluetoothGattCharacteristic] BluetoothGattService::add_characteristic(
  self : BluetoothGattService,
  characteristic : T,
) -> Bool {
  let value = m_bluetooth_gatt_service__add_characteristic.invoke_bool_obj(
    self.0,
    characteristic.as_bluetooth_gatt_characteristic().as_jobject(),
  )
  value
}

///|
let m_bluetooth_gatt_service__add_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattService", b"addService", b"(Landroid/bluetooth/BluetoothGattService;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattService#addService(android.bluetooth.BluetoothGattService)>
pub fn[T : IsBluetoothGattService] BluetoothGattService::add_service(
  self : BluetoothGattService,
  service : T,
) -> Bool {
  let value = m_bluetooth_gatt_service__add_service.invoke_bool_obj(
    self.0,
    service.as_bluetooth_gatt_service().as_jobject(),
  )
  value
}

///|
let m_bluetooth_gatt_service__characteristics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattService", b"getCharacteristics", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/bluetooth/BluetoothGattCharacteristic;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattService#getCharacteristics()>
pub fn BluetoothGattService::characteristics(
  self : BluetoothGattService,
) -> @JavaUtil.List[BluetoothGattCharacteristic]? {
  let value = m_bluetooth_gatt_service__characteristics.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_bluetooth_gatt_service__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattService", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattService#describeContents()>
pub fn BluetoothGattService::describe_contents(
  self : BluetoothGattService,
) -> Int32 {
  let value = m_bluetooth_gatt_service__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_bluetooth_gatt_service__get_characteristic : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattService", b"getCharacteristic", b"(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattCharacteristic;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattService#getCharacteristic(java.util.UUID)>
pub fn[T : @JavaUtil.IsUUID] BluetoothGattService::get_characteristic(
  self : BluetoothGattService,
  uuid : T,
) -> BluetoothGattCharacteristic? {
  let value = m_bluetooth_gatt_service__get_characteristic.invoke_obj_obj(
    self.0,
    uuid.as_uuid().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(BluetoothGattCharacteristic::from_jobject(obj))
  }
}

///|
let m_bluetooth_gatt_service__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattService", b"getType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattService#getType()>
pub fn BluetoothGattService::get_type(self : BluetoothGattService) -> Int32 {
  let value = m_bluetooth_gatt_service__get_type.invoke_i32_0(self.0)
  value
}

///|
let m_bluetooth_gatt_service__included_services : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattService", b"getIncludedServices", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/bluetooth/BluetoothGattService;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattService#getIncludedServices()>
pub fn BluetoothGattService::included_services(
  self : BluetoothGattService,
) -> @JavaUtil.List[BluetoothGattService]? {
  let value = m_bluetooth_gatt_service__included_services.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_bluetooth_gatt_service__instance_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattService", b"getInstanceId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattService#getInstanceId()>
pub fn BluetoothGattService::instance_id(self : BluetoothGattService) -> Int32 {
  let value = m_bluetooth_gatt_service__instance_id.invoke_i32_0(self.0)
  value
}

///|
let m_bluetooth_gatt_service__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattService", b"<init>", b"(Ljava/util/UUID;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattService#BluetoothGattService(java.util.UUID,%20int)>
pub fn[T : @JavaUtil.IsUUID] BluetoothGattService::new(
  uuid : T,
  service_type : Int32,
) -> BluetoothGattService {
  let args = m_bluetooth_gatt_service__new.borrow_args(2)
  let held0 = uuid.as_uuid().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, service_type)
  let made = m_bluetooth_gatt_service__new.invoke_new(args)
  m_bluetooth_gatt_service__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => BluetoothGattService::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BluetoothGattService::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bluetooth_gatt_service__uuid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattService", b"getUuid", b"()Ljava/util/UUID;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattService#getUuid()>
pub fn BluetoothGattService::uuid(
  self : BluetoothGattService,
) -> @JavaUtil.UUID? {
  let value = m_bluetooth_gatt_service__uuid.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.UUID::from_jobject(obj))
  }
}

///|
let m_bluetooth_gatt_service__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattService", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattService#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] BluetoothGattService::write_to_parcel(
  self : BluetoothGattService,
  out : T,
  flags : Int32,
) -> Unit {
  m_bluetooth_gatt_service__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothGattService::cast(
  obj : T,
) -> BluetoothGattService? {
  @JniRuntime.cast(obj.as_jobject())
}
