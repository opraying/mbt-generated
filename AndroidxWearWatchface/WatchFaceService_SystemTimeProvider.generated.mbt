///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.SystemTimeProvider>
/// java: androidx.wear.watchface.WatchFaceService$SystemTimeProvider
pub struct WatchFaceService_SystemTimeProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WatchFaceService_SystemTimeProvider with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceService_SystemTimeProvider with fn from_jobject(
  obj,
) {
  WatchFaceService_SystemTimeProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceService_SystemTimeProvider with fn static_class_name() {
  Some(b"androidx/wear/watchface/WatchFaceService$SystemTimeProvider")
}

///|
pub impl Eq for WatchFaceService_SystemTimeProvider with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WatchFaceService_SystemTimeProvider with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WatchFaceService_SystemTimeProvider with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchFaceService_SystemTimeProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchFaceService_SystemTimeProvider with Eq::{equal, not_equal}

///|
pub extend WatchFaceService_SystemTimeProvider with Hash::{hash_combine, hash}

///|
pub extend WatchFaceService_SystemTimeProvider with Show::{output, to_string}

///|
pub impl @debug.Debug for WatchFaceService_SystemTimeProvider with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WatchFaceService_SystemTimeProvider",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WatchFaceService_SystemTimeProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsWatchFaceService_SystemTimeProvider {
  fn as_watch_face_service_system_time_provider(Self) -> WatchFaceService_SystemTimeProvider
}

///|
pub impl IsWatchFaceService_SystemTimeProvider for WatchFaceService_SystemTimeProvider with fn as_watch_face_service_system_time_provider(
  self,
) {
  self
}

///|
pub extend WatchFaceService_SystemTimeProvider with IsWatchFaceService_SystemTimeProvider::{
  as_watch_face_service_system_time_provider,
}

///|
pub impl @JavaLang.IsObject for WatchFaceService_SystemTimeProvider with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WatchFaceService_SystemTimeProvider with @JavaLang.IsObject::{
  as_object,
}

///|
let m_watch_face_service_system_time_provider__system_time_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$SystemTimeProvider", b"getSystemTimeMillis",
  b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.SystemTimeProvider#getSystemTimeMillis()>
pub fn WatchFaceService_SystemTimeProvider::system_time_millis(
  self : WatchFaceService_SystemTimeProvider,
) -> Int64 {
  let value = m_watch_face_service_system_time_provider__system_time_millis.invoke_i64_0(
    self.0,
  )
  value
}

///|
let m_watch_face_service_system_time_provider__system_time_zone_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$SystemTimeProvider", b"getSystemTimeZoneId",
  b"()Ljava/time/ZoneId;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.SystemTimeProvider#getSystemTimeZoneId()>
pub fn WatchFaceService_SystemTimeProvider::system_time_zone_id(
  self : WatchFaceService_SystemTimeProvider,
) -> @JavaTime.ZoneId {
  let value = m_watch_face_service_system_time_provider__system_time_zone_id.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaTime.ZoneId::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaTime.ZoneId::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WatchFaceService_SystemTimeProvider::cast(
  obj : T,
) -> WatchFaceService_SystemTimeProvider? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.watchface.WatchFaceService$SystemTimeProvider`.
pub fn WatchFaceService_SystemTimeProvider::implement(
  system_time_millis? : () -> Int64 raise?,
  system_time_zone_id~ : () -> @JavaTime.ZoneId raise?,
) -> WatchFaceService_SystemTimeProvider raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/watchface/WatchFaceService$SystemTimeProvider"],
    (__sig, _args) => {
      if __sig == "getSystemTimeMillis()J" {
        match system_time_millis {
          None => Some(@JniRuntime.box_long(0L))
          Some(__cb) => Some(@JniRuntime.box_long(__cb()))
        }
      } else if __sig == "getSystemTimeZoneId()Ljava/time/ZoneId;" {
        Some(system_time_zone_id().as_jobject())
      } else {
        None
      }
    },
  )
  WatchFaceService_SystemTimeProvider::from_jobject(__proxy)
}
