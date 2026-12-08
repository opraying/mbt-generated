///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.PlaybackInfo>
/// java: android.media.session.MediaController$PlaybackInfo
pub struct MediaController_PlaybackInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaController_PlaybackInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaController_PlaybackInfo with fn from_jobject(
  obj,
) {
  MediaController_PlaybackInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaController_PlaybackInfo with fn static_class_name() {
  Some(b"android/media/session/MediaController$PlaybackInfo")
}

///|
pub impl Eq for MediaController_PlaybackInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaController_PlaybackInfo with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaController_PlaybackInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaController_PlaybackInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaController_PlaybackInfo with Eq::{equal, not_equal}

///|
pub extend MediaController_PlaybackInfo with Hash::{hash_combine, hash}

///|
pub extend MediaController_PlaybackInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaController_PlaybackInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaController_PlaybackInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaController_PlaybackInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaController_PlaybackInfo {
  fn as_media_controller_playback_info(Self) -> MediaController_PlaybackInfo
}

///|
pub impl IsMediaController_PlaybackInfo for MediaController_PlaybackInfo with fn as_media_controller_playback_info(
  self,
) {
  self
}

///|
pub extend MediaController_PlaybackInfo with IsMediaController_PlaybackInfo::{
  as_media_controller_playback_info,
}

///|
pub impl @AndroidOs.IsParcelable for MediaController_PlaybackInfo with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend MediaController_PlaybackInfo with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for MediaController_PlaybackInfo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaController_PlaybackInfo with @JavaLang.IsObject::{as_object}

///|
let f_media_controller_playback_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/session/MediaController$PlaybackInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/media/session/MediaController$PlaybackInfo;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.PlaybackInfo#CREATOR>
pub fn MediaController_PlaybackInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_media_controller_playback_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn MediaController_PlaybackInfo::creator_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.PlaybackInfo#PLAYBACK_TYPE_LOCAL>
pub const MediaController_PlaybackInfo_PLAYBACK_TYPE_LOCAL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.PlaybackInfo#PLAYBACK_TYPE_REMOTE>
pub const MediaController_PlaybackInfo_PLAYBACK_TYPE_REMOTE : Int32 = 2

///|
let m_media_controller_playback_info__audio_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$PlaybackInfo", b"getAudioAttributes", b"()Landroid/media/AudioAttributes;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.PlaybackInfo#getAudioAttributes()>
pub fn MediaController_PlaybackInfo::audio_attributes(
  self : MediaController_PlaybackInfo,
) -> @JniRuntime.JObject? {
  let value = m_media_controller_playback_info__audio_attributes.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_media_controller_playback_info__current_volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$PlaybackInfo", b"getCurrentVolume", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.PlaybackInfo#getCurrentVolume()>
pub fn MediaController_PlaybackInfo::current_volume(
  self : MediaController_PlaybackInfo,
) -> Int32 {
  let value = m_media_controller_playback_info__current_volume.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_media_controller_playback_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$PlaybackInfo", b"describeContents", b"()I",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.PlaybackInfo#describeContents()>
pub fn MediaController_PlaybackInfo::describe_contents(
  self : MediaController_PlaybackInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_controller_playback_info__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn MediaController_PlaybackInfo::describe_contents_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_controller_playback_info__max_volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$PlaybackInfo", b"getMaxVolume", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.PlaybackInfo#getMaxVolume()>
pub fn MediaController_PlaybackInfo::max_volume(
  self : MediaController_PlaybackInfo,
) -> Int32 {
  let value = m_media_controller_playback_info__max_volume.invoke_i32_0(self.0)
  value
}

///|
let m_media_controller_playback_info__playback_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$PlaybackInfo", b"getPlaybackType", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.PlaybackInfo#getPlaybackType()>
pub fn MediaController_PlaybackInfo::playback_type(
  self : MediaController_PlaybackInfo,
) -> Int32 {
  let value = m_media_controller_playback_info__playback_type.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_media_controller_playback_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$PlaybackInfo", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.PlaybackInfo#toString()>
pub fn MediaController_PlaybackInfo::to_string_(
  self : MediaController_PlaybackInfo,
) -> String? {
  let value = m_media_controller_playback_info__to_string_.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_media_controller_playback_info__volume_control : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$PlaybackInfo", b"getVolumeControl", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.PlaybackInfo#getVolumeControl()>
pub fn MediaController_PlaybackInfo::volume_control(
  self : MediaController_PlaybackInfo,
) -> Int32 {
  let value = m_media_controller_playback_info__volume_control.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_media_controller_playback_info__volume_control_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$PlaybackInfo", b"getVolumeControlId", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.PlaybackInfo#getVolumeControlId()>
pub fn MediaController_PlaybackInfo::volume_control_id(
  self : MediaController_PlaybackInfo,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_controller_playback_info__volume_control_id.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn MediaController_PlaybackInfo::volume_control_id_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_controller_playback_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$PlaybackInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.PlaybackInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] MediaController_PlaybackInfo::write_to_parcel(
  self : MediaController_PlaybackInfo,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_media_controller_playback_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn MediaController_PlaybackInfo::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaController_PlaybackInfo::cast(
  obj : T,
) -> MediaController_PlaybackInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
