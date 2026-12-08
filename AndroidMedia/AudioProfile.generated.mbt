///|
/// An AudioProfile is specific to an audio format and lists supported sampling rates and channel masks for that format.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioProfile>
/// java: android.media.AudioProfile
pub struct AudioProfile(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioProfile with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioProfile with fn from_jobject(obj) {
  AudioProfile(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioProfile with fn static_class_name() {
  Some(b"android/media/AudioProfile")
}

///|
pub impl Eq for AudioProfile with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AudioProfile with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioProfile with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioProfile with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioProfile with Eq::{equal, not_equal}

///|
pub extend AudioProfile with Hash::{hash_combine, hash}

///|
pub extend AudioProfile with Show::{output, to_string}

///|
pub impl @debug.Debug for AudioProfile with fn to_repr(self) {
  @debug.Repr::opaque_("AudioProfile", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend AudioProfile with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioProfile {
  fn as_audio_profile(Self) -> AudioProfile
}

///|
pub impl IsAudioProfile for AudioProfile with fn as_audio_profile(self) {
  self
}

///|
pub extend AudioProfile with IsAudioProfile::{as_audio_profile}

///|
pub impl @AndroidOs.IsParcelable for AudioProfile with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend AudioProfile with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for AudioProfile with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioProfile with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioProfile#AUDIO_ENCAPSULATION_TYPE_IEC61937>
pub const AudioProfile_AUDIO_ENCAPSULATION_TYPE_IEC61937 : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioProfile#AUDIO_ENCAPSULATION_TYPE_NONE>
pub const AudioProfile_AUDIO_ENCAPSULATION_TYPE_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioProfile#AUDIO_ENCAPSULATION_TYPE_PCM>
pub const AudioProfile_AUDIO_ENCAPSULATION_TYPE_PCM : Int32 = 2

///|
let f_audio_profile__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/AudioProfile", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/media/AudioProfile;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioProfile#CREATOR>
pub fn AudioProfile::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_audio_profile__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn AudioProfile::creator_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_audio_profile__channel_index_masks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioProfile", b"getChannelIndexMasks", b"()[I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioProfile#getChannelIndexMasks()>
pub fn AudioProfile::channel_index_masks(
  self : AudioProfile,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_audio_profile__channel_index_masks.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
pub fn AudioProfile::channel_index_masks_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_profile__channel_masks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioProfile", b"getChannelMasks", b"()[I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioProfile#getChannelMasks()>
pub fn AudioProfile::channel_masks(
  self : AudioProfile,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_audio_profile__channel_masks.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
pub fn AudioProfile::channel_masks_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_profile__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioProfile", b"describeContents", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioProfile#describeContents()>
pub fn AudioProfile::describe_contents(
  self : AudioProfile,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_audio_profile__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn AudioProfile::describe_contents_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_audio_profile__encapsulation_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioProfile", b"getEncapsulationType", b"()I", false,
)

///|
/// The encapsulation type indicates what encapsulation type is required when the framework is using this format when playing to a device exposing this audio profile.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioProfile#getEncapsulationType()>
pub fn AudioProfile::encapsulation_type(
  self : AudioProfile,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_audio_profile__encapsulation_type.invoke_i32_0(self.0)
  value
}

///|
pub fn AudioProfile::encapsulation_type_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_profile__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioProfile", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioProfile#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AudioProfile::equals(
  self : AudioProfile,
  o : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_audio_profile__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
pub fn AudioProfile::equals_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_profile__format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioProfile", b"getFormat", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioProfile#getFormat()>
pub fn AudioProfile::format(
  self : AudioProfile,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_audio_profile__format.invoke_i32_0(self.0)
  value
}

///|
pub fn AudioProfile::format_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_profile__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioProfile", b"hashCode", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioProfile#hashCode()>
pub fn AudioProfile::hash_code(
  self : AudioProfile,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_audio_profile__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn AudioProfile::hash_code_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_profile__sample_rates : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioProfile", b"getSampleRates", b"()[I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioProfile#getSampleRates()>
pub fn AudioProfile::sample_rates(
  self : AudioProfile,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_audio_profile__sample_rates.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
pub fn AudioProfile::sample_rates_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_profile__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioProfile", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioProfile#toString()>
pub fn AudioProfile::to_string_(
  self : AudioProfile,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_audio_profile__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn AudioProfile::to_string__available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_profile__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioProfile", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioProfile#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] AudioProfile::write_to_parcel(
  self : AudioProfile,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_audio_profile__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn AudioProfile::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioProfile::cast(obj : T) -> AudioProfile? {
  @JniRuntime.cast(obj.as_jobject())
}
