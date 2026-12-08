///|
/// Builder class for `AudioFormat` objects.
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat.Builder>
/// java: android.media.AudioFormat$Builder
pub struct AudioFormat_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioFormat_Builder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioFormat_Builder with fn from_jobject(
  obj,
) {
  AudioFormat_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioFormat_Builder with fn static_class_name() {
  Some(b"android/media/AudioFormat$Builder")
}

///|
pub impl Eq for AudioFormat_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AudioFormat_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioFormat_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioFormat_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioFormat_Builder with Eq::{equal, not_equal}

///|
pub extend AudioFormat_Builder with Hash::{hash_combine, hash}

///|
pub extend AudioFormat_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for AudioFormat_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AudioFormat_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioFormat_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioFormat_Builder {
  fn as_audio_format_builder(Self) -> AudioFormat_Builder
}

///|
pub impl IsAudioFormat_Builder for AudioFormat_Builder with fn as_audio_format_builder(
  self,
) {
  self
}

///|
pub extend AudioFormat_Builder with IsAudioFormat_Builder::{
  as_audio_format_builder,
}

///|
pub impl @JavaLang.IsObject for AudioFormat_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioFormat_Builder with @JavaLang.IsObject::{as_object}

///|
let m_audio_format_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioFormat$Builder", b"build", b"()Landroid/media/AudioFormat;",
  false,
)

///|
/// Combines all of the format characteristics that have been set and return a new `AudioFormat` object.
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat.Builder#build()>
pub fn AudioFormat_Builder::build(self : AudioFormat_Builder) -> AudioFormat? {
  let value = m_audio_format_builder__build.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AudioFormat::from_jobject(obj))
  }
}

///|
let m_audio_format_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioFormat$Builder", b"<init>", b"()V", false,
)

///|
/// Constructs a new Builder with none of the format characteristics set.
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat.Builder#Builder()>
pub fn AudioFormat_Builder::new() -> AudioFormat_Builder {
  let made = m_audio_format_builder__new.invoke_new_0()
  match made {
    Some(obj) => AudioFormat_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AudioFormat_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_audio_format_builder__new_audio_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioFormat$Builder", b"<init>", b"(Landroid/media/AudioFormat;)V",
  false,
)

///|
/// Constructs a new Builder from a given `AudioFormat`.
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat.Builder#Builder(android.media.AudioFormat)>
pub fn[T : IsAudioFormat] AudioFormat_Builder::new_audio_format(
  af : T,
) -> AudioFormat_Builder {
  let made = m_audio_format_builder__new_audio_format.invoke_new_obj(
    af.as_audio_format().as_jobject(),
  )
  match made {
    Some(obj) => AudioFormat_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AudioFormat_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_audio_format_builder__set_channel_index_mask : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioFormat$Builder", b"setChannelIndexMask", b"(I)Landroid/media/AudioFormat$Builder;",
  false,
)

///|
/// Sets the channel index mask.
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat.Builder#setChannelIndexMask(int)>
pub fn AudioFormat_Builder::set_channel_index_mask(
  self : AudioFormat_Builder,
  channel_index_mask : Int32,
) -> AudioFormat_Builder {
  let value = m_audio_format_builder__set_channel_index_mask.invoke_obj_i32(
    self.0,
    channel_index_mask,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioFormat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioFormat_Builder::from_jobject(obj)
  }
}

///|
let m_audio_format_builder__set_channel_mask : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioFormat$Builder", b"setChannelMask", b"(I)Landroid/media/AudioFormat$Builder;",
  false,
)

///|
/// Sets the channel position mask.
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat.Builder#setChannelMask(int)>
pub fn AudioFormat_Builder::set_channel_mask(
  self : AudioFormat_Builder,
  channel_mask : Int32,
) -> AudioFormat_Builder {
  let value = m_audio_format_builder__set_channel_mask.invoke_obj_i32(
    self.0,
    channel_mask,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioFormat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioFormat_Builder::from_jobject(obj)
  }
}

///|
let m_audio_format_builder__set_encoding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioFormat$Builder", b"setEncoding", b"(I)Landroid/media/AudioFormat$Builder;",
  false,
)

///|
/// Sets the data encoding format.
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat.Builder#setEncoding(int)>
pub fn AudioFormat_Builder::set_encoding(
  self : AudioFormat_Builder,
  encoding : Int32,
) -> AudioFormat_Builder {
  let value = m_audio_format_builder__set_encoding.invoke_obj_i32(
    self.0,
    encoding,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioFormat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioFormat_Builder::from_jobject(obj)
  }
}

///|
let m_audio_format_builder__set_sample_rate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioFormat$Builder", b"setSampleRate", b"(I)Landroid/media/AudioFormat$Builder;",
  false,
)

///|
/// Sets the sample rate.
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat.Builder#setSampleRate(int)>
pub fn AudioFormat_Builder::set_sample_rate(
  self : AudioFormat_Builder,
  sample_rate : Int32,
) -> AudioFormat_Builder {
  let value = m_audio_format_builder__set_sample_rate.invoke_obj_i32(
    self.0,
    sample_rate,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioFormat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioFormat_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioFormat_Builder::cast(
  obj : T,
) -> AudioFormat_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
