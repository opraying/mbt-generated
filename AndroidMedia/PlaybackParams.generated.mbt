///|
/// Structure for common playback params.
/// Docs: <https://developer.android.com/reference/android/media/PlaybackParams>
/// java: android.media.PlaybackParams
pub struct PlaybackParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PlaybackParams with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PlaybackParams with fn from_jobject(obj) {
  PlaybackParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for PlaybackParams with fn static_class_name() {
  Some(b"android/media/PlaybackParams")
}

///|
pub impl Eq for PlaybackParams with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PlaybackParams with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PlaybackParams with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PlaybackParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PlaybackParams with Eq::{equal, not_equal}

///|
pub extend PlaybackParams with Hash::{hash_combine, hash}

///|
pub extend PlaybackParams with Show::{output, to_string}

///|
pub impl @debug.Debug for PlaybackParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PlaybackParams",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PlaybackParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsPlaybackParams {
  fn as_playback_params(Self) -> PlaybackParams
}

///|
pub impl IsPlaybackParams for PlaybackParams with fn as_playback_params(self) {
  self
}

///|
pub extend PlaybackParams with IsPlaybackParams::{as_playback_params}

///|
pub impl @AndroidOs.IsParcelable for PlaybackParams with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend PlaybackParams with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for PlaybackParams with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PlaybackParams with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/PlaybackParams#AUDIO_FALLBACK_MODE_DEFAULT>
pub const PlaybackParams_AUDIO_FALLBACK_MODE_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/PlaybackParams#AUDIO_FALLBACK_MODE_FAIL>
pub const PlaybackParams_AUDIO_FALLBACK_MODE_FAIL : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/PlaybackParams#AUDIO_FALLBACK_MODE_MUTE>
pub const PlaybackParams_AUDIO_FALLBACK_MODE_MUTE : Int32 = 1

///|
let f_playback_params__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/PlaybackParams", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/media/PlaybackParams;>;
/// Docs: <https://developer.android.com/reference/android/media/PlaybackParams#CREATOR>
pub fn PlaybackParams::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_playback_params__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_playback_params__allow_defaults : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/PlaybackParams", b"allowDefaults", b"()Landroid/media/PlaybackParams;",
  false,
)

///|
/// Allows defaults to be returned for properties not set.
/// Docs: <https://developer.android.com/reference/android/media/PlaybackParams#allowDefaults()>
pub fn PlaybackParams::allow_defaults(self : PlaybackParams) -> PlaybackParams? {
  let value = m_playback_params__allow_defaults.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(PlaybackParams::from_jobject(obj))
  }
}

///|
let m_playback_params__audio_fallback_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/PlaybackParams", b"getAudioFallbackMode", b"()I", false,
)

///|
/// Retrieves the audio fallback mode.
/// Docs: <https://developer.android.com/reference/android/media/PlaybackParams#getAudioFallbackMode()>
pub fn PlaybackParams::audio_fallback_mode(self : PlaybackParams) -> Int32 {
  let value = m_playback_params__audio_fallback_mode.invoke_i32_0(self.0)
  value
}

///|
let m_playback_params__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/PlaybackParams", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/PlaybackParams#describeContents()>
pub fn PlaybackParams::describe_contents(self : PlaybackParams) -> Int32 {
  let value = m_playback_params__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_playback_params__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/PlaybackParams", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/PlaybackParams#PlaybackParams()>
pub fn PlaybackParams::new() -> PlaybackParams {
  let made = m_playback_params__new.invoke_new_0()
  match made {
    Some(obj) => PlaybackParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PlaybackParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_playback_params__pitch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/PlaybackParams", b"getPitch", b"()F", false,
)

///|
/// Retrieves the pitch factor.
/// Docs: <https://developer.android.com/reference/android/media/PlaybackParams#getPitch()>
pub fn PlaybackParams::pitch(self : PlaybackParams) -> Float {
  let value = m_playback_params__pitch.invoke_f32_0(self.0)
  value
}

///|
let m_playback_params__set_audio_fallback_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/PlaybackParams", b"setAudioFallbackMode", b"(I)Landroid/media/PlaybackParams;",
  false,
)

///|
/// Sets the audio fallback mode.
/// Docs: <https://developer.android.com/reference/android/media/PlaybackParams#setAudioFallbackMode(int)>
pub fn PlaybackParams::set_audio_fallback_mode(
  self : PlaybackParams,
  audio_fallback_mode : Int32,
) -> PlaybackParams? {
  let value = m_playback_params__set_audio_fallback_mode.invoke_obj_i32(
    self.0,
    audio_fallback_mode,
  )
  match value {
    None => None
    Some(obj) => Some(PlaybackParams::from_jobject(obj))
  }
}

///|
let m_playback_params__set_pitch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/PlaybackParams", b"setPitch", b"(F)Landroid/media/PlaybackParams;",
  false,
)

///|
/// Sets the pitch factor.
/// Docs: <https://developer.android.com/reference/android/media/PlaybackParams#setPitch(float)>
pub fn PlaybackParams::set_pitch(
  self : PlaybackParams,
  pitch : Float,
) -> PlaybackParams? {
  let args = m_playback_params__set_pitch.borrow_args(1)
  args.set_f32(0, pitch)
  let value = m_playback_params__set_pitch.invoke_obj(self.0, args)
  m_playback_params__set_pitch.release_args()
  match value {
    None => None
    Some(obj) => Some(PlaybackParams::from_jobject(obj))
  }
}

///|
let m_playback_params__set_speed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/PlaybackParams", b"setSpeed", b"(F)Landroid/media/PlaybackParams;",
  false,
)

///|
/// Sets the speed factor.
/// Docs: <https://developer.android.com/reference/android/media/PlaybackParams#setSpeed(float)>
pub fn PlaybackParams::set_speed(
  self : PlaybackParams,
  speed : Float,
) -> PlaybackParams? {
  let args = m_playback_params__set_speed.borrow_args(1)
  args.set_f32(0, speed)
  let value = m_playback_params__set_speed.invoke_obj(self.0, args)
  m_playback_params__set_speed.release_args()
  match value {
    None => None
    Some(obj) => Some(PlaybackParams::from_jobject(obj))
  }
}

///|
let m_playback_params__speed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/PlaybackParams", b"getSpeed", b"()F", false,
)

///|
/// Retrieves the speed factor.
/// Docs: <https://developer.android.com/reference/android/media/PlaybackParams#getSpeed()>
pub fn PlaybackParams::speed(self : PlaybackParams) -> Float {
  let value = m_playback_params__speed.invoke_f32_0(self.0)
  value
}

///|
let m_playback_params__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/PlaybackParams", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/PlaybackParams#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] PlaybackParams::write_to_parcel(
  self : PlaybackParams,
  dest : T,
  flags : Int32,
) -> Unit {
  m_playback_params__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] PlaybackParams::cast(
  obj : T,
) -> PlaybackParams? {
  @JniRuntime.cast(obj.as_jobject())
}
