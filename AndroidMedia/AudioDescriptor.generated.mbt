///|
/// The AudioDescriptor contains the information to describe the audio playback/capture capabilities.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioDescriptor>
/// java: android.media.AudioDescriptor
pub struct AudioDescriptor(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioDescriptor with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioDescriptor with fn from_jobject(obj) {
  AudioDescriptor(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioDescriptor with fn static_class_name() {
  Some(b"android/media/AudioDescriptor")
}

///|
pub impl Eq for AudioDescriptor with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AudioDescriptor with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioDescriptor with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioDescriptor with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioDescriptor with Eq::{equal, not_equal}

///|
pub extend AudioDescriptor with Hash::{hash_combine, hash}

///|
pub extend AudioDescriptor with Show::{output, to_string}

///|
pub impl @debug.Debug for AudioDescriptor with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AudioDescriptor",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioDescriptor with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioDescriptor {
  fn as_audio_descriptor(Self) -> AudioDescriptor
}

///|
pub impl IsAudioDescriptor for AudioDescriptor with fn as_audio_descriptor(self) {
  self
}

///|
pub extend AudioDescriptor with IsAudioDescriptor::{as_audio_descriptor}

///|
pub impl @AndroidOs.IsParcelable for AudioDescriptor with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend AudioDescriptor with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for AudioDescriptor with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioDescriptor with @JavaLang.IsObject::{as_object}

///|
let f_audio_descriptor__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/AudioDescriptor", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/media/AudioDescriptor;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioDescriptor#CREATOR>
pub fn AudioDescriptor::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_audio_descriptor__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn AudioDescriptor::creator_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDescriptor#STANDARD_EDID>
pub const AudioDescriptor_STANDARD_EDID : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDescriptor#STANDARD_NONE>
pub const AudioDescriptor_STANDARD_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDescriptor#STANDARD_SADB>
pub const AudioDescriptor_STANDARD_SADB : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDescriptor#STANDARD_VSADB>
pub const AudioDescriptor_STANDARD_VSADB : Int32 = 3

///|
let m_audio_descriptor__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioDescriptor", b"describeContents", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioDescriptor#describeContents()>
pub fn AudioDescriptor::describe_contents(
  self : AudioDescriptor,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_audio_descriptor__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn AudioDescriptor::describe_contents_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_audio_descriptor__descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioDescriptor", b"getDescriptor", b"()[B", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioDescriptor#getDescriptor()>
pub fn AudioDescriptor::descriptor(
  self : AudioDescriptor,
) -> @JniRuntime.JByteArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_audio_descriptor__descriptor.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
pub fn AudioDescriptor::descriptor_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_descriptor__encapsulation_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioDescriptor", b"getEncapsulationType", b"()I", false,
)

///|
/// The encapsulation type indicates what encapsulation type is required when the framework is using this extra audio descriptor for playing to a device exposing this audio profile.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioDescriptor#getEncapsulationType()>
pub fn AudioDescriptor::encapsulation_type(
  self : AudioDescriptor,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_audio_descriptor__encapsulation_type.invoke_i32_0(self.0)
  value
}

///|
pub fn AudioDescriptor::encapsulation_type_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_descriptor__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioDescriptor", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioDescriptor#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AudioDescriptor::equals(
  self : AudioDescriptor,
  o : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_audio_descriptor__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
pub fn AudioDescriptor::equals_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_descriptor__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioDescriptor", b"hashCode", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioDescriptor#hashCode()>
pub fn AudioDescriptor::hash_code(
  self : AudioDescriptor,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_audio_descriptor__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn AudioDescriptor::hash_code_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_descriptor__standard : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioDescriptor", b"getStandard", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioDescriptor#getStandard()>
pub fn AudioDescriptor::standard(
  self : AudioDescriptor,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_audio_descriptor__standard.invoke_i32_0(self.0)
  value
}

///|
pub fn AudioDescriptor::standard_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_descriptor__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioDescriptor", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioDescriptor#toString()>
pub fn AudioDescriptor::to_string_(
  self : AudioDescriptor,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_audio_descriptor__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn AudioDescriptor::to_string__available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_descriptor__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioDescriptor", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioDescriptor#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] AudioDescriptor::write_to_parcel(
  self : AudioDescriptor,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_audio_descriptor__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn AudioDescriptor::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioDescriptor::cast(
  obj : T,
) -> AudioDescriptor? {
  @JniRuntime.cast(obj.as_jobject())
}
