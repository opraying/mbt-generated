///|
/// Retrieves the predefined camcorder profile settings for camcorder applications.
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile>
/// java: android.media.CamcorderProfile
pub struct CamcorderProfile(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CamcorderProfile with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CamcorderProfile with fn from_jobject(obj) {
  CamcorderProfile(obj)
}

///|
pub impl @JniRuntime.JavaObject for CamcorderProfile with fn static_class_name() {
  Some(b"android/media/CamcorderProfile")
}

///|
pub impl Eq for CamcorderProfile with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CamcorderProfile with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CamcorderProfile with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CamcorderProfile with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CamcorderProfile with Eq::{equal, not_equal}

///|
pub extend CamcorderProfile with Hash::{hash_combine, hash}

///|
pub extend CamcorderProfile with Show::{output, to_string}

///|
pub impl @debug.Debug for CamcorderProfile with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CamcorderProfile",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CamcorderProfile with @debug.Debug::{to_repr}

///|
pub(open) trait IsCamcorderProfile {
  fn as_camcorder_profile(Self) -> CamcorderProfile
}

///|
pub impl IsCamcorderProfile for CamcorderProfile with fn as_camcorder_profile(
  self,
) {
  self
}

///|
pub extend CamcorderProfile with IsCamcorderProfile::{as_camcorder_profile}

///|
pub impl @JavaLang.IsObject for CamcorderProfile with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CamcorderProfile with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#QUALITY_1080P>
pub const CamcorderProfile_QUALITY_1080P : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#QUALITY_2160P>
pub const CamcorderProfile_QUALITY_2160P : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#QUALITY_2K>
pub const CamcorderProfile_QUALITY_2K : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#QUALITY_480P>
pub const CamcorderProfile_QUALITY_480P : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#QUALITY_4KDCI>
pub const CamcorderProfile_QUALITY_4KDCI : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#QUALITY_720P>
pub const CamcorderProfile_QUALITY_720P : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#QUALITY_8KUHD>
pub const CamcorderProfile_QUALITY_8KUHD : Int32 = 13

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#QUALITY_CIF>
pub const CamcorderProfile_QUALITY_CIF : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#QUALITY_HIGH>
pub const CamcorderProfile_QUALITY_HIGH : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#QUALITY_HIGH_SPEED_1080P>
pub const CamcorderProfile_QUALITY_HIGH_SPEED_1080P : Int32 = 2004

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#QUALITY_HIGH_SPEED_2160P>
pub const CamcorderProfile_QUALITY_HIGH_SPEED_2160P : Int32 = 2005

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#QUALITY_HIGH_SPEED_480P>
pub const CamcorderProfile_QUALITY_HIGH_SPEED_480P : Int32 = 2002

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#QUALITY_HIGH_SPEED_4KDCI>
pub const CamcorderProfile_QUALITY_HIGH_SPEED_4KDCI : Int32 = 2008

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#QUALITY_HIGH_SPEED_720P>
pub const CamcorderProfile_QUALITY_HIGH_SPEED_720P : Int32 = 2003

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#QUALITY_HIGH_SPEED_CIF>
pub const CamcorderProfile_QUALITY_HIGH_SPEED_CIF : Int32 = 2006

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#QUALITY_HIGH_SPEED_HIGH>
pub const CamcorderProfile_QUALITY_HIGH_SPEED_HIGH : Int32 = 2001

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#QUALITY_HIGH_SPEED_LOW>
pub const CamcorderProfile_QUALITY_HIGH_SPEED_LOW : Int32 = 2000

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#QUALITY_HIGH_SPEED_VGA>
pub const CamcorderProfile_QUALITY_HIGH_SPEED_VGA : Int32 = 2007

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#QUALITY_LOW>
pub const CamcorderProfile_QUALITY_LOW : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#QUALITY_QCIF>
pub const CamcorderProfile_QUALITY_QCIF : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#QUALITY_QHD>
pub const CamcorderProfile_QUALITY_QHD : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#QUALITY_QVGA>
pub const CamcorderProfile_QUALITY_QVGA : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#QUALITY_TIME_LAPSE_1080P>
pub const CamcorderProfile_QUALITY_TIME_LAPSE_1080P : Int32 = 1006

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#QUALITY_TIME_LAPSE_2160P>
pub const CamcorderProfile_QUALITY_TIME_LAPSE_2160P : Int32 = 1008

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#QUALITY_TIME_LAPSE_2K>
pub const CamcorderProfile_QUALITY_TIME_LAPSE_2K : Int32 = 1012

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#QUALITY_TIME_LAPSE_480P>
pub const CamcorderProfile_QUALITY_TIME_LAPSE_480P : Int32 = 1004

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#QUALITY_TIME_LAPSE_4KDCI>
pub const CamcorderProfile_QUALITY_TIME_LAPSE_4KDCI : Int32 = 1010

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#QUALITY_TIME_LAPSE_720P>
pub const CamcorderProfile_QUALITY_TIME_LAPSE_720P : Int32 = 1005

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#QUALITY_TIME_LAPSE_8KUHD>
pub const CamcorderProfile_QUALITY_TIME_LAPSE_8KUHD : Int32 = 1013

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#QUALITY_TIME_LAPSE_CIF>
pub const CamcorderProfile_QUALITY_TIME_LAPSE_CIF : Int32 = 1003

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#QUALITY_TIME_LAPSE_HIGH>
pub const CamcorderProfile_QUALITY_TIME_LAPSE_HIGH : Int32 = 1001

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#QUALITY_TIME_LAPSE_LOW>
pub const CamcorderProfile_QUALITY_TIME_LAPSE_LOW : Int32 = 1000

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#QUALITY_TIME_LAPSE_QCIF>
pub const CamcorderProfile_QUALITY_TIME_LAPSE_QCIF : Int32 = 1002

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#QUALITY_TIME_LAPSE_QHD>
pub const CamcorderProfile_QUALITY_TIME_LAPSE_QHD : Int32 = 1011

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#QUALITY_TIME_LAPSE_QVGA>
pub const CamcorderProfile_QUALITY_TIME_LAPSE_QVGA : Int32 = 1007

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#QUALITY_TIME_LAPSE_VGA>
pub const CamcorderProfile_QUALITY_TIME_LAPSE_VGA : Int32 = 1009

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#QUALITY_VGA>
pub const CamcorderProfile_QUALITY_VGA : Int32 = 9

///|
let f_camcorder_profile__audio_bit_rate : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/CamcorderProfile", b"audioBitRate", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#audioBitRate>
pub fn CamcorderProfile::get_audio_bit_rate(self : CamcorderProfile) -> Int32 {
  f_camcorder_profile__audio_bit_rate.get_i32(self.0)
}

///|
pub fn CamcorderProfile::set_audio_bit_rate(
  self : CamcorderProfile,
  value : Int32,
) -> Unit {
  f_camcorder_profile__audio_bit_rate.set_i32(self.0, value)
}

///|
let f_camcorder_profile__audio_channels : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/CamcorderProfile", b"audioChannels", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#audioChannels>
pub fn CamcorderProfile::get_audio_channels(self : CamcorderProfile) -> Int32 {
  f_camcorder_profile__audio_channels.get_i32(self.0)
}

///|
pub fn CamcorderProfile::set_audio_channels(
  self : CamcorderProfile,
  value : Int32,
) -> Unit {
  f_camcorder_profile__audio_channels.set_i32(self.0, value)
}

///|
let f_camcorder_profile__audio_codec : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/CamcorderProfile", b"audioCodec", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#audioCodec>
pub fn CamcorderProfile::get_audio_codec(self : CamcorderProfile) -> Int32 {
  f_camcorder_profile__audio_codec.get_i32(self.0)
}

///|
pub fn CamcorderProfile::set_audio_codec(
  self : CamcorderProfile,
  value : Int32,
) -> Unit {
  f_camcorder_profile__audio_codec.set_i32(self.0, value)
}

///|
let f_camcorder_profile__audio_sample_rate : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/CamcorderProfile", b"audioSampleRate", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#audioSampleRate>
pub fn CamcorderProfile::get_audio_sample_rate(
  self : CamcorderProfile,
) -> Int32 {
  f_camcorder_profile__audio_sample_rate.get_i32(self.0)
}

///|
pub fn CamcorderProfile::set_audio_sample_rate(
  self : CamcorderProfile,
  value : Int32,
) -> Unit {
  f_camcorder_profile__audio_sample_rate.set_i32(self.0, value)
}

///|
let f_camcorder_profile__duration : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/CamcorderProfile", b"duration", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#duration>
pub fn CamcorderProfile::get_duration(self : CamcorderProfile) -> Int32 {
  f_camcorder_profile__duration.get_i32(self.0)
}

///|
pub fn CamcorderProfile::set_duration(
  self : CamcorderProfile,
  value : Int32,
) -> Unit {
  f_camcorder_profile__duration.set_i32(self.0, value)
}

///|
let f_camcorder_profile__file_format : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/CamcorderProfile", b"fileFormat", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#fileFormat>
pub fn CamcorderProfile::get_file_format(self : CamcorderProfile) -> Int32 {
  f_camcorder_profile__file_format.get_i32(self.0)
}

///|
pub fn CamcorderProfile::set_file_format(
  self : CamcorderProfile,
  value : Int32,
) -> Unit {
  f_camcorder_profile__file_format.set_i32(self.0, value)
}

///|
let f_camcorder_profile__quality : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/CamcorderProfile", b"quality", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#quality>
pub fn CamcorderProfile::get_quality(self : CamcorderProfile) -> Int32 {
  f_camcorder_profile__quality.get_i32(self.0)
}

///|
pub fn CamcorderProfile::set_quality(
  self : CamcorderProfile,
  value : Int32,
) -> Unit {
  f_camcorder_profile__quality.set_i32(self.0, value)
}

///|
let f_camcorder_profile__video_bit_rate : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/CamcorderProfile", b"videoBitRate", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#videoBitRate>
pub fn CamcorderProfile::get_video_bit_rate(self : CamcorderProfile) -> Int32 {
  f_camcorder_profile__video_bit_rate.get_i32(self.0)
}

///|
pub fn CamcorderProfile::set_video_bit_rate(
  self : CamcorderProfile,
  value : Int32,
) -> Unit {
  f_camcorder_profile__video_bit_rate.set_i32(self.0, value)
}

///|
let f_camcorder_profile__video_codec : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/CamcorderProfile", b"videoCodec", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#videoCodec>
pub fn CamcorderProfile::get_video_codec(self : CamcorderProfile) -> Int32 {
  f_camcorder_profile__video_codec.get_i32(self.0)
}

///|
pub fn CamcorderProfile::set_video_codec(
  self : CamcorderProfile,
  value : Int32,
) -> Unit {
  f_camcorder_profile__video_codec.set_i32(self.0, value)
}

///|
let f_camcorder_profile__video_frame_height : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/CamcorderProfile", b"videoFrameHeight", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#videoFrameHeight>
pub fn CamcorderProfile::get_video_frame_height(
  self : CamcorderProfile,
) -> Int32 {
  f_camcorder_profile__video_frame_height.get_i32(self.0)
}

///|
pub fn CamcorderProfile::set_video_frame_height(
  self : CamcorderProfile,
  value : Int32,
) -> Unit {
  f_camcorder_profile__video_frame_height.set_i32(self.0, value)
}

///|
let f_camcorder_profile__video_frame_rate : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/CamcorderProfile", b"videoFrameRate", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#videoFrameRate>
pub fn CamcorderProfile::get_video_frame_rate(self : CamcorderProfile) -> Int32 {
  f_camcorder_profile__video_frame_rate.get_i32(self.0)
}

///|
pub fn CamcorderProfile::set_video_frame_rate(
  self : CamcorderProfile,
  value : Int32,
) -> Unit {
  f_camcorder_profile__video_frame_rate.set_i32(self.0, value)
}

///|
let f_camcorder_profile__video_frame_width : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/CamcorderProfile", b"videoFrameWidth", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#videoFrameWidth>
pub fn CamcorderProfile::get_video_frame_width(
  self : CamcorderProfile,
) -> Int32 {
  f_camcorder_profile__video_frame_width.get_i32(self.0)
}

///|
pub fn CamcorderProfile::set_video_frame_width(
  self : CamcorderProfile,
  value : Int32,
) -> Unit {
  f_camcorder_profile__video_frame_width.set_i32(self.0, value)
}

///|
let m_camcorder_profile__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/CamcorderProfile", b"get", b"(I)Landroid/media/CamcorderProfile;",
  true,
)

///|
/// Returns the default camcorder profile at the given quality level for the first back-facing camera on the device.
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#get(int)>
pub fn CamcorderProfile::get(quality : Int32) -> CamcorderProfile? {
  let value = m_camcorder_profile__get.invoke_static_obj_i32(quality)
  match value {
    None => None
    Some(obj) => Some(CamcorderProfile::from_jobject(obj))
  }
}

///|
let m_camcorder_profile__get_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/CamcorderProfile", b"getAll", b"(Ljava/lang/String;I)Landroid/media/EncoderProfiles;",
  true,
)

///|
/// Returns all encoder profiles of a camcorder profile for the given camera at the given quality level.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#getAll(java.lang.String,%20int)>
pub fn CamcorderProfile::get_all(
  camera_id : String,
  quality : Int32,
) -> EncoderProfiles? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_camcorder_profile__get_all.borrow_args(2)
  args.set_string(0, camera_id)
  args.set_i32(1, quality)
  let value = m_camcorder_profile__get_all.invoke_static_obj(args)
  args.drop_locals()
  m_camcorder_profile__get_all.release_args()
  match value {
    None => None
    Some(obj) => Some(EncoderProfiles::from_jobject(obj))
  }
}

///|
pub fn CamcorderProfile::get_all_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_camcorder_profile__get_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/CamcorderProfile", b"get", b"(II)Landroid/media/CamcorderProfile;",
  true,
)

///|
/// Returns the default camcorder profile for the given camera at the given quality level.
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#get(int,%20int)>
pub fn CamcorderProfile::get_int(
  camera_id : Int32,
  quality : Int32,
) -> CamcorderProfile? {
  let args = m_camcorder_profile__get_int.borrow_args(2)
  args.set_i32(0, camera_id)
  args.set_i32(1, quality)
  let value = m_camcorder_profile__get_int.invoke_static_obj(args)
  m_camcorder_profile__get_int.release_args()
  match value {
    None => None
    Some(obj) => Some(CamcorderProfile::from_jobject(obj))
  }
}

///|
let m_camcorder_profile__has_profile : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/CamcorderProfile", b"hasProfile", b"(I)Z", true,
)

///|
/// Returns true if a camcorder profile exists for the first back-facing camera at the given quality level.
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#hasProfile(int)>
pub fn CamcorderProfile::has_profile(quality : Int32) -> Bool {
  let args = m_camcorder_profile__has_profile.borrow_args(1)
  args.set_i32(0, quality)
  let value = m_camcorder_profile__has_profile.invoke_static_bool(args)
  m_camcorder_profile__has_profile.release_args()
  value
}

///|
let m_camcorder_profile__has_profile_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/CamcorderProfile", b"hasProfile", b"(II)Z", true,
)

///|
/// Returns true if a camcorder profile exists for the given camera at the given quality level.
/// Docs: <https://developer.android.com/reference/android/media/CamcorderProfile#hasProfile(int,%20int)>
pub fn CamcorderProfile::has_profile_int(
  camera_id : Int32,
  quality : Int32,
) -> Bool {
  let args = m_camcorder_profile__has_profile_int.borrow_args(2)
  args.set_i32(0, camera_id)
  args.set_i32(1, quality)
  let value = m_camcorder_profile__has_profile_int.invoke_static_bool(args)
  m_camcorder_profile__has_profile_int.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] CamcorderProfile::cast(
  obj : T,
) -> CamcorderProfile? {
  @JniRuntime.cast(obj.as_jobject())
}
