/// MediaCodec callback interface.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.Callback>
/// java: android.media.MediaCodec$Callback
pub struct MediaCodec_Callback(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for MediaCodec_Callback with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for MediaCodec_Callback with from_jobject(obj) {
  MediaCodec_Callback(obj)
}

pub impl @JniRuntime.JavaObject for MediaCodec_Callback with static_class_name() {
  Some(b"android/media/MediaCodec$Callback")
}

pub impl Eq for MediaCodec_Callback with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for MediaCodec_Callback with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for MediaCodec_Callback with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend MediaCodec_Callback with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend MediaCodec_Callback with Eq::{equal, not_equal}

pub extend MediaCodec_Callback with Hash::{hash_combine, hash}

pub extend MediaCodec_Callback with Show::{output, to_string}

pub impl @debug.Debug for MediaCodec_Callback with to_repr(self) {
  @debug.Repr::opaque_("MediaCodec_Callback", @debug.Repr::literal(self.0.to_string()))
}

pub extend MediaCodec_Callback with @debug.Debug::{to_repr}

pub(open) trait IsMediaCodec_Callback {
  as_media_codec_callback(Self) -> MediaCodec_Callback
}

pub impl IsMediaCodec_Callback for MediaCodec_Callback with as_media_codec_callback(self) {
  self
}

pub extend MediaCodec_Callback with IsMediaCodec_Callback::{as_media_codec_callback}

pub impl @JavaLang.IsObject for MediaCodec_Callback with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend MediaCodec_Callback with @JavaLang.IsObject::{as_object}

let m_media_codec_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaCodec$Callback", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.Callback#Callback()>
pub fn MediaCodec_Callback::new() -> MediaCodec_Callback {
  let made = m_media_codec_callback__new.invoke_new_0()
  match made {
    Some(obj) => MediaCodec_Callback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaCodec_Callback::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_media_codec_callback__on_crypto_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaCodec$Callback", b"onCryptoError", b"(Landroid/media/MediaCodec;Landroid/media/MediaCodec$CryptoException;)V", false)
/// Called only when MediaCodec encountered a crypto(decryption) error when using a decoder configured with CONFIGURE_FLAG_USE_CRYPTO_ASYNC flag along with crypto or descrambler object.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.Callback#onCryptoError(android.media.MediaCodec,%20android.media.MediaCodec.CryptoException)>
pub fn[T0 : IsMediaCodec, T1 : IsMediaCodec_CryptoException] MediaCodec_Callback::on_crypto_error(self : MediaCodec_Callback, codec : T0, e : T1) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_media_codec_callback__on_crypto_error.borrow_args(2)
  let held0 = codec.as_media_codec().as_jobject()
  args.set_obj(0, held0)
  let held1 = e.as_media_codec_crypto_exception().as_jobject()
  args.set_obj(1, held1)
  m_media_codec_callback__on_crypto_error.invoke_void(self.0, args)
  m_media_codec_callback__on_crypto_error.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}
pub fn MediaCodec_Callback::on_crypto_error_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_media_codec_callback__on_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaCodec$Callback", b"onError", b"(Landroid/media/MediaCodec;Landroid/media/MediaCodec$CodecException;)V", false)
/// Called when the MediaCodec encountered an error
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.Callback#onError(android.media.MediaCodec,%20android.media.MediaCodec.CodecException)>
pub fn[T0 : IsMediaCodec, T1 : IsMediaCodec_CodecException] MediaCodec_Callback::on_error(self : MediaCodec_Callback, codec : T0, e : T1) -> Unit {
  let args = m_media_codec_callback__on_error.borrow_args(2)
  let held0 = codec.as_media_codec().as_jobject()
  args.set_obj(0, held0)
  let held1 = e.as_media_codec_codec_exception().as_jobject()
  args.set_obj(1, held1)
  m_media_codec_callback__on_error.invoke_void(self.0, args)
  m_media_codec_callback__on_error.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_media_codec_callback__on_input_buffer_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaCodec$Callback", b"onInputBufferAvailable", b"(Landroid/media/MediaCodec;I)V", false)
/// Called when an input buffer becomes available.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.Callback#onInputBufferAvailable(android.media.MediaCodec,%20int)>
pub fn[T : IsMediaCodec] MediaCodec_Callback::on_input_buffer_available(self : MediaCodec_Callback, codec : T, index : Int) -> Unit {
  let args = m_media_codec_callback__on_input_buffer_available.borrow_args(2)
  let held0 = codec.as_media_codec().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  m_media_codec_callback__on_input_buffer_available.invoke_void(self.0, args)
  m_media_codec_callback__on_input_buffer_available.release_args()
  @JniRuntime.keepalive(held0)
}

let m_media_codec_callback__on_output_buffer_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaCodec$Callback", b"onOutputBufferAvailable", b"(Landroid/media/MediaCodec;ILandroid/media/MediaCodec$BufferInfo;)V", false)
/// Called when an output buffer becomes available.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.Callback#onOutputBufferAvailable(android.media.MediaCodec,%20int,%20android.media.MediaCodec.BufferInfo)>
pub fn[T0 : IsMediaCodec, T2 : IsMediaCodec_BufferInfo] MediaCodec_Callback::on_output_buffer_available(self : MediaCodec_Callback, codec : T0, index : Int, info : T2) -> Unit {
  let args = m_media_codec_callback__on_output_buffer_available.borrow_args(3)
  let held0 = codec.as_media_codec().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  let held2 = info.as_media_codec_buffer_info().as_jobject()
  args.set_obj(2, held2)
  m_media_codec_callback__on_output_buffer_available.invoke_void(self.0, args)
  m_media_codec_callback__on_output_buffer_available.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

let m_media_codec_callback__on_output_buffers_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaCodec$Callback", b"onOutputBuffersAvailable", b"(Landroid/media/MediaCodec;ILjava/util/ArrayDeque;)V", false)
/// Called when multiple access-units are available in the output.
/// signature: (Landroid/media/MediaCodec;ILjava/util/ArrayDeque<Landroid/media/MediaCodec$BufferInfo;>;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.Callback#onOutputBuffersAvailable(android.media.MediaCodec,%20int,%20java.util.ArrayDeque)>
pub fn[T0 : IsMediaCodec, T2 : @JavaUtil.IsArrayDeque] MediaCodec_Callback::on_output_buffers_available(self : MediaCodec_Callback, codec : T0, index : Int, infos : T2) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_media_codec_callback__on_output_buffers_available.borrow_args(3)
  let held0 = codec.as_media_codec().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  let held2 = infos.as_array_deque().as_jobject()
  args.set_obj(2, held2)
  m_media_codec_callback__on_output_buffers_available.invoke_void(self.0, args)
  m_media_codec_callback__on_output_buffers_available.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}
pub fn MediaCodec_Callback::on_output_buffers_available_available() -> Bool {
  @JniRuntime.api_available(35)
}

let m_media_codec_callback__on_output_format_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaCodec$Callback", b"onOutputFormatChanged", b"(Landroid/media/MediaCodec;Landroid/media/MediaFormat;)V", false)
/// Called when the output format has changed
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.Callback#onOutputFormatChanged(android.media.MediaCodec,%20android.media.MediaFormat)>
pub fn[T0 : IsMediaCodec, T1 : IsMediaFormat] MediaCodec_Callback::on_output_format_changed(self : MediaCodec_Callback, codec : T0, format : T1) -> Unit {
  let args = m_media_codec_callback__on_output_format_changed.borrow_args(2)
  let held0 = codec.as_media_codec().as_jobject()
  args.set_obj(0, held0)
  let held1 = format.as_media_format().as_jobject()
  args.set_obj(1, held1)
  m_media_codec_callback__on_output_format_changed.invoke_void(self.0, args)
  m_media_codec_callback__on_output_format_changed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

pub fn[T : @JniRuntime.JavaObject] MediaCodec_Callback::cast(obj : T) -> MediaCodec_Callback? {
  @JniRuntime.cast(obj.as_jobject())
}

