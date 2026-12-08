///|
/// Sub-directory of each artist containing all albums on which a song by the artist appears.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Artists.Albums>
/// java: android.provider.MediaStore$Audio$Artists$Albums
pub struct MediaStore_Audio_Artists_Albums(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio_Artists_Albums with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio_Artists_Albums with fn from_jobject(
  obj,
) {
  MediaStore_Audio_Artists_Albums(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio_Artists_Albums with fn static_class_name() {
  Some(b"android/provider/MediaStore$Audio$Artists$Albums")
}

///|
pub impl Eq for MediaStore_Audio_Artists_Albums with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaStore_Audio_Artists_Albums with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaStore_Audio_Artists_Albums with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaStore_Audio_Artists_Albums with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaStore_Audio_Artists_Albums with Eq::{equal, not_equal}

///|
pub extend MediaStore_Audio_Artists_Albums with Hash::{hash_combine, hash}

///|
pub extend MediaStore_Audio_Artists_Albums with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaStore_Audio_Artists_Albums with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaStore_Audio_Artists_Albums",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaStore_Audio_Artists_Albums with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaStore_Audio_Artists_Albums {
  fn as_media_store_audio_artists_albums(Self) -> MediaStore_Audio_Artists_Albums
}

///|
pub impl IsMediaStore_Audio_Artists_Albums for MediaStore_Audio_Artists_Albums with fn as_media_store_audio_artists_albums(
  self,
) {
  self
}

///|
pub extend MediaStore_Audio_Artists_Albums with IsMediaStore_Audio_Artists_Albums::{
  as_media_store_audio_artists_albums,
}

///|
pub impl IsBaseColumns for MediaStore_Audio_Artists_Albums with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_Audio_Artists_Albums with IsBaseColumns::{as_base_columns}

///|
pub impl IsMediaStore_Audio_AlbumColumns for MediaStore_Audio_Artists_Albums with fn as_media_store_audio_album_columns(
  self,
) {
  MediaStore_Audio_AlbumColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_Audio_Artists_Albums with IsMediaStore_Audio_AlbumColumns::{
  as_media_store_audio_album_columns,
}

///|
pub impl @JavaLang.IsObject for MediaStore_Audio_Artists_Albums with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaStore_Audio_Artists_Albums with @JavaLang.IsObject::{as_object}

///|
let m_media_store_audio_artists_albums__get_content_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Audio$Artists$Albums", b"getContentUri", b"(Ljava/lang/String;J)Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Artists.Albums#getContentUri(java.lang.String,%20long)>
pub fn MediaStore_Audio_Artists_Albums::get_content_uri(
  volume_name : String,
  artist_id : Int64,
) -> @AndroidNet.Uri? {
  let args = m_media_store_audio_artists_albums__get_content_uri.borrow_args(2)
  args.set_string(0, volume_name)
  args.set_i64(1, artist_id)
  let value = m_media_store_audio_artists_albums__get_content_uri.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_media_store_audio_artists_albums__get_content_uri.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_media_store_audio_artists_albums__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Audio$Artists$Albums", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Artists.Albums#Albums()>
pub fn MediaStore_Audio_Artists_Albums::new() -> MediaStore_Audio_Artists_Albums {
  let made = m_media_store_audio_artists_albums__new.invoke_new_0()
  match made {
    Some(obj) => MediaStore_Audio_Artists_Albums::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaStore_Audio_Artists_Albums::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaStore_Audio_Artists_Albums::cast(
  obj : T,
) -> MediaStore_Audio_Artists_Albums? {
  @JniRuntime.cast(obj.as_jobject())
}
