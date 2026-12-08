///|
/// Class for getting recommended loudness parameter updates for audio decoders as they are used to play back media content according to the encoded format and current audio routing.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/LoudnessCodecController>
/// java: android.media.LoudnessCodecController
pub struct LoudnessCodecController(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LoudnessCodecController with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LoudnessCodecController with fn from_jobject(
  obj,
) {
  LoudnessCodecController(obj)
}

///|
pub impl @JniRuntime.JavaObject for LoudnessCodecController with fn static_class_name() {
  Some(b"android/media/LoudnessCodecController")
}

///|
pub impl Eq for LoudnessCodecController with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LoudnessCodecController with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LoudnessCodecController with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LoudnessCodecController with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LoudnessCodecController with Eq::{equal, not_equal}

///|
pub extend LoudnessCodecController with Hash::{hash_combine, hash}

///|
pub extend LoudnessCodecController with Show::{output, to_string}

///|
pub impl @debug.Debug for LoudnessCodecController with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LoudnessCodecController",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LoudnessCodecController with @debug.Debug::{to_repr}

///|
pub(open) trait IsLoudnessCodecController {
  fn as_loudness_codec_controller(Self) -> LoudnessCodecController
}

///|
pub impl IsLoudnessCodecController for LoudnessCodecController with fn as_loudness_codec_controller(
  self,
) {
  self
}

///|
pub extend LoudnessCodecController with IsLoudnessCodecController::{
  as_loudness_codec_controller,
}

///|
pub impl @JavaLang.IsAutoCloseable for LoudnessCodecController with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend LoudnessCodecController with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for LoudnessCodecController with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LoudnessCodecController with @JavaLang.IsObject::{as_object}

///|
let m_loudness_codec_controller__add_media_codec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/LoudnessCodecController", b"addMediaCodec", b"(Landroid/media/MediaCodec;)Z",
  false,
)

///|
/// Adds a new `MediaCodec` that will stream data to a player which uses `#mSessionId`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/LoudnessCodecController#addMediaCodec(android.media.MediaCodec)>
pub fn[T : IsMediaCodec] LoudnessCodecController::add_media_codec(
  self : LoudnessCodecController,
  media_codec : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_loudness_codec_controller__add_media_codec.invoke_bool_obj(
    self.0,
    media_codec.as_media_codec().as_jobject(),
  )
  value
}

///|
pub fn LoudnessCodecController::add_media_codec_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_loudness_codec_controller__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/LoudnessCodecController", b"close", b"()V", false,
)

///|
/// Stops any loudness updates and frees up the resources.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/LoudnessCodecController#close()>
pub fn LoudnessCodecController::close(
  self : LoudnessCodecController,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_loudness_codec_controller__close.invoke_void_0(self.0)
}

///|
pub fn LoudnessCodecController::close_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_loudness_codec_controller__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/LoudnessCodecController", b"create", b"(I)Landroid/media/LoudnessCodecController;",
  true,
)

///|
/// Creates a new instance of `LoudnessCodecController`
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/LoudnessCodecController#create(int)>
pub fn LoudnessCodecController::create(
  session_id : Int32,
) -> LoudnessCodecController raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_loudness_codec_controller__create.invoke_static_obj_i32(
    session_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LoudnessCodecController::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LoudnessCodecController::from_jobject(obj)
  }
}

///|
pub fn LoudnessCodecController::create_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_loudness_codec_controller__create_executor_on_loudness_codec_update_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/LoudnessCodecController", b"create", b"(ILjava/util/concurrent/Executor;Landroid/media/LoudnessCodecController$OnLoudnessCodecUpdateListener;)Landroid/media/LoudnessCodecController;",
  true,
)

///|
/// Creates a new instance of `LoudnessCodecController`
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/LoudnessCodecController#create(int,%20java.util.concurrent.Executor,%20android.media.LoudnessCodecController.OnLoudnessCodecUpdateListener)>
pub fn[
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : IsLoudnessCodecController_OnLoudnessCodecUpdateListener,
] LoudnessCodecController::create_executor_on_loudness_codec_update_listener(
  session_id : Int32,
  executor : T1,
  listener : T2,
) -> LoudnessCodecController raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_loudness_codec_controller__create_executor_on_loudness_codec_update_listener.borrow_args(
    3,
  )
  args.set_i32(0, session_id)
  let held1 = executor.as_executor().as_jobject()
  args.set_obj(1, held1)
  let held2 = listener
    .as_loudness_codec_controller_on_loudness_codec_update_listener()
    .as_jobject()
  args.set_obj(2, held2)
  let value = m_loudness_codec_controller__create_executor_on_loudness_codec_update_listener.invoke_static_obj(
    args,
  )
  m_loudness_codec_controller__create_executor_on_loudness_codec_update_listener.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      LoudnessCodecController::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LoudnessCodecController::from_jobject(obj)
  }
}

///|
pub fn LoudnessCodecController::create_executor_on_loudness_codec_update_listener_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_loudness_codec_controller__get_loudness_codec_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/LoudnessCodecController", b"getLoudnessCodecParams", b"(Landroid/media/MediaCodec;)Landroid/os/Bundle;",
  false,
)

///|
/// Returns the loudness parameters of the registered audio decoders
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/LoudnessCodecController#getLoudnessCodecParams(android.media.MediaCodec)>
pub fn[T : IsMediaCodec] LoudnessCodecController::get_loudness_codec_params(
  self : LoudnessCodecController,
  media_codec : T,
) -> @AndroidOs.Bundle raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_loudness_codec_controller__get_loudness_codec_params.invoke_obj_obj(
    self.0,
    media_codec.as_media_codec().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
  }
}

///|
pub fn LoudnessCodecController::get_loudness_codec_params_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_loudness_codec_controller__remove_media_codec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/LoudnessCodecController", b"removeMediaCodec", b"(Landroid/media/MediaCodec;)V",
  false,
)

///|
/// Removes the `MediaCodec` from receiving loudness updates.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/LoudnessCodecController#removeMediaCodec(android.media.MediaCodec)>
pub fn[T : IsMediaCodec] LoudnessCodecController::remove_media_codec(
  self : LoudnessCodecController,
  media_codec : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_loudness_codec_controller__remove_media_codec.invoke_void_obj(
    self.0,
    media_codec.as_media_codec().as_jobject(),
  )
}

///|
pub fn LoudnessCodecController::remove_media_codec_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] LoudnessCodecController::cast(
  obj : T,
) -> LoudnessCodecController? {
  @JniRuntime.cast(obj.as_jobject())
}
