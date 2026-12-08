///|
/// Class for MediaPlayer to return each audio/video/subtitle track's metadata.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.TrackInfo>
/// java: android.media.MediaPlayer$TrackInfo
pub struct MediaPlayer_TrackInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_TrackInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_TrackInfo with fn from_jobject(
  obj,
) {
  MediaPlayer_TrackInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_TrackInfo with fn static_class_name() {
  Some(b"android/media/MediaPlayer$TrackInfo")
}

///|
pub impl Eq for MediaPlayer_TrackInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaPlayer_TrackInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaPlayer_TrackInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaPlayer_TrackInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaPlayer_TrackInfo with Eq::{equal, not_equal}

///|
pub extend MediaPlayer_TrackInfo with Hash::{hash_combine, hash}

///|
pub extend MediaPlayer_TrackInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaPlayer_TrackInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaPlayer_TrackInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaPlayer_TrackInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaPlayer_TrackInfo {
  fn as_media_player_track_info(Self) -> MediaPlayer_TrackInfo
}

///|
pub impl IsMediaPlayer_TrackInfo for MediaPlayer_TrackInfo with fn as_media_player_track_info(
  self,
) {
  self
}

///|
pub extend MediaPlayer_TrackInfo with IsMediaPlayer_TrackInfo::{
  as_media_player_track_info,
}

///|
pub impl @AndroidOs.IsParcelable for MediaPlayer_TrackInfo with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend MediaPlayer_TrackInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for MediaPlayer_TrackInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaPlayer_TrackInfo with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.TrackInfo#MEDIA_TRACK_TYPE_AUDIO>
pub const MediaPlayer_TrackInfo_MEDIA_TRACK_TYPE_AUDIO : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.TrackInfo#MEDIA_TRACK_TYPE_METADATA>
pub const MediaPlayer_TrackInfo_MEDIA_TRACK_TYPE_METADATA : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.TrackInfo#MEDIA_TRACK_TYPE_SUBTITLE>
pub const MediaPlayer_TrackInfo_MEDIA_TRACK_TYPE_SUBTITLE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.TrackInfo#MEDIA_TRACK_TYPE_TIMEDTEXT>
pub const MediaPlayer_TrackInfo_MEDIA_TRACK_TYPE_TIMEDTEXT : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.TrackInfo#MEDIA_TRACK_TYPE_UNKNOWN>
pub const MediaPlayer_TrackInfo_MEDIA_TRACK_TYPE_UNKNOWN : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.TrackInfo#MEDIA_TRACK_TYPE_VIDEO>
pub const MediaPlayer_TrackInfo_MEDIA_TRACK_TYPE_VIDEO : Int32 = 1

///|
let m_media_player_track_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer$TrackInfo", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.TrackInfo#describeContents()>
pub fn MediaPlayer_TrackInfo::describe_contents(
  self : MediaPlayer_TrackInfo,
) -> Int32 {
  let value = m_media_player_track_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_media_player_track_info__format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer$TrackInfo", b"getFormat", b"()Landroid/media/MediaFormat;",
  false,
)

///|
/// Gets the `MediaFormat` of the track.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.TrackInfo#getFormat()>
pub fn MediaPlayer_TrackInfo::format(
  self : MediaPlayer_TrackInfo,
) -> MediaFormat? {
  let value = m_media_player_track_info__format.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(MediaFormat::from_jobject(obj))
  }
}

///|
let m_media_player_track_info__language : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer$TrackInfo", b"getLanguage", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the language code of the track.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.TrackInfo#getLanguage()>
pub fn MediaPlayer_TrackInfo::language(self : MediaPlayer_TrackInfo) -> String? {
  let value = m_media_player_track_info__language.invoke_string_0(self.0)
  value
}

///|
let m_media_player_track_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer$TrackInfo", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.TrackInfo#toString()>
pub fn MediaPlayer_TrackInfo::to_string_(
  self : MediaPlayer_TrackInfo,
) -> String? {
  let value = m_media_player_track_info__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_media_player_track_info__track_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer$TrackInfo", b"getTrackType", b"()I", false,
)

///|
/// Gets the track type.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.TrackInfo#getTrackType()>
pub fn MediaPlayer_TrackInfo::track_type(self : MediaPlayer_TrackInfo) -> Int32 {
  let value = m_media_player_track_info__track_type.invoke_i32_0(self.0)
  value
}

///|
let m_media_player_track_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer$TrackInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.TrackInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] MediaPlayer_TrackInfo::write_to_parcel(
  self : MediaPlayer_TrackInfo,
  dest : T,
  flags : Int32,
) -> Unit {
  m_media_player_track_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaPlayer_TrackInfo::cast(
  obj : T,
) -> MediaPlayer_TrackInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
