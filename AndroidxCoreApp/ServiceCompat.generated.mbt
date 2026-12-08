///|
/// Helper for accessing features in `android.app.Service`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ServiceCompat>
/// java: androidx.core.app.ServiceCompat
pub struct ServiceCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ServiceCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ServiceCompat with fn from_jobject(obj) {
  ServiceCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for ServiceCompat with fn static_class_name() {
  Some(b"androidx/core/app/ServiceCompat")
}

///|
pub impl Eq for ServiceCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ServiceCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ServiceCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ServiceCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ServiceCompat with Eq::{equal, not_equal}

///|
pub extend ServiceCompat with Hash::{hash_combine, hash}

///|
pub extend ServiceCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for ServiceCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ServiceCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ServiceCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsServiceCompat {
  fn as_service_compat(Self) -> ServiceCompat
}

///|
pub impl IsServiceCompat for ServiceCompat with fn as_service_compat(self) {
  self
}

///|
pub extend ServiceCompat with IsServiceCompat::{as_service_compat}

///|
pub impl @JavaLang.IsObject for ServiceCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ServiceCompat with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/ServiceCompat#START_STICKY>
pub const ServiceCompat_START_STICKY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/ServiceCompat#STOP_FOREGROUND_DETACH>
pub const ServiceCompat_STOP_FOREGROUND_DETACH : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/ServiceCompat#STOP_FOREGROUND_REMOVE>
pub const ServiceCompat_STOP_FOREGROUND_REMOVE : Int32 = 1

///|
let m_service_compat__start_foreground : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ServiceCompat", b"startForeground", b"(Landroid/app/Service;ILandroid/app/Notification;I)V",
  true,
)

///|
/// `Service#startForeground(int, Notification, int)` with the third parameter `foregroundServiceType` was added in `android.os.Build.VERSION_CODES#Q`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ServiceCompat#startForeground(android.app.Service,%20int,%20android.app.Notification,%20int)>
pub fn[T0 : @AndroidApp.IsService, T2 : @AndroidApp.IsNotification] ServiceCompat::start_foreground(
  service : T0,
  id : Int32,
  notification : T2,
  foreground_service_type : Int32,
) -> Unit {
  let args = m_service_compat__start_foreground.borrow_args(4)
  let held0 = service.as_service().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, id)
  let held2 = notification.as_notification().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, foreground_service_type)
  m_service_compat__start_foreground.invoke_static_void(args)
  m_service_compat__start_foreground.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_service_compat__stop_foreground : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ServiceCompat", b"stopForeground", b"(Landroid/app/Service;I)V",
  true,
)

///|
/// Remove the passed service from foreground state, allowing it to be killed if more memory is needed.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ServiceCompat#stopForeground(android.app.Service,%20int)>
pub fn[T : @AndroidApp.IsService] ServiceCompat::stop_foreground(
  service : T,
  flags : Int32,
) -> Unit {
  let args = m_service_compat__stop_foreground.borrow_args(2)
  let held0 = service.as_service().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  m_service_compat__stop_foreground.invoke_static_void(args)
  m_service_compat__stop_foreground.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] ServiceCompat::cast(
  obj : T,
) -> ServiceCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
