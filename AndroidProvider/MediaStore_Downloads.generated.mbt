///|
/// Collection of downloaded items.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Downloads>
/// java: android.provider.MediaStore$Downloads
pub struct MediaStore_Downloads(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaStore_Downloads with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Downloads with fn from_jobject(
  obj,
) {
  MediaStore_Downloads(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Downloads with fn static_class_name() {
  Some(b"android/provider/MediaStore$Downloads")
}

///|
pub impl Eq for MediaStore_Downloads with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaStore_Downloads with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaStore_Downloads with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaStore_Downloads with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaStore_Downloads with Eq::{equal, not_equal}

///|
pub extend MediaStore_Downloads with Hash::{hash_combine, hash}

///|
pub extend MediaStore_Downloads with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaStore_Downloads with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaStore_Downloads",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaStore_Downloads with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaStore_Downloads {
  fn as_media_store_downloads(Self) -> MediaStore_Downloads
}

///|
pub impl IsMediaStore_Downloads for MediaStore_Downloads with fn as_media_store_downloads(
  self,
) {
  self
}

///|
pub extend MediaStore_Downloads with IsMediaStore_Downloads::{
  as_media_store_downloads,
}

///|
pub impl IsBaseColumns for MediaStore_Downloads with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_Downloads with IsBaseColumns::{as_base_columns}

///|
pub impl IsMediaStore_DownloadColumns for MediaStore_Downloads with fn as_media_store_download_columns(
  self,
) {
  MediaStore_DownloadColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_Downloads with IsMediaStore_DownloadColumns::{
  as_media_store_download_columns,
}

///|
pub impl IsMediaStore_MediaColumns for MediaStore_Downloads with fn as_media_store_media_columns(
  self,
) {
  MediaStore_MediaColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_Downloads with IsMediaStore_MediaColumns::{
  as_media_store_media_columns,
}

///|
pub impl @JavaLang.IsObject for MediaStore_Downloads with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaStore_Downloads with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Downloads#CONTENT_TYPE>
pub const MediaStore_Downloads_CONTENT_TYPE : String = "vnd.android.cursor.dir/download"

///|
let f_media_store_downloads__external_content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/MediaStore$Downloads", b"EXTERNAL_CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Downloads#EXTERNAL_CONTENT_URI>
pub fn MediaStore_Downloads::get_external_content_uri() -> @AndroidNet.Uri raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_media_store_downloads__external_content_uri.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
pub fn MediaStore_Downloads::external_content_uri_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_media_store_downloads__internal_content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/MediaStore$Downloads", b"INTERNAL_CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Downloads#INTERNAL_CONTENT_URI>
pub fn MediaStore_Downloads::get_internal_content_uri() -> @AndroidNet.Uri raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_media_store_downloads__internal_content_uri.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
pub fn MediaStore_Downloads::internal_content_uri_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_store_downloads__get_content_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Downloads", b"getContentUri", b"(Ljava/lang/String;)Landroid/net/Uri;",
  true,
)

///|
/// Get the content:// style URI for the downloads table on the given volume.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Downloads#getContentUri(java.lang.String)>
pub fn MediaStore_Downloads::get_content_uri(
  volume_name : String,
) -> @AndroidNet.Uri raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_store_downloads__get_content_uri.borrow_args(1)
  args.set_string(0, volume_name)
  let value = m_media_store_downloads__get_content_uri.invoke_static_obj(args)
  args.drop_locals()
  m_media_store_downloads__get_content_uri.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
pub fn MediaStore_Downloads::get_content_uri_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_store_downloads__get_content_uri_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Downloads", b"getContentUri", b"(Ljava/lang/String;J)Landroid/net/Uri;",
  true,
)

///|
/// Get the content:// style URI for a single row in the downloads table on the given volume.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Downloads#getContentUri(java.lang.String,%20long)>
pub fn MediaStore_Downloads::get_content_uri_long(
  volume_name : String,
  id : Int64,
) -> @AndroidNet.Uri raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_store_downloads__get_content_uri_long.borrow_args(2)
  args.set_string(0, volume_name)
  args.set_i64(1, id)
  let value = m_media_store_downloads__get_content_uri_long.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_media_store_downloads__get_content_uri_long.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
pub fn MediaStore_Downloads::get_content_uri_long_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaStore_Downloads::cast(
  obj : T,
) -> MediaStore_Downloads? {
  @JniRuntime.cast(obj.as_jobject())
}
