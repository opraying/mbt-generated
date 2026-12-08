///|
/// Contains playlists for audio files
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Playlists>
/// java: android.provider.MediaStore$Audio$Playlists
pub struct MediaStore_Audio_Playlists(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio_Playlists with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio_Playlists with fn from_jobject(
  obj,
) {
  MediaStore_Audio_Playlists(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio_Playlists with fn static_class_name() {
  Some(b"android/provider/MediaStore$Audio$Playlists")
}

///|
pub impl Eq for MediaStore_Audio_Playlists with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaStore_Audio_Playlists with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaStore_Audio_Playlists with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaStore_Audio_Playlists with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaStore_Audio_Playlists with Eq::{equal, not_equal}

///|
pub extend MediaStore_Audio_Playlists with Hash::{hash_combine, hash}

///|
pub extend MediaStore_Audio_Playlists with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaStore_Audio_Playlists with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaStore_Audio_Playlists",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaStore_Audio_Playlists with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaStore_Audio_Playlists {
  fn as_media_store_audio_playlists(Self) -> MediaStore_Audio_Playlists
}

///|
pub impl IsMediaStore_Audio_Playlists for MediaStore_Audio_Playlists with fn as_media_store_audio_playlists(
  self,
) {
  self
}

///|
pub extend MediaStore_Audio_Playlists with IsMediaStore_Audio_Playlists::{
  as_media_store_audio_playlists,
}

///|
pub impl IsBaseColumns for MediaStore_Audio_Playlists with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_Audio_Playlists with IsBaseColumns::{as_base_columns}

///|
pub impl IsMediaStore_Audio_PlaylistsColumns for MediaStore_Audio_Playlists with fn as_media_store_audio_playlists_columns(
  self,
) {
  MediaStore_Audio_PlaylistsColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_Audio_Playlists with IsMediaStore_Audio_PlaylistsColumns::{
  as_media_store_audio_playlists_columns,
}

///|
pub impl IsMediaStore_MediaColumns for MediaStore_Audio_Playlists with fn as_media_store_media_columns(
  self,
) {
  MediaStore_MediaColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_Audio_Playlists with IsMediaStore_MediaColumns::{
  as_media_store_media_columns,
}

///|
pub impl @JavaLang.IsObject for MediaStore_Audio_Playlists with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaStore_Audio_Playlists with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Playlists#CONTENT_TYPE>
pub const MediaStore_Audio_Playlists_CONTENT_TYPE : String = "vnd.android.cursor.dir/playlist"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Playlists#DEFAULT_SORT_ORDER>
pub const MediaStore_Audio_Playlists_DEFAULT_SORT_ORDER : String = "name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Playlists#ENTRY_CONTENT_TYPE>
pub const MediaStore_Audio_Playlists_ENTRY_CONTENT_TYPE : String = "vnd.android.cursor.item/playlist"

///|
let f_media_store_audio_playlists__external_content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/MediaStore$Audio$Playlists", b"EXTERNAL_CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Playlists#EXTERNAL_CONTENT_URI>
pub fn MediaStore_Audio_Playlists::get_external_content_uri() -> @AndroidNet.Uri? {
  match f_media_store_audio_playlists__external_content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let f_media_store_audio_playlists__internal_content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/MediaStore$Audio$Playlists", b"INTERNAL_CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Playlists#INTERNAL_CONTENT_URI>
pub fn MediaStore_Audio_Playlists::get_internal_content_uri() -> @AndroidNet.Uri? {
  match f_media_store_audio_playlists__internal_content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_media_store_audio_playlists__get_content_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Audio$Playlists", b"getContentUri", b"(Ljava/lang/String;)Landroid/net/Uri;",
  true,
)

///|
/// Get the content:// style URI for the audio playlists table on the given volume.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Playlists#getContentUri(java.lang.String)>
pub fn MediaStore_Audio_Playlists::get_content_uri(
  volume_name : String,
) -> @AndroidNet.Uri? {
  let args = m_media_store_audio_playlists__get_content_uri.borrow_args(1)
  args.set_string(0, volume_name)
  let value = m_media_store_audio_playlists__get_content_uri.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_media_store_audio_playlists__get_content_uri.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_media_store_audio_playlists__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Audio$Playlists", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Playlists#Playlists()>
pub fn MediaStore_Audio_Playlists::new() -> MediaStore_Audio_Playlists {
  let made = m_media_store_audio_playlists__new.invoke_new_0()
  match made {
    Some(obj) => MediaStore_Audio_Playlists::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaStore_Audio_Playlists::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaStore_Audio_Playlists::cast(
  obj : T,
) -> MediaStore_Audio_Playlists? {
  @JniRuntime.cast(obj.as_jobject())
}
