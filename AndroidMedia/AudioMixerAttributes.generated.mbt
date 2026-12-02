/// Class to represent the attributes of the audio mixer: its format, which represents by an `AudioFormat` object and mixer behavior.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMixerAttributes>
/// java: android.media.AudioMixerAttributes
pub struct AudioMixerAttributes(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for AudioMixerAttributes with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for AudioMixerAttributes with from_jobject(obj) {
  AudioMixerAttributes(obj)
}

pub impl @JniRuntime.JavaObject for AudioMixerAttributes with static_class_name() {
  Some(b"android/media/AudioMixerAttributes")
}

pub impl Eq for AudioMixerAttributes with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for AudioMixerAttributes with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for AudioMixerAttributes with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend AudioMixerAttributes with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend AudioMixerAttributes with Eq::{equal, not_equal}

pub extend AudioMixerAttributes with Hash::{hash_combine, hash}

pub extend AudioMixerAttributes with Show::{output, to_string}

pub impl @debug.Debug for AudioMixerAttributes with to_repr(self) {
  @debug.Repr::opaque_("AudioMixerAttributes", @debug.Repr::literal(self.0.to_string()))
}

pub extend AudioMixerAttributes with @debug.Debug::{to_repr}

pub(open) trait IsAudioMixerAttributes {
  as_audio_mixer_attributes(Self) -> AudioMixerAttributes
}

pub impl IsAudioMixerAttributes for AudioMixerAttributes with as_audio_mixer_attributes(self) {
  self
}

pub extend AudioMixerAttributes with IsAudioMixerAttributes::{as_audio_mixer_attributes}

pub impl @AndroidOs.IsParcelable for AudioMixerAttributes with as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

pub extend AudioMixerAttributes with @AndroidOs.IsParcelable::{as_parcelable}

pub impl @JavaLang.IsObject for AudioMixerAttributes with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend AudioMixerAttributes with @JavaLang.IsObject::{as_object}

let f_audio_mixer_attributes__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"android/media/AudioMixerAttributes", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true)
/// signature: Landroid/os/Parcelable$Creator<Landroid/media/AudioMixerAttributes;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMixerAttributes#CREATOR>
pub fn AudioMixerAttributes::get_creator() -> @AndroidOs.Parcelable_Creator[@JniRuntime.JObject] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_audio_mixer_attributes__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

pub fn AudioMixerAttributes::creator_available() -> Bool {
  @JniRuntime.api_available(34)
}

/// Docs: <https://developer.android.com/reference/android/media/AudioMixerAttributes#MIXER_BEHAVIOR_BIT_PERFECT>
pub const AudioMixerAttributes_MIXER_BEHAVIOR_BIT_PERFECT : Int = 1

/// Docs: <https://developer.android.com/reference/android/media/AudioMixerAttributes#MIXER_BEHAVIOR_DEFAULT>
pub const AudioMixerAttributes_MIXER_BEHAVIOR_DEFAULT : Int = 0

let m_audio_mixer_attributes__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/AudioMixerAttributes", b"describeContents", b"()I", false)
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMixerAttributes#describeContents()>
pub fn AudioMixerAttributes::describe_contents(self : AudioMixerAttributes) -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_audio_mixer_attributes__describe_contents.invoke_i32_0(self.0)
  value
}
pub fn AudioMixerAttributes::describe_contents_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_audio_mixer_attributes__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/AudioMixerAttributes", b"equals", b"(Ljava/lang/Object;)Z", false)
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMixerAttributes#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AudioMixerAttributes::equals(self : AudioMixerAttributes, o : T) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_audio_mixer_attributes__equals.invoke_bool_obj(self.0, o.as_object().as_jobject())
  value
}
pub fn AudioMixerAttributes::equals_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_audio_mixer_attributes__format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/AudioMixerAttributes", b"getFormat", b"()Landroid/media/AudioFormat;", false)
/// Return the format of the audio mixer.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMixerAttributes#getFormat()>
pub fn AudioMixerAttributes::format(self : AudioMixerAttributes) -> AudioFormat raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_audio_mixer_attributes__format.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioFormat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioFormat::from_jobject(obj)
  }
}
pub fn AudioMixerAttributes::format_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_audio_mixer_attributes__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/AudioMixerAttributes", b"hashCode", b"()I", false)
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMixerAttributes#hashCode()>
pub fn AudioMixerAttributes::hash_code(self : AudioMixerAttributes) -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_audio_mixer_attributes__hash_code.invoke_i32_0(self.0)
  value
}
pub fn AudioMixerAttributes::hash_code_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_audio_mixer_attributes__mixer_behavior : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/AudioMixerAttributes", b"getMixerBehavior", b"()I", false)
/// Returns the mixer behavior for this set of mixer attributes.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMixerAttributes#getMixerBehavior()>
pub fn AudioMixerAttributes::mixer_behavior(self : AudioMixerAttributes) -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_audio_mixer_attributes__mixer_behavior.invoke_i32_0(self.0)
  value
}
pub fn AudioMixerAttributes::mixer_behavior_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_audio_mixer_attributes__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/AudioMixerAttributes", b"toString", b"()Ljava/lang/String;", false)
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMixerAttributes#toString()>
pub fn AudioMixerAttributes::to_string_(self : AudioMixerAttributes) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_audio_mixer_attributes__to_string_.invoke_string_0(self.0)
  value
}
pub fn AudioMixerAttributes::to_string__available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_audio_mixer_attributes__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/AudioMixerAttributes", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false)
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMixerAttributes#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] AudioMixerAttributes::write_to_parcel(self : AudioMixerAttributes, dest : T, flags : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_audio_mixer_attributes__write_to_parcel.borrow_args(2)
  let held0 = dest.as_parcel().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  m_audio_mixer_attributes__write_to_parcel.invoke_void(self.0, args)
  m_audio_mixer_attributes__write_to_parcel.release_args()
  @JniRuntime.keepalive(held0)
}
pub fn AudioMixerAttributes::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(34)
}

pub fn[T : @JniRuntime.JavaObject] AudioMixerAttributes::cast(obj : T) -> AudioMixerAttributes? {
  @JniRuntime.cast(obj.as_jobject())
}

