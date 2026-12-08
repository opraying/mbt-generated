///|
/// A grouping of related notification channels.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelGroupCompat>
/// java: androidx.core.app.NotificationChannelGroupCompat
pub struct NotificationChannelGroupCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationChannelGroupCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationChannelGroupCompat with fn from_jobject(
  obj,
) {
  NotificationChannelGroupCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationChannelGroupCompat with fn static_class_name() {
  Some(b"androidx/core/app/NotificationChannelGroupCompat")
}

///|
pub impl Eq for NotificationChannelGroupCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationChannelGroupCompat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationChannelGroupCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationChannelGroupCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationChannelGroupCompat with Eq::{equal, not_equal}

///|
pub extend NotificationChannelGroupCompat with Hash::{hash_combine, hash}

///|
pub extend NotificationChannelGroupCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationChannelGroupCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NotificationChannelGroupCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationChannelGroupCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationChannelGroupCompat {
  fn as_notification_channel_group_compat(Self) -> NotificationChannelGroupCompat
}

///|
pub impl IsNotificationChannelGroupCompat for NotificationChannelGroupCompat with fn as_notification_channel_group_compat(
  self,
) {
  self
}

///|
pub extend NotificationChannelGroupCompat with IsNotificationChannelGroupCompat::{
  as_notification_channel_group_compat,
}

///|
pub impl @JavaLang.IsObject for NotificationChannelGroupCompat with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationChannelGroupCompat with @JavaLang.IsObject::{as_object}

///|
let m_notification_channel_group_compat__channels : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelGroupCompat", b"getChannels", b"()Ljava/util/List;",
  false,
)

///|
/// Returns the list of channels that belong to this group.
/// signature: ()Ljava/util/List<Landroidx/core/app/NotificationChannelCompat;>;
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelGroupCompat#getChannels()>
pub fn NotificationChannelGroupCompat::channels(
  self : NotificationChannelGroupCompat,
) -> @JavaUtil.List[NotificationChannelCompat] {
  let value = m_notification_channel_group_compat__channels.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_notification_channel_group_compat__description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelGroupCompat", b"getDescription", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the user visible description of the group.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelGroupCompat#getDescription()>
pub fn NotificationChannelGroupCompat::description(
  self : NotificationChannelGroupCompat,
) -> String? {
  let value = m_notification_channel_group_compat__description.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_notification_channel_group_compat__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelGroupCompat", b"getId", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the id of the group.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelGroupCompat#getId()>
pub fn NotificationChannelGroupCompat::id(
  self : NotificationChannelGroupCompat,
) -> String {
  let value = m_notification_channel_group_compat__id.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_notification_channel_group_compat__is_blocked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelGroupCompat", b"isBlocked", b"()Z", false,
)

///|
/// Returns whether or not notifications posted to `NotificationChannelCompat` belonging to this group are blocked.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelGroupCompat#isBlocked()>
pub fn NotificationChannelGroupCompat::is_blocked(
  self : NotificationChannelGroupCompat,
) -> Bool {
  let value = m_notification_channel_group_compat__is_blocked.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_channel_group_compat__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelGroupCompat", b"getName", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Gets the user visible name of the group.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelGroupCompat#getName()>
pub fn NotificationChannelGroupCompat::name(
  self : NotificationChannelGroupCompat,
) -> @JavaLang.CharSequence? {
  let value = m_notification_channel_group_compat__name.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_notification_channel_group_compat__to_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelGroupCompat", b"toBuilder", b"()Landroidx/core/app/NotificationChannelGroupCompat$Builder;",
  false,
)

///|
/// Creates a `Builder` instance with all the writeable property values of this instance.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelGroupCompat#toBuilder()>
pub fn NotificationChannelGroupCompat::to_builder(
  self : NotificationChannelGroupCompat,
) -> NotificationChannelGroupCompat_Builder {
  let value = m_notification_channel_group_compat__to_builder.invoke_obj_0(
    self.0,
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
pub fn[T : @JniRuntime.JavaObject] NotificationChannelGroupCompat::cast(
  obj : T,
) -> NotificationChannelGroupCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
