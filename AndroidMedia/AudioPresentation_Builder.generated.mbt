///|
/// A builder class for creating `AudioPresentation` objects.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation.Builder>
/// java: android.media.AudioPresentation$Builder
pub struct AudioPresentation_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioPresentation_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioPresentation_Builder with fn from_jobject(
  obj,
) {
  AudioPresentation_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioPresentation_Builder with fn static_class_name() {
  Some(b"android/media/AudioPresentation$Builder")
}

///|
pub impl Eq for AudioPresentation_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AudioPresentation_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioPresentation_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioPresentation_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioPresentation_Builder with Eq::{equal, not_equal}

///|
pub extend AudioPresentation_Builder with Hash::{hash_combine, hash}

///|
pub extend AudioPresentation_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for AudioPresentation_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AudioPresentation_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioPresentation_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioPresentation_Builder {
  fn as_audio_presentation_builder(Self) -> AudioPresentation_Builder
}

///|
pub impl IsAudioPresentation_Builder for AudioPresentation_Builder with fn as_audio_presentation_builder(
  self,
) {
  self
}

///|
pub extend AudioPresentation_Builder with IsAudioPresentation_Builder::{
  as_audio_presentation_builder,
}

///|
pub impl @JavaLang.IsObject for AudioPresentation_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioPresentation_Builder with @JavaLang.IsObject::{as_object}

///|
let m_audio_presentation_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPresentation$Builder", b"build", b"()Landroid/media/AudioPresentation;",
  false,
)

///|
/// Creates a `AudioPresentation` instance with the specified fields.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation.Builder#build()>
pub fn AudioPresentation_Builder::build(
  self : AudioPresentation_Builder,
) -> AudioPresentation raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_audio_presentation_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioPresentation::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioPresentation::from_jobject(obj)
  }
}

///|
pub fn AudioPresentation_Builder::build_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_presentation_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPresentation$Builder", b"<init>", b"(I)V", false,
)

///|
/// Create a `Builder`. Any field that should be included in the `AudioPresentation` must be added.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation.Builder#Builder(int)>
pub fn AudioPresentation_Builder::new(
  presentation_id : Int32,
) -> AudioPresentation_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_audio_presentation_builder__new.invoke_new_i32(presentation_id)
  match made {
    Some(obj) => AudioPresentation_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AudioPresentation_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn AudioPresentation_Builder::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_presentation_builder__set_has_audio_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPresentation$Builder", b"setHasAudioDescription", b"(Z)Landroid/media/AudioPresentation$Builder;",
  false,
)

///|
/// Indicate whether the presentation contains audio description for the visually impaired.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation.Builder#setHasAudioDescription(boolean)>
pub fn AudioPresentation_Builder::set_has_audio_description(
  self : AudioPresentation_Builder,
  audio_description_available : Bool,
) -> AudioPresentation_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_audio_presentation_builder__set_has_audio_description.borrow_args(
    1,
  )
  args.set_bool(0, audio_description_available)
  let value = m_audio_presentation_builder__set_has_audio_description.invoke_obj(
    self.0,
    args,
  )
  m_audio_presentation_builder__set_has_audio_description.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioPresentation_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioPresentation_Builder::from_jobject(obj)
  }
}

///|
pub fn AudioPresentation_Builder::set_has_audio_description_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_presentation_builder__set_has_dialogue_enhancement : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPresentation$Builder", b"setHasDialogueEnhancement", b"(Z)Landroid/media/AudioPresentation$Builder;",
  false,
)

///|
/// Indicate whether the presentation supports dialogue enhancement.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation.Builder#setHasDialogueEnhancement(boolean)>
pub fn AudioPresentation_Builder::set_has_dialogue_enhancement(
  self : AudioPresentation_Builder,
  dialogue_enhancement_available : Bool,
) -> AudioPresentation_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_audio_presentation_builder__set_has_dialogue_enhancement.borrow_args(
    1,
  )
  args.set_bool(0, dialogue_enhancement_available)
  let value = m_audio_presentation_builder__set_has_dialogue_enhancement.invoke_obj(
    self.0,
    args,
  )
  m_audio_presentation_builder__set_has_dialogue_enhancement.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioPresentation_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioPresentation_Builder::from_jobject(obj)
  }
}

///|
pub fn AudioPresentation_Builder::set_has_dialogue_enhancement_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_presentation_builder__set_has_spoken_subtitles : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPresentation$Builder", b"setHasSpokenSubtitles", b"(Z)Landroid/media/AudioPresentation$Builder;",
  false,
)

///|
/// Indicate whether the presentation contains spoken subtitles for the visually impaired.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation.Builder#setHasSpokenSubtitles(boolean)>
pub fn AudioPresentation_Builder::set_has_spoken_subtitles(
  self : AudioPresentation_Builder,
  spoken_subtitles_available : Bool,
) -> AudioPresentation_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_audio_presentation_builder__set_has_spoken_subtitles.borrow_args(
    1,
  )
  args.set_bool(0, spoken_subtitles_available)
  let value = m_audio_presentation_builder__set_has_spoken_subtitles.invoke_obj(
    self.0,
    args,
  )
  m_audio_presentation_builder__set_has_spoken_subtitles.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioPresentation_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioPresentation_Builder::from_jobject(obj)
  }
}

///|
pub fn AudioPresentation_Builder::set_has_spoken_subtitles_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_presentation_builder__set_labels : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPresentation$Builder", b"setLabels", b"(Ljava/util/Map;)Landroid/media/AudioPresentation$Builder;",
  false,
)

///|
/// Sets locale / text label pairs describing the presentation.
/// signature: (Ljava/util/Map<Landroid/icu/util/ULocale;Ljava/lang/CharSequence;>;)Landroid/media/AudioPresentation$Builder;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation.Builder#setLabels(java.util.Map)>
pub fn[T : @JavaUtil.IsMap] AudioPresentation_Builder::set_labels(
  self : AudioPresentation_Builder,
  labels : T,
) -> AudioPresentation_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_audio_presentation_builder__set_labels.invoke_obj_obj(
    self.0,
    labels.as_map().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioPresentation_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioPresentation_Builder::from_jobject(obj)
  }
}

///|
pub fn AudioPresentation_Builder::set_labels_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_presentation_builder__set_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPresentation$Builder", b"setLocale", b"(Landroid/icu/util/ULocale;)Landroid/media/AudioPresentation$Builder;",
  false,
)

///|
/// Sets the language information of the audio presentation.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation.Builder#setLocale(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] AudioPresentation_Builder::set_locale(
  self : AudioPresentation_Builder,
  language : T,
) -> AudioPresentation_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_audio_presentation_builder__set_locale.invoke_obj_obj(
    self.0,
    language.as_u_locale().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioPresentation_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioPresentation_Builder::from_jobject(obj)
  }
}

///|
pub fn AudioPresentation_Builder::set_locale_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_presentation_builder__set_mastering_indication : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPresentation$Builder", b"setMasteringIndication", b"(I)Landroid/media/AudioPresentation$Builder;",
  false,
)

///|
/// Sets the mastering indication.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation.Builder#setMasteringIndication(int)>
pub fn AudioPresentation_Builder::set_mastering_indication(
  self : AudioPresentation_Builder,
  mastering_indication : Int32,
) -> AudioPresentation_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_audio_presentation_builder__set_mastering_indication.invoke_obj_i32(
    self.0,
    mastering_indication,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioPresentation_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioPresentation_Builder::from_jobject(obj)
  }
}

///|
pub fn AudioPresentation_Builder::set_mastering_indication_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_presentation_builder__set_program_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPresentation$Builder", b"setProgramId", b"(I)Landroid/media/AudioPresentation$Builder;",
  false,
)

///|
/// Sets the ProgramId to which this audio presentation refers.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation.Builder#setProgramId(int)>
pub fn AudioPresentation_Builder::set_program_id(
  self : AudioPresentation_Builder,
  program_id : Int32,
) -> AudioPresentation_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_audio_presentation_builder__set_program_id.invoke_obj_i32(
    self.0,
    program_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioPresentation_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioPresentation_Builder::from_jobject(obj)
  }
}

///|
pub fn AudioPresentation_Builder::set_program_id_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioPresentation_Builder::cast(
  obj : T,
) -> AudioPresentation_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
