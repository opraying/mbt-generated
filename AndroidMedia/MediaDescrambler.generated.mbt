///|
/// MediaDescrambler class can be used in conjunction with `android.media.MediaCodec` and `android.media.MediaExtractor` to decode media data scrambled by conditional access (CA) systems
/// Docs: <https://developer.android.com/reference/android/media/MediaDescrambler>
/// java: android.media.MediaDescrambler
pub struct MediaDescrambler(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaDescrambler with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaDescrambler with fn from_jobject(obj) {
  MediaDescrambler(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaDescrambler with fn static_class_name() {
  Some(b"android/media/MediaDescrambler")
}

///|
pub impl Eq for MediaDescrambler with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaDescrambler with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaDescrambler with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaDescrambler with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaDescrambler with Eq::{equal, not_equal}

///|
pub extend MediaDescrambler with Hash::{hash_combine, hash}

///|
pub extend MediaDescrambler with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaDescrambler with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaDescrambler",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaDescrambler with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaDescrambler {
  fn as_media_descrambler(Self) -> MediaDescrambler
}

///|
pub impl IsMediaDescrambler for MediaDescrambler with fn as_media_descrambler(
  self,
) {
  self
}

///|
pub extend MediaDescrambler with IsMediaDescrambler::{as_media_descrambler}

///|
pub impl @JavaLang.IsAutoCloseable for MediaDescrambler with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend MediaDescrambler with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for MediaDescrambler with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaDescrambler with @JavaLang.IsObject::{as_object}

///|
let f_media_descrambler__scramble_control_even_key : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaDescrambler", b"SCRAMBLE_CONTROL_EVEN_KEY", b"B", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDescrambler#SCRAMBLE_CONTROL_EVEN_KEY>
pub fn MediaDescrambler::get_scramble_control_even_key() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  f_media_descrambler__scramble_control_even_key.get_static_byte()
}

///|
pub fn MediaDescrambler::scramble_control_even_key_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_media_descrambler__scramble_control_odd_key : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaDescrambler", b"SCRAMBLE_CONTROL_ODD_KEY", b"B", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDescrambler#SCRAMBLE_CONTROL_ODD_KEY>
pub fn MediaDescrambler::get_scramble_control_odd_key() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  f_media_descrambler__scramble_control_odd_key.get_static_byte()
}

///|
pub fn MediaDescrambler::scramble_control_odd_key_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_media_descrambler__scramble_control_reserved : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaDescrambler", b"SCRAMBLE_CONTROL_RESERVED", b"B", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDescrambler#SCRAMBLE_CONTROL_RESERVED>
pub fn MediaDescrambler::get_scramble_control_reserved() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  f_media_descrambler__scramble_control_reserved.get_static_byte()
}

///|
pub fn MediaDescrambler::scramble_control_reserved_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_media_descrambler__scramble_control_unscrambled : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaDescrambler", b"SCRAMBLE_CONTROL_UNSCRAMBLED", b"B", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDescrambler#SCRAMBLE_CONTROL_UNSCRAMBLED>
pub fn MediaDescrambler::get_scramble_control_unscrambled() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  f_media_descrambler__scramble_control_unscrambled.get_static_byte()
}

///|
pub fn MediaDescrambler::scramble_control_unscrambled_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_media_descrambler__scramble_flag_pes_header : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaDescrambler", b"SCRAMBLE_FLAG_PES_HEADER", b"B", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDescrambler#SCRAMBLE_FLAG_PES_HEADER>
pub fn MediaDescrambler::get_scramble_flag_pes_header() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  f_media_descrambler__scramble_flag_pes_header.get_static_byte()
}

///|
pub fn MediaDescrambler::scramble_flag_pes_header_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_descrambler__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDescrambler", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDescrambler#close()>
pub fn MediaDescrambler::close(self : MediaDescrambler) -> Unit {
  m_media_descrambler__close.invoke_void_0(self.0)
}

///|
let m_media_descrambler__descramble : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDescrambler", b"descramble", b"(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$CryptoInfo;)I",
  false,
)

///|
/// Descramble a ByteBuffer of data described by a `android.media.MediaCodec.CryptoInfo` structure.
/// Docs: <https://developer.android.com/reference/android/media/MediaDescrambler#descramble(java.nio.ByteBuffer,%20java.nio.ByteBuffer,%20android.media.MediaCodec.CryptoInfo)>
pub fn[
  T0 : @JavaNio.IsByteBuffer,
  T1 : @JavaNio.IsByteBuffer,
  T2 : IsMediaCodec_CryptoInfo,
] MediaDescrambler::descramble(
  self : MediaDescrambler,
  src_buf : T0,
  dst_buf : T1,
  crypto_info : T2,
) -> Int32 {
  let args = m_media_descrambler__descramble.borrow_args(3)
  let held0 = src_buf.as_byte_buffer().as_jobject()
  args.set_obj(0, held0)
  let held1 = dst_buf.as_byte_buffer().as_jobject()
  args.set_obj(1, held1)
  let held2 = crypto_info.as_media_codec_crypto_info().as_jobject()
  args.set_obj(2, held2)
  let value = m_media_descrambler__descramble.invoke_i32(self.0, args)
  m_media_descrambler__descramble.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_media_descrambler__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDescrambler", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDescrambler#finalize()>
pub fn MediaDescrambler::finalize(self : MediaDescrambler) -> Unit {
  m_media_descrambler__finalize.invoke_void_0(self.0)
}

///|
let m_media_descrambler__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDescrambler", b"<init>", b"(I)V", false,
)

///|
/// Instantiate a MediaDescrambler.
/// Docs: <https://developer.android.com/reference/android/media/MediaDescrambler#MediaDescrambler(int)>
pub fn MediaDescrambler::new(
  ca_system_id : Int32,
) -> MediaDescrambler raise @JniRuntime.JniError {
  let made = m_media_descrambler__new.invoke_new_i32(ca_system_id)
  match made {
    Some(obj) => MediaDescrambler::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_media_descrambler__requires_secure_decoder_component : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDescrambler", b"requiresSecureDecoderComponent", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Query if the scrambling scheme requires the use of a secure decoder to decode data of the given mime type.
/// Docs: <https://developer.android.com/reference/android/media/MediaDescrambler#requiresSecureDecoderComponent(java.lang.String)>
pub fn MediaDescrambler::requires_secure_decoder_component(
  self : MediaDescrambler,
  mime : String,
) -> Bool {
  let args = m_media_descrambler__requires_secure_decoder_component.borrow_args(
    1,
  )
  args.set_string(0, mime)
  let value = m_media_descrambler__requires_secure_decoder_component.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_media_descrambler__requires_secure_decoder_component.release_args()
  value
}

///|
let m_media_descrambler__set_media_cas_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDescrambler", b"setMediaCasSession", b"(Landroid/media/MediaCas$Session;)V",
  false,
)

///|
/// Associate a MediaCas session with this MediaDescrambler instance.
/// Docs: <https://developer.android.com/reference/android/media/MediaDescrambler#setMediaCasSession(android.media.MediaCas.Session)>
pub fn[T : IsMediaCas_Session] MediaDescrambler::set_media_cas_session(
  self : MediaDescrambler,
  session : T,
) -> Unit {
  m_media_descrambler__set_media_cas_session.invoke_void_obj(
    self.0,
    session.as_media_cas_session().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaDescrambler::cast(
  obj : T,
) -> MediaDescrambler? {
  @JniRuntime.cast(obj.as_jobject())
}
