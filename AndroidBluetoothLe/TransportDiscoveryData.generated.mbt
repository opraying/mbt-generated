///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/TransportDiscoveryData>
/// java: android.bluetooth.le.TransportDiscoveryData
pub struct TransportDiscoveryData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TransportDiscoveryData with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TransportDiscoveryData with fn from_jobject(
  obj,
) {
  TransportDiscoveryData(obj)
}

///|
pub impl @JniRuntime.JavaObject for TransportDiscoveryData with fn static_class_name() {
  Some(b"android/bluetooth/le/TransportDiscoveryData")
}

///|
pub impl Eq for TransportDiscoveryData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TransportDiscoveryData with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TransportDiscoveryData with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TransportDiscoveryData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TransportDiscoveryData with Eq::{equal, not_equal}

///|
pub extend TransportDiscoveryData with Hash::{hash_combine, hash}

///|
pub extend TransportDiscoveryData with Show::{output, to_string}

///|
pub impl @debug.Debug for TransportDiscoveryData with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TransportDiscoveryData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TransportDiscoveryData with @debug.Debug::{to_repr}

///|
pub(open) trait IsTransportDiscoveryData {
  fn as_transport_discovery_data(Self) -> TransportDiscoveryData
}

///|
pub impl IsTransportDiscoveryData for TransportDiscoveryData with fn as_transport_discovery_data(
  self,
) {
  self
}

///|
pub extend TransportDiscoveryData with IsTransportDiscoveryData::{
  as_transport_discovery_data,
}

///|
pub impl @AndroidOs.IsParcelable for TransportDiscoveryData with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend TransportDiscoveryData with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for TransportDiscoveryData with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TransportDiscoveryData with @JavaLang.IsObject::{as_object}

///|
let f_transport_discovery_data__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/le/TransportDiscoveryData", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/bluetooth/le/TransportDiscoveryData;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/TransportDiscoveryData#CREATOR>
pub fn TransportDiscoveryData::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_transport_discovery_data__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn TransportDiscoveryData::creator_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_transport_discovery_data__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/TransportDiscoveryData", b"describeContents", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/TransportDiscoveryData#describeContents()>
pub fn TransportDiscoveryData::describe_contents(
  self : TransportDiscoveryData,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_transport_discovery_data__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn TransportDiscoveryData::describe_contents_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_transport_discovery_data__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/TransportDiscoveryData", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/TransportDiscoveryData#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TransportDiscoveryData::equals(
  self : TransportDiscoveryData,
  obj : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_transport_discovery_data__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn TransportDiscoveryData::equals_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_transport_discovery_data__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/TransportDiscoveryData", b"hashCode", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/TransportDiscoveryData#hashCode()>
pub fn TransportDiscoveryData::hash_code(
  self : TransportDiscoveryData,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_transport_discovery_data__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn TransportDiscoveryData::hash_code_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_transport_discovery_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/TransportDiscoveryData", b"<init>", b"([B)V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/TransportDiscoveryData#TransportDiscoveryData(byte[])>
pub fn TransportDiscoveryData::new(
  transport_discovery_data : @JniRuntime.JByteArray,
) -> TransportDiscoveryData raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let made = m_transport_discovery_data__new.invoke_new_obj(
    transport_discovery_data.as_jobject(),
  )
  match made {
    Some(obj) => TransportDiscoveryData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TransportDiscoveryData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn TransportDiscoveryData::new_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_transport_discovery_data__new_int_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/TransportDiscoveryData", b"<init>", b"(ILjava/util/List;)V",
  false,
)

///|
/// signature: (ILjava/util/List<Landroid/bluetooth/le/TransportBlock;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/TransportDiscoveryData#TransportDiscoveryData(int,%20java.util.List)>
pub fn[T : @JavaUtil.IsList] TransportDiscoveryData::new_int_list(
  transport_data_type : Int32,
  transport_blocks : T,
) -> TransportDiscoveryData raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_transport_discovery_data__new_int_list.borrow_args(2)
  args.set_i32(0, transport_data_type)
  let held1 = transport_blocks.as_list().as_jobject()
  args.set_obj(1, held1)
  let made = m_transport_discovery_data__new_int_list.invoke_new(args)
  m_transport_discovery_data__new_int_list.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => TransportDiscoveryData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TransportDiscoveryData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn TransportDiscoveryData::new_int_list_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_transport_discovery_data__to_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/TransportDiscoveryData", b"toByteArray", b"()[B", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/TransportDiscoveryData#toByteArray()>
pub fn TransportDiscoveryData::to_byte_array(
  self : TransportDiscoveryData,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_transport_discovery_data__to_byte_array.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn TransportDiscoveryData::to_byte_array_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_transport_discovery_data__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/TransportDiscoveryData", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/TransportDiscoveryData#toString()>
pub fn TransportDiscoveryData::to_string_(
  self : TransportDiscoveryData,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_transport_discovery_data__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn TransportDiscoveryData::to_string__available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_transport_discovery_data__total_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/TransportDiscoveryData", b"totalBytes", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/TransportDiscoveryData#totalBytes()>
pub fn TransportDiscoveryData::total_bytes(
  self : TransportDiscoveryData,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_transport_discovery_data__total_bytes.invoke_i32_0(self.0)
  value
}

///|
pub fn TransportDiscoveryData::total_bytes_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_transport_discovery_data__transport_blocks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/TransportDiscoveryData", b"getTransportBlocks", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/bluetooth/le/TransportBlock;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/TransportDiscoveryData#getTransportBlocks()>
pub fn TransportDiscoveryData::transport_blocks(
  self : TransportDiscoveryData,
) -> @JavaUtil.List[TransportBlock] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_transport_discovery_data__transport_blocks.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn TransportDiscoveryData::transport_blocks_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_transport_discovery_data__transport_data_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/TransportDiscoveryData", b"getTransportDataType", b"()I",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/TransportDiscoveryData#getTransportDataType()>
pub fn TransportDiscoveryData::transport_data_type(
  self : TransportDiscoveryData,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_transport_discovery_data__transport_data_type.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn TransportDiscoveryData::transport_data_type_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_transport_discovery_data__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/TransportDiscoveryData", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/TransportDiscoveryData#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] TransportDiscoveryData::write_to_parcel(
  self : TransportDiscoveryData,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_transport_discovery_data__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn TransportDiscoveryData::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] TransportDiscoveryData::cast(
  obj : T,
) -> TransportDiscoveryData? {
  @JniRuntime.cast(obj.as_jobject())
}
