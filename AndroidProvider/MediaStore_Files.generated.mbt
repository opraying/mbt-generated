///|
/// Media provider table containing an index of all files in the media storage, including non-media files.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Files>
/// java: android.provider.MediaStore$Files
pub struct MediaStore_Files(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaStore_Files with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Files with fn from_jobject(obj) {
  MediaStore_Files(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Files with fn static_class_name() {
  Some(b"android/provider/MediaStore$Files")
}

///|
pub impl Eq for MediaStore_Files with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaStore_Files with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaStore_Files with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaStore_Files with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaStore_Files with Eq::{equal, not_equal}

///|
pub extend MediaStore_Files with Hash::{hash_combine, hash}

///|
pub extend MediaStore_Files with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaStore_Files with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaStore_Files",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaStore_Files with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaStore_Files {
  fn as_media_store_files(Self) -> MediaStore_Files
}

///|
pub impl IsMediaStore_Files for MediaStore_Files with fn as_media_store_files(
  self,
) {
  self
}

///|
pub extend MediaStore_Files with IsMediaStore_Files::{as_media_store_files}

///|
pub impl @JavaLang.IsObject for MediaStore_Files with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaStore_Files with @JavaLang.IsObject::{as_object}

///|
let m_media_store_files__get_content_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Files", b"getContentUri", b"(Ljava/lang/String;)Landroid/net/Uri;",
  true,
)

///|
/// Get the content:// style URI for the files table on the given volume.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Files#getContentUri(java.lang.String)>
pub fn MediaStore_Files::get_content_uri(
  volume_name : String,
) -> @AndroidNet.Uri? {
  let args = m_media_store_files__get_content_uri.borrow_args(1)
  args.set_string(0, volume_name)
  let value = m_media_store_files__get_content_uri.invoke_static_obj(args)
  args.drop_locals()
  m_media_store_files__get_content_uri.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_media_store_files__get_content_uri_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Files", b"getContentUri", b"(Ljava/lang/String;J)Landroid/net/Uri;",
  true,
)

///|
/// Get the content:// style URI for a single row in the files table on the given volume.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Files#getContentUri(java.lang.String,%20long)>
pub fn MediaStore_Files::get_content_uri_long(
  volume_name : String,
  row_id : Int64,
) -> @AndroidNet.Uri? {
  let args = m_media_store_files__get_content_uri_long.borrow_args(2)
  args.set_string(0, volume_name)
  args.set_i64(1, row_id)
  let value = m_media_store_files__get_content_uri_long.invoke_static_obj(args)
  args.drop_locals()
  m_media_store_files__get_content_uri_long.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_media_store_files__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Files", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Files#Files()>
pub fn MediaStore_Files::new() -> MediaStore_Files {
  let made = m_media_store_files__new.invoke_new_0()
  match made {
    Some(obj) => MediaStore_Files::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaStore_Files::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaStore_Files::cast(
  obj : T,
) -> MediaStore_Files? {
  @JniRuntime.cast(obj.as_jobject())
}
