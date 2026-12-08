///|
/// Sub-directory of each playlist containing all members.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Playlists.Members>
/// java: android.provider.MediaStore$Audio$Playlists$Members
pub struct MediaStore_Audio_Playlists_Members(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio_Playlists_Members with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio_Playlists_Members with fn from_jobject(
  obj,
) {
  MediaStore_Audio_Playlists_Members(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio_Playlists_Members with fn static_class_name() {
  Some(b"android/provider/MediaStore$Audio$Playlists$Members")
}

///|
pub impl Eq for MediaStore_Audio_Playlists_Members with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaStore_Audio_Playlists_Members with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaStore_Audio_Playlists_Members with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaStore_Audio_Playlists_Members with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaStore_Audio_Playlists_Members with Eq::{equal, not_equal}

///|
pub extend MediaStore_Audio_Playlists_Members with Hash::{hash_combine, hash}

///|
pub extend MediaStore_Audio_Playlists_Members with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaStore_Audio_Playlists_Members with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MediaStore_Audio_Playlists_Members",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaStore_Audio_Playlists_Members with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaStore_Audio_Playlists_Members {
  fn as_media_store_audio_playlists_members(Self) -> MediaStore_Audio_Playlists_Members
}

///|
pub impl IsMediaStore_Audio_Playlists_Members for MediaStore_Audio_Playlists_Members with fn as_media_store_audio_playlists_members(
  self,
) {
  self
}

///|
pub extend MediaStore_Audio_Playlists_Members with IsMediaStore_Audio_Playlists_Members::{
  as_media_store_audio_playlists_members,
}

///|
pub impl IsBaseColumns for MediaStore_Audio_Playlists_Members with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_Audio_Playlists_Members with IsBaseColumns::{
  as_base_columns,
}

///|
pub impl IsMediaStore_Audio_AudioColumns for MediaStore_Audio_Playlists_Members with fn as_media_store_audio_audio_columns(
  self,
) {
  MediaStore_Audio_AudioColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_Audio_Playlists_Members with IsMediaStore_Audio_AudioColumns::{
  as_media_store_audio_audio_columns,
}

///|
pub impl IsMediaStore_MediaColumns for MediaStore_Audio_Playlists_Members with fn as_media_store_media_columns(
  self,
) {
  MediaStore_MediaColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_Audio_Playlists_Members with IsMediaStore_MediaColumns::{
  as_media_store_media_columns,
}

///|
pub impl @JavaLang.IsObject for MediaStore_Audio_Playlists_Members with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaStore_Audio_Playlists_Members with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Playlists.Members#AUDIO_ID>
pub const MediaStore_Audio_Playlists_Members_AUDIO_ID : String = "audio_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Playlists.Members#CONTENT_DIRECTORY>
pub const MediaStore_Audio_Playlists_Members_CONTENT_DIRECTORY : String = "members"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Playlists.Members#DEFAULT_SORT_ORDER>
pub const MediaStore_Audio_Playlists_Members_DEFAULT_SORT_ORDER : String = "play_order"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Playlists.Members#PLAYLIST_ID>
pub const MediaStore_Audio_Playlists_Members_PLAYLIST_ID : String = "playlist_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Playlists.Members#PLAY_ORDER>
pub const MediaStore_Audio_Playlists_Members_PLAY_ORDER : String = "play_order"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Playlists.Members#_ID>
pub const MediaStore_Audio_Playlists_Members__ID : String = "_id"

///|
let m_media_store_audio_playlists_members__get_content_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Audio$Playlists$Members", b"getContentUri", b"(Ljava/lang/String;J)Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Playlists.Members#getContentUri(java.lang.String,%20long)>
pub fn MediaStore_Audio_Playlists_Members::get_content_uri(
  volume_name : String,
  playlist_id : Int64,
) -> @AndroidNet.Uri? {
  let args = m_media_store_audio_playlists_members__get_content_uri.borrow_args(
    2,
  )
  args.set_string(0, volume_name)
  args.set_i64(1, playlist_id)
  let value = m_media_store_audio_playlists_members__get_content_uri.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_media_store_audio_playlists_members__get_content_uri.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_media_store_audio_playlists_members__move_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Audio$Playlists$Members", b"moveItem", b"(Landroid/content/ContentResolver;JII)Z",
  true,
)

///|
/// Convenience method to move a playlist item to a new location
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Playlists.Members#moveItem(android.content.ContentResolver,%20long,%20int,%20int)>
pub fn[T : @AndroidContent.IsContentResolver] MediaStore_Audio_Playlists_Members::move_item(
  res : T,
  playlist_id : Int64,
  from : Int32,
  to : Int32,
) -> Bool {
  let args = m_media_store_audio_playlists_members__move_item.borrow_args(4)
  let held0 = res.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, playlist_id)
  args.set_i32(2, from)
  args.set_i32(3, to)
  let value = m_media_store_audio_playlists_members__move_item.invoke_static_bool(
    args,
  )
  m_media_store_audio_playlists_members__move_item.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_media_store_audio_playlists_members__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Audio$Playlists$Members", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Playlists.Members#Members()>
pub fn MediaStore_Audio_Playlists_Members::new() -> MediaStore_Audio_Playlists_Members {
  let made = m_media_store_audio_playlists_members__new.invoke_new_0()
  match made {
    Some(obj) => MediaStore_Audio_Playlists_Members::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaStore_Audio_Playlists_Members::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaStore_Audio_Playlists_Members::cast(
  obj : T,
) -> MediaStore_Audio_Playlists_Members? {
  @JniRuntime.cast(obj.as_jobject())
}
