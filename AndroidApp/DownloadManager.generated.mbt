///|
/// The download manager is a system service that handles long-running HTTP downloads.
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager>
/// java: android.app.DownloadManager
pub struct DownloadManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DownloadManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DownloadManager with fn from_jobject(obj) {
  DownloadManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for DownloadManager with fn static_class_name() {
  Some(b"android/app/DownloadManager")
}

///|
pub impl Eq for DownloadManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DownloadManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DownloadManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DownloadManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DownloadManager with Eq::{equal, not_equal}

///|
pub extend DownloadManager with Hash::{hash_combine, hash}

///|
pub extend DownloadManager with Show::{output, to_string}

///|
pub impl @debug.Debug for DownloadManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DownloadManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DownloadManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsDownloadManager {
  fn as_download_manager(Self) -> DownloadManager
}

///|
pub impl IsDownloadManager for DownloadManager with fn as_download_manager(self) {
  self
}

///|
pub extend DownloadManager with IsDownloadManager::{as_download_manager}

///|
pub impl @JavaLang.IsObject for DownloadManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DownloadManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#ACTION_DOWNLOAD_COMPLETE>
pub const DownloadManager_ACTION_DOWNLOAD_COMPLETE : String = "android.intent.action.DOWNLOAD_COMPLETE"

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#ACTION_NOTIFICATION_CLICKED>
pub const DownloadManager_ACTION_NOTIFICATION_CLICKED : String = "android.intent.action.DOWNLOAD_NOTIFICATION_CLICKED"

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#ACTION_VIEW_DOWNLOADS>
pub const DownloadManager_ACTION_VIEW_DOWNLOADS : String = "android.intent.action.VIEW_DOWNLOADS"

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#COLUMN_BYTES_DOWNLOADED_SO_FAR>
pub const DownloadManager_COLUMN_BYTES_DOWNLOADED_SO_FAR : String = "bytes_so_far"

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#COLUMN_DESCRIPTION>
pub const DownloadManager_COLUMN_DESCRIPTION : String = "description"

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#COLUMN_ID>
pub const DownloadManager_COLUMN_ID : String = "_id"

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#COLUMN_LAST_MODIFIED_TIMESTAMP>
pub const DownloadManager_COLUMN_LAST_MODIFIED_TIMESTAMP : String = "last_modified_timestamp"

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#COLUMN_LOCAL_FILENAME>
pub const DownloadManager_COLUMN_LOCAL_FILENAME : String = "local_filename"

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#COLUMN_LOCAL_URI>
pub const DownloadManager_COLUMN_LOCAL_URI : String = "local_uri"

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#COLUMN_MEDIAPROVIDER_URI>
pub const DownloadManager_COLUMN_MEDIAPROVIDER_URI : String = "mediaprovider_uri"

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#COLUMN_MEDIA_TYPE>
pub const DownloadManager_COLUMN_MEDIA_TYPE : String = "media_type"

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#COLUMN_REASON>
pub const DownloadManager_COLUMN_REASON : String = "reason"

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#COLUMN_STATUS>
pub const DownloadManager_COLUMN_STATUS : String = "status"

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#COLUMN_TITLE>
pub const DownloadManager_COLUMN_TITLE : String = "title"

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#COLUMN_TOTAL_SIZE_BYTES>
pub const DownloadManager_COLUMN_TOTAL_SIZE_BYTES : String = "total_size"

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#COLUMN_URI>
pub const DownloadManager_COLUMN_URI : String = "uri"

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#ERROR_CANNOT_RESUME>
pub const DownloadManager_ERROR_CANNOT_RESUME : Int32 = 1008

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#ERROR_DEVICE_NOT_FOUND>
pub const DownloadManager_ERROR_DEVICE_NOT_FOUND : Int32 = 1007

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#ERROR_FILE_ALREADY_EXISTS>
pub const DownloadManager_ERROR_FILE_ALREADY_EXISTS : Int32 = 1009

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#ERROR_FILE_ERROR>
pub const DownloadManager_ERROR_FILE_ERROR : Int32 = 1001

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#ERROR_HTTP_DATA_ERROR>
pub const DownloadManager_ERROR_HTTP_DATA_ERROR : Int32 = 1004

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#ERROR_INSUFFICIENT_SPACE>
pub const DownloadManager_ERROR_INSUFFICIENT_SPACE : Int32 = 1006

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#ERROR_TOO_MANY_REDIRECTS>
pub const DownloadManager_ERROR_TOO_MANY_REDIRECTS : Int32 = 1005

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#ERROR_UNHANDLED_HTTP_CODE>
pub const DownloadManager_ERROR_UNHANDLED_HTTP_CODE : Int32 = 1002

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#ERROR_UNKNOWN>
pub const DownloadManager_ERROR_UNKNOWN : Int32 = 1000

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#EXTRA_DOWNLOAD_ID>
pub const DownloadManager_EXTRA_DOWNLOAD_ID : String = "extra_download_id"

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#EXTRA_NOTIFICATION_CLICK_DOWNLOAD_IDS>
pub const DownloadManager_EXTRA_NOTIFICATION_CLICK_DOWNLOAD_IDS : String = "extra_click_download_ids"

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#INTENT_EXTRAS_SORT_BY_SIZE>
pub const DownloadManager_INTENT_EXTRAS_SORT_BY_SIZE : String = "android.app.DownloadManager.extra_sortBySize"

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#PAUSED_QUEUED_FOR_WIFI>
pub const DownloadManager_PAUSED_QUEUED_FOR_WIFI : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#PAUSED_UNKNOWN>
pub const DownloadManager_PAUSED_UNKNOWN : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#PAUSED_WAITING_FOR_NETWORK>
pub const DownloadManager_PAUSED_WAITING_FOR_NETWORK : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#PAUSED_WAITING_TO_RETRY>
pub const DownloadManager_PAUSED_WAITING_TO_RETRY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#STATUS_FAILED>
pub const DownloadManager_STATUS_FAILED : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#STATUS_PAUSED>
pub const DownloadManager_STATUS_PAUSED : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#STATUS_PENDING>
pub const DownloadManager_STATUS_PENDING : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#STATUS_RUNNING>
pub const DownloadManager_STATUS_RUNNING : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#STATUS_SUCCESSFUL>
pub const DownloadManager_STATUS_SUCCESSFUL : Int32 = 8

///|
let m_download_manager__add_completed_download : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DownloadManager", b"addCompletedDownload", b"(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;JZ)J",
  false,
)

///|
/// Adds a file to the downloads database system, so it could appear in Downloads App (and thus become eligible for management by the Downloads App).
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#addCompletedDownload(java.lang.String,%20java.lang.String,%20boolean,%20java.lang.String,%20java.lang.String,%20long,%20boolean)>
pub fn DownloadManager::add_completed_download(
  self : DownloadManager,
  title : String,
  description : String,
  is_media_scanner_scannable : Bool,
  mime_type : String,
  path : String,
  length : Int64,
  show_notification : Bool,
) -> Int64 {
  let args = m_download_manager__add_completed_download.borrow_args(7)
  args.set_string(0, title)
  args.set_string(1, description)
  args.set_bool(2, is_media_scanner_scannable)
  args.set_string(3, mime_type)
  args.set_string(4, path)
  args.set_i64(5, length)
  args.set_bool(6, show_notification)
  let value = m_download_manager__add_completed_download.invoke_i64(
    self.0,
    args,
  )
  args.drop_locals()
  m_download_manager__add_completed_download.release_args()
  value
}

///|
let m_download_manager__add_completed_download_uri_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DownloadManager", b"addCompletedDownload", b"(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;JZLandroid/net/Uri;Landroid/net/Uri;)J",
  false,
)

///|
/// Adds a file to the downloads database system, so it could appear in Downloads App (and thus become eligible for management by the Downloads App).
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#addCompletedDownload(java.lang.String,%20java.lang.String,%20boolean,%20java.lang.String,%20java.lang.String,%20long,%20boolean,%20android.net.Uri,%20android.net.Uri)>
pub fn[T7 : @AndroidNet.IsUri, T8 : @AndroidNet.IsUri] DownloadManager::add_completed_download_uri_uri(
  self : DownloadManager,
  title : String,
  description : String,
  is_media_scanner_scannable : Bool,
  mime_type : String,
  path : String,
  length : Int64,
  show_notification : Bool,
  uri : T7,
  referer : T8,
) -> Int64 {
  let args = m_download_manager__add_completed_download_uri_uri.borrow_args(9)
  args.set_string(0, title)
  args.set_string(1, description)
  args.set_bool(2, is_media_scanner_scannable)
  args.set_string(3, mime_type)
  args.set_string(4, path)
  args.set_i64(5, length)
  args.set_bool(6, show_notification)
  let held7 = uri.as_uri().as_jobject()
  args.set_obj(7, held7)
  let held8 = referer.as_uri().as_jobject()
  args.set_obj(8, held8)
  let value = m_download_manager__add_completed_download_uri_uri.invoke_i64(
    self.0,
    args,
  )
  args.drop_locals()
  m_download_manager__add_completed_download_uri_uri.release_args()
  @JniRuntime.keepalive(held7)
  @JniRuntime.keepalive(held8)
  value
}

///|
let m_download_manager__enqueue : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DownloadManager", b"enqueue", b"(Landroid/app/DownloadManager$Request;)J",
  false,
)

///|
/// Enqueue a new download.
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#enqueue(android.app.DownloadManager.Request)>
pub fn[T : IsDownloadManager_Request] DownloadManager::enqueue(
  self : DownloadManager,
  request : T,
) -> Int64 {
  let value = m_download_manager__enqueue.invoke_i64_obj(
    self.0,
    request.as_download_manager_request().as_jobject(),
  )
  value
}

///|
let m_download_manager__get_max_bytes_over_mobile : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DownloadManager", b"getMaxBytesOverMobile", b"(Landroid/content/Context;)Ljava/lang/Long;",
  true,
)

///|
/// Returns maximum size, in bytes, of downloads that may go over a mobile connection; or null if there's no limit
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#getMaxBytesOverMobile(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] DownloadManager::get_max_bytes_over_mobile(
  context : T,
) -> @JavaLang.Long? {
  let value = m_download_manager__get_max_bytes_over_mobile.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Long::from_jobject(obj))
  }
}

///|
let m_download_manager__get_mime_type_for_downloaded_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DownloadManager", b"getMimeTypeForDownloadedFile", b"(J)Ljava/lang/String;",
  false,
)

///|
/// Returns the media type of the given downloaded file id, if the file was downloaded successfully.
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#getMimeTypeForDownloadedFile(long)>
pub fn DownloadManager::get_mime_type_for_downloaded_file(
  self : DownloadManager,
  id : Int64,
) -> String? {
  let args = m_download_manager__get_mime_type_for_downloaded_file.borrow_args(
    1,
  )
  args.set_i64(0, id)
  let value = m_download_manager__get_mime_type_for_downloaded_file.invoke_string(
    self.0,
    args,
  )
  m_download_manager__get_mime_type_for_downloaded_file.release_args()
  value
}

///|
let m_download_manager__get_recommended_max_bytes_over_mobile : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DownloadManager", b"getRecommendedMaxBytesOverMobile", b"(Landroid/content/Context;)Ljava/lang/Long;",
  true,
)

///|
/// Returns recommended maximum size, in bytes, of downloads that may go over a mobile connection; or null if there's no recommended limit.
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#getRecommendedMaxBytesOverMobile(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] DownloadManager::get_recommended_max_bytes_over_mobile(
  context : T,
) -> @JavaLang.Long? {
  let value = m_download_manager__get_recommended_max_bytes_over_mobile.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Long::from_jobject(obj))
  }
}

///|
let m_download_manager__get_uri_for_downloaded_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DownloadManager", b"getUriForDownloadedFile", b"(J)Landroid/net/Uri;",
  false,
)

///|
/// Returns the `Uri` of the given downloaded file id, if the file is downloaded successfully.
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#getUriForDownloadedFile(long)>
pub fn DownloadManager::get_uri_for_downloaded_file(
  self : DownloadManager,
  id : Int64,
) -> @AndroidNet.Uri? {
  let value = m_download_manager__get_uri_for_downloaded_file.invoke_obj_i64(
    self.0,
    id,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_download_manager__open_downloaded_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DownloadManager", b"openDownloadedFile", b"(J)Landroid/os/ParcelFileDescriptor;",
  false,
)

///|
/// Open a downloaded file for reading.
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#openDownloadedFile(long)>
pub fn DownloadManager::open_downloaded_file(
  self : DownloadManager,
  id : Int64,
) -> @AndroidOs.ParcelFileDescriptor? raise @JniRuntime.JniError {
  let value = m_download_manager__open_downloaded_file.invoke_obj_i64(
    self.0,
    id,
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.ParcelFileDescriptor::from_jobject(obj))
  }
}

///|
let m_download_manager__query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DownloadManager", b"query", b"(Landroid/app/DownloadManager$Query;)Landroid/database/Cursor;",
  false,
)

///|
/// Query the download manager about downloads that have been requested.
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#query(android.app.DownloadManager.Query)>
pub fn[T : IsDownloadManager_Query] DownloadManager::query(
  self : DownloadManager,
  query : T,
) -> @AndroidDatabase.Cursor? {
  let value = m_download_manager__query.invoke_obj_obj(
    self.0,
    query.as_download_manager_query().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
let m_download_manager__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DownloadManager", b"remove", b"([J)I", false,
)

///|
/// Cancel downloads and remove them from the download manager.
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager#remove(long[])>
pub fn DownloadManager::remove(
  self : DownloadManager,
  ids : @JniRuntime.JLongArray,
) -> Int32 {
  let value = m_download_manager__remove.invoke_i32_obj(
    self.0,
    ids.as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] DownloadManager::cast(
  obj : T,
) -> DownloadManager? {
  @JniRuntime.cast(obj.as_jobject())
}
