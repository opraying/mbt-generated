///|
/// Builder-like class for queue requests.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.QueueRequest>
/// java: android.media.MediaCodec$QueueRequest
pub struct MediaCodec_QueueRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaCodec_QueueRequest with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaCodec_QueueRequest with fn from_jobject(
  obj,
) {
  MediaCodec_QueueRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaCodec_QueueRequest with fn static_class_name() {
  Some(b"android/media/MediaCodec$QueueRequest")
}

///|
pub impl Eq for MediaCodec_QueueRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaCodec_QueueRequest with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaCodec_QueueRequest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaCodec_QueueRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaCodec_QueueRequest with Eq::{equal, not_equal}

///|
pub extend MediaCodec_QueueRequest with Hash::{hash_combine, hash}

///|
pub extend MediaCodec_QueueRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaCodec_QueueRequest with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaCodec_QueueRequest",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaCodec_QueueRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaCodec_QueueRequest {
  fn as_media_codec_queue_request(Self) -> MediaCodec_QueueRequest
}

///|
pub impl IsMediaCodec_QueueRequest for MediaCodec_QueueRequest with fn as_media_codec_queue_request(
  self,
) {
  self
}

///|
pub extend MediaCodec_QueueRequest with IsMediaCodec_QueueRequest::{
  as_media_codec_queue_request,
}

///|
pub impl @JavaLang.IsObject for MediaCodec_QueueRequest with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaCodec_QueueRequest with @JavaLang.IsObject::{as_object}

///|
let m_media_codec_queue_request__queue : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$QueueRequest", b"queue", b"()V", false,
)

///|
/// Finish building a queue request and queue the buffers with tunings.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.QueueRequest#queue()>
pub fn MediaCodec_QueueRequest::queue(
  self : MediaCodec_QueueRequest,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_media_codec_queue_request__queue.invoke_void_0(self.0)
}

///|
pub fn MediaCodec_QueueRequest::queue_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_codec_queue_request__set_byte_buffer_parameter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$QueueRequest", b"setByteBufferParameter", b"(Ljava/lang/String;Ljava/nio/ByteBuffer;)Landroid/media/MediaCodec$QueueRequest;",
  false,
)

///|
/// Add a `ByteBuffer` parameter.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.QueueRequest#setByteBufferParameter(java.lang.String,%20java.nio.ByteBuffer)>
pub fn[T : @JavaNio.IsByteBuffer] MediaCodec_QueueRequest::set_byte_buffer_parameter(
  self : MediaCodec_QueueRequest,
  key : String,
  value : T,
) -> MediaCodec_QueueRequest raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_codec_queue_request__set_byte_buffer_parameter.borrow_args(
    2,
  )
  args.set_string(0, key)
  let held1 = value.as_byte_buffer().as_jobject()
  args.set_obj(1, held1)
  let value = m_media_codec_queue_request__set_byte_buffer_parameter.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_media_codec_queue_request__set_byte_buffer_parameter.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaCodec_QueueRequest::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaCodec_QueueRequest::from_jobject(obj)
  }
}

///|
pub fn MediaCodec_QueueRequest::set_byte_buffer_parameter_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_codec_queue_request__set_encrypted_linear_block : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$QueueRequest", b"setEncryptedLinearBlock", b"(Landroid/media/MediaCodec$LinearBlock;IILandroid/media/MediaCodec$CryptoInfo;)Landroid/media/MediaCodec$QueueRequest;",
  false,
)

///|
/// Set an encrypted linear block to this queue request.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.QueueRequest#setEncryptedLinearBlock(android.media.MediaCodec.LinearBlock,%20int,%20int,%20android.media.MediaCodec.CryptoInfo)>
pub fn[T0 : IsMediaCodec_LinearBlock, T3 : IsMediaCodec_CryptoInfo] MediaCodec_QueueRequest::set_encrypted_linear_block(
  self : MediaCodec_QueueRequest,
  block : T0,
  offset : Int32,
  size : Int32,
  crypto_info : T3,
) -> MediaCodec_QueueRequest raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_codec_queue_request__set_encrypted_linear_block.borrow_args(
    4,
  )
  let held0 = block.as_media_codec_linear_block().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, size)
  let held3 = crypto_info.as_media_codec_crypto_info().as_jobject()
  args.set_obj(3, held3)
  let value = m_media_codec_queue_request__set_encrypted_linear_block.invoke_obj(
    self.0,
    args,
  )
  m_media_codec_queue_request__set_encrypted_linear_block.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaCodec_QueueRequest::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaCodec_QueueRequest::from_jobject(obj)
  }
}

///|
pub fn MediaCodec_QueueRequest::set_encrypted_linear_block_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_codec_queue_request__set_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$QueueRequest", b"setFlags", b"(I)Landroid/media/MediaCodec$QueueRequest;",
  false,
)

///|
/// Set flags to this queue request.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.QueueRequest#setFlags(int)>
pub fn MediaCodec_QueueRequest::set_flags(
  self : MediaCodec_QueueRequest,
  flags : Int32,
) -> MediaCodec_QueueRequest raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_codec_queue_request__set_flags.invoke_obj_i32(
    self.0,
    flags,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaCodec_QueueRequest::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaCodec_QueueRequest::from_jobject(obj)
  }
}

///|
pub fn MediaCodec_QueueRequest::set_flags_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_codec_queue_request__set_float_parameter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$QueueRequest", b"setFloatParameter", b"(Ljava/lang/String;F)Landroid/media/MediaCodec$QueueRequest;",
  false,
)

///|
/// Add a float parameter.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.QueueRequest#setFloatParameter(java.lang.String,%20float)>
pub fn MediaCodec_QueueRequest::set_float_parameter(
  self : MediaCodec_QueueRequest,
  key : String,
  value : Float,
) -> MediaCodec_QueueRequest raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_codec_queue_request__set_float_parameter.borrow_args(2)
  args.set_string(0, key)
  args.set_f32(1, value)
  let value = m_media_codec_queue_request__set_float_parameter.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_media_codec_queue_request__set_float_parameter.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaCodec_QueueRequest::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaCodec_QueueRequest::from_jobject(obj)
  }
}

///|
pub fn MediaCodec_QueueRequest::set_float_parameter_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_codec_queue_request__set_hardware_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$QueueRequest", b"setHardwareBuffer", b"(Landroid/hardware/HardwareBuffer;)Landroid/media/MediaCodec$QueueRequest;",
  false,
)

///|
/// Set a hardware graphic buffer to this queue request.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.QueueRequest#setHardwareBuffer(android.hardware.HardwareBuffer)>
pub fn[T : @AndroidHardware.IsHardwareBuffer] MediaCodec_QueueRequest::set_hardware_buffer(
  self : MediaCodec_QueueRequest,
  buffer : T,
) -> MediaCodec_QueueRequest raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_codec_queue_request__set_hardware_buffer.invoke_obj_obj(
    self.0,
    buffer.as_hardware_buffer().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaCodec_QueueRequest::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaCodec_QueueRequest::from_jobject(obj)
  }
}

///|
pub fn MediaCodec_QueueRequest::set_hardware_buffer_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_codec_queue_request__set_integer_parameter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$QueueRequest", b"setIntegerParameter", b"(Ljava/lang/String;I)Landroid/media/MediaCodec$QueueRequest;",
  false,
)

///|
/// Add an integer parameter.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.QueueRequest#setIntegerParameter(java.lang.String,%20int)>
pub fn MediaCodec_QueueRequest::set_integer_parameter(
  self : MediaCodec_QueueRequest,
  key : String,
  value : Int32,
) -> MediaCodec_QueueRequest raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_codec_queue_request__set_integer_parameter.borrow_args(2)
  args.set_string(0, key)
  args.set_i32(1, value)
  let value = m_media_codec_queue_request__set_integer_parameter.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_media_codec_queue_request__set_integer_parameter.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaCodec_QueueRequest::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaCodec_QueueRequest::from_jobject(obj)
  }
}

///|
pub fn MediaCodec_QueueRequest::set_integer_parameter_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_codec_queue_request__set_linear_block : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$QueueRequest", b"setLinearBlock", b"(Landroid/media/MediaCodec$LinearBlock;II)Landroid/media/MediaCodec$QueueRequest;",
  false,
)

///|
/// Set a linear block to this queue request.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.QueueRequest#setLinearBlock(android.media.MediaCodec.LinearBlock,%20int,%20int)>
pub fn[T : IsMediaCodec_LinearBlock] MediaCodec_QueueRequest::set_linear_block(
  self : MediaCodec_QueueRequest,
  block : T,
  offset : Int32,
  size : Int32,
) -> MediaCodec_QueueRequest raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_codec_queue_request__set_linear_block.borrow_args(3)
  let held0 = block.as_media_codec_linear_block().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, size)
  let value = m_media_codec_queue_request__set_linear_block.invoke_obj(
    self.0,
    args,
  )
  m_media_codec_queue_request__set_linear_block.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaCodec_QueueRequest::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaCodec_QueueRequest::from_jobject(obj)
  }
}

///|
pub fn MediaCodec_QueueRequest::set_linear_block_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_codec_queue_request__set_long_parameter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$QueueRequest", b"setLongParameter", b"(Ljava/lang/String;J)Landroid/media/MediaCodec$QueueRequest;",
  false,
)

///|
/// Add a long parameter.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.QueueRequest#setLongParameter(java.lang.String,%20long)>
pub fn MediaCodec_QueueRequest::set_long_parameter(
  self : MediaCodec_QueueRequest,
  key : String,
  value : Int64,
) -> MediaCodec_QueueRequest raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_codec_queue_request__set_long_parameter.borrow_args(2)
  args.set_string(0, key)
  args.set_i64(1, value)
  let value = m_media_codec_queue_request__set_long_parameter.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_media_codec_queue_request__set_long_parameter.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaCodec_QueueRequest::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaCodec_QueueRequest::from_jobject(obj)
  }
}

///|
pub fn MediaCodec_QueueRequest::set_long_parameter_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_codec_queue_request__set_multi_frame_encrypted_linear_block : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$QueueRequest", b"setMultiFrameEncryptedLinearBlock",
  b"(Landroid/media/MediaCodec$LinearBlock;Ljava/util/ArrayDeque;Ljava/util/ArrayDeque;)Landroid/media/MediaCodec$QueueRequest;",
  false,
)

///|
/// Set an encrypted linear block to this queue request.
/// signature: (Landroid/media/MediaCodec$LinearBlock;Ljava/util/ArrayDeque<Landroid/media/MediaCodec$BufferInfo;>;Ljava/util/ArrayDeque<Landroid/media/MediaCodec$CryptoInfo;>;)Landroid/media/MediaCodec$QueueRequest;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.QueueRequest#setMultiFrameEncryptedLinearBlock(android.media.MediaCodec.LinearBlock,%20java.util.ArrayDeque,%20java.util.ArrayDeque)>
pub fn[
  T0 : IsMediaCodec_LinearBlock,
  T1 : @JavaUtil.IsArrayDeque,
  T2 : @JavaUtil.IsArrayDeque,
] MediaCodec_QueueRequest::set_multi_frame_encrypted_linear_block(
  self : MediaCodec_QueueRequest,
  block : T0,
  buffer_infos : T1,
  crypto_infos : T2,
) -> MediaCodec_QueueRequest raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_media_codec_queue_request__set_multi_frame_encrypted_linear_block.borrow_args(
    3,
  )
  let held0 = block.as_media_codec_linear_block().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer_infos.as_array_deque().as_jobject()
  args.set_obj(1, held1)
  let held2 = crypto_infos.as_array_deque().as_jobject()
  args.set_obj(2, held2)
  let value = m_media_codec_queue_request__set_multi_frame_encrypted_linear_block.invoke_obj(
    self.0,
    args,
  )
  m_media_codec_queue_request__set_multi_frame_encrypted_linear_block.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaCodec_QueueRequest::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaCodec_QueueRequest::from_jobject(obj)
  }
}

///|
pub fn MediaCodec_QueueRequest::set_multi_frame_encrypted_linear_block_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_media_codec_queue_request__set_multi_frame_linear_block : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$QueueRequest", b"setMultiFrameLinearBlock", b"(Landroid/media/MediaCodec$LinearBlock;Ljava/util/ArrayDeque;)Landroid/media/MediaCodec$QueueRequest;",
  false,
)

///|
/// Set a linear block that contain multiple non-encrypted access unit to this queue request.
/// signature: (Landroid/media/MediaCodec$LinearBlock;Ljava/util/ArrayDeque<Landroid/media/MediaCodec$BufferInfo;>;)Landroid/media/MediaCodec$QueueRequest;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.QueueRequest#setMultiFrameLinearBlock(android.media.MediaCodec.LinearBlock,%20java.util.ArrayDeque)>
pub fn[T0 : IsMediaCodec_LinearBlock, T1 : @JavaUtil.IsArrayDeque] MediaCodec_QueueRequest::set_multi_frame_linear_block(
  self : MediaCodec_QueueRequest,
  block : T0,
  infos : T1,
) -> MediaCodec_QueueRequest raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_media_codec_queue_request__set_multi_frame_linear_block.invoke_obj_obj_obj(
    self.0,
    block.as_media_codec_linear_block().as_jobject(),
    infos.as_array_deque().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaCodec_QueueRequest::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaCodec_QueueRequest::from_jobject(obj)
  }
}

///|
pub fn MediaCodec_QueueRequest::set_multi_frame_linear_block_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_media_codec_queue_request__set_presentation_time_us : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$QueueRequest", b"setPresentationTimeUs", b"(J)Landroid/media/MediaCodec$QueueRequest;",
  false,
)

///|
/// Set timestamp to this queue request.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.QueueRequest#setPresentationTimeUs(long)>
pub fn MediaCodec_QueueRequest::set_presentation_time_us(
  self : MediaCodec_QueueRequest,
  presentation_time_us : Int64,
) -> MediaCodec_QueueRequest raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_codec_queue_request__set_presentation_time_us.invoke_obj_i64(
    self.0,
    presentation_time_us,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaCodec_QueueRequest::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaCodec_QueueRequest::from_jobject(obj)
  }
}

///|
pub fn MediaCodec_QueueRequest::set_presentation_time_us_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_codec_queue_request__set_string_parameter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$QueueRequest", b"setStringParameter", b"(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaCodec$QueueRequest;",
  false,
)

///|
/// Add a string parameter.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.QueueRequest#setStringParameter(java.lang.String,%20java.lang.String)>
pub fn MediaCodec_QueueRequest::set_string_parameter(
  self : MediaCodec_QueueRequest,
  key : String,
  value : String,
) -> MediaCodec_QueueRequest raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_codec_queue_request__set_string_parameter.borrow_args(2)
  args.set_string(0, key)
  args.set_string(1, value)
  let value = m_media_codec_queue_request__set_string_parameter.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_media_codec_queue_request__set_string_parameter.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaCodec_QueueRequest::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaCodec_QueueRequest::from_jobject(obj)
  }
}

///|
pub fn MediaCodec_QueueRequest::set_string_parameter_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaCodec_QueueRequest::cast(
  obj : T,
) -> MediaCodec_QueueRequest? {
  @JniRuntime.cast(obj.as_jobject())
}
