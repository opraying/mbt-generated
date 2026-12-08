///|
/// Builder class for `SoundPool` objects.
/// Docs: <https://developer.android.com/reference/android/media/SoundPool.Builder>
/// java: android.media.SoundPool$Builder
pub struct SoundPool_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SoundPool_Builder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SoundPool_Builder with fn from_jobject(obj) {
  SoundPool_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for SoundPool_Builder with fn static_class_name() {
  Some(b"android/media/SoundPool$Builder")
}

///|
pub impl Eq for SoundPool_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SoundPool_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SoundPool_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SoundPool_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SoundPool_Builder with Eq::{equal, not_equal}

///|
pub extend SoundPool_Builder with Hash::{hash_combine, hash}

///|
pub extend SoundPool_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for SoundPool_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SoundPool_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SoundPool_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsSoundPool_Builder {
  fn as_sound_pool_builder(Self) -> SoundPool_Builder
}

///|
pub impl IsSoundPool_Builder for SoundPool_Builder with fn as_sound_pool_builder(
  self,
) {
  self
}

///|
pub extend SoundPool_Builder with IsSoundPool_Builder::{as_sound_pool_builder}

///|
pub impl @JavaLang.IsObject for SoundPool_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SoundPool_Builder with @JavaLang.IsObject::{as_object}

///|
let m_sound_pool_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SoundPool$Builder", b"build", b"()Landroid/media/SoundPool;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/SoundPool.Builder#build()>
pub fn SoundPool_Builder::build(self : SoundPool_Builder) -> SoundPool? {
  let value = m_sound_pool_builder__build.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SoundPool::from_jobject(obj))
  }
}

///|
let m_sound_pool_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SoundPool$Builder", b"<init>", b"()V", false,
)

///|
/// Constructs a new Builder with the defaults format values.
/// Docs: <https://developer.android.com/reference/android/media/SoundPool.Builder#Builder()>
pub fn SoundPool_Builder::new() -> SoundPool_Builder {
  let made = m_sound_pool_builder__new.invoke_new_0()
  match made {
    Some(obj) => SoundPool_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SoundPool_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sound_pool_builder__set_audio_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SoundPool$Builder", b"setAudioAttributes", b"(Landroid/media/AudioAttributes;)Landroid/media/SoundPool$Builder;",
  false,
)

///|
/// Sets the `AudioAttributes`.
/// Docs: <https://developer.android.com/reference/android/media/SoundPool.Builder#setAudioAttributes(android.media.AudioAttributes)>
pub fn[T : IsAudioAttributes] SoundPool_Builder::set_audio_attributes(
  self : SoundPool_Builder,
  attributes : T,
) -> SoundPool_Builder {
  let value = m_sound_pool_builder__set_audio_attributes.invoke_obj_obj(
    self.0,
    attributes.as_audio_attributes().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SoundPool_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SoundPool_Builder::from_jobject(obj)
  }
}

///|
let m_sound_pool_builder__set_audio_session_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SoundPool$Builder", b"setAudioSessionId", b"(I)Landroid/media/SoundPool$Builder;",
  false,
)

///|
/// Sets the session ID the `SoundPool` will be attached to.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/SoundPool.Builder#setAudioSessionId(int)>
pub fn SoundPool_Builder::set_audio_session_id(
  self : SoundPool_Builder,
  session_id : Int32,
) -> SoundPool_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_sound_pool_builder__set_audio_session_id.invoke_obj_i32(
    self.0,
    session_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SoundPool_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SoundPool_Builder::from_jobject(obj)
  }
}

///|
pub fn SoundPool_Builder::set_audio_session_id_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_sound_pool_builder__set_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SoundPool$Builder", b"setContext", b"(Landroid/content/Context;)Landroid/media/SoundPool$Builder;",
  false,
)

///|
/// Sets the context the SoundPool belongs to.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/SoundPool.Builder#setContext(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] SoundPool_Builder::set_context(
  self : SoundPool_Builder,
  context : T,
) -> SoundPool_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_sound_pool_builder__set_context.invoke_obj_obj(
    self.0,
    context.as_context().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SoundPool_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SoundPool_Builder::from_jobject(obj)
  }
}

///|
pub fn SoundPool_Builder::set_context_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_sound_pool_builder__set_max_streams : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SoundPool$Builder", b"setMaxStreams", b"(I)Landroid/media/SoundPool$Builder;",
  false,
)

///|
/// Sets the maximum of number of simultaneous streams that can be played simultaneously.
/// Docs: <https://developer.android.com/reference/android/media/SoundPool.Builder#setMaxStreams(int)>
pub fn SoundPool_Builder::set_max_streams(
  self : SoundPool_Builder,
  max_streams : Int32,
) -> SoundPool_Builder {
  let value = m_sound_pool_builder__set_max_streams.invoke_obj_i32(
    self.0,
    max_streams,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SoundPool_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SoundPool_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SoundPool_Builder::cast(
  obj : T,
) -> SoundPool_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
