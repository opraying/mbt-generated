///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Media>
/// java: android.provider.MediaStore$Audio$Media
pub struct MediaStore_Audio_Media(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio_Media with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio_Media with fn from_jobject(
  obj,
) {
  MediaStore_Audio_Media(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio_Media with fn static_class_name() {
  Some(b"android/provider/MediaStore$Audio$Media")
}

///|
pub impl Eq for MediaStore_Audio_Media with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaStore_Audio_Media with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaStore_Audio_Media with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaStore_Audio_Media with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaStore_Audio_Media with Eq::{equal, not_equal}

///|
pub extend MediaStore_Audio_Media with Hash::{hash_combine, hash}

///|
pub extend MediaStore_Audio_Media with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaStore_Audio_Media with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaStore_Audio_Media",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaStore_Audio_Media with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaStore_Audio_Media {
  fn as_media_store_audio_media(Self) -> MediaStore_Audio_Media
}

///|
pub impl IsMediaStore_Audio_Media for MediaStore_Audio_Media with fn as_media_store_audio_media(
  self,
) {
  self
}

///|
pub extend MediaStore_Audio_Media with IsMediaStore_Audio_Media::{
  as_media_store_audio_media,
}

///|
pub impl IsBaseColumns for MediaStore_Audio_Media with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_Audio_Media with IsBaseColumns::{as_base_columns}

///|
pub impl IsMediaStore_Audio_AudioColumns for MediaStore_Audio_Media with fn as_media_store_audio_audio_columns(
  self,
) {
  MediaStore_Audio_AudioColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_Audio_Media with IsMediaStore_Audio_AudioColumns::{
  as_media_store_audio_audio_columns,
}

///|
pub impl IsMediaStore_MediaColumns for MediaStore_Audio_Media with fn as_media_store_media_columns(
  self,
) {
  MediaStore_MediaColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_Audio_Media with IsMediaStore_MediaColumns::{
  as_media_store_media_columns,
}

///|
pub impl @JavaLang.IsObject for MediaStore_Audio_Media with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaStore_Audio_Media with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Media#CONTENT_TYPE>
pub const MediaStore_Audio_Media_CONTENT_TYPE : String = "vnd.android.cursor.dir/audio"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Media#DEFAULT_SORT_ORDER>
pub const MediaStore_Audio_Media_DEFAULT_SORT_ORDER : String = "title_key"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Media#ENTRY_CONTENT_TYPE>
pub const MediaStore_Audio_Media_ENTRY_CONTENT_TYPE : String = "vnd.android.cursor.item/audio"

///|
let f_media_store_audio_media__external_content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/MediaStore$Audio$Media", b"EXTERNAL_CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Media#EXTERNAL_CONTENT_URI>
pub fn MediaStore_Audio_Media::get_external_content_uri() -> @AndroidNet.Uri? {
  match f_media_store_audio_media__external_content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Media#EXTRA_MAX_BYTES>
pub const MediaStore_Audio_Media_EXTRA_MAX_BYTES : String = "android.provider.MediaStore.extra.MAX_BYTES"

///|
let f_media_store_audio_media__internal_content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/MediaStore$Audio$Media", b"INTERNAL_CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Media#INTERNAL_CONTENT_URI>
pub fn MediaStore_Audio_Media::get_internal_content_uri() -> @AndroidNet.Uri? {
  match f_media_store_audio_media__internal_content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Media#RECORD_SOUND_ACTION>
pub const MediaStore_Audio_Media_RECORD_SOUND_ACTION : String = "android.provider.MediaStore.RECORD_SOUND"

///|
let m_media_store_audio_media__get_content_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Audio$Media", b"getContentUri", b"(Ljava/lang/String;)Landroid/net/Uri;",
  true,
)

///|
/// Get the content:// style URI for the audio media table on the given volume.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Media#getContentUri(java.lang.String)>
pub fn MediaStore_Audio_Media::get_content_uri(
  volume_name : String,
) -> @AndroidNet.Uri? {
  let args = m_media_store_audio_media__get_content_uri.borrow_args(1)
  args.set_string(0, volume_name)
  let value = m_media_store_audio_media__get_content_uri.invoke_static_obj(args)
  args.drop_locals()
  m_media_store_audio_media__get_content_uri.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_media_store_audio_media__get_content_uri_for_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Audio$Media", b"getContentUriForPath", b"(Ljava/lang/String;)Landroid/net/Uri;",
  true,
)

///|
/// Get the content:// style URI for the given audio media file.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Media#getContentUriForPath(java.lang.String)>
pub fn MediaStore_Audio_Media::get_content_uri_for_path(
  path : String,
) -> @AndroidNet.Uri? {
  let args = m_media_store_audio_media__get_content_uri_for_path.borrow_args(1)
  args.set_string(0, path)
  let value = m_media_store_audio_media__get_content_uri_for_path.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_media_store_audio_media__get_content_uri_for_path.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_media_store_audio_media__get_content_uri_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Audio$Media", b"getContentUri", b"(Ljava/lang/String;J)Landroid/net/Uri;",
  true,
)

///|
/// Get the content:// style URI for a single row in the audio table on the given volume.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Media#getContentUri(java.lang.String,%20long)>
pub fn MediaStore_Audio_Media::get_content_uri_long(
  volume_name : String,
  id : Int64,
) -> @AndroidNet.Uri raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_store_audio_media__get_content_uri_long.borrow_args(2)
  args.set_string(0, volume_name)
  args.set_i64(1, id)
  let value = m_media_store_audio_media__get_content_uri_long.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_media_store_audio_media__get_content_uri_long.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
pub fn MediaStore_Audio_Media::get_content_uri_long_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_store_audio_media__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Audio$Media", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Media#Media()>
pub fn MediaStore_Audio_Media::new() -> MediaStore_Audio_Media {
  let made = m_media_store_audio_media__new.invoke_new_0()
  match made {
    Some(obj) => MediaStore_Audio_Media::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaStore_Audio_Media::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaStore_Audio_Media::cast(
  obj : T,
) -> MediaStore_Audio_Media? {
  @JniRuntime.cast(obj.as_jobject())
}
