///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngineResult>
/// java: javax.net.ssl.SSLEngineResult
pub struct SSLEngineResult(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SSLEngineResult with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SSLEngineResult with fn from_jobject(obj) {
  SSLEngineResult(obj)
}

///|
pub impl @JniRuntime.JavaObject for SSLEngineResult with fn static_class_name() {
  Some(b"javax/net/ssl/SSLEngineResult")
}

///|
pub impl Eq for SSLEngineResult with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SSLEngineResult with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SSLEngineResult with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SSLEngineResult with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SSLEngineResult with Eq::{equal, not_equal}

///|
pub extend SSLEngineResult with Hash::{hash_combine, hash}

///|
pub extend SSLEngineResult with Show::{output, to_string}

///|
pub impl @debug.Debug for SSLEngineResult with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SSLEngineResult",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SSLEngineResult with @debug.Debug::{to_repr}

///|
pub(open) trait IsSSLEngineResult {
  fn as_ssl_engine_result(Self) -> SSLEngineResult
}

///|
pub impl IsSSLEngineResult for SSLEngineResult with fn as_ssl_engine_result(
  self,
) {
  self
}

///|
pub extend SSLEngineResult with IsSSLEngineResult::{as_ssl_engine_result}

///|
pub impl @JavaLang.IsObject for SSLEngineResult with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SSLEngineResult with @JavaLang.IsObject::{as_object}

///|
let m_ssl_engine_result__bytes_consumed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngineResult", b"bytesConsumed", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngineResult#bytesConsumed()>
pub fn SSLEngineResult::bytes_consumed(self : SSLEngineResult) -> Int32 {
  let value = m_ssl_engine_result__bytes_consumed.invoke_i32_0(self.0)
  value
}

///|
let m_ssl_engine_result__bytes_produced : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngineResult", b"bytesProduced", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngineResult#bytesProduced()>
pub fn SSLEngineResult::bytes_produced(self : SSLEngineResult) -> Int32 {
  let value = m_ssl_engine_result__bytes_produced.invoke_i32_0(self.0)
  value
}

///|
let m_ssl_engine_result__handshake_status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngineResult", b"getHandshakeStatus", b"()Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngineResult#getHandshakeStatus()>
pub fn SSLEngineResult::handshake_status(
  self : SSLEngineResult,
) -> SSLEngineResult_HandshakeStatus? {
  let value = m_ssl_engine_result__handshake_status.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SSLEngineResult_HandshakeStatus::from_jobject(obj))
  }
}

///|
let m_ssl_engine_result__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngineResult", b"<init>", b"(Ljavax/net/ssl/SSLEngineResult$Status;Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngineResult#SSLEngineResult(javax.net.ssl.SSLEngineResult.Status,%20javax.net.ssl.SSLEngineResult.HandshakeStatus,%20int,%20int)>
pub fn[T0 : IsSSLEngineResult_Status, T1 : IsSSLEngineResult_HandshakeStatus] SSLEngineResult::new(
  status : T0,
  handshake_status : T1,
  bytes_consumed : Int32,
  bytes_produced : Int32,
) -> SSLEngineResult {
  let args = m_ssl_engine_result__new.borrow_args(4)
  let held0 = status.as_ssl_engine_result_status().as_jobject()
  args.set_obj(0, held0)
  let held1 = handshake_status
    .as_ssl_engine_result_handshake_status()
    .as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, bytes_consumed)
  args.set_i32(3, bytes_produced)
  let made = m_ssl_engine_result__new.invoke_new(args)
  m_ssl_engine_result__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SSLEngineResult::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SSLEngineResult::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_ssl_engine_result__status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngineResult", b"getStatus", b"()Ljavax/net/ssl/SSLEngineResult$Status;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngineResult#getStatus()>
pub fn SSLEngineResult::status(
  self : SSLEngineResult,
) -> SSLEngineResult_Status? {
  let value = m_ssl_engine_result__status.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SSLEngineResult_Status::from_jobject(obj))
  }
}

///|
let m_ssl_engine_result__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngineResult", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngineResult#toString()>
pub fn SSLEngineResult::to_string_(self : SSLEngineResult) -> String? {
  let value = m_ssl_engine_result__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SSLEngineResult::cast(
  obj : T,
) -> SSLEngineResult? {
  @JniRuntime.cast(obj.as_jobject())
}
