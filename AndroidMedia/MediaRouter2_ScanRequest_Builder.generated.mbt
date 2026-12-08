///|
/// Builder class for `ScanRequest`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.ScanRequest.Builder>
/// java: android.media.MediaRouter2$ScanRequest$Builder
pub struct MediaRouter2_ScanRequest_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaRouter2_ScanRequest_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaRouter2_ScanRequest_Builder with fn from_jobject(
  obj,
) {
  MediaRouter2_ScanRequest_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaRouter2_ScanRequest_Builder with fn static_class_name() {
  Some(b"android/media/MediaRouter2$ScanRequest$Builder")
}

///|
pub impl Eq for MediaRouter2_ScanRequest_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaRouter2_ScanRequest_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaRouter2_ScanRequest_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaRouter2_ScanRequest_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaRouter2_ScanRequest_Builder with Eq::{equal, not_equal}

///|
pub extend MediaRouter2_ScanRequest_Builder with Hash::{hash_combine, hash}

///|
pub extend MediaRouter2_ScanRequest_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaRouter2_ScanRequest_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaRouter2_ScanRequest_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaRouter2_ScanRequest_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaRouter2_ScanRequest_Builder {
  fn as_media_router2_scan_request_builder(Self) -> MediaRouter2_ScanRequest_Builder
}

///|
pub impl IsMediaRouter2_ScanRequest_Builder for MediaRouter2_ScanRequest_Builder with fn as_media_router2_scan_request_builder(
  self,
) {
  self
}

///|
pub extend MediaRouter2_ScanRequest_Builder with IsMediaRouter2_ScanRequest_Builder::{
  as_media_router2_scan_request_builder,
}

///|
pub impl @JavaLang.IsObject for MediaRouter2_ScanRequest_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaRouter2_ScanRequest_Builder with @JavaLang.IsObject::{as_object}

///|
let m_media_router2_scan_request_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2$ScanRequest$Builder", b"build", b"()Landroid/media/MediaRouter2$ScanRequest;",
  false,
)

///|
/// Returns a new `ScanRequest` instance.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.ScanRequest.Builder#build()>
pub fn MediaRouter2_ScanRequest_Builder::build(
  self : MediaRouter2_ScanRequest_Builder,
) -> MediaRouter2_ScanRequest raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_media_router2_scan_request_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaRouter2_ScanRequest::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaRouter2_ScanRequest::from_jobject(obj)
  }
}

///|
pub fn MediaRouter2_ScanRequest_Builder::build_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_media_router2_scan_request_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2$ScanRequest$Builder", b"<init>", b"()V", false,
)

///|
/// Creates a builder for a `ScanRequest` instance.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.ScanRequest.Builder#Builder()>
pub fn MediaRouter2_ScanRequest_Builder::new() -> MediaRouter2_ScanRequest_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let made = m_media_router2_scan_request_builder__new.invoke_new_0()
  match made {
    Some(obj) => MediaRouter2_ScanRequest_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaRouter2_ScanRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn MediaRouter2_ScanRequest_Builder::new_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_media_router2_scan_request_builder__set_screen_off_scan : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2$ScanRequest$Builder", b"setScreenOffScan", b"(Z)Landroid/media/MediaRouter2$ScanRequest$Builder;",
  false,
)

///|
/// Sets whether the app is requesting to scan even while the screen is off, bypassing default scanning restrictions.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.ScanRequest.Builder#setScreenOffScan(boolean)>
pub fn MediaRouter2_ScanRequest_Builder::set_screen_off_scan(
  self : MediaRouter2_ScanRequest_Builder,
  is_screen_off_scan : Bool,
) -> MediaRouter2_ScanRequest_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_media_router2_scan_request_builder__set_screen_off_scan.borrow_args(
    1,
  )
  args.set_bool(0, is_screen_off_scan)
  let value = m_media_router2_scan_request_builder__set_screen_off_scan.invoke_obj(
    self.0,
    args,
  )
  m_media_router2_scan_request_builder__set_screen_off_scan.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaRouter2_ScanRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaRouter2_ScanRequest_Builder::from_jobject(obj)
  }
}

///|
pub fn MediaRouter2_ScanRequest_Builder::set_screen_off_scan_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaRouter2_ScanRequest_Builder::cast(
  obj : T,
) -> MediaRouter2_ScanRequest_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
