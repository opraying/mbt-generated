///|
/// Encapsulates the information needed to display a notification as a bubble.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.BubbleMetadata>
/// java: android.app.Notification$BubbleMetadata
pub struct Notification_BubbleMetadata(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Notification_BubbleMetadata with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Notification_BubbleMetadata with fn from_jobject(
  obj,
) {
  Notification_BubbleMetadata(obj)
}

///|
pub impl @JniRuntime.JavaObject for Notification_BubbleMetadata with fn static_class_name() {
  Some(b"android/app/Notification$BubbleMetadata")
}

///|
pub impl Eq for Notification_BubbleMetadata with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Notification_BubbleMetadata with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Notification_BubbleMetadata with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Notification_BubbleMetadata with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Notification_BubbleMetadata with Eq::{equal, not_equal}

///|
pub extend Notification_BubbleMetadata with Hash::{hash_combine, hash}

///|
pub extend Notification_BubbleMetadata with Show::{output, to_string}

///|
pub impl @debug.Debug for Notification_BubbleMetadata with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Notification_BubbleMetadata",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Notification_BubbleMetadata with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotification_BubbleMetadata {
  fn as_notification_bubble_metadata(Self) -> Notification_BubbleMetadata
}

///|
pub impl IsNotification_BubbleMetadata for Notification_BubbleMetadata with fn as_notification_bubble_metadata(
  self,
) {
  self
}

///|
pub extend Notification_BubbleMetadata with IsNotification_BubbleMetadata::{
  as_notification_bubble_metadata,
}

///|
pub impl @AndroidOs.IsParcelable for Notification_BubbleMetadata with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend Notification_BubbleMetadata with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for Notification_BubbleMetadata with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Notification_BubbleMetadata with @JavaLang.IsObject::{as_object}

///|
let f_notification_bubble_metadata__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Notification$BubbleMetadata", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/Notification$BubbleMetadata;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.BubbleMetadata#CREATOR>
pub fn Notification_BubbleMetadata::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_notification_bubble_metadata__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn Notification_BubbleMetadata::creator_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_notification_bubble_metadata__auto_expand_bubble : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BubbleMetadata", b"getAutoExpandBubble", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.BubbleMetadata#getAutoExpandBubble()>
pub fn Notification_BubbleMetadata::auto_expand_bubble(
  self : Notification_BubbleMetadata,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_notification_bubble_metadata__auto_expand_bubble.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn Notification_BubbleMetadata::auto_expand_bubble_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_notification_bubble_metadata__delete_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BubbleMetadata", b"getDeleteIntent", b"()Landroid/app/PendingIntent;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.BubbleMetadata#getDeleteIntent()>
pub fn Notification_BubbleMetadata::delete_intent(
  self : Notification_BubbleMetadata,
) -> PendingIntent? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_notification_bubble_metadata__delete_intent.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(PendingIntent::from_jobject(obj))
  }
}

///|
pub fn Notification_BubbleMetadata::delete_intent_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_notification_bubble_metadata__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BubbleMetadata", b"describeContents", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.BubbleMetadata#describeContents()>
pub fn Notification_BubbleMetadata::describe_contents(
  self : Notification_BubbleMetadata,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_notification_bubble_metadata__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn Notification_BubbleMetadata::describe_contents_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_notification_bubble_metadata__desired_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BubbleMetadata", b"getDesiredHeight", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.BubbleMetadata#getDesiredHeight()>
pub fn Notification_BubbleMetadata::desired_height(
  self : Notification_BubbleMetadata,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_notification_bubble_metadata__desired_height.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn Notification_BubbleMetadata::desired_height_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_notification_bubble_metadata__desired_height_res_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BubbleMetadata", b"getDesiredHeightResId", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.BubbleMetadata#getDesiredHeightResId()>
pub fn Notification_BubbleMetadata::desired_height_res_id(
  self : Notification_BubbleMetadata,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_notification_bubble_metadata__desired_height_res_id.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn Notification_BubbleMetadata::desired_height_res_id_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_notification_bubble_metadata__icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BubbleMetadata", b"getIcon", b"()Landroid/graphics/drawable/Icon;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.BubbleMetadata#getIcon()>
pub fn Notification_BubbleMetadata::icon(
  self : Notification_BubbleMetadata,
) -> @AndroidGraphicsDrawable.Icon? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_notification_bubble_metadata__icon.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Icon::from_jobject(obj))
  }
}

///|
pub fn Notification_BubbleMetadata::icon_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_notification_bubble_metadata__intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BubbleMetadata", b"getIntent", b"()Landroid/app/PendingIntent;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.BubbleMetadata#getIntent()>
pub fn Notification_BubbleMetadata::intent(
  self : Notification_BubbleMetadata,
) -> PendingIntent? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_notification_bubble_metadata__intent.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(PendingIntent::from_jobject(obj))
  }
}

///|
pub fn Notification_BubbleMetadata::intent_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_notification_bubble_metadata__is_bubble_suppressable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BubbleMetadata", b"isBubbleSuppressable", b"()Z", false,
)

///|
/// Indicates whether the bubble should be visually suppressed from the bubble stack if the user is viewing the same content outside of the bubble.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.BubbleMetadata#isBubbleSuppressable()>
pub fn Notification_BubbleMetadata::is_bubble_suppressable(
  self : Notification_BubbleMetadata,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_notification_bubble_metadata__is_bubble_suppressable.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn Notification_BubbleMetadata::is_bubble_suppressable_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_notification_bubble_metadata__is_bubble_suppressed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BubbleMetadata", b"isBubbleSuppressed", b"()Z", false,
)

///|
/// Indicates whether the bubble is currently visually suppressed from the bubble stack.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.BubbleMetadata#isBubbleSuppressed()>
pub fn Notification_BubbleMetadata::is_bubble_suppressed(
  self : Notification_BubbleMetadata,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_notification_bubble_metadata__is_bubble_suppressed.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn Notification_BubbleMetadata::is_bubble_suppressed_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_notification_bubble_metadata__is_notification_suppressed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BubbleMetadata", b"isNotificationSuppressed", b"()Z",
  false,
)

///|
/// Indicates whether the notification associated with the bubble is being visually suppressed from the notification shade.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.BubbleMetadata#isNotificationSuppressed()>
pub fn Notification_BubbleMetadata::is_notification_suppressed(
  self : Notification_BubbleMetadata,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_notification_bubble_metadata__is_notification_suppressed.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn Notification_BubbleMetadata::is_notification_suppressed_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_notification_bubble_metadata__shortcut_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BubbleMetadata", b"getShortcutId", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.BubbleMetadata#getShortcutId()>
pub fn Notification_BubbleMetadata::shortcut_id(
  self : Notification_BubbleMetadata,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_notification_bubble_metadata__shortcut_id.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn Notification_BubbleMetadata::shortcut_id_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_notification_bubble_metadata__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BubbleMetadata", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.BubbleMetadata#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] Notification_BubbleMetadata::write_to_parcel(
  self : Notification_BubbleMetadata,
  out : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_notification_bubble_metadata__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn Notification_BubbleMetadata::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] Notification_BubbleMetadata::cast(
  obj : T,
) -> Notification_BubbleMetadata? {
  @JniRuntime.cast(obj.as_jobject())
}
