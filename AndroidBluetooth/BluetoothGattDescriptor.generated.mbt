///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattDescriptor>
/// java: android.bluetooth.BluetoothGattDescriptor
pub struct BluetoothGattDescriptor(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothGattDescriptor with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothGattDescriptor with fn from_jobject(
  obj,
) {
  BluetoothGattDescriptor(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothGattDescriptor with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothGattDescriptor")
}

///|
pub impl Eq for BluetoothGattDescriptor with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothGattDescriptor with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothGattDescriptor with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothGattDescriptor with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothGattDescriptor with Eq::{equal, not_equal}

///|
pub extend BluetoothGattDescriptor with Hash::{hash_combine, hash}

///|
pub extend BluetoothGattDescriptor with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothGattDescriptor with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothGattDescriptor",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothGattDescriptor with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothGattDescriptor {
  fn as_bluetooth_gatt_descriptor(Self) -> BluetoothGattDescriptor
}

///|
pub impl IsBluetoothGattDescriptor for BluetoothGattDescriptor with fn as_bluetooth_gatt_descriptor(
  self,
) {
  self
}

///|
pub extend BluetoothGattDescriptor with IsBluetoothGattDescriptor::{
  as_bluetooth_gatt_descriptor,
}

///|
pub impl @AndroidOs.IsParcelable for BluetoothGattDescriptor with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend BluetoothGattDescriptor with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for BluetoothGattDescriptor with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothGattDescriptor with @JavaLang.IsObject::{as_object}

///|
let f_bluetooth_gatt_descriptor__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothGattDescriptor", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/bluetooth/BluetoothGattDescriptor;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattDescriptor#CREATOR>
pub fn BluetoothGattDescriptor::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_bluetooth_gatt_descriptor__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let f_bluetooth_gatt_descriptor__disable_notification_value : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothGattDescriptor", b"DISABLE_NOTIFICATION_VALUE", b"[B",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattDescriptor#DISABLE_NOTIFICATION_VALUE>
pub fn BluetoothGattDescriptor::get_disable_notification_value() -> @JniRuntime.JByteArray? {
  match
    f_bluetooth_gatt_descriptor__disable_notification_value.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let f_bluetooth_gatt_descriptor__enable_indication_value : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothGattDescriptor", b"ENABLE_INDICATION_VALUE", b"[B",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattDescriptor#ENABLE_INDICATION_VALUE>
pub fn BluetoothGattDescriptor::get_enable_indication_value() -> @JniRuntime.JByteArray? {
  match f_bluetooth_gatt_descriptor__enable_indication_value.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let f_bluetooth_gatt_descriptor__enable_notification_value : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothGattDescriptor", b"ENABLE_NOTIFICATION_VALUE", b"[B",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattDescriptor#ENABLE_NOTIFICATION_VALUE>
pub fn BluetoothGattDescriptor::get_enable_notification_value() -> @JniRuntime.JByteArray? {
  match
    f_bluetooth_gatt_descriptor__enable_notification_value.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattDescriptor#PERMISSION_READ>
pub const BluetoothGattDescriptor_PERMISSION_READ : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattDescriptor#PERMISSION_READ_ENCRYPTED>
pub const BluetoothGattDescriptor_PERMISSION_READ_ENCRYPTED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattDescriptor#PERMISSION_READ_ENCRYPTED_MITM>
pub const BluetoothGattDescriptor_PERMISSION_READ_ENCRYPTED_MITM : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattDescriptor#PERMISSION_WRITE>
pub const BluetoothGattDescriptor_PERMISSION_WRITE : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattDescriptor#PERMISSION_WRITE_ENCRYPTED>
pub const BluetoothGattDescriptor_PERMISSION_WRITE_ENCRYPTED : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattDescriptor#PERMISSION_WRITE_ENCRYPTED_MITM>
pub const BluetoothGattDescriptor_PERMISSION_WRITE_ENCRYPTED_MITM : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattDescriptor#PERMISSION_WRITE_SIGNED>
pub const BluetoothGattDescriptor_PERMISSION_WRITE_SIGNED : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattDescriptor#PERMISSION_WRITE_SIGNED_MITM>
pub const BluetoothGattDescriptor_PERMISSION_WRITE_SIGNED_MITM : Int32 = 256

///|
let m_bluetooth_gatt_descriptor__characteristic : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattDescriptor", b"getCharacteristic", b"()Landroid/bluetooth/BluetoothGattCharacteristic;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattDescriptor#getCharacteristic()>
pub fn BluetoothGattDescriptor::characteristic(
  self : BluetoothGattDescriptor,
) -> BluetoothGattCharacteristic? {
  let value = m_bluetooth_gatt_descriptor__characteristic.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(BluetoothGattCharacteristic::from_jobject(obj))
  }
}

///|
let m_bluetooth_gatt_descriptor__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattDescriptor", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattDescriptor#describeContents()>
pub fn BluetoothGattDescriptor::describe_contents(
  self : BluetoothGattDescriptor,
) -> Int32 {
  let value = m_bluetooth_gatt_descriptor__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_bluetooth_gatt_descriptor__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattDescriptor", b"<init>", b"(Ljava/util/UUID;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattDescriptor#BluetoothGattDescriptor(java.util.UUID,%20int)>
pub fn[T : @JavaUtil.IsUUID] BluetoothGattDescriptor::new(
  uuid : T,
  permissions : Int32,
) -> BluetoothGattDescriptor {
  let args = m_bluetooth_gatt_descriptor__new.borrow_args(2)
  let held0 = uuid.as_uuid().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, permissions)
  let made = m_bluetooth_gatt_descriptor__new.invoke_new(args)
  m_bluetooth_gatt_descriptor__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => BluetoothGattDescriptor::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BluetoothGattDescriptor::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bluetooth_gatt_descriptor__permissions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattDescriptor", b"getPermissions", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattDescriptor#getPermissions()>
pub fn BluetoothGattDescriptor::permissions(
  self : BluetoothGattDescriptor,
) -> Int32 {
  let value = m_bluetooth_gatt_descriptor__permissions.invoke_i32_0(self.0)
  value
}

///|
let m_bluetooth_gatt_descriptor__set_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattDescriptor", b"setValue", b"([B)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattDescriptor#setValue(byte[])>
pub fn BluetoothGattDescriptor::set_value(
  self : BluetoothGattDescriptor,
  value : @JniRuntime.JByteArray,
) -> Bool {
  let value = m_bluetooth_gatt_descriptor__set_value.invoke_bool_obj(
    self.0,
    value.as_jobject(),
  )
  value
}

///|
let m_bluetooth_gatt_descriptor__uuid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattDescriptor", b"getUuid", b"()Ljava/util/UUID;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattDescriptor#getUuid()>
pub fn BluetoothGattDescriptor::uuid(
  self : BluetoothGattDescriptor,
) -> @JavaUtil.UUID? {
  let value = m_bluetooth_gatt_descriptor__uuid.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.UUID::from_jobject(obj))
  }
}

///|
let m_bluetooth_gatt_descriptor__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattDescriptor", b"getValue", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattDescriptor#getValue()>
pub fn BluetoothGattDescriptor::value(
  self : BluetoothGattDescriptor,
) -> @JniRuntime.JByteArray? {
  let value = m_bluetooth_gatt_descriptor__value.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_bluetooth_gatt_descriptor__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattDescriptor", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattDescriptor#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] BluetoothGattDescriptor::write_to_parcel(
  self : BluetoothGattDescriptor,
  out : T,
  flags : Int32,
) -> Unit {
  m_bluetooth_gatt_descriptor__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothGattDescriptor::cast(
  obj : T,
) -> BluetoothGattDescriptor? {
  @JniRuntime.cast(obj.as_jobject())
}
