///|
/// MediaMetadataRetriever class provides a unified interface for retrieving frame and meta data from an input media file.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever>
/// java: android.media.MediaMetadataRetriever
pub struct MediaMetadataRetriever(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaMetadataRetriever with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaMetadataRetriever with fn from_jobject(
  obj,
) {
  MediaMetadataRetriever(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaMetadataRetriever with fn static_class_name() {
  Some(b"android/media/MediaMetadataRetriever")
}

///|
pub impl Eq for MediaMetadataRetriever with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaMetadataRetriever with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaMetadataRetriever with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaMetadataRetriever with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaMetadataRetriever with Eq::{equal, not_equal}

///|
pub extend MediaMetadataRetriever with Hash::{hash_combine, hash}

///|
pub extend MediaMetadataRetriever with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaMetadataRetriever with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaMetadataRetriever",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaMetadataRetriever with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaMetadataRetriever {
  fn as_media_metadata_retriever(Self) -> MediaMetadataRetriever
}

///|
pub impl IsMediaMetadataRetriever for MediaMetadataRetriever with fn as_media_metadata_retriever(
  self,
) {
  self
}

///|
pub extend MediaMetadataRetriever with IsMediaMetadataRetriever::{
  as_media_metadata_retriever,
}

///|
pub impl @JavaLang.IsAutoCloseable for MediaMetadataRetriever with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend MediaMetadataRetriever with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for MediaMetadataRetriever with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaMetadataRetriever with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_ALBUM>
pub const MediaMetadataRetriever_METADATA_KEY_ALBUM : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_ALBUMARTIST>
pub const MediaMetadataRetriever_METADATA_KEY_ALBUMARTIST : Int32 = 13

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_ARTIST>
pub const MediaMetadataRetriever_METADATA_KEY_ARTIST : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_AUTHOR>
pub const MediaMetadataRetriever_METADATA_KEY_AUTHOR : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_BITRATE>
pub const MediaMetadataRetriever_METADATA_KEY_BITRATE : Int32 = 20

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_BITS_PER_SAMPLE>
pub const MediaMetadataRetriever_METADATA_KEY_BITS_PER_SAMPLE : Int32 = 39

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_CAPTURE_FRAMERATE>
pub const MediaMetadataRetriever_METADATA_KEY_CAPTURE_FRAMERATE : Int32 = 25

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_CD_TRACK_NUMBER>
pub const MediaMetadataRetriever_METADATA_KEY_CD_TRACK_NUMBER : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_COLOR_RANGE>
pub const MediaMetadataRetriever_METADATA_KEY_COLOR_RANGE : Int32 = 37

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_COLOR_STANDARD>
pub const MediaMetadataRetriever_METADATA_KEY_COLOR_STANDARD : Int32 = 35

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_COLOR_TRANSFER>
pub const MediaMetadataRetriever_METADATA_KEY_COLOR_TRANSFER : Int32 = 36

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_COMPILATION>
pub const MediaMetadataRetriever_METADATA_KEY_COMPILATION : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_COMPOSER>
pub const MediaMetadataRetriever_METADATA_KEY_COMPOSER : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_DATE>
pub const MediaMetadataRetriever_METADATA_KEY_DATE : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_DISC_NUMBER>
pub const MediaMetadataRetriever_METADATA_KEY_DISC_NUMBER : Int32 = 14

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_DURATION>
pub const MediaMetadataRetriever_METADATA_KEY_DURATION : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_EXIF_LENGTH>
pub const MediaMetadataRetriever_METADATA_KEY_EXIF_LENGTH : Int32 = 34

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_EXIF_OFFSET>
pub const MediaMetadataRetriever_METADATA_KEY_EXIF_OFFSET : Int32 = 33

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_GENRE>
pub const MediaMetadataRetriever_METADATA_KEY_GENRE : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_HAS_AUDIO>
pub const MediaMetadataRetriever_METADATA_KEY_HAS_AUDIO : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_HAS_IMAGE>
pub const MediaMetadataRetriever_METADATA_KEY_HAS_IMAGE : Int32 = 26

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_HAS_VIDEO>
pub const MediaMetadataRetriever_METADATA_KEY_HAS_VIDEO : Int32 = 17

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_IMAGE_COUNT>
pub const MediaMetadataRetriever_METADATA_KEY_IMAGE_COUNT : Int32 = 27

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_IMAGE_HEIGHT>
pub const MediaMetadataRetriever_METADATA_KEY_IMAGE_HEIGHT : Int32 = 30

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_IMAGE_PRIMARY>
pub const MediaMetadataRetriever_METADATA_KEY_IMAGE_PRIMARY : Int32 = 28

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_IMAGE_ROTATION>
pub const MediaMetadataRetriever_METADATA_KEY_IMAGE_ROTATION : Int32 = 31

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_IMAGE_WIDTH>
pub const MediaMetadataRetriever_METADATA_KEY_IMAGE_WIDTH : Int32 = 29

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_LOCATION>
pub const MediaMetadataRetriever_METADATA_KEY_LOCATION : Int32 = 23

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_MIMETYPE>
pub const MediaMetadataRetriever_METADATA_KEY_MIMETYPE : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_NUM_TRACKS>
pub const MediaMetadataRetriever_METADATA_KEY_NUM_TRACKS : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_SAMPLERATE>
pub const MediaMetadataRetriever_METADATA_KEY_SAMPLERATE : Int32 = 38

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_TITLE>
pub const MediaMetadataRetriever_METADATA_KEY_TITLE : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_VIDEO_FRAME_COUNT>
pub const MediaMetadataRetriever_METADATA_KEY_VIDEO_FRAME_COUNT : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_VIDEO_HEIGHT>
pub const MediaMetadataRetriever_METADATA_KEY_VIDEO_HEIGHT : Int32 = 19

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_VIDEO_ROTATION>
pub const MediaMetadataRetriever_METADATA_KEY_VIDEO_ROTATION : Int32 = 24

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_VIDEO_WIDTH>
pub const MediaMetadataRetriever_METADATA_KEY_VIDEO_WIDTH : Int32 = 18

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_WRITER>
pub const MediaMetadataRetriever_METADATA_KEY_WRITER : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_XMP_LENGTH>
pub const MediaMetadataRetriever_METADATA_KEY_XMP_LENGTH : Int32 = 42

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_XMP_OFFSET>
pub const MediaMetadataRetriever_METADATA_KEY_XMP_OFFSET : Int32 = 41

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#METADATA_KEY_YEAR>
pub const MediaMetadataRetriever_METADATA_KEY_YEAR : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#OPTION_CLOSEST>
pub const MediaMetadataRetriever_OPTION_CLOSEST : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#OPTION_CLOSEST_SYNC>
pub const MediaMetadataRetriever_OPTION_CLOSEST_SYNC : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#OPTION_NEXT_SYNC>
pub const MediaMetadataRetriever_OPTION_NEXT_SYNC : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#OPTION_PREVIOUS_SYNC>
pub const MediaMetadataRetriever_OPTION_PREVIOUS_SYNC : Int32 = 0

///|
let m_media_metadata_retriever__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadataRetriever", b"close", b"()V", false,
)

///|
/// Releases any acquired resources.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#close()>
pub fn MediaMetadataRetriever::close(
  self : MediaMetadataRetriever,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_media_metadata_retriever__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
pub fn MediaMetadataRetriever::close_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_metadata_retriever__embedded_picture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadataRetriever", b"getEmbeddedPicture", b"()[B", false,
)

///|
/// Call this method after setDataSource().
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#getEmbeddedPicture()>
pub fn MediaMetadataRetriever::embedded_picture(
  self : MediaMetadataRetriever,
) -> @JniRuntime.JByteArray? {
  let value = m_media_metadata_retriever__embedded_picture.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_media_metadata_retriever__extract_metadata : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadataRetriever", b"extractMetadata", b"(I)Ljava/lang/String;",
  false,
)

///|
/// Call this method after setDataSource().
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#extractMetadata(int)>
pub fn MediaMetadataRetriever::extract_metadata(
  self : MediaMetadataRetriever,
  key_code : Int32,
) -> String? {
  let value = m_media_metadata_retriever__extract_metadata.invoke_string_i32(
    self.0,
    key_code,
  )
  value
}

///|
let m_media_metadata_retriever__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadataRetriever", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#finalize()>
pub fn MediaMetadataRetriever::finalize(
  self : MediaMetadataRetriever,
) -> Unit raise @JniRuntime.JniError {
  m_media_metadata_retriever__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_media_metadata_retriever__frame_at_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadataRetriever", b"getFrameAtTime", b"()Landroid/graphics/Bitmap;",
  false,
)

///|
/// Call this method after setDataSource().
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#getFrameAtTime()>
pub fn MediaMetadataRetriever::frame_at_time(
  self : MediaMetadataRetriever,
) -> @AndroidGraphics.Bitmap? {
  let value = m_media_metadata_retriever__frame_at_time.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
let m_media_metadata_retriever__get_frame_at_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadataRetriever", b"getFrameAtIndex", b"(I)Landroid/graphics/Bitmap;",
  false,
)

///|
/// This method is similar to `#getFrameAtIndex(int, BitmapParams)` except that the default for `BitmapParams` will be used.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#getFrameAtIndex(int)>
pub fn MediaMetadataRetriever::get_frame_at_index(
  self : MediaMetadataRetriever,
  frame_index : Int32,
) -> @AndroidGraphics.Bitmap? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_media_metadata_retriever__get_frame_at_index.invoke_obj_i32(
    self.0,
    frame_index,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
pub fn MediaMetadataRetriever::get_frame_at_index_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_metadata_retriever__get_frame_at_index_bitmap_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadataRetriever", b"getFrameAtIndex", b"(ILandroid/media/MediaMetadataRetriever$BitmapParams;)Landroid/graphics/Bitmap;",
  false,
)

///|
/// This method retrieves a video frame by its index.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#getFrameAtIndex(int,%20android.media.MediaMetadataRetriever.BitmapParams)>
pub fn[T : IsMediaMetadataRetriever_BitmapParams] MediaMetadataRetriever::get_frame_at_index_bitmap_params(
  self : MediaMetadataRetriever,
  frame_index : Int32,
  params : T,
) -> @AndroidGraphics.Bitmap? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_media_metadata_retriever__get_frame_at_index_bitmap_params.invoke_obj_i32_obj(
    self.0,
    frame_index,
    params.as_media_metadata_retriever_bitmap_params().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
pub fn MediaMetadataRetriever::get_frame_at_index_bitmap_params_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_metadata_retriever__get_frame_at_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadataRetriever", b"getFrameAtTime", b"(J)Landroid/graphics/Bitmap;",
  false,
)

///|
/// Call this method after setDataSource().
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#getFrameAtTime(long)>
pub fn MediaMetadataRetriever::get_frame_at_time(
  self : MediaMetadataRetriever,
  time_us : Int64,
) -> @AndroidGraphics.Bitmap? {
  let value = m_media_metadata_retriever__get_frame_at_time.invoke_obj_i64(
    self.0,
    time_us,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
let m_media_metadata_retriever__get_frame_at_time_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadataRetriever", b"getFrameAtTime", b"(JI)Landroid/graphics/Bitmap;",
  false,
)

///|
/// This method is similar to `#getFrameAtTime(long, int, BitmapParams)` except that the device will choose the actual `Bitmap.Config` to use.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#getFrameAtTime(long,%20int)>
pub fn MediaMetadataRetriever::get_frame_at_time_int(
  self : MediaMetadataRetriever,
  time_us : Int64,
  option : Int32,
) -> @AndroidGraphics.Bitmap? {
  let args = m_media_metadata_retriever__get_frame_at_time_int.borrow_args(2)
  args.set_i64(0, time_us)
  args.set_i32(1, option)
  let value = m_media_metadata_retriever__get_frame_at_time_int.invoke_obj(
    self.0,
    args,
  )
  m_media_metadata_retriever__get_frame_at_time_int.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
let m_media_metadata_retriever__get_frame_at_time_int_bitmap_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadataRetriever", b"getFrameAtTime", b"(JILandroid/media/MediaMetadataRetriever$BitmapParams;)Landroid/graphics/Bitmap;",
  false,
)

///|
/// Call this method after setDataSource().
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#getFrameAtTime(long,%20int,%20android.media.MediaMetadataRetriever.BitmapParams)>
pub fn[T : IsMediaMetadataRetriever_BitmapParams] MediaMetadataRetriever::get_frame_at_time_int_bitmap_params(
  self : MediaMetadataRetriever,
  time_us : Int64,
  option : Int32,
  params : T,
) -> @AndroidGraphics.Bitmap? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_metadata_retriever__get_frame_at_time_int_bitmap_params.borrow_args(
    3,
  )
  args.set_i64(0, time_us)
  args.set_i32(1, option)
  let held2 = params.as_media_metadata_retriever_bitmap_params().as_jobject()
  args.set_obj(2, held2)
  let value = m_media_metadata_retriever__get_frame_at_time_int_bitmap_params.invoke_obj(
    self.0,
    args,
  )
  m_media_metadata_retriever__get_frame_at_time_int_bitmap_params.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
pub fn MediaMetadataRetriever::get_frame_at_time_int_bitmap_params_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_metadata_retriever__get_frames_at_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadataRetriever", b"getFramesAtIndex", b"(II)Ljava/util/List;",
  false,
)

///|
/// This method is similar to `#getFramesAtIndex(int, int, BitmapParams)` except that the default for `BitmapParams` will be used.
/// signature: (II)Ljava/util/List<Landroid/graphics/Bitmap;>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#getFramesAtIndex(int,%20int)>
pub fn MediaMetadataRetriever::get_frames_at_index(
  self : MediaMetadataRetriever,
  frame_index : Int32,
  num_frames : Int32,
) -> @JavaUtil.List[@AndroidGraphics.Bitmap] raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_media_metadata_retriever__get_frames_at_index.invoke_obj_i32_i32(
    self.0,
    frame_index,
    num_frames,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn MediaMetadataRetriever::get_frames_at_index_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_metadata_retriever__get_frames_at_index_bitmap_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadataRetriever", b"getFramesAtIndex", b"(IILandroid/media/MediaMetadataRetriever$BitmapParams;)Ljava/util/List;",
  false,
)

///|
/// This method retrieves a consecutive set of video frames starting at the specified index.
/// signature: (IILandroid/media/MediaMetadataRetriever$BitmapParams;)Ljava/util/List<Landroid/graphics/Bitmap;>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#getFramesAtIndex(int,%20int,%20android.media.MediaMetadataRetriever.BitmapParams)>
pub fn[T : IsMediaMetadataRetriever_BitmapParams] MediaMetadataRetriever::get_frames_at_index_bitmap_params(
  self : MediaMetadataRetriever,
  frame_index : Int32,
  num_frames : Int32,
  params : T,
) -> @JavaUtil.List[@AndroidGraphics.Bitmap] raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_media_metadata_retriever__get_frames_at_index_bitmap_params.borrow_args(
    3,
  )
  args.set_i32(0, frame_index)
  args.set_i32(1, num_frames)
  let held2 = params.as_media_metadata_retriever_bitmap_params().as_jobject()
  args.set_obj(2, held2)
  let value = m_media_metadata_retriever__get_frames_at_index_bitmap_params.invoke_obj(
    self.0,
    args,
  )
  m_media_metadata_retriever__get_frames_at_index_bitmap_params.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn MediaMetadataRetriever::get_frames_at_index_bitmap_params_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_metadata_retriever__get_image_at_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadataRetriever", b"getImageAtIndex", b"(I)Landroid/graphics/Bitmap;",
  false,
)

///|
/// This method is similar to `#getImageAtIndex(int, BitmapParams)` except that the default for `BitmapParams` will be used.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#getImageAtIndex(int)>
pub fn MediaMetadataRetriever::get_image_at_index(
  self : MediaMetadataRetriever,
  image_index : Int32,
) -> @AndroidGraphics.Bitmap? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_media_metadata_retriever__get_image_at_index.invoke_obj_i32(
    self.0,
    image_index,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
pub fn MediaMetadataRetriever::get_image_at_index_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_metadata_retriever__get_image_at_index_bitmap_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadataRetriever", b"getImageAtIndex", b"(ILandroid/media/MediaMetadataRetriever$BitmapParams;)Landroid/graphics/Bitmap;",
  false,
)

///|
/// This method retrieves a still image by its index.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#getImageAtIndex(int,%20android.media.MediaMetadataRetriever.BitmapParams)>
pub fn[T : IsMediaMetadataRetriever_BitmapParams] MediaMetadataRetriever::get_image_at_index_bitmap_params(
  self : MediaMetadataRetriever,
  image_index : Int32,
  params : T,
) -> @AndroidGraphics.Bitmap? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_media_metadata_retriever__get_image_at_index_bitmap_params.invoke_obj_i32_obj(
    self.0,
    image_index,
    params.as_media_metadata_retriever_bitmap_params().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
pub fn MediaMetadataRetriever::get_image_at_index_bitmap_params_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_metadata_retriever__get_primary_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadataRetriever", b"getPrimaryImage", b"(Landroid/media/MediaMetadataRetriever$BitmapParams;)Landroid/graphics/Bitmap;",
  false,
)

///|
/// This method retrieves the primary image of the media content.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#getPrimaryImage(android.media.MediaMetadataRetriever.BitmapParams)>
pub fn[T : IsMediaMetadataRetriever_BitmapParams] MediaMetadataRetriever::get_primary_image(
  self : MediaMetadataRetriever,
  params : T,
) -> @AndroidGraphics.Bitmap? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_media_metadata_retriever__get_primary_image.invoke_obj_obj(
    self.0,
    params.as_media_metadata_retriever_bitmap_params().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
pub fn MediaMetadataRetriever::get_primary_image_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_metadata_retriever__get_scaled_frame_at_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadataRetriever", b"getScaledFrameAtTime", b"(JIII)Landroid/graphics/Bitmap;",
  false,
)

///|
/// This method is similar to `#getScaledFrameAtTime(long, int, int, int, BitmapParams)` except that the device will choose the actual `Bitmap.Config` to use.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#getScaledFrameAtTime(long,%20int,%20int,%20int)>
pub fn MediaMetadataRetriever::get_scaled_frame_at_time(
  self : MediaMetadataRetriever,
  time_us : Int64,
  option : Int32,
  dst_width : Int32,
  dst_height : Int32,
) -> @AndroidGraphics.Bitmap? raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let args = m_media_metadata_retriever__get_scaled_frame_at_time.borrow_args(4)
  args.set_i64(0, time_us)
  args.set_i32(1, option)
  args.set_i32(2, dst_width)
  args.set_i32(3, dst_height)
  let value = m_media_metadata_retriever__get_scaled_frame_at_time.invoke_obj(
    self.0,
    args,
  )
  m_media_metadata_retriever__get_scaled_frame_at_time.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
pub fn MediaMetadataRetriever::get_scaled_frame_at_time_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_media_metadata_retriever__get_scaled_frame_at_time_bitmap_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadataRetriever", b"getScaledFrameAtTime", b"(JIIILandroid/media/MediaMetadataRetriever$BitmapParams;)Landroid/graphics/Bitmap;",
  false,
)

///|
/// Retrieve a video frame near a given timestamp scaled to a desired size.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#getScaledFrameAtTime(long,%20int,%20int,%20int,%20android.media.MediaMetadataRetriever.BitmapParams)>
pub fn[T : IsMediaMetadataRetriever_BitmapParams] MediaMetadataRetriever::get_scaled_frame_at_time_bitmap_params(
  self : MediaMetadataRetriever,
  time_us : Int64,
  option : Int32,
  dst_width : Int32,
  dst_height : Int32,
  params : T,
) -> @AndroidGraphics.Bitmap? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_metadata_retriever__get_scaled_frame_at_time_bitmap_params.borrow_args(
    5,
  )
  args.set_i64(0, time_us)
  args.set_i32(1, option)
  args.set_i32(2, dst_width)
  args.set_i32(3, dst_height)
  let held4 = params.as_media_metadata_retriever_bitmap_params().as_jobject()
  args.set_obj(4, held4)
  let value = m_media_metadata_retriever__get_scaled_frame_at_time_bitmap_params.invoke_obj(
    self.0,
    args,
  )
  m_media_metadata_retriever__get_scaled_frame_at_time_bitmap_params.release_args()
  @JniRuntime.keepalive(held4)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
pub fn MediaMetadataRetriever::get_scaled_frame_at_time_bitmap_params_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_metadata_retriever__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadataRetriever", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#MediaMetadataRetriever()>
pub fn MediaMetadataRetriever::new() -> MediaMetadataRetriever {
  let made = m_media_metadata_retriever__new.invoke_new_0()
  match made {
    Some(obj) => MediaMetadataRetriever::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaMetadataRetriever::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_media_metadata_retriever__primary_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadataRetriever", b"getPrimaryImage", b"()Landroid/graphics/Bitmap;",
  false,
)

///|
/// This method is similar to `#getPrimaryImage(BitmapParams)` except that the default for `BitmapParams` will be used.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#getPrimaryImage()>
pub fn MediaMetadataRetriever::primary_image(
  self : MediaMetadataRetriever,
) -> @AndroidGraphics.Bitmap? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_media_metadata_retriever__primary_image.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
pub fn MediaMetadataRetriever::primary_image_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_metadata_retriever__release : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadataRetriever", b"release", b"()V", false,
)

///|
/// Releases any acquired resources.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#release()>
pub fn MediaMetadataRetriever::release(
  self : MediaMetadataRetriever,
) -> Unit raise @JniRuntime.JniError {
  m_media_metadata_retriever__release.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_media_metadata_retriever__set_data_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadataRetriever", b"setDataSource", b"(Ljava/io/FileDescriptor;)V",
  false,
)

///|
/// Sets the data source (FileDescriptor) to use.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#setDataSource(java.io.FileDescriptor)>
pub fn[T : @JavaIo.IsFileDescriptor] MediaMetadataRetriever::set_data_source(
  self : MediaMetadataRetriever,
  fd : T,
) -> Unit {
  m_media_metadata_retriever__set_data_source.invoke_void_obj(
    self.0,
    fd.as_file_descriptor().as_jobject(),
  )
}

///|
let m_media_metadata_retriever__set_data_source_context_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadataRetriever", b"setDataSource", b"(Landroid/content/Context;Landroid/net/Uri;)V",
  false,
)

///|
/// Sets the data source as a content Uri.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#setDataSource(android.content.Context,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidNet.IsUri] MediaMetadataRetriever::set_data_source_context_uri(
  self : MediaMetadataRetriever,
  context : T0,
  uri : T1,
) -> Unit {
  m_media_metadata_retriever__set_data_source_context_uri.invoke_void_obj_obj(
    self.0,
    context.as_context().as_jobject(),
    uri.as_uri().as_jobject(),
  )
}

///|
let m_media_metadata_retriever__set_data_source_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadataRetriever", b"setDataSource", b"(Ljava/io/FileDescriptor;JJ)V",
  false,
)

///|
/// Sets the data source (FileDescriptor) to use.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#setDataSource(java.io.FileDescriptor,%20long,%20long)>
pub fn[T : @JavaIo.IsFileDescriptor] MediaMetadataRetriever::set_data_source_long_long(
  self : MediaMetadataRetriever,
  fd : T,
  offset : Int64,
  length : Int64,
) -> Unit {
  let args = m_media_metadata_retriever__set_data_source_long_long.borrow_args(
    3,
  )
  let held0 = fd.as_file_descriptor().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, offset)
  args.set_i64(2, length)
  m_media_metadata_retriever__set_data_source_long_long.invoke_void(
    self.0,
    args,
  )
  m_media_metadata_retriever__set_data_source_long_long.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_media_metadata_retriever__set_data_source_media_data_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadataRetriever", b"setDataSource", b"(Landroid/media/MediaDataSource;)V",
  false,
)

///|
/// Sets the data source (MediaDataSource) to use.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#setDataSource(android.media.MediaDataSource)>
pub fn[T : IsMediaDataSource] MediaMetadataRetriever::set_data_source_media_data_source(
  self : MediaMetadataRetriever,
  data_source : T,
) -> Unit {
  m_media_metadata_retriever__set_data_source_media_data_source.invoke_void_obj(
    self.0,
    data_source.as_media_data_source().as_jobject(),
  )
}

///|
let m_media_metadata_retriever__set_data_source_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadataRetriever", b"setDataSource", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Sets the data source (file pathname) to use.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#setDataSource(java.lang.String)>
pub fn MediaMetadataRetriever::set_data_source_string(
  self : MediaMetadataRetriever,
  path : String,
) -> Unit {
  let args = m_media_metadata_retriever__set_data_source_string.borrow_args(1)
  args.set_string(0, path)
  m_media_metadata_retriever__set_data_source_string.invoke_void(self.0, args)
  args.drop_locals()
  m_media_metadata_retriever__set_data_source_string.release_args()
}

///|
let m_media_metadata_retriever__set_data_source_string_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadataRetriever", b"setDataSource", b"(Ljava/lang/String;Ljava/util/Map;)V",
  false,
)

///|
/// Sets the data source (URI) to use.
/// signature: (Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataRetriever#setDataSource(java.lang.String,%20java.util.Map)>
pub fn[T : @JavaUtil.IsMap] MediaMetadataRetriever::set_data_source_string_map(
  self : MediaMetadataRetriever,
  uri : String,
  headers : T,
) -> Unit {
  let args = m_media_metadata_retriever__set_data_source_string_map.borrow_args(
    2,
  )
  args.set_string(0, uri)
  let held1 = headers.as_map().as_jobject()
  args.set_obj(1, held1)
  m_media_metadata_retriever__set_data_source_string_map.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_media_metadata_retriever__set_data_source_string_map.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaMetadataRetriever::cast(
  obj : T,
) -> MediaMetadataRetriever? {
  @JniRuntime.cast(obj.as_jobject())
}
