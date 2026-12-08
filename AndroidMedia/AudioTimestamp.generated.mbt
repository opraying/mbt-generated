///|
/// Structure that groups a position in frame units relative to an assumed audio stream, together with the estimated time when that frame enters or leaves the audio processing pipeline
/// Docs: <https://developer.android.com/reference/android/media/AudioTimestamp>
/// java: android.media.AudioTimestamp
pub struct AudioTimestamp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioTimestamp with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioTimestamp with fn from_jobject(obj) {
  AudioTimestamp(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioTimestamp with fn static_class_name() {
  Some(b"android/media/AudioTimestamp")
}

///|
pub impl Eq for AudioTimestamp with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AudioTimestamp with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioTimestamp with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioTimestamp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioTimestamp with Eq::{equal, not_equal}

///|
pub extend AudioTimestamp with Hash::{hash_combine, hash}

///|
pub extend AudioTimestamp with Show::{output, to_string}

///|
pub impl @debug.Debug for AudioTimestamp with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AudioTimestamp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioTimestamp with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioTimestamp {
  fn as_audio_timestamp(Self) -> AudioTimestamp
}

///|
pub impl IsAudioTimestamp for AudioTimestamp with fn as_audio_timestamp(self) {
  self
}

///|
pub extend AudioTimestamp with IsAudioTimestamp::{as_audio_timestamp}

///|
pub impl @AndroidOs.IsParcelable for AudioTimestamp with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend AudioTimestamp with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for AudioTimestamp with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioTimestamp with @JavaLang.IsObject::{as_object}

///|
let f_audio_timestamp__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/AudioTimestamp", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/media/AudioTimestamp;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioTimestamp#CREATOR>
pub fn AudioTimestamp::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_audio_timestamp__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn AudioTimestamp::creator_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTimestamp#TIMEBASE_BOOTTIME>
pub const AudioTimestamp_TIMEBASE_BOOTTIME : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTimestamp#TIMEBASE_MONOTONIC>
pub const AudioTimestamp_TIMEBASE_MONOTONIC : Int32 = 0

///|
let f_audio_timestamp__frame_position : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/AudioTimestamp", b"framePosition", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTimestamp#framePosition>
pub fn AudioTimestamp::get_frame_position(self : AudioTimestamp) -> Int64 {
  f_audio_timestamp__frame_position.get_i64(self.0)
}

///|
pub fn AudioTimestamp::set_frame_position(
  self : AudioTimestamp,
  value : Int64,
) -> Unit {
  f_audio_timestamp__frame_position.set_i64(self.0, value)
}

///|
let f_audio_timestamp__nano_time : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/AudioTimestamp", b"nanoTime", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTimestamp#nanoTime>
pub fn AudioTimestamp::get_nano_time(self : AudioTimestamp) -> Int64 {
  f_audio_timestamp__nano_time.get_i64(self.0)
}

///|
pub fn AudioTimestamp::set_nano_time(
  self : AudioTimestamp,
  value : Int64,
) -> Unit {
  f_audio_timestamp__nano_time.set_i64(self.0, value)
}

///|
let m_audio_timestamp__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTimestamp", b"describeContents", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioTimestamp#describeContents()>
pub fn AudioTimestamp::describe_contents(
  self : AudioTimestamp,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_audio_timestamp__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn AudioTimestamp::describe_contents_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_audio_timestamp__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTimestamp", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTimestamp#AudioTimestamp()>
pub fn AudioTimestamp::new() -> AudioTimestamp {
  let made = m_audio_timestamp__new.invoke_new_0()
  match made {
    Some(obj) => AudioTimestamp::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AudioTimestamp::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_audio_timestamp__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTimestamp", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTimestamp#toString()>
pub fn AudioTimestamp::to_string_(self : AudioTimestamp) -> String? {
  let value = m_audio_timestamp__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_audio_timestamp__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTimestamp", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioTimestamp#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] AudioTimestamp::write_to_parcel(
  self : AudioTimestamp,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_audio_timestamp__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn AudioTimestamp::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioTimestamp::cast(
  obj : T,
) -> AudioTimestamp? {
  @JniRuntime.cast(obj.as_jobject())
}
