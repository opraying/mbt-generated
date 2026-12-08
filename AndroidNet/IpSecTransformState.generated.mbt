///|
/// This class represents a snapshot of the state of an IpSecTransform
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecTransformState>
/// java: android.net.IpSecTransformState
pub struct IpSecTransformState(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IpSecTransformState with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IpSecTransformState with fn from_jobject(
  obj,
) {
  IpSecTransformState(obj)
}

///|
pub impl @JniRuntime.JavaObject for IpSecTransformState with fn static_class_name() {
  Some(b"android/net/IpSecTransformState")
}

///|
pub impl Eq for IpSecTransformState with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IpSecTransformState with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IpSecTransformState with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IpSecTransformState with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IpSecTransformState with Eq::{equal, not_equal}

///|
pub extend IpSecTransformState with Hash::{hash_combine, hash}

///|
pub extend IpSecTransformState with Show::{output, to_string}

///|
pub impl @debug.Debug for IpSecTransformState with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IpSecTransformState",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IpSecTransformState with @debug.Debug::{to_repr}

///|
pub(open) trait IsIpSecTransformState {
  fn as_ip_sec_transform_state(Self) -> IpSecTransformState
}

///|
pub impl IsIpSecTransformState for IpSecTransformState with fn as_ip_sec_transform_state(
  self,
) {
  self
}

///|
pub extend IpSecTransformState with IsIpSecTransformState::{
  as_ip_sec_transform_state,
}

///|
pub impl @AndroidOs.IsParcelable for IpSecTransformState with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend IpSecTransformState with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for IpSecTransformState with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IpSecTransformState with @JavaLang.IsObject::{as_object}

///|
let f_ip_sec_transform_state__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/IpSecTransformState", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/net/IpSecTransformState;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecTransformState#CREATOR>
pub fn IpSecTransformState::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_ip_sec_transform_state__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn IpSecTransformState::creator_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_ip_sec_transform_state__byte_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecTransformState", b"getByteCount", b"()J", false,
)

///|
/// Retrieve the number of bytes processed so far as an unsigned long
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecTransformState#getByteCount()>
pub fn IpSecTransformState::byte_count(
  self : IpSecTransformState,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_ip_sec_transform_state__byte_count.invoke_i64_0(self.0)
  value
}

///|
pub fn IpSecTransformState::byte_count_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_ip_sec_transform_state__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecTransformState", b"describeContents", b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecTransformState#describeContents()>
pub fn IpSecTransformState::describe_contents(
  self : IpSecTransformState,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_ip_sec_transform_state__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn IpSecTransformState::describe_contents_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_ip_sec_transform_state__packet_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecTransformState", b"getPacketCount", b"()J", false,
)

///|
/// Retrieve the number of packets processed so far as an unsigned long.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecTransformState#getPacketCount()>
pub fn IpSecTransformState::packet_count(
  self : IpSecTransformState,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_ip_sec_transform_state__packet_count.invoke_i64_0(self.0)
  value
}

///|
pub fn IpSecTransformState::packet_count_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_ip_sec_transform_state__replay_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecTransformState", b"getReplayBitmap", b"()[B", false,
)

///|
/// Retrieve the replay bitmap
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecTransformState#getReplayBitmap()>
pub fn IpSecTransformState::replay_bitmap(
  self : IpSecTransformState,
) -> @JniRuntime.JByteArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_ip_sec_transform_state__replay_bitmap.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
pub fn IpSecTransformState::replay_bitmap_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_ip_sec_transform_state__rx_highest_sequence_number : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecTransformState", b"getRxHighestSequenceNumber", b"()J", false,
)

///|
/// Retrieve the highest sequence number received so far as an unsigned long
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecTransformState#getRxHighestSequenceNumber()>
pub fn IpSecTransformState::rx_highest_sequence_number(
  self : IpSecTransformState,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_ip_sec_transform_state__rx_highest_sequence_number.invoke_i64_0(
    self.0,
  )
  value
}

///|
pub fn IpSecTransformState::rx_highest_sequence_number_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_ip_sec_transform_state__timestamp_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecTransformState", b"getTimestampMillis", b"()J", false,
)

///|
/// Retrieve the timestamp (milliseconds) when this state was created, as per SystemClock#elapsedRealtime}
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecTransformState#getTimestampMillis()>
pub fn IpSecTransformState::timestamp_millis(
  self : IpSecTransformState,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_ip_sec_transform_state__timestamp_millis.invoke_i64_0(self.0)
  value
}

///|
pub fn IpSecTransformState::timestamp_millis_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_ip_sec_transform_state__tx_highest_sequence_number : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecTransformState", b"getTxHighestSequenceNumber", b"()J", false,
)

///|
/// Retrieve the highest sequence number sent so far as an unsigned long
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecTransformState#getTxHighestSequenceNumber()>
pub fn IpSecTransformState::tx_highest_sequence_number(
  self : IpSecTransformState,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_ip_sec_transform_state__tx_highest_sequence_number.invoke_i64_0(
    self.0,
  )
  value
}

///|
pub fn IpSecTransformState::tx_highest_sequence_number_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_ip_sec_transform_state__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecTransformState", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecTransformState#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] IpSecTransformState::write_to_parcel(
  self : IpSecTransformState,
  out : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_ip_sec_transform_state__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn IpSecTransformState::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] IpSecTransformState::cast(
  obj : T,
) -> IpSecTransformState? {
  @JniRuntime.cast(obj.as_jobject())
}
