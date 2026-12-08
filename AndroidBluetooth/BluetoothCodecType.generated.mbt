///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecType>
/// java: android.bluetooth.BluetoothCodecType
pub struct BluetoothCodecType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothCodecType with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothCodecType with fn from_jobject(obj) {
  BluetoothCodecType(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothCodecType with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothCodecType")
}

///|
pub impl Eq for BluetoothCodecType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothCodecType with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothCodecType with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothCodecType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothCodecType with Eq::{equal, not_equal}

///|
pub extend BluetoothCodecType with Hash::{hash_combine, hash}

///|
pub extend BluetoothCodecType with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothCodecType with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothCodecType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothCodecType with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothCodecType {
  fn as_bluetooth_codec_type(Self) -> BluetoothCodecType
}

///|
pub impl IsBluetoothCodecType for BluetoothCodecType with fn as_bluetooth_codec_type(
  self,
) {
  self
}

///|
pub extend BluetoothCodecType with IsBluetoothCodecType::{
  as_bluetooth_codec_type,
}

///|
pub impl @AndroidOs.IsParcelable for BluetoothCodecType with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend BluetoothCodecType with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for BluetoothCodecType with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothCodecType with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecType#CODEC_ID_AAC>
pub const BluetoothCodecType_CODEC_ID_AAC : Int64 = 2L

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecType#CODEC_ID_APTX>
pub const BluetoothCodecType_CODEC_ID_APTX : Int64 = 16797695L

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecType#CODEC_ID_APTX_HD>
pub const BluetoothCodecType_CODEC_ID_APTX_HD : Int64 = 604035071L

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecType#CODEC_ID_LDAC>
pub const BluetoothCodecType_CODEC_ID_LDAC : Int64 = -1442763265L

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecType#CODEC_ID_OPUS>
pub const BluetoothCodecType_CODEC_ID_OPUS : Int64 = 16834815L

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecType#CODEC_ID_SBC>
pub const BluetoothCodecType_CODEC_ID_SBC : Int64 = 0L

///|
let f_bluetooth_codec_type__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothCodecType", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/bluetooth/BluetoothCodecType;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecType#CREATOR>
pub fn BluetoothCodecType::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_bluetooth_codec_type__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn BluetoothCodecType::creator_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_bluetooth_codec_type__codec_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecType", b"getCodecId", b"()J", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecType#getCodecId()>
pub fn BluetoothCodecType::codec_id(
  self : BluetoothCodecType,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_bluetooth_codec_type__codec_id.invoke_i64_0(self.0)
  value
}

///|
pub fn BluetoothCodecType::codec_id_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_bluetooth_codec_type__codec_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecType", b"getCodecName", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecType#getCodecName()>
pub fn BluetoothCodecType::codec_name(
  self : BluetoothCodecType,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_bluetooth_codec_type__codec_name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn BluetoothCodecType::codec_name_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_bluetooth_codec_type__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecType", b"describeContents", b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecType#describeContents()>
pub fn BluetoothCodecType::describe_contents(
  self : BluetoothCodecType,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_bluetooth_codec_type__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn BluetoothCodecType::describe_contents_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_bluetooth_codec_type__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecType", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecType#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] BluetoothCodecType::equals(
  self : BluetoothCodecType,
  o : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_bluetooth_codec_type__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn BluetoothCodecType::equals_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_bluetooth_codec_type__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecType", b"hashCode", b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecType#hashCode()>
pub fn BluetoothCodecType::hash_code(
  self : BluetoothCodecType,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_bluetooth_codec_type__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn BluetoothCodecType::hash_code_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_bluetooth_codec_type__is_mandatory_codec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecType", b"isMandatoryCodec", b"()Z", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecType#isMandatoryCodec()>
pub fn BluetoothCodecType::is_mandatory_codec(
  self : BluetoothCodecType,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_bluetooth_codec_type__is_mandatory_codec.invoke_bool_0(self.0)
  value
}

///|
pub fn BluetoothCodecType::is_mandatory_codec_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_bluetooth_codec_type__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecType", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecType#toString()>
pub fn BluetoothCodecType::to_string_(
  self : BluetoothCodecType,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_bluetooth_codec_type__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn BluetoothCodecType::to_string__available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_bluetooth_codec_type__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecType", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecType#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] BluetoothCodecType::write_to_parcel(
  self : BluetoothCodecType,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_bluetooth_codec_type__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn BluetoothCodecType::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothCodecType::cast(
  obj : T,
) -> BluetoothCodecType? {
  @JniRuntime.cast(obj.as_jobject())
}
