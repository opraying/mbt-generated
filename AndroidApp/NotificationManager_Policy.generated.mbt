///|
/// Notification policy configuration.
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy>
/// java: android.app.NotificationManager$Policy
pub struct NotificationManager_Policy(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationManager_Policy with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationManager_Policy with fn from_jobject(
  obj,
) {
  NotificationManager_Policy(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationManager_Policy with fn static_class_name() {
  Some(b"android/app/NotificationManager$Policy")
}

///|
pub impl Eq for NotificationManager_Policy with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationManager_Policy with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationManager_Policy with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationManager_Policy with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationManager_Policy with Eq::{equal, not_equal}

///|
pub extend NotificationManager_Policy with Hash::{hash_combine, hash}

///|
pub extend NotificationManager_Policy with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationManager_Policy with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NotificationManager_Policy",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationManager_Policy with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationManager_Policy {
  fn as_notification_manager_policy(Self) -> NotificationManager_Policy
}

///|
pub impl IsNotificationManager_Policy for NotificationManager_Policy with fn as_notification_manager_policy(
  self,
) {
  self
}

///|
pub extend NotificationManager_Policy with IsNotificationManager_Policy::{
  as_notification_manager_policy,
}

///|
pub impl @AndroidOs.IsParcelable for NotificationManager_Policy with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend NotificationManager_Policy with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for NotificationManager_Policy with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationManager_Policy with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#CONVERSATION_SENDERS_ANYONE>
pub const NotificationManager_Policy_CONVERSATION_SENDERS_ANYONE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#CONVERSATION_SENDERS_IMPORTANT>
pub const NotificationManager_Policy_CONVERSATION_SENDERS_IMPORTANT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#CONVERSATION_SENDERS_NONE>
pub const NotificationManager_Policy_CONVERSATION_SENDERS_NONE : Int32 = 3

///|
let f_notification_manager_policy__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/NotificationManager$Policy", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/NotificationManager$Policy;>;
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#CREATOR>
pub fn NotificationManager_Policy::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_notification_manager_policy__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#PRIORITY_CATEGORY_ALARMS>
pub const NotificationManager_Policy_PRIORITY_CATEGORY_ALARMS : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#PRIORITY_CATEGORY_CALLS>
pub const NotificationManager_Policy_PRIORITY_CATEGORY_CALLS : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#PRIORITY_CATEGORY_CONVERSATIONS>
pub const NotificationManager_Policy_PRIORITY_CATEGORY_CONVERSATIONS : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#PRIORITY_CATEGORY_EVENTS>
pub const NotificationManager_Policy_PRIORITY_CATEGORY_EVENTS : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#PRIORITY_CATEGORY_MEDIA>
pub const NotificationManager_Policy_PRIORITY_CATEGORY_MEDIA : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#PRIORITY_CATEGORY_MESSAGES>
pub const NotificationManager_Policy_PRIORITY_CATEGORY_MESSAGES : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#PRIORITY_CATEGORY_REMINDERS>
pub const NotificationManager_Policy_PRIORITY_CATEGORY_REMINDERS : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#PRIORITY_CATEGORY_REPEAT_CALLERS>
pub const NotificationManager_Policy_PRIORITY_CATEGORY_REPEAT_CALLERS : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#PRIORITY_CATEGORY_SYSTEM>
pub const NotificationManager_Policy_PRIORITY_CATEGORY_SYSTEM : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#PRIORITY_SENDERS_ANY>
pub const NotificationManager_Policy_PRIORITY_SENDERS_ANY : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#PRIORITY_SENDERS_CONTACTS>
pub const NotificationManager_Policy_PRIORITY_SENDERS_CONTACTS : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#PRIORITY_SENDERS_STARRED>
pub const NotificationManager_Policy_PRIORITY_SENDERS_STARRED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#SUPPRESSED_EFFECT_AMBIENT>
pub const NotificationManager_Policy_SUPPRESSED_EFFECT_AMBIENT : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#SUPPRESSED_EFFECT_BADGE>
pub const NotificationManager_Policy_SUPPRESSED_EFFECT_BADGE : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#SUPPRESSED_EFFECT_FULL_SCREEN_INTENT>
pub const NotificationManager_Policy_SUPPRESSED_EFFECT_FULL_SCREEN_INTENT : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#SUPPRESSED_EFFECT_LIGHTS>
pub const NotificationManager_Policy_SUPPRESSED_EFFECT_LIGHTS : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#SUPPRESSED_EFFECT_NOTIFICATION_LIST>
pub const NotificationManager_Policy_SUPPRESSED_EFFECT_NOTIFICATION_LIST : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#SUPPRESSED_EFFECT_PEEK>
pub const NotificationManager_Policy_SUPPRESSED_EFFECT_PEEK : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#SUPPRESSED_EFFECT_SCREEN_OFF>
pub const NotificationManager_Policy_SUPPRESSED_EFFECT_SCREEN_OFF : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#SUPPRESSED_EFFECT_SCREEN_ON>
pub const NotificationManager_Policy_SUPPRESSED_EFFECT_SCREEN_ON : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#SUPPRESSED_EFFECT_STATUS_BAR>
pub const NotificationManager_Policy_SUPPRESSED_EFFECT_STATUS_BAR : Int32 = 32

///|
let f_notification_manager_policy__priority_call_senders : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/NotificationManager$Policy", b"priorityCallSenders", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#priorityCallSenders>
pub fn NotificationManager_Policy::get_priority_call_senders(
  self : NotificationManager_Policy,
) -> Int32 {
  f_notification_manager_policy__priority_call_senders.get_i32(self.0)
}

///|
let f_notification_manager_policy__priority_categories : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/NotificationManager$Policy", b"priorityCategories", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#priorityCategories>
pub fn NotificationManager_Policy::get_priority_categories(
  self : NotificationManager_Policy,
) -> Int32 {
  f_notification_manager_policy__priority_categories.get_i32(self.0)
}

///|
let f_notification_manager_policy__priority_conversation_senders : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/NotificationManager$Policy", b"priorityConversationSenders", b"I",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#priorityConversationSenders>
pub fn NotificationManager_Policy::get_priority_conversation_senders(
  self : NotificationManager_Policy,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  f_notification_manager_policy__priority_conversation_senders.get_i32(self.0)
}

///|
pub fn NotificationManager_Policy::priority_conversation_senders_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_notification_manager_policy__priority_message_senders : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/NotificationManager$Policy", b"priorityMessageSenders", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#priorityMessageSenders>
pub fn NotificationManager_Policy::get_priority_message_senders(
  self : NotificationManager_Policy,
) -> Int32 {
  f_notification_manager_policy__priority_message_senders.get_i32(self.0)
}

///|
let f_notification_manager_policy__suppressed_visual_effects : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/NotificationManager$Policy", b"suppressedVisualEffects", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#suppressedVisualEffects>
pub fn NotificationManager_Policy::get_suppressed_visual_effects(
  self : NotificationManager_Policy,
) -> Int32 {
  f_notification_manager_policy__suppressed_visual_effects.get_i32(self.0)
}

///|
let m_notification_manager_policy__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager$Policy", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#describeContents()>
pub fn NotificationManager_Policy::describe_contents(
  self : NotificationManager_Policy,
) -> Int32 {
  let value = m_notification_manager_policy__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_manager_policy__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager$Policy", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] NotificationManager_Policy::equals(
  self : NotificationManager_Policy,
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_notification_manager_policy__equals.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
let m_notification_manager_policy__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager$Policy", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#hashCode()>
pub fn NotificationManager_Policy::hash_code(
  self : NotificationManager_Policy,
) -> Int32 {
  let value = m_notification_manager_policy__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_notification_manager_policy__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager$Policy", b"<init>", b"(III)V", false,
)

///|
/// Constructs a policy for Do Not Disturb priority mode behavior.
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#Policy(int,%20int,%20int)>
pub fn NotificationManager_Policy::new(
  priority_categories : Int32,
  priority_call_senders : Int32,
  priority_message_senders : Int32,
) -> NotificationManager_Policy {
  let args = m_notification_manager_policy__new.borrow_args(3)
  args.set_i32(0, priority_categories)
  args.set_i32(1, priority_call_senders)
  args.set_i32(2, priority_message_senders)
  let made = m_notification_manager_policy__new.invoke_new(args)
  m_notification_manager_policy__new.release_args()
  match made {
    Some(obj) => NotificationManager_Policy::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationManager_Policy::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_manager_policy__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager$Policy", b"<init>", b"(IIII)V", false,
)

///|
/// Constructs a policy for Do Not Disturb priority mode behavior.
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#Policy(int,%20int,%20int,%20int)>
pub fn NotificationManager_Policy::new_int(
  priority_categories : Int32,
  priority_call_senders : Int32,
  priority_message_senders : Int32,
  suppressed_visual_effects : Int32,
) -> NotificationManager_Policy {
  let args = m_notification_manager_policy__new_int.borrow_args(4)
  args.set_i32(0, priority_categories)
  args.set_i32(1, priority_call_senders)
  args.set_i32(2, priority_message_senders)
  args.set_i32(3, suppressed_visual_effects)
  let made = m_notification_manager_policy__new_int.invoke_new(args)
  m_notification_manager_policy__new_int.release_args()
  match made {
    Some(obj) => NotificationManager_Policy::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationManager_Policy::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_manager_policy__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager$Policy", b"<init>", b"(IIIII)V", false,
)

///|
/// Constructs a policy for Do Not Disturb priority mode behavior.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#Policy(int,%20int,%20int,%20int,%20int)>
pub fn NotificationManager_Policy::new_int_int(
  priority_categories : Int32,
  priority_call_senders : Int32,
  priority_message_senders : Int32,
  suppressed_visual_effects : Int32,
  priority_conversation_senders : Int32,
) -> NotificationManager_Policy raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_notification_manager_policy__new_int_int.borrow_args(5)
  args.set_i32(0, priority_categories)
  args.set_i32(1, priority_call_senders)
  args.set_i32(2, priority_message_senders)
  args.set_i32(3, suppressed_visual_effects)
  args.set_i32(4, priority_conversation_senders)
  let made = m_notification_manager_policy__new_int_int.invoke_new(args)
  m_notification_manager_policy__new_int_int.release_args()
  match made {
    Some(obj) => NotificationManager_Policy::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationManager_Policy::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn NotificationManager_Policy::new_int_int_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_notification_manager_policy__priority_categories_to_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager$Policy", b"priorityCategoriesToString", b"(I)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#priorityCategoriesToString(int)>
pub fn NotificationManager_Policy::priority_categories_to_string(
  priority_categories : Int32,
) -> String? {
  let value = m_notification_manager_policy__priority_categories_to_string.invoke_static_string_i32(
    priority_categories,
  )
  value
}

///|
let m_notification_manager_policy__priority_senders_to_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager$Policy", b"prioritySendersToString", b"(I)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#prioritySendersToString(int)>
pub fn NotificationManager_Policy::priority_senders_to_string(
  priority_senders : Int32,
) -> String? {
  let value = m_notification_manager_policy__priority_senders_to_string.invoke_static_string_i32(
    priority_senders,
  )
  value
}

///|
let m_notification_manager_policy__suppressed_effects_to_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager$Policy", b"suppressedEffectsToString", b"(I)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#suppressedEffectsToString(int)>
pub fn NotificationManager_Policy::suppressed_effects_to_string(
  effects : Int32,
) -> String? {
  let value = m_notification_manager_policy__suppressed_effects_to_string.invoke_static_string_i32(
    effects,
  )
  value
}

///|
let m_notification_manager_policy__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager$Policy", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#toString()>
pub fn NotificationManager_Policy::to_string_(
  self : NotificationManager_Policy,
) -> String? {
  let value = m_notification_manager_policy__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_notification_manager_policy__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager$Policy", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager.Policy#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] NotificationManager_Policy::write_to_parcel(
  self : NotificationManager_Policy,
  dest : T,
  flags : Int32,
) -> Unit {
  m_notification_manager_policy__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationManager_Policy::cast(
  obj : T,
) -> NotificationManager_Policy? {
  @JniRuntime.cast(obj.as_jobject())
}
