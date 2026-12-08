///|
/// Class that provides network traffic statistics.
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats>
/// java: android.net.TrafficStats
pub struct TrafficStats(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TrafficStats with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TrafficStats with fn from_jobject(obj) {
  TrafficStats(obj)
}

///|
pub impl @JniRuntime.JavaObject for TrafficStats with fn static_class_name() {
  Some(b"android/net/TrafficStats")
}

///|
pub impl Eq for TrafficStats with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TrafficStats with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TrafficStats with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TrafficStats with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TrafficStats with Eq::{equal, not_equal}

///|
pub extend TrafficStats with Hash::{hash_combine, hash}

///|
pub extend TrafficStats with Show::{output, to_string}

///|
pub impl @debug.Debug for TrafficStats with fn to_repr(self) {
  @debug.Repr::opaque_("TrafficStats", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TrafficStats with @debug.Debug::{to_repr}

///|
pub(open) trait IsTrafficStats {
  fn as_traffic_stats(Self) -> TrafficStats
}

///|
pub impl IsTrafficStats for TrafficStats with fn as_traffic_stats(self) {
  self
}

///|
pub extend TrafficStats with IsTrafficStats::{as_traffic_stats}

///|
pub impl @JavaLang.IsObject for TrafficStats with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TrafficStats with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#UNSUPPORTED>
pub const TrafficStats_UNSUPPORTED : Int32 = -1

///|
let m_traffic_stats__clear_thread_stats_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"clearThreadStatsTag", b"()V", true,
)

///|
/// Clear any active tag set to account `Socket` traffic originating from the current thread.
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#clearThreadStatsTag()>
pub fn TrafficStats::clear_thread_stats_tag() -> Unit {
  m_traffic_stats__clear_thread_stats_tag.invoke_static_void_0()
}

///|
let m_traffic_stats__clear_thread_stats_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"clearThreadStatsUid", b"()V", true,
)

///|
/// Clear any active UID set to account `Socket` traffic originating from the current thread.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#clearThreadStatsUid()>
pub fn TrafficStats::clear_thread_stats_uid() -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_traffic_stats__clear_thread_stats_uid.invoke_static_void_0()
}

///|
pub fn TrafficStats::clear_thread_stats_uid_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_traffic_stats__get_and_set_thread_stats_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"getAndSetThreadStatsTag", b"(I)I", true,
)

///|
/// Set active tag to use when accounting `Socket` traffic originating from the current thread.
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#getAndSetThreadStatsTag(int)>
pub fn TrafficStats::get_and_set_thread_stats_tag(tag : Int32) -> Int32 {
  let args = m_traffic_stats__get_and_set_thread_stats_tag.borrow_args(1)
  args.set_i32(0, tag)
  let value = m_traffic_stats__get_and_set_thread_stats_tag.invoke_static_i32(
    args,
  )
  m_traffic_stats__get_and_set_thread_stats_tag.release_args()
  value
}

///|
let m_traffic_stats__get_rx_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"getRxBytes", b"(Ljava/lang/String;)J", true,
)

///|
/// Return the number of bytes received on the specified interface since the interface was created.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#getRxBytes(java.lang.String)>
pub fn TrafficStats::get_rx_bytes(
  iface : String,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_traffic_stats__get_rx_bytes.borrow_args(1)
  args.set_string(0, iface)
  let value = m_traffic_stats__get_rx_bytes.invoke_static_i64(args)
  args.drop_locals()
  m_traffic_stats__get_rx_bytes.release_args()
  value
}

///|
pub fn TrafficStats::get_rx_bytes_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_traffic_stats__get_rx_packets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"getRxPackets", b"(Ljava/lang/String;)J", true,
)

///|
/// Return the number of packets received on the specified interface since the interface was created.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#getRxPackets(java.lang.String)>
pub fn TrafficStats::get_rx_packets(
  iface : String,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_traffic_stats__get_rx_packets.borrow_args(1)
  args.set_string(0, iface)
  let value = m_traffic_stats__get_rx_packets.invoke_static_i64(args)
  args.drop_locals()
  m_traffic_stats__get_rx_packets.release_args()
  value
}

///|
pub fn TrafficStats::get_rx_packets_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_traffic_stats__get_tx_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"getTxBytes", b"(Ljava/lang/String;)J", true,
)

///|
/// Return the number of bytes transmitted on the specified interface since the interface was created.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#getTxBytes(java.lang.String)>
pub fn TrafficStats::get_tx_bytes(
  iface : String,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_traffic_stats__get_tx_bytes.borrow_args(1)
  args.set_string(0, iface)
  let value = m_traffic_stats__get_tx_bytes.invoke_static_i64(args)
  args.drop_locals()
  m_traffic_stats__get_tx_bytes.release_args()
  value
}

///|
pub fn TrafficStats::get_tx_bytes_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_traffic_stats__get_tx_packets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"getTxPackets", b"(Ljava/lang/String;)J", true,
)

///|
/// Return the number of packets transmitted on the specified interface since the interface was created.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#getTxPackets(java.lang.String)>
pub fn TrafficStats::get_tx_packets(
  iface : String,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_traffic_stats__get_tx_packets.borrow_args(1)
  args.set_string(0, iface)
  let value = m_traffic_stats__get_tx_packets.invoke_static_i64(args)
  args.drop_locals()
  m_traffic_stats__get_tx_packets.release_args()
  value
}

///|
pub fn TrafficStats::get_tx_packets_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_traffic_stats__get_uid_rx_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"getUidRxBytes", b"(I)J", true,
)

///|
/// Return number of bytes received by the given UID since device boot.
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#getUidRxBytes(int)>
pub fn TrafficStats::get_uid_rx_bytes(uid : Int32) -> Int64 {
  let args = m_traffic_stats__get_uid_rx_bytes.borrow_args(1)
  args.set_i32(0, uid)
  let value = m_traffic_stats__get_uid_rx_bytes.invoke_static_i64(args)
  m_traffic_stats__get_uid_rx_bytes.release_args()
  value
}

///|
let m_traffic_stats__get_uid_rx_packets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"getUidRxPackets", b"(I)J", true,
)

///|
/// Return number of packets received by the given UID since device boot.
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#getUidRxPackets(int)>
pub fn TrafficStats::get_uid_rx_packets(uid : Int32) -> Int64 {
  let args = m_traffic_stats__get_uid_rx_packets.borrow_args(1)
  args.set_i32(0, uid)
  let value = m_traffic_stats__get_uid_rx_packets.invoke_static_i64(args)
  m_traffic_stats__get_uid_rx_packets.release_args()
  value
}

///|
let m_traffic_stats__get_uid_tcp_rx_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"getUidTcpRxBytes", b"(I)J", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#getUidTcpRxBytes(int)>
pub fn TrafficStats::get_uid_tcp_rx_bytes(uid : Int32) -> Int64 {
  let args = m_traffic_stats__get_uid_tcp_rx_bytes.borrow_args(1)
  args.set_i32(0, uid)
  let value = m_traffic_stats__get_uid_tcp_rx_bytes.invoke_static_i64(args)
  m_traffic_stats__get_uid_tcp_rx_bytes.release_args()
  value
}

///|
let m_traffic_stats__get_uid_tcp_rx_segments : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"getUidTcpRxSegments", b"(I)J", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#getUidTcpRxSegments(int)>
pub fn TrafficStats::get_uid_tcp_rx_segments(uid : Int32) -> Int64 {
  let args = m_traffic_stats__get_uid_tcp_rx_segments.borrow_args(1)
  args.set_i32(0, uid)
  let value = m_traffic_stats__get_uid_tcp_rx_segments.invoke_static_i64(args)
  m_traffic_stats__get_uid_tcp_rx_segments.release_args()
  value
}

///|
let m_traffic_stats__get_uid_tcp_tx_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"getUidTcpTxBytes", b"(I)J", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#getUidTcpTxBytes(int)>
pub fn TrafficStats::get_uid_tcp_tx_bytes(uid : Int32) -> Int64 {
  let args = m_traffic_stats__get_uid_tcp_tx_bytes.borrow_args(1)
  args.set_i32(0, uid)
  let value = m_traffic_stats__get_uid_tcp_tx_bytes.invoke_static_i64(args)
  m_traffic_stats__get_uid_tcp_tx_bytes.release_args()
  value
}

///|
let m_traffic_stats__get_uid_tcp_tx_segments : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"getUidTcpTxSegments", b"(I)J", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#getUidTcpTxSegments(int)>
pub fn TrafficStats::get_uid_tcp_tx_segments(uid : Int32) -> Int64 {
  let args = m_traffic_stats__get_uid_tcp_tx_segments.borrow_args(1)
  args.set_i32(0, uid)
  let value = m_traffic_stats__get_uid_tcp_tx_segments.invoke_static_i64(args)
  m_traffic_stats__get_uid_tcp_tx_segments.release_args()
  value
}

///|
let m_traffic_stats__get_uid_tx_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"getUidTxBytes", b"(I)J", true,
)

///|
/// Return number of bytes transmitted by the given UID since device boot.
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#getUidTxBytes(int)>
pub fn TrafficStats::get_uid_tx_bytes(uid : Int32) -> Int64 {
  let args = m_traffic_stats__get_uid_tx_bytes.borrow_args(1)
  args.set_i32(0, uid)
  let value = m_traffic_stats__get_uid_tx_bytes.invoke_static_i64(args)
  m_traffic_stats__get_uid_tx_bytes.release_args()
  value
}

///|
let m_traffic_stats__get_uid_tx_packets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"getUidTxPackets", b"(I)J", true,
)

///|
/// Return number of packets transmitted by the given UID since device boot.
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#getUidTxPackets(int)>
pub fn TrafficStats::get_uid_tx_packets(uid : Int32) -> Int64 {
  let args = m_traffic_stats__get_uid_tx_packets.borrow_args(1)
  args.set_i32(0, uid)
  let value = m_traffic_stats__get_uid_tx_packets.invoke_static_i64(args)
  m_traffic_stats__get_uid_tx_packets.release_args()
  value
}

///|
let m_traffic_stats__get_uid_udp_rx_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"getUidUdpRxBytes", b"(I)J", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#getUidUdpRxBytes(int)>
pub fn TrafficStats::get_uid_udp_rx_bytes(uid : Int32) -> Int64 {
  let args = m_traffic_stats__get_uid_udp_rx_bytes.borrow_args(1)
  args.set_i32(0, uid)
  let value = m_traffic_stats__get_uid_udp_rx_bytes.invoke_static_i64(args)
  m_traffic_stats__get_uid_udp_rx_bytes.release_args()
  value
}

///|
let m_traffic_stats__get_uid_udp_rx_packets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"getUidUdpRxPackets", b"(I)J", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#getUidUdpRxPackets(int)>
pub fn TrafficStats::get_uid_udp_rx_packets(uid : Int32) -> Int64 {
  let args = m_traffic_stats__get_uid_udp_rx_packets.borrow_args(1)
  args.set_i32(0, uid)
  let value = m_traffic_stats__get_uid_udp_rx_packets.invoke_static_i64(args)
  m_traffic_stats__get_uid_udp_rx_packets.release_args()
  value
}

///|
let m_traffic_stats__get_uid_udp_tx_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"getUidUdpTxBytes", b"(I)J", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#getUidUdpTxBytes(int)>
pub fn TrafficStats::get_uid_udp_tx_bytes(uid : Int32) -> Int64 {
  let args = m_traffic_stats__get_uid_udp_tx_bytes.borrow_args(1)
  args.set_i32(0, uid)
  let value = m_traffic_stats__get_uid_udp_tx_bytes.invoke_static_i64(args)
  m_traffic_stats__get_uid_udp_tx_bytes.release_args()
  value
}

///|
let m_traffic_stats__get_uid_udp_tx_packets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"getUidUdpTxPackets", b"(I)J", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#getUidUdpTxPackets(int)>
pub fn TrafficStats::get_uid_udp_tx_packets(uid : Int32) -> Int64 {
  let args = m_traffic_stats__get_uid_udp_tx_packets.borrow_args(1)
  args.set_i32(0, uid)
  let value = m_traffic_stats__get_uid_udp_tx_packets.invoke_static_i64(args)
  m_traffic_stats__get_uid_udp_tx_packets.release_args()
  value
}

///|
let m_traffic_stats__increment_operation_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"incrementOperationCount", b"(I)V", true,
)

///|
/// Increment count of network operations performed under the accounting tag currently active on the calling thread.
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#incrementOperationCount(int)>
pub fn TrafficStats::increment_operation_count(operation_count : Int32) -> Unit {
  m_traffic_stats__increment_operation_count.invoke_static_void_i32(
    operation_count,
  )
}

///|
let m_traffic_stats__increment_operation_count_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"incrementOperationCount", b"(II)V", true,
)

///|
/// Increment count of network operations performed under the given accounting tag.
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#incrementOperationCount(int,%20int)>
pub fn TrafficStats::increment_operation_count_int(
  tag : Int32,
  operation_count : Int32,
) -> Unit {
  let args = m_traffic_stats__increment_operation_count_int.borrow_args(2)
  args.set_i32(0, tag)
  args.set_i32(1, operation_count)
  m_traffic_stats__increment_operation_count_int.invoke_static_void(args)
  m_traffic_stats__increment_operation_count_int.release_args()
}

///|
let m_traffic_stats__mobile_rx_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"getMobileRxBytes", b"()J", true,
)

///|
/// Return number of bytes received across mobile networks since device boot.
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#getMobileRxBytes()>
pub fn TrafficStats::mobile_rx_bytes() -> Int64 {
  let value = m_traffic_stats__mobile_rx_bytes.invoke_static_i64_0()
  value
}

///|
let m_traffic_stats__mobile_rx_packets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"getMobileRxPackets", b"()J", true,
)

///|
/// Return number of packets received across mobile networks since device boot.
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#getMobileRxPackets()>
pub fn TrafficStats::mobile_rx_packets() -> Int64 {
  let value = m_traffic_stats__mobile_rx_packets.invoke_static_i64_0()
  value
}

///|
let m_traffic_stats__mobile_tx_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"getMobileTxBytes", b"()J", true,
)

///|
/// Return number of bytes transmitted across mobile networks since device boot.
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#getMobileTxBytes()>
pub fn TrafficStats::mobile_tx_bytes() -> Int64 {
  let value = m_traffic_stats__mobile_tx_bytes.invoke_static_i64_0()
  value
}

///|
let m_traffic_stats__mobile_tx_packets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"getMobileTxPackets", b"()J", true,
)

///|
/// Return number of packets transmitted across mobile networks since device boot.
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#getMobileTxPackets()>
pub fn TrafficStats::mobile_tx_packets() -> Int64 {
  let value = m_traffic_stats__mobile_tx_packets.invoke_static_i64_0()
  value
}

///|
let m_traffic_stats__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#TrafficStats()>
pub fn TrafficStats::new() -> TrafficStats {
  let made = m_traffic_stats__new.invoke_new_0()
  match made {
    Some(obj) => TrafficStats::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TrafficStats::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_traffic_stats__set_thread_stats_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"setThreadStatsTag", b"(I)V", true,
)

///|
/// Set active tag to use when accounting `Socket` traffic originating from the current thread.
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#setThreadStatsTag(int)>
pub fn TrafficStats::set_thread_stats_tag(tag : Int32) -> Unit {
  m_traffic_stats__set_thread_stats_tag.invoke_static_void_i32(tag)
}

///|
let m_traffic_stats__set_thread_stats_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"setThreadStatsUid", b"(I)V", true,
)

///|
/// Set specific UID to use when accounting `Socket` traffic originating from the current thread.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#setThreadStatsUid(int)>
pub fn TrafficStats::set_thread_stats_uid(
  uid : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_traffic_stats__set_thread_stats_uid.invoke_static_void_i32(uid)
}

///|
pub fn TrafficStats::set_thread_stats_uid_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_traffic_stats__tag_datagram_socket : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"tagDatagramSocket", b"(Ljava/net/DatagramSocket;)V",
  true,
)

///|
/// Tag the given `DatagramSocket` with any statistics parameters active for the current thread.
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#tagDatagramSocket(java.net.DatagramSocket)>
pub fn[T : @JavaNet.IsDatagramSocket] TrafficStats::tag_datagram_socket(
  socket : T,
) -> Unit raise @JniRuntime.JniError {
  m_traffic_stats__tag_datagram_socket.invoke_static_void_obj(
    socket.as_datagram_socket().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_traffic_stats__tag_file_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"tagFileDescriptor", b"(Ljava/io/FileDescriptor;)V",
  true,
)

///|
/// Tag the given `FileDescriptor` socket with any statistics parameters active for the current thread.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#tagFileDescriptor(java.io.FileDescriptor)>
pub fn[T : @JavaIo.IsFileDescriptor] TrafficStats::tag_file_descriptor(
  fd : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_traffic_stats__tag_file_descriptor.invoke_static_void_obj(
    fd.as_file_descriptor().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
pub fn TrafficStats::tag_file_descriptor_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_traffic_stats__tag_socket : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"tagSocket", b"(Ljava/net/Socket;)V", true,
)

///|
/// Tag the given `Socket` with any statistics parameters active for the current thread.
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#tagSocket(java.net.Socket)>
pub fn[T : @JavaNet.IsSocket] TrafficStats::tag_socket(
  socket : T,
) -> Unit raise @JniRuntime.JniError {
  m_traffic_stats__tag_socket.invoke_static_void_obj(
    socket.as_socket().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_traffic_stats__thread_stats_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"getThreadStatsTag", b"()I", true,
)

///|
/// Get the active tag used when accounting `Socket` traffic originating from the current thread.
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#getThreadStatsTag()>
pub fn TrafficStats::thread_stats_tag() -> Int32 {
  let value = m_traffic_stats__thread_stats_tag.invoke_static_i32_0()
  value
}

///|
let m_traffic_stats__thread_stats_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"getThreadStatsUid", b"()I", true,
)

///|
/// Get the active UID used when accounting `Socket` traffic originating from the current thread.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#getThreadStatsUid()>
pub fn TrafficStats::thread_stats_uid() -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_traffic_stats__thread_stats_uid.invoke_static_i32_0()
  value
}

///|
pub fn TrafficStats::thread_stats_uid_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_traffic_stats__total_rx_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"getTotalRxBytes", b"()J", true,
)

///|
/// Return number of bytes received since device boot.
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#getTotalRxBytes()>
pub fn TrafficStats::total_rx_bytes() -> Int64 {
  let value = m_traffic_stats__total_rx_bytes.invoke_static_i64_0()
  value
}

///|
let m_traffic_stats__total_rx_packets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"getTotalRxPackets", b"()J", true,
)

///|
/// Return number of packets received since device boot.
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#getTotalRxPackets()>
pub fn TrafficStats::total_rx_packets() -> Int64 {
  let value = m_traffic_stats__total_rx_packets.invoke_static_i64_0()
  value
}

///|
let m_traffic_stats__total_tx_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"getTotalTxBytes", b"()J", true,
)

///|
/// Return number of bytes transmitted since device boot.
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#getTotalTxBytes()>
pub fn TrafficStats::total_tx_bytes() -> Int64 {
  let value = m_traffic_stats__total_tx_bytes.invoke_static_i64_0()
  value
}

///|
let m_traffic_stats__total_tx_packets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"getTotalTxPackets", b"()J", true,
)

///|
/// Return number of packets transmitted since device boot.
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#getTotalTxPackets()>
pub fn TrafficStats::total_tx_packets() -> Int64 {
  let value = m_traffic_stats__total_tx_packets.invoke_static_i64_0()
  value
}

///|
let m_traffic_stats__untag_datagram_socket : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"untagDatagramSocket", b"(Ljava/net/DatagramSocket;)V",
  true,
)

///|
/// Remove any statistics parameters from the given `DatagramSocket`.
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#untagDatagramSocket(java.net.DatagramSocket)>
pub fn[T : @JavaNet.IsDatagramSocket] TrafficStats::untag_datagram_socket(
  socket : T,
) -> Unit raise @JniRuntime.JniError {
  m_traffic_stats__untag_datagram_socket.invoke_static_void_obj(
    socket.as_datagram_socket().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_traffic_stats__untag_file_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"untagFileDescriptor", b"(Ljava/io/FileDescriptor;)V",
  true,
)

///|
/// Remove any statistics parameters from the given `FileDescriptor` socket.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#untagFileDescriptor(java.io.FileDescriptor)>
pub fn[T : @JavaIo.IsFileDescriptor] TrafficStats::untag_file_descriptor(
  fd : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_traffic_stats__untag_file_descriptor.invoke_static_void_obj(
    fd.as_file_descriptor().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
pub fn TrafficStats::untag_file_descriptor_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_traffic_stats__untag_socket : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TrafficStats", b"untagSocket", b"(Ljava/net/Socket;)V", true,
)

///|
/// Remove any statistics parameters from the given `Socket`.
/// Docs: <https://developer.android.com/reference/android/net/TrafficStats#untagSocket(java.net.Socket)>
pub fn[T : @JavaNet.IsSocket] TrafficStats::untag_socket(
  socket : T,
) -> Unit raise @JniRuntime.JniError {
  m_traffic_stats__untag_socket.invoke_static_void_obj(
    socket.as_socket().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] TrafficStats::cast(obj : T) -> TrafficStats? {
  @JniRuntime.cast(obj.as_jobject())
}
