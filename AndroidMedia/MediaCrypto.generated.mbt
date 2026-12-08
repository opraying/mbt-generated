///|
/// MediaCrypto class can be used in conjunction with `android.media.MediaCodec` to decode encrypted media data.
/// Docs: <https://developer.android.com/reference/android/media/MediaCrypto>
/// java: android.media.MediaCrypto
pub struct MediaCrypto(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaCrypto with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaCrypto with fn from_jobject(obj) {
  MediaCrypto(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaCrypto with fn static_class_name() {
  Some(b"android/media/MediaCrypto")
}

///|
pub impl Eq for MediaCrypto with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaCrypto with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaCrypto with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaCrypto with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaCrypto with Eq::{equal, not_equal}

///|
pub extend MediaCrypto with Hash::{hash_combine, hash}

///|
pub extend MediaCrypto with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaCrypto with fn to_repr(self) {
  @debug.Repr::opaque_("MediaCrypto", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MediaCrypto with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaCrypto {
  fn as_media_crypto(Self) -> MediaCrypto
}

///|
pub impl IsMediaCrypto for MediaCrypto with fn as_media_crypto(self) {
  self
}

///|
pub extend MediaCrypto with IsMediaCrypto::{as_media_crypto}

///|
pub impl @JavaLang.IsObject for MediaCrypto with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaCrypto with @JavaLang.IsObject::{as_object}

///|
let m_media_crypto__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCrypto", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCrypto#finalize()>
pub fn MediaCrypto::finalize(self : MediaCrypto) -> Unit {
  m_media_crypto__finalize.invoke_void_0(self.0)
}

///|
let m_media_crypto__is_crypto_scheme_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCrypto", b"isCryptoSchemeSupported", b"(Ljava/util/UUID;)Z",
  true,
)

///|
/// Query if the given scheme identified by its UUID is supported on this device.
/// Docs: <https://developer.android.com/reference/android/media/MediaCrypto#isCryptoSchemeSupported(java.util.UUID)>
pub fn[T : @JavaUtil.IsUUID] MediaCrypto::is_crypto_scheme_supported(
  uuid : T,
) -> Bool {
  let value = m_media_crypto__is_crypto_scheme_supported.invoke_static_bool_obj(
    uuid.as_uuid().as_jobject(),
  )
  value
}

///|
let m_media_crypto__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCrypto", b"<init>", b"(Ljava/util/UUID;[B)V", false,
)

///|
/// Instantiate a MediaCrypto object and associate it with a MediaDrm session
/// Docs: <https://developer.android.com/reference/android/media/MediaCrypto#MediaCrypto(java.util.UUID,%20byte[])>
pub fn[T : @JavaUtil.IsUUID] MediaCrypto::new(
  uuid : T,
  session_id : @JniRuntime.JByteArray,
) -> MediaCrypto raise @JniRuntime.JniError {
  let args = m_media_crypto__new.borrow_args(2)
  let held0 = uuid.as_uuid().as_jobject()
  args.set_obj(0, held0)
  let held1 = session_id.as_jobject()
  args.set_obj(1, held1)
  let made = m_media_crypto__new.invoke_new(args)
  m_media_crypto__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => MediaCrypto::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_media_crypto__release : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCrypto", b"release", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCrypto#release()>
pub fn MediaCrypto::release(self : MediaCrypto) -> Unit {
  m_media_crypto__release.invoke_void_0(self.0)
}

///|
let m_media_crypto__requires_secure_decoder_component : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCrypto", b"requiresSecureDecoderComponent", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Query if the crypto scheme requires the use of a secure decoder to decode data of the given mime type.
/// Docs: <https://developer.android.com/reference/android/media/MediaCrypto#requiresSecureDecoderComponent(java.lang.String)>
pub fn MediaCrypto::requires_secure_decoder_component(
  self : MediaCrypto,
  mime : String,
) -> Bool {
  let args = m_media_crypto__requires_secure_decoder_component.borrow_args(1)
  args.set_string(0, mime)
  let value = m_media_crypto__requires_secure_decoder_component.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_media_crypto__requires_secure_decoder_component.release_args()
  value
}

///|
let m_media_crypto__set_media_drm_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCrypto", b"setMediaDrmSession", b"([B)V", false,
)

///|
/// Associate a new MediaDrm session with this MediaCrypto instance.
/// Docs: <https://developer.android.com/reference/android/media/MediaCrypto#setMediaDrmSession(byte[])>
pub fn MediaCrypto::set_media_drm_session(
  self : MediaCrypto,
  session_id : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  m_media_crypto__set_media_drm_session.invoke_void_obj(
    self.0,
    session_id.as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaCrypto::cast(obj : T) -> MediaCrypto? {
  @JniRuntime.cast(obj.as_jobject())
}
