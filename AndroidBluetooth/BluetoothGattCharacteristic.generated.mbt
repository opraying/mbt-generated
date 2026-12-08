///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic>
/// java: android.bluetooth.BluetoothGattCharacteristic
pub struct BluetoothGattCharacteristic(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothGattCharacteristic with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothGattCharacteristic with fn from_jobject(
  obj,
) {
  BluetoothGattCharacteristic(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothGattCharacteristic with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothGattCharacteristic")
}

///|
pub impl Eq for BluetoothGattCharacteristic with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothGattCharacteristic with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothGattCharacteristic with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothGattCharacteristic with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothGattCharacteristic with Eq::{equal, not_equal}

///|
pub extend BluetoothGattCharacteristic with Hash::{hash_combine, hash}

///|
pub extend BluetoothGattCharacteristic with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothGattCharacteristic with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothGattCharacteristic",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothGattCharacteristic with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothGattCharacteristic {
  fn as_bluetooth_gatt_characteristic(Self) -> BluetoothGattCharacteristic
}

///|
pub impl IsBluetoothGattCharacteristic for BluetoothGattCharacteristic with fn as_bluetooth_gatt_characteristic(
  self,
) {
  self
}

///|
pub extend BluetoothGattCharacteristic with IsBluetoothGattCharacteristic::{
  as_bluetooth_gatt_characteristic,
}

///|
pub impl @AndroidOs.IsParcelable for BluetoothGattCharacteristic with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend BluetoothGattCharacteristic with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for BluetoothGattCharacteristic with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothGattCharacteristic with @JavaLang.IsObject::{as_object}

///|
let f_bluetooth_gatt_characteristic__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothGattCharacteristic", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/bluetooth/BluetoothGattCharacteristic;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#CREATOR>
pub fn BluetoothGattCharacteristic::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_bluetooth_gatt_characteristic__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#FORMAT_FLOAT>
pub const BluetoothGattCharacteristic_FORMAT_FLOAT : Int32 = 52

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#FORMAT_SFLOAT>
pub const BluetoothGattCharacteristic_FORMAT_SFLOAT : Int32 = 50

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#FORMAT_SINT16>
pub const BluetoothGattCharacteristic_FORMAT_SINT16 : Int32 = 34

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#FORMAT_SINT32>
pub const BluetoothGattCharacteristic_FORMAT_SINT32 : Int32 = 36

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#FORMAT_SINT8>
pub const BluetoothGattCharacteristic_FORMAT_SINT8 : Int32 = 33

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#FORMAT_UINT16>
pub const BluetoothGattCharacteristic_FORMAT_UINT16 : Int32 = 18

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#FORMAT_UINT32>
pub const BluetoothGattCharacteristic_FORMAT_UINT32 : Int32 = 20

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#FORMAT_UINT8>
pub const BluetoothGattCharacteristic_FORMAT_UINT8 : Int32 = 17

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#PERMISSION_READ>
pub const BluetoothGattCharacteristic_PERMISSION_READ : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#PERMISSION_READ_ENCRYPTED>
pub const BluetoothGattCharacteristic_PERMISSION_READ_ENCRYPTED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#PERMISSION_READ_ENCRYPTED_MITM>
pub const BluetoothGattCharacteristic_PERMISSION_READ_ENCRYPTED_MITM : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#PERMISSION_WRITE>
pub const BluetoothGattCharacteristic_PERMISSION_WRITE : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#PERMISSION_WRITE_ENCRYPTED>
pub const BluetoothGattCharacteristic_PERMISSION_WRITE_ENCRYPTED : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#PERMISSION_WRITE_ENCRYPTED_MITM>
pub const BluetoothGattCharacteristic_PERMISSION_WRITE_ENCRYPTED_MITM : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#PERMISSION_WRITE_SIGNED>
pub const BluetoothGattCharacteristic_PERMISSION_WRITE_SIGNED : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#PERMISSION_WRITE_SIGNED_MITM>
pub const BluetoothGattCharacteristic_PERMISSION_WRITE_SIGNED_MITM : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#PROPERTY_BROADCAST>
pub const BluetoothGattCharacteristic_PROPERTY_BROADCAST : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#PROPERTY_EXTENDED_PROPS>
pub const BluetoothGattCharacteristic_PROPERTY_EXTENDED_PROPS : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#PROPERTY_INDICATE>
pub const BluetoothGattCharacteristic_PROPERTY_INDICATE : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#PROPERTY_NOTIFY>
pub const BluetoothGattCharacteristic_PROPERTY_NOTIFY : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#PROPERTY_READ>
pub const BluetoothGattCharacteristic_PROPERTY_READ : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#PROPERTY_SIGNED_WRITE>
pub const BluetoothGattCharacteristic_PROPERTY_SIGNED_WRITE : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#PROPERTY_WRITE>
pub const BluetoothGattCharacteristic_PROPERTY_WRITE : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#PROPERTY_WRITE_NO_RESPONSE>
pub const BluetoothGattCharacteristic_PROPERTY_WRITE_NO_RESPONSE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#WRITE_TYPE_DEFAULT>
pub const BluetoothGattCharacteristic_WRITE_TYPE_DEFAULT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#WRITE_TYPE_NO_RESPONSE>
pub const BluetoothGattCharacteristic_WRITE_TYPE_NO_RESPONSE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#WRITE_TYPE_SIGNED>
pub const BluetoothGattCharacteristic_WRITE_TYPE_SIGNED : Int32 = 4

///|
let f_bluetooth_gatt_characteristic__m_descriptors : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothGattCharacteristic", b"mDescriptors", b"Ljava/util/List;",
  false,
)

///|
/// signature: Ljava/util/List<Landroid/bluetooth/BluetoothGattDescriptor;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#mDescriptors>
pub fn BluetoothGattCharacteristic::get_m_descriptors(
  self : BluetoothGattCharacteristic,
) -> @JavaUtil.List[@JniRuntime.JObject]? {
  match f_bluetooth_gatt_characteristic__m_descriptors.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
pub fn BluetoothGattCharacteristic::set_m_descriptors(
  self : BluetoothGattCharacteristic,
  value : @JavaUtil.List[@JniRuntime.JObject],
) -> Unit {
  f_bluetooth_gatt_characteristic__m_descriptors.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let m_bluetooth_gatt_characteristic__add_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCharacteristic", b"addDescriptor", b"(Landroid/bluetooth/BluetoothGattDescriptor;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#addDescriptor(android.bluetooth.BluetoothGattDescriptor)>
pub fn[T : IsBluetoothGattDescriptor] BluetoothGattCharacteristic::add_descriptor(
  self : BluetoothGattCharacteristic,
  descriptor : T,
) -> Bool {
  let value = m_bluetooth_gatt_characteristic__add_descriptor.invoke_bool_obj(
    self.0,
    descriptor.as_bluetooth_gatt_descriptor().as_jobject(),
  )
  value
}

///|
let m_bluetooth_gatt_characteristic__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCharacteristic", b"describeContents", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#describeContents()>
pub fn BluetoothGattCharacteristic::describe_contents(
  self : BluetoothGattCharacteristic,
) -> Int32 {
  let value = m_bluetooth_gatt_characteristic__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_bluetooth_gatt_characteristic__descriptors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCharacteristic", b"getDescriptors", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/bluetooth/BluetoothGattDescriptor;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#getDescriptors()>
pub fn BluetoothGattCharacteristic::descriptors(
  self : BluetoothGattCharacteristic,
) -> @JavaUtil.List[BluetoothGattDescriptor]? {
  let value = m_bluetooth_gatt_characteristic__descriptors.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_bluetooth_gatt_characteristic__get_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCharacteristic", b"getDescriptor", b"(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattDescriptor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#getDescriptor(java.util.UUID)>
pub fn[T : @JavaUtil.IsUUID] BluetoothGattCharacteristic::get_descriptor(
  self : BluetoothGattCharacteristic,
  uuid : T,
) -> BluetoothGattDescriptor? {
  let value = m_bluetooth_gatt_characteristic__get_descriptor.invoke_obj_obj(
    self.0,
    uuid.as_uuid().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(BluetoothGattDescriptor::from_jobject(obj))
  }
}

///|
let m_bluetooth_gatt_characteristic__get_float_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCharacteristic", b"getFloatValue", b"(II)Ljava/lang/Float;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#getFloatValue(int,%20int)>
pub fn BluetoothGattCharacteristic::get_float_value(
  self : BluetoothGattCharacteristic,
  format_type : Int32,
  offset : Int32,
) -> @JavaLang.JFloat? {
  let value = m_bluetooth_gatt_characteristic__get_float_value.invoke_obj_i32_i32(
    self.0,
    format_type,
    offset,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.JFloat::from_jobject(obj))
  }
}

///|
let m_bluetooth_gatt_characteristic__get_int_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCharacteristic", b"getIntValue", b"(II)Ljava/lang/Integer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#getIntValue(int,%20int)>
pub fn BluetoothGattCharacteristic::get_int_value(
  self : BluetoothGattCharacteristic,
  format_type : Int32,
  offset : Int32,
) -> @JavaLang.Integer? {
  let value = m_bluetooth_gatt_characteristic__get_int_value.invoke_obj_i32_i32(
    self.0,
    format_type,
    offset,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Integer::from_jobject(obj))
  }
}

///|
let m_bluetooth_gatt_characteristic__get_string_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCharacteristic", b"getStringValue", b"(I)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#getStringValue(int)>
pub fn BluetoothGattCharacteristic::get_string_value(
  self : BluetoothGattCharacteristic,
  offset : Int32,
) -> String? {
  let value = m_bluetooth_gatt_characteristic__get_string_value.invoke_string_i32(
    self.0,
    offset,
  )
  value
}

///|
let m_bluetooth_gatt_characteristic__instance_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCharacteristic", b"getInstanceId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#getInstanceId()>
pub fn BluetoothGattCharacteristic::instance_id(
  self : BluetoothGattCharacteristic,
) -> Int32 {
  let value = m_bluetooth_gatt_characteristic__instance_id.invoke_i32_0(self.0)
  value
}

///|
let m_bluetooth_gatt_characteristic__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCharacteristic", b"<init>", b"(Ljava/util/UUID;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#BluetoothGattCharacteristic(java.util.UUID,%20int,%20int)>
pub fn[T : @JavaUtil.IsUUID] BluetoothGattCharacteristic::new(
  uuid : T,
  properties : Int32,
  permissions : Int32,
) -> BluetoothGattCharacteristic {
  let args = m_bluetooth_gatt_characteristic__new.borrow_args(3)
  let held0 = uuid.as_uuid().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, properties)
  args.set_i32(2, permissions)
  let made = m_bluetooth_gatt_characteristic__new.invoke_new(args)
  m_bluetooth_gatt_characteristic__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => BluetoothGattCharacteristic::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BluetoothGattCharacteristic::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bluetooth_gatt_characteristic__permissions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCharacteristic", b"getPermissions", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#getPermissions()>
pub fn BluetoothGattCharacteristic::permissions(
  self : BluetoothGattCharacteristic,
) -> Int32 {
  let value = m_bluetooth_gatt_characteristic__permissions.invoke_i32_0(self.0)
  value
}

///|
let m_bluetooth_gatt_characteristic__properties : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCharacteristic", b"getProperties", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#getProperties()>
pub fn BluetoothGattCharacteristic::properties(
  self : BluetoothGattCharacteristic,
) -> Int32 {
  let value = m_bluetooth_gatt_characteristic__properties.invoke_i32_0(self.0)
  value
}

///|
let m_bluetooth_gatt_characteristic__service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCharacteristic", b"getService", b"()Landroid/bluetooth/BluetoothGattService;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#getService()>
pub fn BluetoothGattCharacteristic::service(
  self : BluetoothGattCharacteristic,
) -> BluetoothGattService? {
  let value = m_bluetooth_gatt_characteristic__service.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(BluetoothGattService::from_jobject(obj))
  }
}

///|
let m_bluetooth_gatt_characteristic__set_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCharacteristic", b"setValue", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#setValue(java.lang.String)>
pub fn BluetoothGattCharacteristic::set_value(
  self : BluetoothGattCharacteristic,
  value : String,
) -> Bool {
  let args = m_bluetooth_gatt_characteristic__set_value.borrow_args(1)
  args.set_string(0, value)
  let value = m_bluetooth_gatt_characteristic__set_value.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_bluetooth_gatt_characteristic__set_value.release_args()
  value
}

///|
let m_bluetooth_gatt_characteristic__set_value_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCharacteristic", b"setValue", b"([B)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#setValue(byte[])>
pub fn BluetoothGattCharacteristic::set_value_array_byte(
  self : BluetoothGattCharacteristic,
  value : @JniRuntime.JByteArray,
) -> Bool {
  let value = m_bluetooth_gatt_characteristic__set_value_array_byte.invoke_bool_obj(
    self.0,
    value.as_jobject(),
  )
  value
}

///|
let m_bluetooth_gatt_characteristic__set_value_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCharacteristic", b"setValue", b"(III)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#setValue(int,%20int,%20int)>
pub fn BluetoothGattCharacteristic::set_value_int_int_int(
  self : BluetoothGattCharacteristic,
  value : Int32,
  format_type : Int32,
  offset : Int32,
) -> Bool {
  let args = m_bluetooth_gatt_characteristic__set_value_int_int_int.borrow_args(
    3,
  )
  args.set_i32(0, value)
  args.set_i32(1, format_type)
  args.set_i32(2, offset)
  let value = m_bluetooth_gatt_characteristic__set_value_int_int_int.invoke_bool(
    self.0,
    args,
  )
  m_bluetooth_gatt_characteristic__set_value_int_int_int.release_args()
  value
}

///|
let m_bluetooth_gatt_characteristic__set_value_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCharacteristic", b"setValue", b"(IIII)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#setValue(int,%20int,%20int,%20int)>
pub fn BluetoothGattCharacteristic::set_value_int_int_int_int(
  self : BluetoothGattCharacteristic,
  mantissa : Int32,
  exponent : Int32,
  format_type : Int32,
  offset : Int32,
) -> Bool {
  let args = m_bluetooth_gatt_characteristic__set_value_int_int_int_int.borrow_args(
    4,
  )
  args.set_i32(0, mantissa)
  args.set_i32(1, exponent)
  args.set_i32(2, format_type)
  args.set_i32(3, offset)
  let value = m_bluetooth_gatt_characteristic__set_value_int_int_int_int.invoke_bool(
    self.0,
    args,
  )
  m_bluetooth_gatt_characteristic__set_value_int_int_int_int.release_args()
  value
}

///|
let m_bluetooth_gatt_characteristic__set_write_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCharacteristic", b"setWriteType", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#setWriteType(int)>
pub fn BluetoothGattCharacteristic::set_write_type(
  self : BluetoothGattCharacteristic,
  write_type : Int32,
) -> Unit {
  m_bluetooth_gatt_characteristic__set_write_type.invoke_void_i32(
    self.0,
    write_type,
  )
}

///|
let m_bluetooth_gatt_characteristic__uuid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCharacteristic", b"getUuid", b"()Ljava/util/UUID;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#getUuid()>
pub fn BluetoothGattCharacteristic::uuid(
  self : BluetoothGattCharacteristic,
) -> @JavaUtil.UUID? {
  let value = m_bluetooth_gatt_characteristic__uuid.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.UUID::from_jobject(obj))
  }
}

///|
let m_bluetooth_gatt_characteristic__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCharacteristic", b"getValue", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#getValue()>
pub fn BluetoothGattCharacteristic::value(
  self : BluetoothGattCharacteristic,
) -> @JniRuntime.JByteArray? {
  let value = m_bluetooth_gatt_characteristic__value.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_bluetooth_gatt_characteristic__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCharacteristic", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] BluetoothGattCharacteristic::write_to_parcel(
  self : BluetoothGattCharacteristic,
  out : T,
  flags : Int32,
) -> Unit {
  m_bluetooth_gatt_characteristic__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
let m_bluetooth_gatt_characteristic__write_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCharacteristic", b"getWriteType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCharacteristic#getWriteType()>
pub fn BluetoothGattCharacteristic::write_type(
  self : BluetoothGattCharacteristic,
) -> Int32 {
  let value = m_bluetooth_gatt_characteristic__write_type.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothGattCharacteristic::cast(
  obj : T,
) -> BluetoothGattCharacteristic? {
  @JniRuntime.cast(obj.as_jobject())
}
