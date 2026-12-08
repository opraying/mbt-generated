///|
/// Contains artists for audio files
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Artists>
/// java: android.provider.MediaStore$Audio$Artists
pub struct MediaStore_Audio_Artists(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio_Artists with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio_Artists with fn from_jobject(
  obj,
) {
  MediaStore_Audio_Artists(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio_Artists with fn static_class_name() {
  Some(b"android/provider/MediaStore$Audio$Artists")
}

///|
pub impl Eq for MediaStore_Audio_Artists with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaStore_Audio_Artists with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaStore_Audio_Artists with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaStore_Audio_Artists with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaStore_Audio_Artists with Eq::{equal, not_equal}

///|
pub extend MediaStore_Audio_Artists with Hash::{hash_combine, hash}

///|
pub extend MediaStore_Audio_Artists with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaStore_Audio_Artists with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaStore_Audio_Artists",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaStore_Audio_Artists with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaStore_Audio_Artists {
  fn as_media_store_audio_artists(Self) -> MediaStore_Audio_Artists
}

///|
pub impl IsMediaStore_Audio_Artists for MediaStore_Audio_Artists with fn as_media_store_audio_artists(
  self,
) {
  self
}

///|
pub extend MediaStore_Audio_Artists with IsMediaStore_Audio_Artists::{
  as_media_store_audio_artists,
}

///|
pub impl IsBaseColumns for MediaStore_Audio_Artists with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_Audio_Artists with IsBaseColumns::{as_base_columns}

///|
pub impl IsMediaStore_Audio_ArtistColumns for MediaStore_Audio_Artists with fn as_media_store_audio_artist_columns(
  self,
) {
  MediaStore_Audio_ArtistColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_Audio_Artists with IsMediaStore_Audio_ArtistColumns::{
  as_media_store_audio_artist_columns,
}

///|
pub impl @JavaLang.IsObject for MediaStore_Audio_Artists with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaStore_Audio_Artists with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Artists#CONTENT_TYPE>
pub const MediaStore_Audio_Artists_CONTENT_TYPE : String = "vnd.android.cursor.dir/artists"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Artists#DEFAULT_SORT_ORDER>
pub const MediaStore_Audio_Artists_DEFAULT_SORT_ORDER : String = "artist_key"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Artists#ENTRY_CONTENT_TYPE>
pub const MediaStore_Audio_Artists_ENTRY_CONTENT_TYPE : String = "vnd.android.cursor.item/artist"

///|
let f_media_store_audio_artists__external_content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/MediaStore$Audio$Artists", b"EXTERNAL_CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Artists#EXTERNAL_CONTENT_URI>
pub fn MediaStore_Audio_Artists::get_external_content_uri() -> @AndroidNet.Uri? {
  match f_media_store_audio_artists__external_content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let f_media_store_audio_artists__internal_content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/MediaStore$Audio$Artists", b"INTERNAL_CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Artists#INTERNAL_CONTENT_URI>
pub fn MediaStore_Audio_Artists::get_internal_content_uri() -> @AndroidNet.Uri? {
  match f_media_store_audio_artists__internal_content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_media_store_audio_artists__get_content_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Audio$Artists", b"getContentUri", b"(Ljava/lang/String;)Landroid/net/Uri;",
  true,
)

///|
/// Get the content:// style URI for the artists table on the given volume.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Artists#getContentUri(java.lang.String)>
pub fn MediaStore_Audio_Artists::get_content_uri(
  volume_name : String,
) -> @AndroidNet.Uri? {
  let args = m_media_store_audio_artists__get_content_uri.borrow_args(1)
  args.set_string(0, volume_name)
  let value = m_media_store_audio_artists__get_content_uri.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_media_store_audio_artists__get_content_uri.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_media_store_audio_artists__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Audio$Artists", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Artists#Artists()>
pub fn MediaStore_Audio_Artists::new() -> MediaStore_Audio_Artists {
  let made = m_media_store_audio_artists__new.invoke_new_0()
  match made {
    Some(obj) => MediaStore_Audio_Artists::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaStore_Audio_Artists::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaStore_Audio_Artists::cast(
  obj : T,
) -> MediaStore_Audio_Artists? {
  @JniRuntime.cast(obj.as_jobject())
}
