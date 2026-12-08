///|
/// Contains all genres for audio files
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Genres>
/// java: android.provider.MediaStore$Audio$Genres
pub struct MediaStore_Audio_Genres(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio_Genres with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio_Genres with fn from_jobject(
  obj,
) {
  MediaStore_Audio_Genres(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio_Genres with fn static_class_name() {
  Some(b"android/provider/MediaStore$Audio$Genres")
}

///|
pub impl Eq for MediaStore_Audio_Genres with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaStore_Audio_Genres with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaStore_Audio_Genres with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaStore_Audio_Genres with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaStore_Audio_Genres with Eq::{equal, not_equal}

///|
pub extend MediaStore_Audio_Genres with Hash::{hash_combine, hash}

///|
pub extend MediaStore_Audio_Genres with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaStore_Audio_Genres with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaStore_Audio_Genres",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaStore_Audio_Genres with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaStore_Audio_Genres {
  fn as_media_store_audio_genres(Self) -> MediaStore_Audio_Genres
}

///|
pub impl IsMediaStore_Audio_Genres for MediaStore_Audio_Genres with fn as_media_store_audio_genres(
  self,
) {
  self
}

///|
pub extend MediaStore_Audio_Genres with IsMediaStore_Audio_Genres::{
  as_media_store_audio_genres,
}

///|
pub impl IsBaseColumns for MediaStore_Audio_Genres with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_Audio_Genres with IsBaseColumns::{as_base_columns}

///|
pub impl IsMediaStore_Audio_GenresColumns for MediaStore_Audio_Genres with fn as_media_store_audio_genres_columns(
  self,
) {
  MediaStore_Audio_GenresColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_Audio_Genres with IsMediaStore_Audio_GenresColumns::{
  as_media_store_audio_genres_columns,
}

///|
pub impl @JavaLang.IsObject for MediaStore_Audio_Genres with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaStore_Audio_Genres with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Genres#CONTENT_TYPE>
pub const MediaStore_Audio_Genres_CONTENT_TYPE : String = "vnd.android.cursor.dir/genre"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Genres#DEFAULT_SORT_ORDER>
pub const MediaStore_Audio_Genres_DEFAULT_SORT_ORDER : String = "name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Genres#ENTRY_CONTENT_TYPE>
pub const MediaStore_Audio_Genres_ENTRY_CONTENT_TYPE : String = "vnd.android.cursor.item/genre"

///|
let f_media_store_audio_genres__external_content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/MediaStore$Audio$Genres", b"EXTERNAL_CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Genres#EXTERNAL_CONTENT_URI>
pub fn MediaStore_Audio_Genres::get_external_content_uri() -> @AndroidNet.Uri? {
  match f_media_store_audio_genres__external_content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let f_media_store_audio_genres__internal_content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/MediaStore$Audio$Genres", b"INTERNAL_CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Genres#INTERNAL_CONTENT_URI>
pub fn MediaStore_Audio_Genres::get_internal_content_uri() -> @AndroidNet.Uri? {
  match f_media_store_audio_genres__internal_content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_media_store_audio_genres__get_content_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Audio$Genres", b"getContentUri", b"(Ljava/lang/String;)Landroid/net/Uri;",
  true,
)

///|
/// Get the content:// style URI for the audio genres table on the given volume.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Genres#getContentUri(java.lang.String)>
pub fn MediaStore_Audio_Genres::get_content_uri(
  volume_name : String,
) -> @AndroidNet.Uri? {
  let args = m_media_store_audio_genres__get_content_uri.borrow_args(1)
  args.set_string(0, volume_name)
  let value = m_media_store_audio_genres__get_content_uri.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_media_store_audio_genres__get_content_uri.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_media_store_audio_genres__get_content_uri_for_audio_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Audio$Genres", b"getContentUriForAudioId", b"(Ljava/lang/String;I)Landroid/net/Uri;",
  true,
)

///|
/// Get the content:// style URI for querying the genres of an audio file.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Genres#getContentUriForAudioId(java.lang.String,%20int)>
pub fn MediaStore_Audio_Genres::get_content_uri_for_audio_id(
  volume_name : String,
  audio_id : Int32,
) -> @AndroidNet.Uri? {
  let args = m_media_store_audio_genres__get_content_uri_for_audio_id.borrow_args(
    2,
  )
  args.set_string(0, volume_name)
  args.set_i32(1, audio_id)
  let value = m_media_store_audio_genres__get_content_uri_for_audio_id.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_media_store_audio_genres__get_content_uri_for_audio_id.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_media_store_audio_genres__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Audio$Genres", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Genres#Genres()>
pub fn MediaStore_Audio_Genres::new() -> MediaStore_Audio_Genres {
  let made = m_media_store_audio_genres__new.invoke_new_0()
  match made {
    Some(obj) => MediaStore_Audio_Genres::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaStore_Audio_Genres::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaStore_Audio_Genres::cast(
  obj : T,
) -> MediaStore_Audio_Genres? {
  @JniRuntime.cast(obj.as_jobject())
}
