///|
/// Interface for notifying clients of the result of scanning a requested media file.
/// Docs: <https://developer.android.com/reference/android/media/MediaScannerConnection.OnScanCompletedListener>
/// java: android.media.MediaScannerConnection$OnScanCompletedListener
pub struct MediaScannerConnection_OnScanCompletedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaScannerConnection_OnScanCompletedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaScannerConnection_OnScanCompletedListener with fn from_jobject(
  obj,
) {
  MediaScannerConnection_OnScanCompletedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaScannerConnection_OnScanCompletedListener with fn static_class_name() {
  Some(b"android/media/MediaScannerConnection$OnScanCompletedListener")
}

///|
pub impl Eq for MediaScannerConnection_OnScanCompletedListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for MediaScannerConnection_OnScanCompletedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaScannerConnection_OnScanCompletedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaScannerConnection_OnScanCompletedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaScannerConnection_OnScanCompletedListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend MediaScannerConnection_OnScanCompletedListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend MediaScannerConnection_OnScanCompletedListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for MediaScannerConnection_OnScanCompletedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MediaScannerConnection_OnScanCompletedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaScannerConnection_OnScanCompletedListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsMediaScannerConnection_OnScanCompletedListener {
  fn as_media_scanner_connection_on_scan_completed_listener(Self) -> MediaScannerConnection_OnScanCompletedListener
}

///|
pub impl IsMediaScannerConnection_OnScanCompletedListener for MediaScannerConnection_OnScanCompletedListener with fn as_media_scanner_connection_on_scan_completed_listener(
  self,
) {
  self
}

///|
pub extend MediaScannerConnection_OnScanCompletedListener with IsMediaScannerConnection_OnScanCompletedListener::{
  as_media_scanner_connection_on_scan_completed_listener,
}

///|
pub impl @JavaLang.IsObject for MediaScannerConnection_OnScanCompletedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaScannerConnection_OnScanCompletedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_media_scanner_connection_on_scan_completed_listener__on_scan_completed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaScannerConnection$OnScanCompletedListener", b"onScanCompleted",
  b"(Ljava/lang/String;Landroid/net/Uri;)V", false,
)

///|
/// Called to notify the client when the media scanner has finished scanning a file.
/// Docs: <https://developer.android.com/reference/android/media/MediaScannerConnection.OnScanCompletedListener#onScanCompleted(java.lang.String,%20android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] MediaScannerConnection_OnScanCompletedListener::on_scan_completed(
  self : MediaScannerConnection_OnScanCompletedListener,
  path : String,
  uri : T,
) -> Unit {
  let args = m_media_scanner_connection_on_scan_completed_listener__on_scan_completed.borrow_args(
    2,
  )
  args.set_string(0, path)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  m_media_scanner_connection_on_scan_completed_listener__on_scan_completed.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_media_scanner_connection_on_scan_completed_listener__on_scan_completed.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaScannerConnection_OnScanCompletedListener::cast(
  obj : T,
) -> MediaScannerConnection_OnScanCompletedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.MediaScannerConnection$OnScanCompletedListener.onScanCompleted`.
pub fn MediaScannerConnection_OnScanCompletedListener::implement(
  on_scan_completed : (String?, @AndroidNet.Uri?) -> Unit raise?,
) -> MediaScannerConnection_OnScanCompletedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/MediaScannerConnection$OnScanCompletedListener"],
    (__sig, __args) => {
      if __sig == "onScanCompleted(Ljava/lang/String;Landroid/net/Uri;)V" &&
        __args.length() >= 2 {
        let __a0 : String? = match __args[0] {
          None => None
          Some(obj) => Some(obj.as_string())
        }
        let __a1 : @AndroidNet.Uri? = match __args[1] {
          None => None
          Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
        }
        on_scan_completed(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  MediaScannerConnection_OnScanCompletedListener::from_jobject(__proxy)
}
