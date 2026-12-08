///|
/// Collection of all media with MIME type of `video/*`.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Video>
/// java: android.provider.MediaStore$Video
pub struct MediaStore_Video(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaStore_Video with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Video with fn from_jobject(obj) {
  MediaStore_Video(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Video with fn static_class_name() {
  Some(b"android/provider/MediaStore$Video")
}

///|
pub impl Eq for MediaStore_Video with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaStore_Video with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaStore_Video with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaStore_Video with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaStore_Video with Eq::{equal, not_equal}

///|
pub extend MediaStore_Video with Hash::{hash_combine, hash}

///|
pub extend MediaStore_Video with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaStore_Video with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaStore_Video",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaStore_Video with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaStore_Video {
  fn as_media_store_video(Self) -> MediaStore_Video
}

///|
pub impl IsMediaStore_Video for MediaStore_Video with fn as_media_store_video(
  self,
) {
  self
}

///|
pub extend MediaStore_Video with IsMediaStore_Video::{as_media_store_video}

///|
pub impl @JavaLang.IsObject for MediaStore_Video with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaStore_Video with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Video#DEFAULT_SORT_ORDER>
pub const MediaStore_Video_DEFAULT_SORT_ORDER : String = "_display_name"

///|
let m_media_store_video__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Video", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Video#Video()>
pub fn MediaStore_Video::new() -> MediaStore_Video {
  let made = m_media_store_video__new.invoke_new_0()
  match made {
    Some(obj) => MediaStore_Video::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaStore_Video::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_media_store_video__query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Video", b"query", b"(Landroid/content/ContentResolver;Landroid/net/Uri;[Ljava/lang/String;)Landroid/database/Cursor;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Video#query(android.content.ContentResolver,%20android.net.Uri,%20java.lang.String[])>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @AndroidNet.IsUri] MediaStore_Video::query(
  cr : T0,
  uri : T1,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> @AndroidDatabase.Cursor? {
  let args = m_media_store_video__query.borrow_args(3)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let held2 = projection.as_jobject()
  args.set_obj(2, held2)
  let value = m_media_store_video__query.invoke_static_obj(args)
  m_media_store_video__query.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaStore_Video::cast(
  obj : T,
) -> MediaStore_Video? {
  @JniRuntime.cast(obj.as_jobject())
}
