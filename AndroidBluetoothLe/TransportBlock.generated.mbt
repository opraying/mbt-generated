///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/TransportBlock>
/// java: android.bluetooth.le.TransportBlock
pub struct TransportBlock(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TransportBlock with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TransportBlock with fn from_jobject(obj) {
  TransportBlock(obj)
}

///|
pub impl @JniRuntime.JavaObject for TransportBlock with fn static_class_name() {
  Some(b"android/bluetooth/le/TransportBlock")
}

///|
pub impl Eq for TransportBlock with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TransportBlock with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TransportBlock with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TransportBlock with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TransportBlock with Eq::{equal, not_equal}

///|
pub extend TransportBlock with Hash::{hash_combine, hash}

///|
pub extend TransportBlock with Show::{output, to_string}

///|
pub impl @debug.Debug for TransportBlock with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TransportBlock",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TransportBlock with @debug.Debug::{to_repr}

///|
pub(open) trait IsTransportBlock {
  fn as_transport_block(Self) -> TransportBlock
}

///|
pub impl IsTransportBlock for TransportBlock with fn as_transport_block(self) {
  self
}

///|
pub extend TransportBlock with IsTransportBlock::{as_transport_block}

///|
pub impl @AndroidOs.IsParcelable for TransportBlock with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend TransportBlock with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for TransportBlock with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TransportBlock with @JavaLang.IsObject::{as_object}

///|
let f_transport_block__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/le/TransportBlock", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/bluetooth/le/TransportBlock;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/TransportBlock#CREATOR>
pub fn TransportBlock::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_transport_block__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn TransportBlock::creator_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_transport_block__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/TransportBlock", b"describeContents", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/TransportBlock#describeContents()>
pub fn TransportBlock::describe_contents(
  self : TransportBlock,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_transport_block__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn TransportBlock::describe_contents_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_transport_block__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/TransportBlock", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/TransportBlock#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TransportBlock::equals(
  self : TransportBlock,
  obj : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_transport_block__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn TransportBlock::equals_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_transport_block__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/TransportBlock", b"hashCode", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/TransportBlock#hashCode()>
pub fn TransportBlock::hash_code(
  self : TransportBlock,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_transport_block__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn TransportBlock::hash_code_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_transport_block__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/TransportBlock", b"<init>", b"(III[B)V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/TransportBlock#TransportBlock(int,%20int,%20int,%20byte[])>
pub fn TransportBlock::new(
  org_id : Int32,
  tds_flags : Int32,
  transport_data_length : Int32,
  transport_data : @JniRuntime.JByteArray?,
) -> TransportBlock raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_transport_block__new.borrow_args(4)
  args.set_i32(0, org_id)
  args.set_i32(1, tds_flags)
  args.set_i32(2, transport_data_length)
  let held3 = match transport_data {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(3, held3)
  let made = m_transport_block__new.invoke_new(args)
  m_transport_block__new.release_args()
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => TransportBlock::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TransportBlock::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn TransportBlock::new_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_transport_block__org_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/TransportBlock", b"getOrgId", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/TransportBlock#getOrgId()>
pub fn TransportBlock::org_id(
  self : TransportBlock,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_transport_block__org_id.invoke_i32_0(self.0)
  value
}

///|
pub fn TransportBlock::org_id_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_transport_block__tds_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/TransportBlock", b"getTdsFlags", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/TransportBlock#getTdsFlags()>
pub fn TransportBlock::tds_flags(
  self : TransportBlock,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_transport_block__tds_flags.invoke_i32_0(self.0)
  value
}

///|
pub fn TransportBlock::tds_flags_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_transport_block__to_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/TransportBlock", b"toByteArray", b"()[B", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/TransportBlock#toByteArray()>
pub fn TransportBlock::to_byte_array(
  self : TransportBlock,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_transport_block__to_byte_array.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn TransportBlock::to_byte_array_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_transport_block__total_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/TransportBlock", b"totalBytes", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/TransportBlock#totalBytes()>
pub fn TransportBlock::total_bytes(
  self : TransportBlock,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_transport_block__total_bytes.invoke_i32_0(self.0)
  value
}

///|
pub fn TransportBlock::total_bytes_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_transport_block__transport_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/TransportBlock", b"getTransportData", b"()[B", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/TransportBlock#getTransportData()>
pub fn TransportBlock::transport_data(
  self : TransportBlock,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_transport_block__transport_data.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn TransportBlock::transport_data_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_transport_block__transport_data_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/TransportBlock", b"getTransportDataLength", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/TransportBlock#getTransportDataLength()>
pub fn TransportBlock::transport_data_length(
  self : TransportBlock,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_transport_block__transport_data_length.invoke_i32_0(self.0)
  value
}

///|
pub fn TransportBlock::transport_data_length_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_transport_block__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/TransportBlock", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/TransportBlock#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] TransportBlock::write_to_parcel(
  self : TransportBlock,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_transport_block__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn TransportBlock::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] TransportBlock::cast(
  obj : T,
) -> TransportBlock? {
  @JniRuntime.cast(obj.as_jobject())
}
