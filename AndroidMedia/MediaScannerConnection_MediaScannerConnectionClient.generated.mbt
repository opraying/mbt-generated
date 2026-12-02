/// An interface for notifying clients of MediaScannerConnection when a connection to the MediaScanner service has been established and when the scanning of a file has completed.
/// Docs: <https://developer.android.com/reference/android/media/MediaScannerConnection.MediaScannerConnectionClient>
/// java: android.media.MediaScannerConnection$MediaScannerConnectionClient
pub struct MediaScannerConnection_MediaScannerConnectionClient(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for MediaScannerConnection_MediaScannerConnectionClient with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for MediaScannerConnection_MediaScannerConnectionClient with from_jobject(obj) {
  MediaScannerConnection_MediaScannerConnectionClient(obj)
}

pub impl @JniRuntime.JavaObject for MediaScannerConnection_MediaScannerConnectionClient with static_class_name() {
  Some(b"android/media/MediaScannerConnection$MediaScannerConnectionClient")
}

pub impl Eq for MediaScannerConnection_MediaScannerConnectionClient with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for MediaScannerConnection_MediaScannerConnectionClient with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for MediaScannerConnection_MediaScannerConnectionClient with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend MediaScannerConnection_MediaScannerConnectionClient with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend MediaScannerConnection_MediaScannerConnectionClient with Eq::{equal, not_equal}

pub extend MediaScannerConnection_MediaScannerConnectionClient with Hash::{hash_combine, hash}

pub extend MediaScannerConnection_MediaScannerConnectionClient with Show::{output, to_string}

pub impl @debug.Debug for MediaScannerConnection_MediaScannerConnectionClient with to_repr(self) {
  @debug.Repr::opaque_("MediaScannerConnection_MediaScannerConnectionClient", @debug.Repr::literal(self.0.to_string()))
}

pub extend MediaScannerConnection_MediaScannerConnectionClient with @debug.Debug::{to_repr}

pub(open) trait IsMediaScannerConnection_MediaScannerConnectionClient {
  as_media_scanner_connection_media_scanner_connection_client(Self) -> MediaScannerConnection_MediaScannerConnectionClient
}

pub impl IsMediaScannerConnection_MediaScannerConnectionClient for MediaScannerConnection_MediaScannerConnectionClient with as_media_scanner_connection_media_scanner_connection_client(self) {
  self
}

pub extend MediaScannerConnection_MediaScannerConnectionClient with IsMediaScannerConnection_MediaScannerConnectionClient::{as_media_scanner_connection_media_scanner_connection_client}

pub impl IsMediaScannerConnection_OnScanCompletedListener for MediaScannerConnection_MediaScannerConnectionClient with as_media_scanner_connection_on_scan_completed_listener(self) {
  MediaScannerConnection_OnScanCompletedListener::from_jobject(self.0)
}

pub extend MediaScannerConnection_MediaScannerConnectionClient with IsMediaScannerConnection_OnScanCompletedListener::{as_media_scanner_connection_on_scan_completed_listener}

pub impl @JavaLang.IsObject for MediaScannerConnection_MediaScannerConnectionClient with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend MediaScannerConnection_MediaScannerConnectionClient with @JavaLang.IsObject::{as_object}

let m_media_scanner_connection_media_scanner_connection_client__on_media_scanner_connected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaScannerConnection$MediaScannerConnectionClient", b"onMediaScannerConnected", b"()V", false)
/// Called to notify the client when a connection to the MediaScanner service has been established.
/// Docs: <https://developer.android.com/reference/android/media/MediaScannerConnection.MediaScannerConnectionClient#onMediaScannerConnected()>
pub fn MediaScannerConnection_MediaScannerConnectionClient::on_media_scanner_connected(self : MediaScannerConnection_MediaScannerConnectionClient) -> Unit {
  m_media_scanner_connection_media_scanner_connection_client__on_media_scanner_connected.invoke_void_0(self.0)
}

pub fn[T : @JniRuntime.JavaObject] MediaScannerConnection_MediaScannerConnectionClient::cast(obj : T) -> MediaScannerConnection_MediaScannerConnectionClient? {
  @JniRuntime.cast(obj.as_jobject())
}

/// Called to notify the client when the media scanner has finished scanning a file.
/// Docs: <https://developer.android.com/reference/android/media/MediaScannerConnection.OnScanCompletedListener#onScanCompleted(java.lang.String,%20android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] MediaScannerConnection_MediaScannerConnectionClient::on_scan_completed(self : MediaScannerConnection_MediaScannerConnectionClient, path : String, uri : T) -> Unit {
  self.as_media_scanner_connection_on_scan_completed_listener().on_scan_completed(path, uri)
}

