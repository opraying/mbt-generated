///|
/// Structure for common A/V sync params.
/// Docs: <https://developer.android.com/reference/android/media/SyncParams>
/// java: android.media.SyncParams
pub struct SyncParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SyncParams with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SyncParams with fn from_jobject(obj) {
  SyncParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for SyncParams with fn static_class_name() {
  Some(b"android/media/SyncParams")
}

///|
pub impl Eq for SyncParams with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SyncParams with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SyncParams with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SyncParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SyncParams with Eq::{equal, not_equal}

///|
pub extend SyncParams with Hash::{hash_combine, hash}

///|
pub extend SyncParams with Show::{output, to_string}

///|
pub impl @debug.Debug for SyncParams with fn to_repr(self) {
  @debug.Repr::opaque_("SyncParams", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SyncParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsSyncParams {
  fn as_sync_params(Self) -> SyncParams
}

///|
pub impl IsSyncParams for SyncParams with fn as_sync_params(self) {
  self
}

///|
pub extend SyncParams with IsSyncParams::{as_sync_params}

///|
pub impl @JavaLang.IsObject for SyncParams with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SyncParams with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/SyncParams#AUDIO_ADJUST_MODE_DEFAULT>
pub const SyncParams_AUDIO_ADJUST_MODE_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/SyncParams#AUDIO_ADJUST_MODE_RESAMPLE>
pub const SyncParams_AUDIO_ADJUST_MODE_RESAMPLE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/SyncParams#AUDIO_ADJUST_MODE_STRETCH>
pub const SyncParams_AUDIO_ADJUST_MODE_STRETCH : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/SyncParams#SYNC_SOURCE_AUDIO>
pub const SyncParams_SYNC_SOURCE_AUDIO : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/SyncParams#SYNC_SOURCE_DEFAULT>
pub const SyncParams_SYNC_SOURCE_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/SyncParams#SYNC_SOURCE_SYSTEM_CLOCK>
pub const SyncParams_SYNC_SOURCE_SYSTEM_CLOCK : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/SyncParams#SYNC_SOURCE_VSYNC>
pub const SyncParams_SYNC_SOURCE_VSYNC : Int32 = 3

///|
let m_sync_params__allow_defaults : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SyncParams", b"allowDefaults", b"()Landroid/media/SyncParams;",
  false,
)

///|
/// Allows defaults to be returned for properties not set.
/// Docs: <https://developer.android.com/reference/android/media/SyncParams#allowDefaults()>
pub fn SyncParams::allow_defaults(self : SyncParams) -> SyncParams? {
  let value = m_sync_params__allow_defaults.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SyncParams::from_jobject(obj))
  }
}

///|
let m_sync_params__audio_adjust_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SyncParams", b"getAudioAdjustMode", b"()I", false,
)

///|
/// Retrieves the audio adjust mode.
/// Docs: <https://developer.android.com/reference/android/media/SyncParams#getAudioAdjustMode()>
pub fn SyncParams::audio_adjust_mode(self : SyncParams) -> Int32 {
  let value = m_sync_params__audio_adjust_mode.invoke_i32_0(self.0)
  value
}

///|
let m_sync_params__frame_rate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SyncParams", b"getFrameRate", b"()F", false,
)

///|
/// Retrieves the video frame rate hint.
/// Docs: <https://developer.android.com/reference/android/media/SyncParams#getFrameRate()>
pub fn SyncParams::frame_rate(self : SyncParams) -> Float {
  let value = m_sync_params__frame_rate.invoke_f32_0(self.0)
  value
}

///|
let m_sync_params__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SyncParams", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/SyncParams#SyncParams()>
pub fn SyncParams::new() -> SyncParams {
  let made = m_sync_params__new.invoke_new_0()
  match made {
    Some(obj) => SyncParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SyncParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sync_params__set_audio_adjust_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SyncParams", b"setAudioAdjustMode", b"(I)Landroid/media/SyncParams;",
  false,
)

///|
/// Sets the audio adjust mode.
/// Docs: <https://developer.android.com/reference/android/media/SyncParams#setAudioAdjustMode(int)>
pub fn SyncParams::set_audio_adjust_mode(
  self : SyncParams,
  audio_adjust_mode : Int32,
) -> SyncParams? {
  let value = m_sync_params__set_audio_adjust_mode.invoke_obj_i32(
    self.0,
    audio_adjust_mode,
  )
  match value {
    None => None
    Some(obj) => Some(SyncParams::from_jobject(obj))
  }
}

///|
let m_sync_params__set_frame_rate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SyncParams", b"setFrameRate", b"(F)Landroid/media/SyncParams;",
  false,
)

///|
/// Sets the video frame rate hint to be used.
/// Docs: <https://developer.android.com/reference/android/media/SyncParams#setFrameRate(float)>
pub fn SyncParams::set_frame_rate(
  self : SyncParams,
  frame_rate : Float,
) -> SyncParams? {
  let args = m_sync_params__set_frame_rate.borrow_args(1)
  args.set_f32(0, frame_rate)
  let value = m_sync_params__set_frame_rate.invoke_obj(self.0, args)
  m_sync_params__set_frame_rate.release_args()
  match value {
    None => None
    Some(obj) => Some(SyncParams::from_jobject(obj))
  }
}

///|
let m_sync_params__set_sync_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SyncParams", b"setSyncSource", b"(I)Landroid/media/SyncParams;",
  false,
)

///|
/// Sets the sync source.
/// Docs: <https://developer.android.com/reference/android/media/SyncParams#setSyncSource(int)>
pub fn SyncParams::set_sync_source(
  self : SyncParams,
  sync_source : Int32,
) -> SyncParams? {
  let value = m_sync_params__set_sync_source.invoke_obj_i32(self.0, sync_source)
  match value {
    None => None
    Some(obj) => Some(SyncParams::from_jobject(obj))
  }
}

///|
let m_sync_params__set_tolerance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SyncParams", b"setTolerance", b"(F)Landroid/media/SyncParams;",
  false,
)

///|
/// Sets the tolerance. The default tolerance is platform specific, but is never more than 1/24.
/// Docs: <https://developer.android.com/reference/android/media/SyncParams#setTolerance(float)>
pub fn SyncParams::set_tolerance(
  self : SyncParams,
  tolerance : Float,
) -> SyncParams? {
  let args = m_sync_params__set_tolerance.borrow_args(1)
  args.set_f32(0, tolerance)
  let value = m_sync_params__set_tolerance.invoke_obj(self.0, args)
  m_sync_params__set_tolerance.release_args()
  match value {
    None => None
    Some(obj) => Some(SyncParams::from_jobject(obj))
  }
}

///|
let m_sync_params__sync_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SyncParams", b"getSyncSource", b"()I", false,
)

///|
/// Retrieves the sync source.
/// Docs: <https://developer.android.com/reference/android/media/SyncParams#getSyncSource()>
pub fn SyncParams::sync_source(self : SyncParams) -> Int32 {
  let value = m_sync_params__sync_source.invoke_i32_0(self.0)
  value
}

///|
let m_sync_params__tolerance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SyncParams", b"getTolerance", b"()F", false,
)

///|
/// Retrieves the tolerance factor.
/// Docs: <https://developer.android.com/reference/android/media/SyncParams#getTolerance()>
pub fn SyncParams::tolerance(self : SyncParams) -> Float {
  let value = m_sync_params__tolerance.invoke_f32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SyncParams::cast(obj : T) -> SyncParams? {
  @JniRuntime.cast(obj.as_jobject())
}
