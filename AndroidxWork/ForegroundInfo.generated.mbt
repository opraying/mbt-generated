///|
/// The information required when a `ListenableWorker` runs in the context of a foreground service.
/// Docs: <https://developer.android.com/reference/androidx/work/ForegroundInfo>
/// java: androidx.work.ForegroundInfo
pub struct ForegroundInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ForegroundInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ForegroundInfo with fn from_jobject(obj) {
  ForegroundInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for ForegroundInfo with fn static_class_name() {
  Some(b"androidx/work/ForegroundInfo")
}

///|
pub impl Eq for ForegroundInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ForegroundInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ForegroundInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ForegroundInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ForegroundInfo with Eq::{equal, not_equal}

///|
pub extend ForegroundInfo with Hash::{hash_combine, hash}

///|
pub extend ForegroundInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for ForegroundInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ForegroundInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ForegroundInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsForegroundInfo {
  fn as_foreground_info(Self) -> ForegroundInfo
}

///|
pub impl IsForegroundInfo for ForegroundInfo with fn as_foreground_info(self) {
  self
}

///|
pub extend ForegroundInfo with IsForegroundInfo::{as_foreground_info}

///|
pub impl @JavaLang.IsObject for ForegroundInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ForegroundInfo with @JavaLang.IsObject::{as_object}

///|
let m_foreground_info__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ForegroundInfo", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ForegroundInfo#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ForegroundInfo::equals(
  self : ForegroundInfo,
  o : T,
) -> Bool {
  let value = m_foreground_info__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_foreground_info__foreground_service_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ForegroundInfo", b"getForegroundServiceType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ForegroundInfo#getForegroundServiceType()>
pub fn ForegroundInfo::foreground_service_type(self : ForegroundInfo) -> Int32 {
  let value = m_foreground_info__foreground_service_type.invoke_i32_0(self.0)
  value
}

///|
let m_foreground_info__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ForegroundInfo", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ForegroundInfo#hashCode()>
pub fn ForegroundInfo::hash_code(self : ForegroundInfo) -> Int32 {
  let value = m_foreground_info__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_foreground_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ForegroundInfo", b"<init>", b"(ILandroid/app/Notification;)V",
  false,
)

///|
/// Creates an instance of `ForegroundInfo` with a `Notification`.
/// Docs: <https://developer.android.com/reference/androidx/work/ForegroundInfo#ForegroundInfo(int,%20android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] ForegroundInfo::new(
  notification_id : Int32,
  notification : T,
) -> ForegroundInfo {
  let args = m_foreground_info__new.borrow_args(2)
  args.set_i32(0, notification_id)
  let held1 = notification.as_notification().as_jobject()
  args.set_obj(1, held1)
  let made = m_foreground_info__new.invoke_new(args)
  m_foreground_info__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ForegroundInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ForegroundInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_foreground_info__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ForegroundInfo", b"<init>", b"(ILandroid/app/Notification;I)V",
  false,
)

///|
/// Creates an instance of `ForegroundInfo` with a `Notification` and foreground `android.app.Service` type.
/// Docs: <https://developer.android.com/reference/androidx/work/ForegroundInfo#ForegroundInfo(int,%20android.app.Notification,%20int)>
pub fn[T : @AndroidApp.IsNotification] ForegroundInfo::new_int(
  notification_id : Int32,
  notification : T,
  foreground_service_type : Int32,
) -> ForegroundInfo {
  let args = m_foreground_info__new_int.borrow_args(3)
  args.set_i32(0, notification_id)
  let held1 = notification.as_notification().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, foreground_service_type)
  let made = m_foreground_info__new_int.invoke_new(args)
  m_foreground_info__new_int.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ForegroundInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ForegroundInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_foreground_info__notification : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ForegroundInfo", b"getNotification", b"()Landroid/app/Notification;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ForegroundInfo#getNotification()>
pub fn ForegroundInfo::notification(
  self : ForegroundInfo,
) -> @AndroidApp.Notification {
  let value = m_foreground_info__notification.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidApp.Notification::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidApp.Notification::from_jobject(obj)
  }
}

///|
let m_foreground_info__notification_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ForegroundInfo", b"getNotificationId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ForegroundInfo#getNotificationId()>
pub fn ForegroundInfo::notification_id(self : ForegroundInfo) -> Int32 {
  let value = m_foreground_info__notification_id.invoke_i32_0(self.0)
  value
}

///|
let m_foreground_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ForegroundInfo", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ForegroundInfo#toString()>
pub fn ForegroundInfo::to_string_(self : ForegroundInfo) -> String? {
  let value = m_foreground_info__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ForegroundInfo::cast(
  obj : T,
) -> ForegroundInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
