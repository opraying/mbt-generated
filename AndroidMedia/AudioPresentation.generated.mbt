///|
/// The AudioPresentation class encapsulates the information that describes an audio presentation which is available in next generation audio content.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation>
/// java: android.media.AudioPresentation
pub struct AudioPresentation(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioPresentation with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioPresentation with fn from_jobject(obj) {
  AudioPresentation(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioPresentation with fn static_class_name() {
  Some(b"android/media/AudioPresentation")
}

///|
pub impl Eq for AudioPresentation with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AudioPresentation with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioPresentation with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioPresentation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioPresentation with Eq::{equal, not_equal}

///|
pub extend AudioPresentation with Hash::{hash_combine, hash}

///|
pub extend AudioPresentation with Show::{output, to_string}

///|
pub impl @debug.Debug for AudioPresentation with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AudioPresentation",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioPresentation with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioPresentation {
  fn as_audio_presentation(Self) -> AudioPresentation
}

///|
pub impl IsAudioPresentation for AudioPresentation with fn as_audio_presentation(
  self,
) {
  self
}

///|
pub extend AudioPresentation with IsAudioPresentation::{as_audio_presentation}

///|
pub impl @AndroidOs.IsParcelable for AudioPresentation with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend AudioPresentation with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for AudioPresentation with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioPresentation with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation#CONTENT_COMMENTARY>
pub const AudioPresentation_CONTENT_COMMENTARY : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation#CONTENT_DIALOG>
pub const AudioPresentation_CONTENT_DIALOG : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation#CONTENT_EMERGENCY>
pub const AudioPresentation_CONTENT_EMERGENCY : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation#CONTENT_HEARING_IMPAIRED>
pub const AudioPresentation_CONTENT_HEARING_IMPAIRED : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation#CONTENT_MAIN>
pub const AudioPresentation_CONTENT_MAIN : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation#CONTENT_MUSIC_AND_EFFECTS>
pub const AudioPresentation_CONTENT_MUSIC_AND_EFFECTS : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation#CONTENT_UNKNOWN>
pub const AudioPresentation_CONTENT_UNKNOWN : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation#CONTENT_VISUALLY_IMPAIRED>
pub const AudioPresentation_CONTENT_VISUALLY_IMPAIRED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation#CONTENT_VOICEOVER>
pub const AudioPresentation_CONTENT_VOICEOVER : Int32 = 7

///|
let f_audio_presentation__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/AudioPresentation", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/media/AudioPresentation;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation#CREATOR>
pub fn AudioPresentation::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_audio_presentation__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn AudioPresentation::creator_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation#MASTERED_FOR_3D>
pub const AudioPresentation_MASTERED_FOR_3D : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation#MASTERED_FOR_HEADPHONE>
pub const AudioPresentation_MASTERED_FOR_HEADPHONE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation#MASTERED_FOR_STEREO>
pub const AudioPresentation_MASTERED_FOR_STEREO : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation#MASTERED_FOR_SURROUND>
pub const AudioPresentation_MASTERED_FOR_SURROUND : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation#MASTERING_NOT_INDICATED>
pub const AudioPresentation_MASTERING_NOT_INDICATED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation#PRESENTATION_ID_UNKNOWN>
pub const AudioPresentation_PRESENTATION_ID_UNKNOWN : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation#PROGRAM_ID_UNKNOWN>
pub const AudioPresentation_PROGRAM_ID_UNKNOWN : Int32 = -1

///|
let m_audio_presentation__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPresentation", b"describeContents", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation#describeContents()>
pub fn AudioPresentation::describe_contents(
  self : AudioPresentation,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_audio_presentation__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn AudioPresentation::describe_contents_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_audio_presentation__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPresentation", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AudioPresentation::equals(
  self : AudioPresentation,
  o : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_audio_presentation__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
pub fn AudioPresentation::equals_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_audio_presentation__has_audio_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPresentation", b"hasAudioDescription", b"()Z", false,
)

///|
/// Indicates whether an audio description for the visually impaired is available.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation#hasAudioDescription()>
pub fn AudioPresentation::has_audio_description(
  self : AudioPresentation,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_audio_presentation__has_audio_description.invoke_bool_0(self.0)
  value
}

///|
pub fn AudioPresentation::has_audio_description_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_audio_presentation__has_dialogue_enhancement : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPresentation", b"hasDialogueEnhancement", b"()Z", false,
)

///|
/// Indicates whether dialogue enhancement is available.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation#hasDialogueEnhancement()>
pub fn AudioPresentation::has_dialogue_enhancement(
  self : AudioPresentation,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_audio_presentation__has_dialogue_enhancement.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn AudioPresentation::has_dialogue_enhancement_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_audio_presentation__has_spoken_subtitles : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPresentation", b"hasSpokenSubtitles", b"()Z", false,
)

///|
/// Indicates whether spoken subtitles for the visually impaired are available.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation#hasSpokenSubtitles()>
pub fn AudioPresentation::has_spoken_subtitles(
  self : AudioPresentation,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_audio_presentation__has_spoken_subtitles.invoke_bool_0(self.0)
  value
}

///|
pub fn AudioPresentation::has_spoken_subtitles_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_audio_presentation__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPresentation", b"hashCode", b"()I", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation#hashCode()>
pub fn AudioPresentation::hash_code(
  self : AudioPresentation,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_audio_presentation__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn AudioPresentation::hash_code_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_audio_presentation__labels : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPresentation", b"getLabels", b"()Ljava/util/Map;", false,
)

///|
/// signature: ()Ljava/util/Map<Ljava/util/Locale;Ljava/lang/String;>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation#getLabels()>
pub fn AudioPresentation::labels(
  self : AudioPresentation,
) -> @JavaUtil.Map[@JavaUtil.Locale, @JavaLang.JString]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_audio_presentation__labels.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Map::from_jobject(obj))
  }
}

///|
pub fn AudioPresentation::labels_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_audio_presentation__locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPresentation", b"getLocale", b"()Ljava/util/Locale;", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation#getLocale()>
pub fn AudioPresentation::locale(
  self : AudioPresentation,
) -> @JavaUtil.Locale? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_audio_presentation__locale.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Locale::from_jobject(obj))
  }
}

///|
pub fn AudioPresentation::locale_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_audio_presentation__mastering_indication : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPresentation", b"getMasteringIndication", b"()I", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation#getMasteringIndication()>
pub fn AudioPresentation::mastering_indication(
  self : AudioPresentation,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_audio_presentation__mastering_indication.invoke_i32_0(self.0)
  value
}

///|
pub fn AudioPresentation::mastering_indication_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_audio_presentation__presentation_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPresentation", b"getPresentationId", b"()I", false,
)

///|
/// Returns presentation ID used by the framework to select an audio presentation rendered by a decoder.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation#getPresentationId()>
pub fn AudioPresentation::presentation_id(
  self : AudioPresentation,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_audio_presentation__presentation_id.invoke_i32_0(self.0)
  value
}

///|
pub fn AudioPresentation::presentation_id_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_presentation__program_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPresentation", b"getProgramId", b"()I", false,
)

///|
/// Returns program ID used by the framework to select an audio presentation rendered by a decoder.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation#getProgramId()>
pub fn AudioPresentation::program_id(
  self : AudioPresentation,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_audio_presentation__program_id.invoke_i32_0(self.0)
  value
}

///|
pub fn AudioPresentation::program_id_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_presentation__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPresentation", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation#toString()>
pub fn AudioPresentation::to_string_(
  self : AudioPresentation,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_audio_presentation__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn AudioPresentation::to_string__available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_audio_presentation__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPresentation", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPresentation#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] AudioPresentation::write_to_parcel(
  self : AudioPresentation,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_audio_presentation__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn AudioPresentation::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioPresentation::cast(
  obj : T,
) -> AudioPresentation? {
  @JniRuntime.cast(obj.as_jobject())
}
