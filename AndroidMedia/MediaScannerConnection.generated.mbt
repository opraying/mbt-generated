///|
/// MediaScannerConnection provides a way for applications to pass a newly created or downloaded media file to the media scanner service.
/// Docs: <https://developer.android.com/reference/android/media/MediaScannerConnection>
/// java: android.media.MediaScannerConnection
pub struct MediaScannerConnection(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaScannerConnection with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaScannerConnection with fn from_jobject(
  obj,
) {
  MediaScannerConnection(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaScannerConnection with fn static_class_name() {
  Some(b"android/media/MediaScannerConnection")
}

///|
pub impl Eq for MediaScannerConnection with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaScannerConnection with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaScannerConnection with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaScannerConnection with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaScannerConnection with Eq::{equal, not_equal}

///|
pub extend MediaScannerConnection with Hash::{hash_combine, hash}

///|
pub extend MediaScannerConnection with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaScannerConnection with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaScannerConnection",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaScannerConnection with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaScannerConnection {
  fn as_media_scanner_connection(Self) -> MediaScannerConnection
}

///|
pub impl IsMediaScannerConnection for MediaScannerConnection with fn as_media_scanner_connection(
  self,
) {
  self
}

///|
pub extend MediaScannerConnection with IsMediaScannerConnection::{
  as_media_scanner_connection,
}

///|
pub impl @AndroidContent.IsServiceConnection for MediaScannerConnection with fn as_service_connection(
  self,
) {
  @AndroidContent.ServiceConnection::from_jobject(self.0)
}

///|
pub extend MediaScannerConnection with @AndroidContent.IsServiceConnection::{
  as_service_connection,
}

///|
pub impl @JavaLang.IsObject for MediaScannerConnection with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaScannerConnection with @JavaLang.IsObject::{as_object}

///|
let m_media_scanner_connection__connect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaScannerConnection", b"connect", b"()V", false,
)

///|
/// Initiates a connection to the media scanner service.
/// Docs: <https://developer.android.com/reference/android/media/MediaScannerConnection#connect()>
pub fn MediaScannerConnection::connect(self : MediaScannerConnection) -> Unit {
  m_media_scanner_connection__connect.invoke_void_0(self.0)
}

///|
let m_media_scanner_connection__disconnect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaScannerConnection", b"disconnect", b"()V", false,
)

///|
/// Releases the connection to the media scanner service.
/// Docs: <https://developer.android.com/reference/android/media/MediaScannerConnection#disconnect()>
pub fn MediaScannerConnection::disconnect(
  self : MediaScannerConnection,
) -> Unit {
  m_media_scanner_connection__disconnect.invoke_void_0(self.0)
}

///|
let m_media_scanner_connection__is_connected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaScannerConnection", b"isConnected", b"()Z", false,
)

///|
/// Returns whether we are connected to the media scanner service
/// Docs: <https://developer.android.com/reference/android/media/MediaScannerConnection#isConnected()>
pub fn MediaScannerConnection::is_connected(
  self : MediaScannerConnection,
) -> Bool {
  let value = m_media_scanner_connection__is_connected.invoke_bool_0(self.0)
  value
}

///|
let m_media_scanner_connection__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaScannerConnection", b"<init>", b"(Landroid/content/Context;Landroid/media/MediaScannerConnection$MediaScannerConnectionClient;)V",
  false,
)

///|
/// Constructs a new MediaScannerConnection object.
/// Docs: <https://developer.android.com/reference/android/media/MediaScannerConnection#MediaScannerConnection(android.content.Context,%20android.media.MediaScannerConnection.MediaScannerConnectionClient)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : IsMediaScannerConnection_MediaScannerConnectionClient,
] MediaScannerConnection::new(
  context : T0,
  client : T1,
) -> MediaScannerConnection {
  let args = m_media_scanner_connection__new.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = client
    .as_media_scanner_connection_media_scanner_connection_client()
    .as_jobject()
  args.set_obj(1, held1)
  let made = m_media_scanner_connection__new.invoke_new(args)
  m_media_scanner_connection__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => MediaScannerConnection::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaScannerConnection::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_media_scanner_connection__on_service_connected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaScannerConnection", b"onServiceConnected", b"(Landroid/content/ComponentName;Landroid/os/IBinder;)V",
  false,
)

///|
/// Part of the ServiceConnection interface.
/// Docs: <https://developer.android.com/reference/android/media/MediaScannerConnection#onServiceConnected(android.content.ComponentName,%20android.os.IBinder)>
pub fn[T0 : @AndroidContent.IsComponentName, T1 : @AndroidOs.IsIBinder] MediaScannerConnection::on_service_connected(
  self : MediaScannerConnection,
  class_name : T0,
  service : T1,
) -> Unit {
  m_media_scanner_connection__on_service_connected.invoke_void_obj_obj(
    self.0,
    class_name.as_component_name().as_jobject(),
    service.as_i_binder().as_jobject(),
  )
}

///|
let m_media_scanner_connection__on_service_disconnected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaScannerConnection", b"onServiceDisconnected", b"(Landroid/content/ComponentName;)V",
  false,
)

///|
/// Part of the ServiceConnection interface.
/// Docs: <https://developer.android.com/reference/android/media/MediaScannerConnection#onServiceDisconnected(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] MediaScannerConnection::on_service_disconnected(
  self : MediaScannerConnection,
  class_name : T,
) -> Unit {
  m_media_scanner_connection__on_service_disconnected.invoke_void_obj(
    self.0,
    class_name.as_component_name().as_jobject(),
  )
}

///|
let m_media_scanner_connection__scan_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaScannerConnection", b"scanFile", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Requests the media scanner to scan a file.
/// Docs: <https://developer.android.com/reference/android/media/MediaScannerConnection#scanFile(java.lang.String,%20java.lang.String)>
pub fn MediaScannerConnection::scan_file(
  self : MediaScannerConnection,
  path : String,
  mime_type : String,
) -> Unit {
  let args = m_media_scanner_connection__scan_file.borrow_args(2)
  args.set_string(0, path)
  args.set_string(1, mime_type)
  m_media_scanner_connection__scan_file.invoke_void(self.0, args)
  args.drop_locals()
  m_media_scanner_connection__scan_file.release_args()
}

///|
let m_media_scanner_connection__scan_file_context_array_string_array_string_on_scan_completed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaScannerConnection", b"scanFile", b"(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;Landroid/media/MediaScannerConnection$OnScanCompletedListener;)V",
  true,
)

///|
/// Convenience for constructing a `MediaScannerConnection`, calling `#connect` on it, and calling `#scanFile(String, String)` with the given path and mimeType when the connection is established.
/// Docs: <https://developer.android.com/reference/android/media/MediaScannerConnection#scanFile(android.content.Context,%20java.lang.String[],%20java.lang.String[],%20android.media.MediaScannerConnection.OnScanCompletedListener)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T3 : IsMediaScannerConnection_OnScanCompletedListener,
] MediaScannerConnection::scan_file_context_array_string_array_string_on_scan_completed_listener(
  context : T0,
  paths : @JniRuntime.JObjectArray[@JavaLang.JString],
  mime_types : @JniRuntime.JObjectArray[@JavaLang.JString],
  callback : T3,
) -> Unit {
  let args = m_media_scanner_connection__scan_file_context_array_string_array_string_on_scan_completed_listener.borrow_args(
    4,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = paths.as_jobject()
  args.set_obj(1, held1)
  let held2 = mime_types.as_jobject()
  args.set_obj(2, held2)
  let held3 = callback
    .as_media_scanner_connection_on_scan_completed_listener()
    .as_jobject()
  args.set_obj(3, held3)
  m_media_scanner_connection__scan_file_context_array_string_array_string_on_scan_completed_listener.invoke_static_void(
    args,
  )
  m_media_scanner_connection__scan_file_context_array_string_array_string_on_scan_completed_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaScannerConnection::cast(
  obj : T,
) -> MediaScannerConnection? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Called when the binding to this connection is dead.
/// Docs: <https://developer.android.com/reference/android/content/ServiceConnection#onBindingDied(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] MediaScannerConnection::on_binding_died(
  self : MediaScannerConnection,
  name : T,
) -> Unit {
  self.as_service_connection().on_binding_died(name)
}

///|
/// Called when the service being bound has returned `null` from its `android.app.Service#onBind(Intent) onBind()` method.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ServiceConnection#onNullBinding(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] MediaScannerConnection::on_null_binding(
  self : MediaScannerConnection,
  name : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_service_connection().on_null_binding(name)
}
