///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Video.Media>
/// java: android.provider.MediaStore$Video$Media
pub struct MediaStore_Video_Media(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaStore_Video_Media with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Video_Media with fn from_jobject(
  obj,
) {
  MediaStore_Video_Media(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Video_Media with fn static_class_name() {
  Some(b"android/provider/MediaStore$Video$Media")
}

///|
pub impl Eq for MediaStore_Video_Media with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaStore_Video_Media with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaStore_Video_Media with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaStore_Video_Media with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaStore_Video_Media with Eq::{equal, not_equal}

///|
pub extend MediaStore_Video_Media with Hash::{hash_combine, hash}

///|
pub extend MediaStore_Video_Media with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaStore_Video_Media with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaStore_Video_Media",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaStore_Video_Media with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaStore_Video_Media {
  fn as_media_store_video_media(Self) -> MediaStore_Video_Media
}

///|
pub impl IsMediaStore_Video_Media for MediaStore_Video_Media with fn as_media_store_video_media(
  self,
) {
  self
}

///|
pub extend MediaStore_Video_Media with IsMediaStore_Video_Media::{
  as_media_store_video_media,
}

///|
pub impl IsBaseColumns for MediaStore_Video_Media with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_Video_Media with IsBaseColumns::{as_base_columns}

///|
pub impl IsMediaStore_MediaColumns for MediaStore_Video_Media with fn as_media_store_media_columns(
  self,
) {
  MediaStore_MediaColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_Video_Media with IsMediaStore_MediaColumns::{
  as_media_store_media_columns,
}

///|
pub impl IsMediaStore_Video_VideoColumns for MediaStore_Video_Media with fn as_media_store_video_video_columns(
  self,
) {
  MediaStore_Video_VideoColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_Video_Media with IsMediaStore_Video_VideoColumns::{
  as_media_store_video_video_columns,
}

///|
pub impl @JavaLang.IsObject for MediaStore_Video_Media with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaStore_Video_Media with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Video.Media#CONTENT_TYPE>
pub const MediaStore_Video_Media_CONTENT_TYPE : String = "vnd.android.cursor.dir/video"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Video.Media#DEFAULT_SORT_ORDER>
pub const MediaStore_Video_Media_DEFAULT_SORT_ORDER : String = "title"

///|
let f_media_store_video_media__external_content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/MediaStore$Video$Media", b"EXTERNAL_CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Video.Media#EXTERNAL_CONTENT_URI>
pub fn MediaStore_Video_Media::get_external_content_uri() -> @AndroidNet.Uri? {
  match f_media_store_video_media__external_content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let f_media_store_video_media__internal_content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/MediaStore$Video$Media", b"INTERNAL_CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Video.Media#INTERNAL_CONTENT_URI>
pub fn MediaStore_Video_Media::get_internal_content_uri() -> @AndroidNet.Uri? {
  match f_media_store_video_media__internal_content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_media_store_video_media__get_content_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Video$Media", b"getContentUri", b"(Ljava/lang/String;)Landroid/net/Uri;",
  true,
)

///|
/// Get the content:// style URI for the video media table on the given volume.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Video.Media#getContentUri(java.lang.String)>
pub fn MediaStore_Video_Media::get_content_uri(
  volume_name : String,
) -> @AndroidNet.Uri? {
  let args = m_media_store_video_media__get_content_uri.borrow_args(1)
  args.set_string(0, volume_name)
  let value = m_media_store_video_media__get_content_uri.invoke_static_obj(args)
  args.drop_locals()
  m_media_store_video_media__get_content_uri.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_media_store_video_media__get_content_uri_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Video$Media", b"getContentUri", b"(Ljava/lang/String;J)Landroid/net/Uri;",
  true,
)

///|
/// Get the content:// style URI for a single row in the videos table on the given volume.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Video.Media#getContentUri(java.lang.String,%20long)>
pub fn MediaStore_Video_Media::get_content_uri_long(
  volume_name : String,
  id : Int64,
) -> @AndroidNet.Uri raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_store_video_media__get_content_uri_long.borrow_args(2)
  args.set_string(0, volume_name)
  args.set_i64(1, id)
  let value = m_media_store_video_media__get_content_uri_long.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_media_store_video_media__get_content_uri_long.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
pub fn MediaStore_Video_Media::get_content_uri_long_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_store_video_media__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Video$Media", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Video.Media#Media()>
pub fn MediaStore_Video_Media::new() -> MediaStore_Video_Media {
  let made = m_media_store_video_media__new.invoke_new_0()
  match made {
    Some(obj) => MediaStore_Video_Media::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaStore_Video_Media::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaStore_Video_Media::cast(
  obj : T,
) -> MediaStore_Video_Media? {
  @JniRuntime.cast(obj.as_jobject())
}
