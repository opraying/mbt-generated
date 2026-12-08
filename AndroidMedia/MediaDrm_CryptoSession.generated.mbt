///|
/// In addition to supporting decryption of DASH Common Encrypted Media, the MediaDrm APIs provide the ability to securely deliver session keys from an operator's session key server to
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.CryptoSession>
/// java: android.media.MediaDrm$CryptoSession
pub struct MediaDrm_CryptoSession(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaDrm_CryptoSession with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaDrm_CryptoSession with fn from_jobject(
  obj,
) {
  MediaDrm_CryptoSession(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaDrm_CryptoSession with fn static_class_name() {
  Some(b"android/media/MediaDrm$CryptoSession")
}

///|
pub impl Eq for MediaDrm_CryptoSession with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaDrm_CryptoSession with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaDrm_CryptoSession with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaDrm_CryptoSession with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaDrm_CryptoSession with Eq::{equal, not_equal}

///|
pub extend MediaDrm_CryptoSession with Hash::{hash_combine, hash}

///|
pub extend MediaDrm_CryptoSession with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaDrm_CryptoSession with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaDrm_CryptoSession",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaDrm_CryptoSession with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaDrm_CryptoSession {
  fn as_media_drm_crypto_session(Self) -> MediaDrm_CryptoSession
}

///|
pub impl IsMediaDrm_CryptoSession for MediaDrm_CryptoSession with fn as_media_drm_crypto_session(
  self,
) {
  self
}

///|
pub extend MediaDrm_CryptoSession with IsMediaDrm_CryptoSession::{
  as_media_drm_crypto_session,
}

///|
pub impl @JavaLang.IsObject for MediaDrm_CryptoSession with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaDrm_CryptoSession with @JavaLang.IsObject::{as_object}

///|
let m_media_drm_crypto_session__decrypt : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrm$CryptoSession", b"decrypt", b"([B[B[B)[B", false,
)

///|
/// Decrypt data using the CryptoSessions's cipher algorithm
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.CryptoSession#decrypt(byte[],%20byte[],%20byte[])>
pub fn MediaDrm_CryptoSession::decrypt(
  self : MediaDrm_CryptoSession,
  keyid : @JniRuntime.JByteArray,
  input : @JniRuntime.JByteArray,
  iv : @JniRuntime.JByteArray,
) -> @JniRuntime.JByteArray {
  let args = m_media_drm_crypto_session__decrypt.borrow_args(3)
  let held0 = keyid.as_jobject()
  args.set_obj(0, held0)
  let held1 = input.as_jobject()
  args.set_obj(1, held1)
  let held2 = iv.as_jobject()
  args.set_obj(2, held2)
  let value = m_media_drm_crypto_session__decrypt.invoke_obj(self.0, args)
  m_media_drm_crypto_session__decrypt.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
let m_media_drm_crypto_session__encrypt : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrm$CryptoSession", b"encrypt", b"([B[B[B)[B", false,
)

///|
/// Encrypt data using the CryptoSession's cipher algorithm
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.CryptoSession#encrypt(byte[],%20byte[],%20byte[])>
pub fn MediaDrm_CryptoSession::encrypt(
  self : MediaDrm_CryptoSession,
  keyid : @JniRuntime.JByteArray,
  input : @JniRuntime.JByteArray,
  iv : @JniRuntime.JByteArray,
) -> @JniRuntime.JByteArray {
  let args = m_media_drm_crypto_session__encrypt.borrow_args(3)
  let held0 = keyid.as_jobject()
  args.set_obj(0, held0)
  let held1 = input.as_jobject()
  args.set_obj(1, held1)
  let held2 = iv.as_jobject()
  args.set_obj(2, held2)
  let value = m_media_drm_crypto_session__encrypt.invoke_obj(self.0, args)
  m_media_drm_crypto_session__encrypt.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
let m_media_drm_crypto_session__sign : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrm$CryptoSession", b"sign", b"([B[B)[B", false,
)

///|
/// Sign data using the CryptoSessions's mac algorithm.
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.CryptoSession#sign(byte[],%20byte[])>
pub fn MediaDrm_CryptoSession::sign(
  self : MediaDrm_CryptoSession,
  keyid : @JniRuntime.JByteArray,
  message : @JniRuntime.JByteArray,
) -> @JniRuntime.JByteArray {
  let value = m_media_drm_crypto_session__sign.invoke_obj_obj_obj(
    self.0,
    keyid.as_jobject(),
    message.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
let m_media_drm_crypto_session__verify : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrm$CryptoSession", b"verify", b"([B[B[B)Z", false,
)

///|
/// Verify a signature using the CryptoSessions's mac algorithm.
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.CryptoSession#verify(byte[],%20byte[],%20byte[])>
pub fn MediaDrm_CryptoSession::verify(
  self : MediaDrm_CryptoSession,
  keyid : @JniRuntime.JByteArray,
  message : @JniRuntime.JByteArray,
  signature : @JniRuntime.JByteArray,
) -> Bool {
  let args = m_media_drm_crypto_session__verify.borrow_args(3)
  let held0 = keyid.as_jobject()
  args.set_obj(0, held0)
  let held1 = message.as_jobject()
  args.set_obj(1, held1)
  let held2 = signature.as_jobject()
  args.set_obj(2, held2)
  let value = m_media_drm_crypto_session__verify.invoke_bool(self.0, args)
  m_media_drm_crypto_session__verify.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaDrm_CryptoSession::cast(
  obj : T,
) -> MediaDrm_CryptoSession? {
  @JniRuntime.cast(obj.as_jobject())
}
