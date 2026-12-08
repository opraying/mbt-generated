///|
/// Interface implemented by notification compat builders that support an accessor for `Notification.Builder`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationBuilderWithBuilderAccessor>
/// java: androidx.core.app.NotificationBuilderWithBuilderAccessor
pub struct NotificationBuilderWithBuilderAccessor(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationBuilderWithBuilderAccessor with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationBuilderWithBuilderAccessor with fn from_jobject(
  obj,
) {
  NotificationBuilderWithBuilderAccessor(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationBuilderWithBuilderAccessor with fn static_class_name() {
  Some(b"androidx/core/app/NotificationBuilderWithBuilderAccessor")
}

///|
pub impl Eq for NotificationBuilderWithBuilderAccessor with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationBuilderWithBuilderAccessor with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationBuilderWithBuilderAccessor with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationBuilderWithBuilderAccessor with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationBuilderWithBuilderAccessor with Eq::{equal, not_equal}

///|
pub extend NotificationBuilderWithBuilderAccessor with Hash::{
  hash_combine,
  hash,
}

///|
pub extend NotificationBuilderWithBuilderAccessor with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationBuilderWithBuilderAccessor with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NotificationBuilderWithBuilderAccessor",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationBuilderWithBuilderAccessor with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationBuilderWithBuilderAccessor {
  fn as_notification_builder_with_builder_accessor(Self) -> NotificationBuilderWithBuilderAccessor
}

///|
pub impl IsNotificationBuilderWithBuilderAccessor for NotificationBuilderWithBuilderAccessor with fn as_notification_builder_with_builder_accessor(
  self,
) {
  self
}

///|
pub extend NotificationBuilderWithBuilderAccessor with IsNotificationBuilderWithBuilderAccessor::{
  as_notification_builder_with_builder_accessor,
}

///|
pub impl @JavaLang.IsObject for NotificationBuilderWithBuilderAccessor with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationBuilderWithBuilderAccessor with @JavaLang.IsObject::{
  as_object,
}

///|
let m_notification_builder_with_builder_accessor__builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationBuilderWithBuilderAccessor", b"getBuilder", b"()Landroid/app/Notification$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationBuilderWithBuilderAccessor#getBuilder()>
pub fn NotificationBuilderWithBuilderAccessor::builder(
  self : NotificationBuilderWithBuilderAccessor,
) -> @AndroidApp.Notification_Builder? {
  let value = m_notification_builder_with_builder_accessor__builder.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidApp.Notification_Builder::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationBuilderWithBuilderAccessor::cast(
  obj : T,
) -> NotificationBuilderWithBuilderAccessor? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.app.NotificationBuilderWithBuilderAccessor.getBuilder`.
pub fn NotificationBuilderWithBuilderAccessor::implement(
  builder : () -> @AndroidApp.Notification_Builder? raise?,
) -> NotificationBuilderWithBuilderAccessor raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/app/NotificationBuilderWithBuilderAccessor"],
    (__sig, _args) => {
      if __sig == "getBuilder()Landroid/app/Notification$Builder;" {
        match builder() {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  NotificationBuilderWithBuilderAccessor::from_jobject(__proxy)
}
