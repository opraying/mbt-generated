///|
/// Allows you to enumerate available codecs, each specified as a `MediaCodecInfo` object, find a codec supporting a given format and query the capabilities of a given codec.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecList>
/// java: android.media.MediaCodecList
pub struct MediaCodecList(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaCodecList with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaCodecList with fn from_jobject(obj) {
  MediaCodecList(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaCodecList with fn static_class_name() {
  Some(b"android/media/MediaCodecList")
}

///|
pub impl Eq for MediaCodecList with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaCodecList with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaCodecList with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaCodecList with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaCodecList with Eq::{equal, not_equal}

///|
pub extend MediaCodecList with Hash::{hash_combine, hash}

///|
pub extend MediaCodecList with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaCodecList with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaCodecList",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaCodecList with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaCodecList {
  fn as_media_codec_list(Self) -> MediaCodecList
}

///|
pub impl IsMediaCodecList for MediaCodecList with fn as_media_codec_list(self) {
  self
}

///|
pub extend MediaCodecList with IsMediaCodecList::{as_media_codec_list}

///|
pub impl @JavaLang.IsObject for MediaCodecList with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaCodecList with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecList#ALL_CODECS>
pub const MediaCodecList_ALL_CODECS : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecList#REGULAR_CODECS>
pub const MediaCodecList_REGULAR_CODECS : Int32 = 0

///|
let m_media_codec_list__codec_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecList", b"getCodecCount", b"()I", true,
)

///|
/// Count the number of available (regular) codecs.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecList#getCodecCount()>
pub fn MediaCodecList::codec_count() -> Int32 {
  let value = m_media_codec_list__codec_count.invoke_static_i32_0()
  value
}

///|
let m_media_codec_list__codec_infos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecList", b"getCodecInfos", b"()[Landroid/media/MediaCodecInfo;",
  false,
)

///|
/// Returns the list of `MediaCodecInfo` objects for the list of media-codecs.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecList#getCodecInfos()>
pub fn MediaCodecList::codec_infos(
  self : MediaCodecList,
) -> @JniRuntime.JObjectArray[MediaCodecInfo]? {
  let value = m_media_codec_list__codec_infos.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_media_codec_list__find_decoder_for_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecList", b"findDecoderForFormat", b"(Landroid/media/MediaFormat;)Ljava/lang/String;",
  false,
)

///|
/// Find a decoder supporting a given `MediaFormat` in the list of media-codecs.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecList#findDecoderForFormat(android.media.MediaFormat)>
pub fn[T : IsMediaFormat] MediaCodecList::find_decoder_for_format(
  self : MediaCodecList,
  format : T,
) -> String? {
  let value = m_media_codec_list__find_decoder_for_format.invoke_string_obj(
    self.0,
    format.as_media_format().as_jobject(),
  )
  value
}

///|
let m_media_codec_list__find_encoder_for_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecList", b"findEncoderForFormat", b"(Landroid/media/MediaFormat;)Ljava/lang/String;",
  false,
)

///|
/// Find an encoder supporting a given `MediaFormat` in the list of media-codecs.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecList#findEncoderForFormat(android.media.MediaFormat)>
pub fn[T : IsMediaFormat] MediaCodecList::find_encoder_for_format(
  self : MediaCodecList,
  format : T,
) -> String? {
  let value = m_media_codec_list__find_encoder_for_format.invoke_string_obj(
    self.0,
    format.as_media_format().as_jobject(),
  )
  value
}

///|
let m_media_codec_list__get_codec_info_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecList", b"getCodecInfoAt", b"(I)Landroid/media/MediaCodecInfo;",
  true,
)

///|
/// Return the `MediaCodecInfo` object for the codec at the given `index` in the regular list.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecList#getCodecInfoAt(int)>
pub fn MediaCodecList::get_codec_info_at(index : Int32) -> MediaCodecInfo? {
  let value = m_media_codec_list__get_codec_info_at.invoke_static_obj_i32(index)
  match value {
    None => None
    Some(obj) => Some(MediaCodecInfo::from_jobject(obj))
  }
}

///|
let m_media_codec_list__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecList", b"<init>", b"(I)V", false,
)

///|
/// Create a list of media-codecs of a specific kind.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecList#MediaCodecList(int)>
pub fn MediaCodecList::new(kind : Int32) -> MediaCodecList {
  let made = m_media_codec_list__new.invoke_new_i32(kind)
  match made {
    Some(obj) => MediaCodecList::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaCodecList::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaCodecList::cast(
  obj : T,
) -> MediaCodecList? {
  @JniRuntime.cast(obj.as_jobject())
}
