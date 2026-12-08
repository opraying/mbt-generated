///|
/// A class to encapsulate a collection of attributes describing information about an audio stream.
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes>
/// java: android.media.AudioAttributes
pub struct AudioAttributes(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioAttributes with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioAttributes with fn from_jobject(obj) {
  AudioAttributes(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioAttributes with fn static_class_name() {
  Some(b"android/media/AudioAttributes")
}

///|
pub impl Eq for AudioAttributes with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AudioAttributes with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioAttributes with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioAttributes with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioAttributes with Eq::{equal, not_equal}

///|
pub extend AudioAttributes with Hash::{hash_combine, hash}

///|
pub extend AudioAttributes with Show::{output, to_string}

///|
pub impl @debug.Debug for AudioAttributes with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AudioAttributes",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioAttributes with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioAttributes {
  fn as_audio_attributes(Self) -> AudioAttributes
}

///|
pub impl IsAudioAttributes for AudioAttributes with fn as_audio_attributes(self) {
  self
}

///|
pub extend AudioAttributes with IsAudioAttributes::{as_audio_attributes}

///|
pub impl @AndroidOs.IsParcelable for AudioAttributes with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend AudioAttributes with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for AudioAttributes with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioAttributes with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#ALLOW_CAPTURE_BY_ALL>
pub const AudioAttributes_ALLOW_CAPTURE_BY_ALL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#ALLOW_CAPTURE_BY_NONE>
pub const AudioAttributes_ALLOW_CAPTURE_BY_NONE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#ALLOW_CAPTURE_BY_SYSTEM>
pub const AudioAttributes_ALLOW_CAPTURE_BY_SYSTEM : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#CONTENT_TYPE_MOVIE>
pub const AudioAttributes_CONTENT_TYPE_MOVIE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#CONTENT_TYPE_MUSIC>
pub const AudioAttributes_CONTENT_TYPE_MUSIC : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#CONTENT_TYPE_SONIFICATION>
pub const AudioAttributes_CONTENT_TYPE_SONIFICATION : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#CONTENT_TYPE_SPEECH>
pub const AudioAttributes_CONTENT_TYPE_SPEECH : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#CONTENT_TYPE_UNKNOWN>
pub const AudioAttributes_CONTENT_TYPE_UNKNOWN : Int32 = 0

///|
let f_audio_attributes__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/AudioAttributes", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/media/AudioAttributes;>;
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#CREATOR>
pub fn AudioAttributes::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_audio_attributes__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#FLAG_AUDIBILITY_ENFORCED>
pub const AudioAttributes_FLAG_AUDIBILITY_ENFORCED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#FLAG_HW_AV_SYNC>
pub const AudioAttributes_FLAG_HW_AV_SYNC : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#FLAG_LOW_LATENCY>
pub const AudioAttributes_FLAG_LOW_LATENCY : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#SPATIALIZATION_BEHAVIOR_AUTO>
pub const AudioAttributes_SPATIALIZATION_BEHAVIOR_AUTO : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#SPATIALIZATION_BEHAVIOR_NEVER>
pub const AudioAttributes_SPATIALIZATION_BEHAVIOR_NEVER : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#USAGE_ALARM>
pub const AudioAttributes_USAGE_ALARM : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#USAGE_ASSISTANCE_ACCESSIBILITY>
pub const AudioAttributes_USAGE_ASSISTANCE_ACCESSIBILITY : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#USAGE_ASSISTANCE_NAVIGATION_GUIDANCE>
pub const AudioAttributes_USAGE_ASSISTANCE_NAVIGATION_GUIDANCE : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#USAGE_ASSISTANCE_SONIFICATION>
pub const AudioAttributes_USAGE_ASSISTANCE_SONIFICATION : Int32 = 13

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#USAGE_ASSISTANT>
pub const AudioAttributes_USAGE_ASSISTANT : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#USAGE_GAME>
pub const AudioAttributes_USAGE_GAME : Int32 = 14

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#USAGE_MEDIA>
pub const AudioAttributes_USAGE_MEDIA : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#USAGE_NOTIFICATION>
pub const AudioAttributes_USAGE_NOTIFICATION : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#USAGE_NOTIFICATION_COMMUNICATION_DELAYED>
pub const AudioAttributes_USAGE_NOTIFICATION_COMMUNICATION_DELAYED : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#USAGE_NOTIFICATION_COMMUNICATION_INSTANT>
pub const AudioAttributes_USAGE_NOTIFICATION_COMMUNICATION_INSTANT : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#USAGE_NOTIFICATION_COMMUNICATION_REQUEST>
pub const AudioAttributes_USAGE_NOTIFICATION_COMMUNICATION_REQUEST : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#USAGE_NOTIFICATION_EVENT>
pub const AudioAttributes_USAGE_NOTIFICATION_EVENT : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#USAGE_NOTIFICATION_RINGTONE>
pub const AudioAttributes_USAGE_NOTIFICATION_RINGTONE : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#USAGE_UNKNOWN>
pub const AudioAttributes_USAGE_UNKNOWN : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#USAGE_VOICE_COMMUNICATION>
pub const AudioAttributes_USAGE_VOICE_COMMUNICATION : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#USAGE_VOICE_COMMUNICATION_SIGNALLING>
pub const AudioAttributes_USAGE_VOICE_COMMUNICATION_SIGNALLING : Int32 = 3

///|
let m_audio_attributes__allowed_capture_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioAttributes", b"getAllowedCapturePolicy", b"()I", false,
)

///|
/// Return the capture policy.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#getAllowedCapturePolicy()>
pub fn AudioAttributes::allowed_capture_policy(
  self : AudioAttributes,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_audio_attributes__allowed_capture_policy.invoke_i32_0(self.0)
  value
}

///|
pub fn AudioAttributes::allowed_capture_policy_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_attributes__are_haptic_channels_muted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioAttributes", b"areHapticChannelsMuted", b"()Z", false,
)

///|
/// Return if haptic channels are muted.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#areHapticChannelsMuted()>
pub fn AudioAttributes::are_haptic_channels_muted(
  self : AudioAttributes,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_audio_attributes__are_haptic_channels_muted.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn AudioAttributes::are_haptic_channels_muted_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_attributes__content_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioAttributes", b"getContentType", b"()I", false,
)

///|
/// Return the content type.
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#getContentType()>
pub fn AudioAttributes::content_type(self : AudioAttributes) -> Int32 {
  let value = m_audio_attributes__content_type.invoke_i32_0(self.0)
  value
}

///|
let m_audio_attributes__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioAttributes", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#describeContents()>
pub fn AudioAttributes::describe_contents(self : AudioAttributes) -> Int32 {
  let value = m_audio_attributes__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_audio_attributes__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioAttributes", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AudioAttributes::equals(
  self : AudioAttributes,
  o : T,
) -> Bool {
  let value = m_audio_attributes__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_audio_attributes__flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioAttributes", b"getFlags", b"()I", false,
)

///|
/// Return the flags.
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#getFlags()>
pub fn AudioAttributes::flags(self : AudioAttributes) -> Int32 {
  let value = m_audio_attributes__flags.invoke_i32_0(self.0)
  value
}

///|
let m_audio_attributes__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioAttributes", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#hashCode()>
pub fn AudioAttributes::hash_code(self : AudioAttributes) -> Int32 {
  let value = m_audio_attributes__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_audio_attributes__is_content_spatialized : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioAttributes", b"isContentSpatialized", b"()Z", false,
)

///|
/// Return true if the audio content associated with these attributes has already been spatialized, that is it has already been processed to offer a binaural or transaural immersive audio
/// Since: Android 32 (API 32) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#isContentSpatialized()>
pub fn AudioAttributes::is_content_spatialized(
  self : AudioAttributes,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(32)
  let value = m_audio_attributes__is_content_spatialized.invoke_bool_0(self.0)
  value
}

///|
pub fn AudioAttributes::is_content_spatialized_available() -> Bool {
  @JniRuntime.api_available(32)
}

///|
let m_audio_attributes__spatialization_behavior : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioAttributes", b"getSpatializationBehavior", b"()I", false,
)

///|
/// Return the behavior affecting whether spatialization will be used.
/// Since: Android 32 (API 32) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#getSpatializationBehavior()>
pub fn AudioAttributes::spatialization_behavior(
  self : AudioAttributes,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(32)
  let value = m_audio_attributes__spatialization_behavior.invoke_i32_0(self.0)
  value
}

///|
pub fn AudioAttributes::spatialization_behavior_available() -> Bool {
  @JniRuntime.api_available(32)
}

///|
let m_audio_attributes__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioAttributes", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#toString()>
pub fn AudioAttributes::to_string_(self : AudioAttributes) -> String? {
  let value = m_audio_attributes__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_audio_attributes__usage : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioAttributes", b"getUsage", b"()I", false,
)

///|
/// Return the usage.
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#getUsage()>
pub fn AudioAttributes::usage(self : AudioAttributes) -> Int32 {
  let value = m_audio_attributes__usage.invoke_i32_0(self.0)
  value
}

///|
let m_audio_attributes__volume_control_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioAttributes", b"getVolumeControlStream", b"()I", false,
)

///|
/// Returns the stream type matching this `AudioAttributes` instance for volume control.
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#getVolumeControlStream()>
pub fn AudioAttributes::volume_control_stream(self : AudioAttributes) -> Int32 {
  let value = m_audio_attributes__volume_control_stream.invoke_i32_0(self.0)
  value
}

///|
let m_audio_attributes__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioAttributes", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] AudioAttributes::write_to_parcel(
  self : AudioAttributes,
  dest : T,
  flags : Int32,
) -> Unit {
  m_audio_attributes__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioAttributes::cast(
  obj : T,
) -> AudioAttributes? {
  @JniRuntime.cast(obj.as_jobject())
}
