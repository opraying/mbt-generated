///|
/// A container class for AudioMetadata Format keys.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMetadata.Format>
/// java: android.media.AudioMetadata$Format
pub struct AudioMetadata_Format(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioMetadata_Format with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioMetadata_Format with fn from_jobject(
  obj,
) {
  AudioMetadata_Format(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioMetadata_Format with fn static_class_name() {
  Some(b"android/media/AudioMetadata$Format")
}

///|
pub impl Eq for AudioMetadata_Format with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AudioMetadata_Format with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioMetadata_Format with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioMetadata_Format with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioMetadata_Format with Eq::{equal, not_equal}

///|
pub extend AudioMetadata_Format with Hash::{hash_combine, hash}

///|
pub extend AudioMetadata_Format with Show::{output, to_string}

///|
pub impl @debug.Debug for AudioMetadata_Format with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AudioMetadata_Format",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioMetadata_Format with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioMetadata_Format {
  fn as_audio_metadata_format(Self) -> AudioMetadata_Format
}

///|
pub impl IsAudioMetadata_Format for AudioMetadata_Format with fn as_audio_metadata_format(
  self,
) {
  self
}

///|
pub extend AudioMetadata_Format with IsAudioMetadata_Format::{
  as_audio_metadata_format,
}

///|
pub impl @JavaLang.IsObject for AudioMetadata_Format with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioMetadata_Format with @JavaLang.IsObject::{as_object}

///|
let f_audio_metadata_format__key_atmos_present : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/AudioMetadata$Format", b"KEY_ATMOS_PRESENT", b"Landroid/media/AudioMetadata$Key;",
  true,
)

///|
/// signature: Landroid/media/AudioMetadata$Key<Ljava/lang/Boolean;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMetadata.Format#KEY_ATMOS_PRESENT>
pub fn AudioMetadata_Format::get_key_atmos_present() -> AudioMetadata_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_audio_metadata_format__key_atmos_present.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      AudioMetadata_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioMetadata_Key::from_jobject(obj)
  }
}

///|
pub fn AudioMetadata_Format::key_atmos_present_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_audio_metadata_format__key_audio_encoding : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/AudioMetadata$Format", b"KEY_AUDIO_ENCODING", b"Landroid/media/AudioMetadata$Key;",
  true,
)

///|
/// signature: Landroid/media/AudioMetadata$Key<Ljava/lang/Integer;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMetadata.Format#KEY_AUDIO_ENCODING>
pub fn AudioMetadata_Format::get_key_audio_encoding() -> AudioMetadata_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_audio_metadata_format__key_audio_encoding.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      AudioMetadata_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioMetadata_Key::from_jobject(obj)
  }
}

///|
pub fn AudioMetadata_Format::key_audio_encoding_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_audio_metadata_format__key_bit_rate : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/AudioMetadata$Format", b"KEY_BIT_RATE", b"Landroid/media/AudioMetadata$Key;",
  true,
)

///|
/// signature: Landroid/media/AudioMetadata$Key<Ljava/lang/Integer;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMetadata.Format#KEY_BIT_RATE>
pub fn AudioMetadata_Format::get_key_bit_rate() -> AudioMetadata_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_audio_metadata_format__key_bit_rate.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      AudioMetadata_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioMetadata_Key::from_jobject(obj)
  }
}

///|
pub fn AudioMetadata_Format::key_bit_rate_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_audio_metadata_format__key_bit_width : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/AudioMetadata$Format", b"KEY_BIT_WIDTH", b"Landroid/media/AudioMetadata$Key;",
  true,
)

///|
/// signature: Landroid/media/AudioMetadata$Key<Ljava/lang/Integer;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMetadata.Format#KEY_BIT_WIDTH>
pub fn AudioMetadata_Format::get_key_bit_width() -> AudioMetadata_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_audio_metadata_format__key_bit_width.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      AudioMetadata_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioMetadata_Key::from_jobject(obj)
  }
}

///|
pub fn AudioMetadata_Format::key_bit_width_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_audio_metadata_format__key_channel_mask : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/AudioMetadata$Format", b"KEY_CHANNEL_MASK", b"Landroid/media/AudioMetadata$Key;",
  true,
)

///|
/// signature: Landroid/media/AudioMetadata$Key<Ljava/lang/Integer;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMetadata.Format#KEY_CHANNEL_MASK>
pub fn AudioMetadata_Format::get_key_channel_mask() -> AudioMetadata_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_audio_metadata_format__key_channel_mask.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      AudioMetadata_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioMetadata_Key::from_jobject(obj)
  }
}

///|
pub fn AudioMetadata_Format::key_channel_mask_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_audio_metadata_format__key_mime : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/AudioMetadata$Format", b"KEY_MIME", b"Landroid/media/AudioMetadata$Key;",
  true,
)

///|
/// signature: Landroid/media/AudioMetadata$Key<Ljava/lang/String;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMetadata.Format#KEY_MIME>
pub fn AudioMetadata_Format::get_key_mime() -> AudioMetadata_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_audio_metadata_format__key_mime.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      AudioMetadata_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioMetadata_Key::from_jobject(obj)
  }
}

///|
pub fn AudioMetadata_Format::key_mime_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_audio_metadata_format__key_presentation_content_classifier : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/AudioMetadata$Format", b"KEY_PRESENTATION_CONTENT_CLASSIFIER",
  b"Landroid/media/AudioMetadata$Key;", true,
)

///|
/// signature: Landroid/media/AudioMetadata$Key<Ljava/lang/Integer;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMetadata.Format#KEY_PRESENTATION_CONTENT_CLASSIFIER>
pub fn AudioMetadata_Format::get_key_presentation_content_classifier() -> AudioMetadata_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match
    f_audio_metadata_format__key_presentation_content_classifier.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      AudioMetadata_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioMetadata_Key::from_jobject(obj)
  }
}

///|
pub fn AudioMetadata_Format::key_presentation_content_classifier_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let f_audio_metadata_format__key_presentation_id : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/AudioMetadata$Format", b"KEY_PRESENTATION_ID", b"Landroid/media/AudioMetadata$Key;",
  true,
)

///|
/// signature: Landroid/media/AudioMetadata$Key<Ljava/lang/Integer;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMetadata.Format#KEY_PRESENTATION_ID>
pub fn AudioMetadata_Format::get_key_presentation_id() -> AudioMetadata_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_audio_metadata_format__key_presentation_id.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      AudioMetadata_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioMetadata_Key::from_jobject(obj)
  }
}

///|
pub fn AudioMetadata_Format::key_presentation_id_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let f_audio_metadata_format__key_presentation_language : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/AudioMetadata$Format", b"KEY_PRESENTATION_LANGUAGE", b"Landroid/media/AudioMetadata$Key;",
  true,
)

///|
/// signature: Landroid/media/AudioMetadata$Key<Ljava/lang/String;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMetadata.Format#KEY_PRESENTATION_LANGUAGE>
pub fn AudioMetadata_Format::get_key_presentation_language() -> AudioMetadata_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_audio_metadata_format__key_presentation_language.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      AudioMetadata_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioMetadata_Key::from_jobject(obj)
  }
}

///|
pub fn AudioMetadata_Format::key_presentation_language_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let f_audio_metadata_format__key_program_id : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/AudioMetadata$Format", b"KEY_PROGRAM_ID", b"Landroid/media/AudioMetadata$Key;",
  true,
)

///|
/// signature: Landroid/media/AudioMetadata$Key<Ljava/lang/Integer;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMetadata.Format#KEY_PROGRAM_ID>
pub fn AudioMetadata_Format::get_key_program_id() -> AudioMetadata_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_audio_metadata_format__key_program_id.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      AudioMetadata_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioMetadata_Key::from_jobject(obj)
  }
}

///|
pub fn AudioMetadata_Format::key_program_id_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let f_audio_metadata_format__key_sample_rate : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/AudioMetadata$Format", b"KEY_SAMPLE_RATE", b"Landroid/media/AudioMetadata$Key;",
  true,
)

///|
/// signature: Landroid/media/AudioMetadata$Key<Ljava/lang/Integer;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMetadata.Format#KEY_SAMPLE_RATE>
pub fn AudioMetadata_Format::get_key_sample_rate() -> AudioMetadata_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_audio_metadata_format__key_sample_rate.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      AudioMetadata_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioMetadata_Key::from_jobject(obj)
  }
}

///|
pub fn AudioMetadata_Format::key_sample_rate_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioMetadata_Format::cast(
  obj : T,
) -> AudioMetadata_Format? {
  @JniRuntime.cast(obj.as_jobject())
}
