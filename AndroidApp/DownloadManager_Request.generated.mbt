///|
/// This class contains all the information necessary to request a new download.
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager.Request>
/// java: android.app.DownloadManager$Request
pub struct DownloadManager_Request(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DownloadManager_Request with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DownloadManager_Request with fn from_jobject(
  obj,
) {
  DownloadManager_Request(obj)
}

///|
pub impl @JniRuntime.JavaObject for DownloadManager_Request with fn static_class_name() {
  Some(b"android/app/DownloadManager$Request")
}

///|
pub impl Eq for DownloadManager_Request with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DownloadManager_Request with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DownloadManager_Request with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DownloadManager_Request with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DownloadManager_Request with Eq::{equal, not_equal}

///|
pub extend DownloadManager_Request with Hash::{hash_combine, hash}

///|
pub extend DownloadManager_Request with Show::{output, to_string}

///|
pub impl @debug.Debug for DownloadManager_Request with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DownloadManager_Request",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DownloadManager_Request with @debug.Debug::{to_repr}

///|
pub(open) trait IsDownloadManager_Request {
  fn as_download_manager_request(Self) -> DownloadManager_Request
}

///|
pub impl IsDownloadManager_Request for DownloadManager_Request with fn as_download_manager_request(
  self,
) {
  self
}

///|
pub extend DownloadManager_Request with IsDownloadManager_Request::{
  as_download_manager_request,
}

///|
pub impl @JavaLang.IsObject for DownloadManager_Request with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DownloadManager_Request with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager.Request#NETWORK_MOBILE>
pub const DownloadManager_Request_NETWORK_MOBILE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager.Request#NETWORK_WIFI>
pub const DownloadManager_Request_NETWORK_WIFI : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager.Request#VISIBILITY_HIDDEN>
pub const DownloadManager_Request_VISIBILITY_HIDDEN : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager.Request#VISIBILITY_VISIBLE>
pub const DownloadManager_Request_VISIBILITY_VISIBLE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager.Request#VISIBILITY_VISIBLE_NOTIFY_COMPLETED>
pub const DownloadManager_Request_VISIBILITY_VISIBLE_NOTIFY_COMPLETED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager.Request#VISIBILITY_VISIBLE_NOTIFY_ONLY_COMPLETION>
pub const DownloadManager_Request_VISIBILITY_VISIBLE_NOTIFY_ONLY_COMPLETION : Int32 = 3

///|
let m_download_manager_request__add_request_header : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DownloadManager$Request", b"addRequestHeader", b"(Ljava/lang/String;Ljava/lang/String;)Landroid/app/DownloadManager$Request;",
  false,
)

///|
/// Add an HTTP header to be included with the download request.
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager.Request#addRequestHeader(java.lang.String,%20java.lang.String)>
pub fn DownloadManager_Request::add_request_header(
  self : DownloadManager_Request,
  header : String,
  value : String,
) -> DownloadManager_Request? {
  let args = m_download_manager_request__add_request_header.borrow_args(2)
  args.set_string(0, header)
  args.set_string(1, value)
  let value = m_download_manager_request__add_request_header.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_download_manager_request__add_request_header.release_args()
  match value {
    None => None
    Some(obj) => Some(DownloadManager_Request::from_jobject(obj))
  }
}

///|
let m_download_manager_request__allow_scanning_by_media_scanner : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DownloadManager$Request", b"allowScanningByMediaScanner", b"()V",
  false,
)

///|
/// If the file to be downloaded is to be scanned by MediaScanner, this method should be called before `DownloadManager#enqueue(Request)` is called.
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager.Request#allowScanningByMediaScanner()>
pub fn DownloadManager_Request::allow_scanning_by_media_scanner(
  self : DownloadManager_Request,
) -> Unit {
  m_download_manager_request__allow_scanning_by_media_scanner.invoke_void_0(
    self.0,
  )
}

///|
let m_download_manager_request__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DownloadManager$Request", b"<init>", b"(Landroid/net/Uri;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager.Request#Request(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] DownloadManager_Request::new(
  uri : T,
) -> DownloadManager_Request {
  let made = m_download_manager_request__new.invoke_new_obj(
    uri.as_uri().as_jobject(),
  )
  match made {
    Some(obj) => DownloadManager_Request::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DownloadManager_Request::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_download_manager_request__set_allowed_network_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DownloadManager$Request", b"setAllowedNetworkTypes", b"(I)Landroid/app/DownloadManager$Request;",
  false,
)

///|
/// Restrict the types of networks over which this download may proceed.
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager.Request#setAllowedNetworkTypes(int)>
pub fn DownloadManager_Request::set_allowed_network_types(
  self : DownloadManager_Request,
  flags : Int32,
) -> DownloadManager_Request? {
  let value = m_download_manager_request__set_allowed_network_types.invoke_obj_i32(
    self.0,
    flags,
  )
  match value {
    None => None
    Some(obj) => Some(DownloadManager_Request::from_jobject(obj))
  }
}

///|
let m_download_manager_request__set_allowed_over_metered : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DownloadManager$Request", b"setAllowedOverMetered", b"(Z)Landroid/app/DownloadManager$Request;",
  false,
)

///|
/// Set whether this download may proceed over a metered network connection.
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager.Request#setAllowedOverMetered(boolean)>
pub fn DownloadManager_Request::set_allowed_over_metered(
  self : DownloadManager_Request,
  allow : Bool,
) -> DownloadManager_Request? {
  let args = m_download_manager_request__set_allowed_over_metered.borrow_args(1)
  args.set_bool(0, allow)
  let value = m_download_manager_request__set_allowed_over_metered.invoke_obj(
    self.0,
    args,
  )
  m_download_manager_request__set_allowed_over_metered.release_args()
  match value {
    None => None
    Some(obj) => Some(DownloadManager_Request::from_jobject(obj))
  }
}

///|
let m_download_manager_request__set_allowed_over_roaming : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DownloadManager$Request", b"setAllowedOverRoaming", b"(Z)Landroid/app/DownloadManager$Request;",
  false,
)

///|
/// Set whether this download may proceed over a roaming connection.
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager.Request#setAllowedOverRoaming(boolean)>
pub fn DownloadManager_Request::set_allowed_over_roaming(
  self : DownloadManager_Request,
  allowed : Bool,
) -> DownloadManager_Request? {
  let args = m_download_manager_request__set_allowed_over_roaming.borrow_args(1)
  args.set_bool(0, allowed)
  let value = m_download_manager_request__set_allowed_over_roaming.invoke_obj(
    self.0,
    args,
  )
  m_download_manager_request__set_allowed_over_roaming.release_args()
  match value {
    None => None
    Some(obj) => Some(DownloadManager_Request::from_jobject(obj))
  }
}

///|
let m_download_manager_request__set_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DownloadManager$Request", b"setDescription", b"(Ljava/lang/CharSequence;)Landroid/app/DownloadManager$Request;",
  false,
)

///|
/// Set a description of this download, to be displayed in notifications (if enabled)
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager.Request#setDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] DownloadManager_Request::set_description(
  self : DownloadManager_Request,
  description : T,
) -> DownloadManager_Request? {
  let value = m_download_manager_request__set_description.invoke_obj_obj(
    self.0,
    description.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(DownloadManager_Request::from_jobject(obj))
  }
}

///|
let m_download_manager_request__set_destination_in_external_files_dir : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DownloadManager$Request", b"setDestinationInExternalFilesDir", b"(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/app/DownloadManager$Request;",
  false,
)

///|
/// Set the local destination for the downloaded file to a path within the application's external files directory (as returned by `Context#getExternalFilesDir(String)`.
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager.Request#setDestinationInExternalFilesDir(android.content.Context,%20java.lang.String,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] DownloadManager_Request::set_destination_in_external_files_dir(
  self : DownloadManager_Request,
  context : T,
  dir_type : String,
  sub_path : String,
) -> DownloadManager_Request? {
  let args = m_download_manager_request__set_destination_in_external_files_dir.borrow_args(
    3,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, dir_type)
  args.set_string(2, sub_path)
  let value = m_download_manager_request__set_destination_in_external_files_dir.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_download_manager_request__set_destination_in_external_files_dir.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(DownloadManager_Request::from_jobject(obj))
  }
}

///|
let m_download_manager_request__set_destination_in_external_public_dir : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DownloadManager$Request", b"setDestinationInExternalPublicDir", b"(Ljava/lang/String;Ljava/lang/String;)Landroid/app/DownloadManager$Request;",
  false,
)

///|
/// Set the local destination for the downloaded file to a path within the public external storage directory (as returned by `Environment#getExternalStoragePublicDirectory(String)`).
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager.Request#setDestinationInExternalPublicDir(java.lang.String,%20java.lang.String)>
pub fn DownloadManager_Request::set_destination_in_external_public_dir(
  self : DownloadManager_Request,
  dir_type : String,
  sub_path : String,
) -> DownloadManager_Request? {
  let args = m_download_manager_request__set_destination_in_external_public_dir.borrow_args(
    2,
  )
  args.set_string(0, dir_type)
  args.set_string(1, sub_path)
  let value = m_download_manager_request__set_destination_in_external_public_dir.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_download_manager_request__set_destination_in_external_public_dir.release_args()
  match value {
    None => None
    Some(obj) => Some(DownloadManager_Request::from_jobject(obj))
  }
}

///|
let m_download_manager_request__set_destination_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DownloadManager$Request", b"setDestinationUri", b"(Landroid/net/Uri;)Landroid/app/DownloadManager$Request;",
  false,
)

///|
/// Set the local destination for the downloaded file.
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager.Request#setDestinationUri(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] DownloadManager_Request::set_destination_uri(
  self : DownloadManager_Request,
  uri : T,
) -> DownloadManager_Request? {
  let value = m_download_manager_request__set_destination_uri.invoke_obj_obj(
    self.0,
    uri.as_uri().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(DownloadManager_Request::from_jobject(obj))
  }
}

///|
let m_download_manager_request__set_mime_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DownloadManager$Request", b"setMimeType", b"(Ljava/lang/String;)Landroid/app/DownloadManager$Request;",
  false,
)

///|
/// Set the MIME content type of this download.
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager.Request#setMimeType(java.lang.String)>
pub fn DownloadManager_Request::set_mime_type(
  self : DownloadManager_Request,
  mime_type : String,
) -> DownloadManager_Request? {
  let args = m_download_manager_request__set_mime_type.borrow_args(1)
  args.set_string(0, mime_type)
  let value = m_download_manager_request__set_mime_type.invoke_obj(self.0, args)
  args.drop_locals()
  m_download_manager_request__set_mime_type.release_args()
  match value {
    None => None
    Some(obj) => Some(DownloadManager_Request::from_jobject(obj))
  }
}

///|
let m_download_manager_request__set_notification_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DownloadManager$Request", b"setNotificationVisibility", b"(I)Landroid/app/DownloadManager$Request;",
  false,
)

///|
/// Control whether a system notification is posted by the download manager while this download is running or when it is completed.
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager.Request#setNotificationVisibility(int)>
pub fn DownloadManager_Request::set_notification_visibility(
  self : DownloadManager_Request,
  visibility : Int32,
) -> DownloadManager_Request? {
  let value = m_download_manager_request__set_notification_visibility.invoke_obj_i32(
    self.0,
    visibility,
  )
  match value {
    None => None
    Some(obj) => Some(DownloadManager_Request::from_jobject(obj))
  }
}

///|
let m_download_manager_request__set_requires_charging : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DownloadManager$Request", b"setRequiresCharging", b"(Z)Landroid/app/DownloadManager$Request;",
  false,
)

///|
/// Specify that to run this download, the device needs to be plugged in.
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager.Request#setRequiresCharging(boolean)>
pub fn DownloadManager_Request::set_requires_charging(
  self : DownloadManager_Request,
  requires_charging : Bool,
) -> DownloadManager_Request? {
  let args = m_download_manager_request__set_requires_charging.borrow_args(1)
  args.set_bool(0, requires_charging)
  let value = m_download_manager_request__set_requires_charging.invoke_obj(
    self.0,
    args,
  )
  m_download_manager_request__set_requires_charging.release_args()
  match value {
    None => None
    Some(obj) => Some(DownloadManager_Request::from_jobject(obj))
  }
}

///|
let m_download_manager_request__set_requires_device_idle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DownloadManager$Request", b"setRequiresDeviceIdle", b"(Z)Landroid/app/DownloadManager$Request;",
  false,
)

///|
/// Specify that to run, the download needs the device to be in idle mode.
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager.Request#setRequiresDeviceIdle(boolean)>
pub fn DownloadManager_Request::set_requires_device_idle(
  self : DownloadManager_Request,
  requires_device_idle : Bool,
) -> DownloadManager_Request? {
  let args = m_download_manager_request__set_requires_device_idle.borrow_args(1)
  args.set_bool(0, requires_device_idle)
  let value = m_download_manager_request__set_requires_device_idle.invoke_obj(
    self.0,
    args,
  )
  m_download_manager_request__set_requires_device_idle.release_args()
  match value {
    None => None
    Some(obj) => Some(DownloadManager_Request::from_jobject(obj))
  }
}

///|
let m_download_manager_request__set_show_running_notification : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DownloadManager$Request", b"setShowRunningNotification", b"(Z)Landroid/app/DownloadManager$Request;",
  false,
)

///|
/// Control whether a system notification is posted by the download manager while this download is running.
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager.Request#setShowRunningNotification(boolean)>
pub fn DownloadManager_Request::set_show_running_notification(
  self : DownloadManager_Request,
  show : Bool,
) -> DownloadManager_Request? {
  let args = m_download_manager_request__set_show_running_notification.borrow_args(
    1,
  )
  args.set_bool(0, show)
  let value = m_download_manager_request__set_show_running_notification.invoke_obj(
    self.0,
    args,
  )
  m_download_manager_request__set_show_running_notification.release_args()
  match value {
    None => None
    Some(obj) => Some(DownloadManager_Request::from_jobject(obj))
  }
}

///|
let m_download_manager_request__set_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DownloadManager$Request", b"setTitle", b"(Ljava/lang/CharSequence;)Landroid/app/DownloadManager$Request;",
  false,
)

///|
/// Set the title of this download, to be displayed in notifications (if enabled).
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager.Request#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] DownloadManager_Request::set_title(
  self : DownloadManager_Request,
  title : T,
) -> DownloadManager_Request? {
  let value = m_download_manager_request__set_title.invoke_obj_obj(
    self.0,
    title.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(DownloadManager_Request::from_jobject(obj))
  }
}

///|
let m_download_manager_request__set_visible_in_downloads_ui : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DownloadManager$Request", b"setVisibleInDownloadsUi", b"(Z)Landroid/app/DownloadManager$Request;",
  false,
)

///|
/// Set whether this download should be displayed in the system's Downloads UI.
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager.Request#setVisibleInDownloadsUi(boolean)>
pub fn DownloadManager_Request::set_visible_in_downloads_ui(
  self : DownloadManager_Request,
  is_visible : Bool,
) -> DownloadManager_Request? {
  let args = m_download_manager_request__set_visible_in_downloads_ui.borrow_args(
    1,
  )
  args.set_bool(0, is_visible)
  let value = m_download_manager_request__set_visible_in_downloads_ui.invoke_obj(
    self.0,
    args,
  )
  m_download_manager_request__set_visible_in_downloads_ui.release_args()
  match value {
    None => None
    Some(obj) => Some(DownloadManager_Request::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DownloadManager_Request::cast(
  obj : T,
) -> DownloadManager_Request? {
  @JniRuntime.cast(obj.as_jobject())
}
