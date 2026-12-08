///|
/// A grouping of related notification channels.
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannelGroup>
/// java: android.app.NotificationChannelGroup
pub struct NotificationChannelGroup(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationChannelGroup with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationChannelGroup with fn from_jobject(
  obj,
) {
  NotificationChannelGroup(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationChannelGroup with fn static_class_name() {
  Some(b"android/app/NotificationChannelGroup")
}

///|
pub impl Eq for NotificationChannelGroup with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationChannelGroup with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationChannelGroup with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationChannelGroup with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationChannelGroup with Eq::{equal, not_equal}

///|
pub extend NotificationChannelGroup with Hash::{hash_combine, hash}

///|
pub extend NotificationChannelGroup with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationChannelGroup with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NotificationChannelGroup",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationChannelGroup with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationChannelGroup {
  fn as_notification_channel_group(Self) -> NotificationChannelGroup
}

///|
pub impl IsNotificationChannelGroup for NotificationChannelGroup with fn as_notification_channel_group(
  self,
) {
  self
}

///|
pub extend NotificationChannelGroup with IsNotificationChannelGroup::{
  as_notification_channel_group,
}

///|
pub impl @AndroidOs.IsParcelable for NotificationChannelGroup with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend NotificationChannelGroup with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for NotificationChannelGroup with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationChannelGroup with @JavaLang.IsObject::{as_object}

///|
let f_notification_channel_group__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/NotificationChannelGroup", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/NotificationChannelGroup;>;
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannelGroup#CREATOR>
pub fn NotificationChannelGroup::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_notification_channel_group__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_notification_channel_group__channels : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannelGroup", b"getChannels", b"()Ljava/util/List;",
  false,
)

///|
/// Returns the list of channels that belong to this group
/// signature: ()Ljava/util/List<Landroid/app/NotificationChannel;>;
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannelGroup#getChannels()>
pub fn NotificationChannelGroup::channels(
  self : NotificationChannelGroup,
) -> @JavaUtil.List[NotificationChannel]? {
  let value = m_notification_channel_group__channels.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_notification_channel_group__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannelGroup", b"clone", b"()Landroid/app/NotificationChannelGroup;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannelGroup#clone()>
pub fn NotificationChannelGroup::clone(
  self : NotificationChannelGroup,
) -> NotificationChannelGroup? {
  let value = m_notification_channel_group__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(NotificationChannelGroup::from_jobject(obj))
  }
}

///|
let m_notification_channel_group__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannelGroup", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannelGroup#describeContents()>
pub fn NotificationChannelGroup::describe_contents(
  self : NotificationChannelGroup,
) -> Int32 {
  let value = m_notification_channel_group__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_channel_group__description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannelGroup", b"getDescription", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the user visible description of this group.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannelGroup#getDescription()>
pub fn NotificationChannelGroup::description(
  self : NotificationChannelGroup,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_notification_channel_group__description.invoke_string_0(self.0)
  value
}

///|
pub fn NotificationChannelGroup::description_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_notification_channel_group__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannelGroup", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannelGroup#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] NotificationChannelGroup::equals(
  self : NotificationChannelGroup,
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_notification_channel_group__equals.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
let m_notification_channel_group__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannelGroup", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannelGroup#hashCode()>
pub fn NotificationChannelGroup::hash_code(
  self : NotificationChannelGroup,
) -> Int32 {
  let value = m_notification_channel_group__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_notification_channel_group__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannelGroup", b"getId", b"()Ljava/lang/String;", false,
)

///|
/// Returns the id of this group.
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannelGroup#getId()>
pub fn NotificationChannelGroup::id(self : NotificationChannelGroup) -> String? {
  let value = m_notification_channel_group__id.invoke_string_0(self.0)
  value
}

///|
let m_notification_channel_group__is_blocked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannelGroup", b"isBlocked", b"()Z", false,
)

///|
/// Returns whether or not notifications posted to `NotificationChannel channels` belonging to this group are blocked.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannelGroup#isBlocked()>
pub fn NotificationChannelGroup::is_blocked(
  self : NotificationChannelGroup,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_notification_channel_group__is_blocked.invoke_bool_0(self.0)
  value
}

///|
pub fn NotificationChannelGroup::is_blocked_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_notification_channel_group__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannelGroup", b"getName", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns the user visible name of this group.
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannelGroup#getName()>
pub fn NotificationChannelGroup::name(
  self : NotificationChannelGroup,
) -> @JavaLang.CharSequence? {
  let value = m_notification_channel_group__name.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_notification_channel_group__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannelGroup", b"<init>", b"(Ljava/lang/String;Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Creates a notification channel group.
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannelGroup#NotificationChannelGroup(java.lang.String,%20java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NotificationChannelGroup::new(
  id : String,
  name : T,
) -> NotificationChannelGroup {
  let args = m_notification_channel_group__new.borrow_args(2)
  args.set_string(0, id)
  let held1 = name.to_char_sequence()
  args.set_obj(1, held1)
  let made = m_notification_channel_group__new.invoke_new(args)
  args.drop_locals()
  m_notification_channel_group__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => NotificationChannelGroup::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationChannelGroup::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_channel_group__set_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannelGroup", b"setDescription", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Sets the user visible description of this group.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannelGroup#setDescription(java.lang.String)>
pub fn NotificationChannelGroup::set_description(
  self : NotificationChannelGroup,
  description : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_notification_channel_group__set_description.borrow_args(1)
  args.set_string(0, description)
  m_notification_channel_group__set_description.invoke_void(self.0, args)
  args.drop_locals()
  m_notification_channel_group__set_description.release_args()
}

///|
pub fn NotificationChannelGroup::set_description_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_notification_channel_group__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannelGroup", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannelGroup#toString()>
pub fn NotificationChannelGroup::to_string_(
  self : NotificationChannelGroup,
) -> String? {
  let value = m_notification_channel_group__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_notification_channel_group__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannelGroup", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannelGroup#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] NotificationChannelGroup::write_to_parcel(
  self : NotificationChannelGroup,
  dest : T,
  flags : Int32,
) -> Unit {
  m_notification_channel_group__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationChannelGroup::cast(
  obj : T,
) -> NotificationChannelGroup? {
  @JniRuntime.cast(obj.as_jobject())
}
