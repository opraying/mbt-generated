///|
/// Builder class for testing purposes
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecTransformState.Builder>
/// java: android.net.IpSecTransformState$Builder
pub struct IpSecTransformState_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IpSecTransformState_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IpSecTransformState_Builder with fn from_jobject(
  obj,
) {
  IpSecTransformState_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for IpSecTransformState_Builder with fn static_class_name() {
  Some(b"android/net/IpSecTransformState$Builder")
}

///|
pub impl Eq for IpSecTransformState_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IpSecTransformState_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IpSecTransformState_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IpSecTransformState_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IpSecTransformState_Builder with Eq::{equal, not_equal}

///|
pub extend IpSecTransformState_Builder with Hash::{hash_combine, hash}

///|
pub extend IpSecTransformState_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for IpSecTransformState_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IpSecTransformState_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IpSecTransformState_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsIpSecTransformState_Builder {
  fn as_ip_sec_transform_state_builder(Self) -> IpSecTransformState_Builder
}

///|
pub impl IsIpSecTransformState_Builder for IpSecTransformState_Builder with fn as_ip_sec_transform_state_builder(
  self,
) {
  self
}

///|
pub extend IpSecTransformState_Builder with IsIpSecTransformState_Builder::{
  as_ip_sec_transform_state_builder,
}

///|
pub impl @JavaLang.IsObject for IpSecTransformState_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IpSecTransformState_Builder with @JavaLang.IsObject::{as_object}

///|
let m_ip_sec_transform_state_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecTransformState$Builder", b"build", b"()Landroid/net/IpSecTransformState;",
  false,
)

///|
/// Build and validate the IpSecTransformState
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecTransformState.Builder#build()>
pub fn IpSecTransformState_Builder::build(
  self : IpSecTransformState_Builder,
) -> IpSecTransformState raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_ip_sec_transform_state_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      IpSecTransformState::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IpSecTransformState::from_jobject(obj)
  }
}

///|
pub fn IpSecTransformState_Builder::build_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_ip_sec_transform_state_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecTransformState$Builder", b"<init>", b"()V", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecTransformState.Builder#Builder()>
pub fn IpSecTransformState_Builder::new() -> IpSecTransformState_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let made = m_ip_sec_transform_state_builder__new.invoke_new_0()
  match made {
    Some(obj) => IpSecTransformState_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IpSecTransformState_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn IpSecTransformState_Builder::new_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_ip_sec_transform_state_builder__set_byte_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecTransformState$Builder", b"setByteCount", b"(J)Landroid/net/IpSecTransformState$Builder;",
  false,
)

///|
/// Set the number of bytes processed so far as an unsigned long
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecTransformState.Builder#setByteCount(long)>
pub fn IpSecTransformState_Builder::set_byte_count(
  self : IpSecTransformState_Builder,
  byte_count : Int64,
) -> IpSecTransformState_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_ip_sec_transform_state_builder__set_byte_count.invoke_obj_i64(
    self.0,
    byte_count,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      IpSecTransformState_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IpSecTransformState_Builder::from_jobject(obj)
  }
}

///|
pub fn IpSecTransformState_Builder::set_byte_count_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_ip_sec_transform_state_builder__set_packet_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecTransformState$Builder", b"setPacketCount", b"(J)Landroid/net/IpSecTransformState$Builder;",
  false,
)

///|
/// Set the number of packets processed so far as an unsigned long
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecTransformState.Builder#setPacketCount(long)>
pub fn IpSecTransformState_Builder::set_packet_count(
  self : IpSecTransformState_Builder,
  packet_count : Int64,
) -> IpSecTransformState_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_ip_sec_transform_state_builder__set_packet_count.invoke_obj_i64(
    self.0,
    packet_count,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      IpSecTransformState_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IpSecTransformState_Builder::from_jobject(obj)
  }
}

///|
pub fn IpSecTransformState_Builder::set_packet_count_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_ip_sec_transform_state_builder__set_replay_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecTransformState$Builder", b"setReplayBitmap", b"([B)Landroid/net/IpSecTransformState$Builder;",
  false,
)

///|
/// Set the replay bitmap
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecTransformState.Builder#setReplayBitmap(byte[])>
pub fn IpSecTransformState_Builder::set_replay_bitmap(
  self : IpSecTransformState_Builder,
  bit_map : @JniRuntime.JByteArray,
) -> IpSecTransformState_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_ip_sec_transform_state_builder__set_replay_bitmap.invoke_obj_obj(
    self.0,
    bit_map.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      IpSecTransformState_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IpSecTransformState_Builder::from_jobject(obj)
  }
}

///|
pub fn IpSecTransformState_Builder::set_replay_bitmap_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_ip_sec_transform_state_builder__set_rx_highest_sequence_number : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecTransformState$Builder", b"setRxHighestSequenceNumber", b"(J)Landroid/net/IpSecTransformState$Builder;",
  false,
)

///|
/// Set the highest sequence number received so far as an unsigned long
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecTransformState.Builder#setRxHighestSequenceNumber(long)>
pub fn IpSecTransformState_Builder::set_rx_highest_sequence_number(
  self : IpSecTransformState_Builder,
  seq_num : Int64,
) -> IpSecTransformState_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_ip_sec_transform_state_builder__set_rx_highest_sequence_number.invoke_obj_i64(
    self.0,
    seq_num,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      IpSecTransformState_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IpSecTransformState_Builder::from_jobject(obj)
  }
}

///|
pub fn IpSecTransformState_Builder::set_rx_highest_sequence_number_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_ip_sec_transform_state_builder__set_timestamp_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecTransformState$Builder", b"setTimestampMillis", b"(J)Landroid/net/IpSecTransformState$Builder;",
  false,
)

///|
/// Set the timestamp (milliseconds) when this state was created
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecTransformState.Builder#setTimestampMillis(long)>
pub fn IpSecTransformState_Builder::set_timestamp_millis(
  self : IpSecTransformState_Builder,
  timestamp : Int64,
) -> IpSecTransformState_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_ip_sec_transform_state_builder__set_timestamp_millis.invoke_obj_i64(
    self.0,
    timestamp,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      IpSecTransformState_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IpSecTransformState_Builder::from_jobject(obj)
  }
}

///|
pub fn IpSecTransformState_Builder::set_timestamp_millis_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_ip_sec_transform_state_builder__set_tx_highest_sequence_number : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecTransformState$Builder", b"setTxHighestSequenceNumber", b"(J)Landroid/net/IpSecTransformState$Builder;",
  false,
)

///|
/// Set the highest sequence number sent so far as an unsigned long
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecTransformState.Builder#setTxHighestSequenceNumber(long)>
pub fn IpSecTransformState_Builder::set_tx_highest_sequence_number(
  self : IpSecTransformState_Builder,
  seq_num : Int64,
) -> IpSecTransformState_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_ip_sec_transform_state_builder__set_tx_highest_sequence_number.invoke_obj_i64(
    self.0,
    seq_num,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      IpSecTransformState_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IpSecTransformState_Builder::from_jobject(obj)
  }
}

///|
pub fn IpSecTransformState_Builder::set_tx_highest_sequence_number_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] IpSecTransformState_Builder::cast(
  obj : T,
) -> IpSecTransformState_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
