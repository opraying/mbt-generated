///|
/// Builder class for `NotificationChannelGroupCompat` objects.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelGroupCompat.Builder>
/// java: androidx.core.app.NotificationChannelGroupCompat$Builder
pub struct NotificationChannelGroupCompat_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationChannelGroupCompat_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationChannelGroupCompat_Builder with fn from_jobject(
  obj,
) {
  NotificationChannelGroupCompat_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationChannelGroupCompat_Builder with fn static_class_name() {
  Some(b"androidx/core/app/NotificationChannelGroupCompat$Builder")
}

///|
pub impl Eq for NotificationChannelGroupCompat_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationChannelGroupCompat_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationChannelGroupCompat_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationChannelGroupCompat_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationChannelGroupCompat_Builder with Eq::{equal, not_equal}

///|
pub extend NotificationChannelGroupCompat_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend NotificationChannelGroupCompat_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationChannelGroupCompat_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NotificationChannelGroupCompat_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationChannelGroupCompat_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationChannelGroupCompat_Builder {
  fn as_notification_channel_group_compat_builder(Self) -> NotificationChannelGroupCompat_Builder
}

///|
pub impl IsNotificationChannelGroupCompat_Builder for NotificationChannelGroupCompat_Builder with fn as_notification_channel_group_compat_builder(
  self,
) {
  self
}

///|
pub extend NotificationChannelGroupCompat_Builder with IsNotificationChannelGroupCompat_Builder::{
  as_notification_channel_group_compat_builder,
}

///|
pub impl @JavaLang.IsObject for NotificationChannelGroupCompat_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationChannelGroupCompat_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_notification_channel_group_compat_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelGroupCompat$Builder", b"build", b"()Landroidx/core/app/NotificationChannelGroupCompat;",
  false,
)

///|
/// Creates a `NotificationChannelGroupCompat` instance.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelGroupCompat.Builder#build()>
pub fn NotificationChannelGroupCompat_Builder::build(
  self : NotificationChannelGroupCompat_Builder,
) -> NotificationChannelGroupCompat {
  let value = m_notification_channel_group_compat_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationChannelGroupCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationChannelGroupCompat::from_jobject(obj)
  }
}

///|
let m_notification_channel_group_compat_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelGroupCompat$Builder", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Creates a notification channel group.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelGroupCompat.Builder#Builder(java.lang.String)>
pub fn NotificationChannelGroupCompat_Builder::new(
  id : String,
) -> NotificationChannelGroupCompat_Builder {
  let args = m_notification_channel_group_compat_builder__new.borrow_args(1)
  args.set_string(0, id)
  let made = m_notification_channel_group_compat_builder__new.invoke_new(args)
  args.drop_locals()
  m_notification_channel_group_compat_builder__new.release_args()
  match made {
    Some(obj) => NotificationChannelGroupCompat_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationChannelGroupCompat_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_notification_channel_group_compat_builder__set_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelGroupCompat$Builder", b"setDescription",
  b"(Ljava/lang/String;)Landroidx/core/app/NotificationChannelGroupCompat$Builder;",
  false,
)

///|
/// Sets the user visible description of this group.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelGroupCompat.Builder#setDescription(java.lang.String)>
pub fn NotificationChannelGroupCompat_Builder::set_description(
  self : NotificationChannelGroupCompat_Builder,
  description : String?,
) -> NotificationChannelGroupCompat_Builder {
  let args = m_notification_channel_group_compat_builder__set_description.borrow_args(
    1,
  )
  args.set_string_opt(0, description)
  let value = m_notification_channel_group_compat_builder__set_description.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_channel_group_compat_builder__set_description.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationChannelGroupCompat_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationChannelGroupCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_channel_group_compat_builder__set_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelGroupCompat$Builder", b"setName", b"(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationChannelGroupCompat$Builder;",
  false,
)

///|
/// Sets the user visible name of this group.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelGroupCompat.Builder#setName(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NotificationChannelGroupCompat_Builder::set_name(
  self : NotificationChannelGroupCompat_Builder,
  name : T,
) -> NotificationChannelGroupCompat_Builder {
  let value = m_notification_channel_group_compat_builder__set_name.invoke_obj_obj(
    self.0,
    name.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationChannelGroupCompat_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationChannelGroupCompat_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationChannelGroupCompat_Builder::cast(
  obj : T,
) -> NotificationChannelGroupCompat_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
