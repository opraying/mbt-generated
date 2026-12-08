///|
/// Rule instance information for a zen (aka DND or Attention Management) mode.
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule>
/// java: android.app.AutomaticZenRule
pub struct AutomaticZenRule(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AutomaticZenRule with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AutomaticZenRule with fn from_jobject(obj) {
  AutomaticZenRule(obj)
}

///|
pub impl @JniRuntime.JavaObject for AutomaticZenRule with fn static_class_name() {
  Some(b"android/app/AutomaticZenRule")
}

///|
pub impl Eq for AutomaticZenRule with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AutomaticZenRule with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AutomaticZenRule with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AutomaticZenRule with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AutomaticZenRule with Eq::{equal, not_equal}

///|
pub extend AutomaticZenRule with Hash::{hash_combine, hash}

///|
pub extend AutomaticZenRule with Show::{output, to_string}

///|
pub impl @debug.Debug for AutomaticZenRule with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AutomaticZenRule",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AutomaticZenRule with @debug.Debug::{to_repr}

///|
pub(open) trait IsAutomaticZenRule {
  fn as_automatic_zen_rule(Self) -> AutomaticZenRule
}

///|
pub impl IsAutomaticZenRule for AutomaticZenRule with fn as_automatic_zen_rule(
  self,
) {
  self
}

///|
pub extend AutomaticZenRule with IsAutomaticZenRule::{as_automatic_zen_rule}

///|
pub impl @AndroidOs.IsParcelable for AutomaticZenRule with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend AutomaticZenRule with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for AutomaticZenRule with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AutomaticZenRule with @JavaLang.IsObject::{as_object}

///|
let f_automatic_zen_rule__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/AutomaticZenRule", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/AutomaticZenRule;>;
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#CREATOR>
pub fn AutomaticZenRule::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_automatic_zen_rule__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#TYPE_BEDTIME>
pub const AutomaticZenRule_TYPE_BEDTIME : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#TYPE_DRIVING>
pub const AutomaticZenRule_TYPE_DRIVING : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#TYPE_IMMERSIVE>
pub const AutomaticZenRule_TYPE_IMMERSIVE : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#TYPE_MANAGED>
pub const AutomaticZenRule_TYPE_MANAGED : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#TYPE_OTHER>
pub const AutomaticZenRule_TYPE_OTHER : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#TYPE_SCHEDULE_CALENDAR>
pub const AutomaticZenRule_TYPE_SCHEDULE_CALENDAR : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#TYPE_SCHEDULE_TIME>
pub const AutomaticZenRule_TYPE_SCHEDULE_TIME : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#TYPE_THEATER>
pub const AutomaticZenRule_TYPE_THEATER : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#TYPE_UNKNOWN>
pub const AutomaticZenRule_TYPE_UNKNOWN : Int32 = -1

///|
let m_automatic_zen_rule__condition_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule", b"getConditionId", b"()Landroid/net/Uri;", false,
)

///|
/// Returns the representation of the state that causes this rule to become active.
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#getConditionId()>
pub fn AutomaticZenRule::condition_id(
  self : AutomaticZenRule,
) -> @AndroidNet.Uri? {
  let value = m_automatic_zen_rule__condition_id.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_automatic_zen_rule__configuration_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule", b"getConfigurationActivity", b"()Landroid/content/ComponentName;",
  false,
)

///|
/// Returns the `ComponentName` of the activity that shows configuration options for this rule.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#getConfigurationActivity()>
pub fn AutomaticZenRule::configuration_activity(
  self : AutomaticZenRule,
) -> @AndroidContent.ComponentName? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_automatic_zen_rule__configuration_activity.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.ComponentName::from_jobject(obj))
  }
}

///|
pub fn AutomaticZenRule::configuration_activity_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_automatic_zen_rule__creation_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule", b"getCreationTime", b"()J", false,
)

///|
/// Returns the time this rule was created, represented as milliseconds since the epoch.
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#getCreationTime()>
pub fn AutomaticZenRule::creation_time(self : AutomaticZenRule) -> Int64 {
  let value = m_automatic_zen_rule__creation_time.invoke_i64_0(self.0)
  value
}

///|
let m_automatic_zen_rule__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#describeContents()>
pub fn AutomaticZenRule::describe_contents(self : AutomaticZenRule) -> Int32 {
  let value = m_automatic_zen_rule__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_automatic_zen_rule__device_effects : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule", b"getDeviceEffects", b"()Landroid/service/notification/ZenDeviceEffects;",
  false,
)

///|
/// Gets the `ZenDeviceEffects` of this rule.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#getDeviceEffects()>
pub fn AutomaticZenRule::device_effects(
  self : AutomaticZenRule,
) -> @AndroidServiceNotification.ZenDeviceEffects? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_automatic_zen_rule__device_effects.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidServiceNotification.ZenDeviceEffects::from_jobject(obj))
  }
}

///|
pub fn AutomaticZenRule::device_effects_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_automatic_zen_rule__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AutomaticZenRule::equals(
  self : AutomaticZenRule,
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_automatic_zen_rule__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_automatic_zen_rule__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule", b"getType", b"()I", false,
)

///|
/// Gets the type of the rule.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#getType()>
pub fn AutomaticZenRule::get_type(
  self : AutomaticZenRule,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_automatic_zen_rule__get_type.invoke_i32_0(self.0)
  value
}

///|
pub fn AutomaticZenRule::get_type_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_automatic_zen_rule__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#hashCode()>
pub fn AutomaticZenRule::hash_code(self : AutomaticZenRule) -> Int32 {
  let value = m_automatic_zen_rule__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_automatic_zen_rule__icon_res_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule", b"getIconResId", b"()I", false,
)

///|
/// Gets the resource id of the drawable icon for this rule.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#getIconResId()>
pub fn AutomaticZenRule::icon_res_id(
  self : AutomaticZenRule,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_automatic_zen_rule__icon_res_id.invoke_i32_0(self.0)
  value
}

///|
pub fn AutomaticZenRule::icon_res_id_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_automatic_zen_rule__interruption_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule", b"getInterruptionFilter", b"()I", false,
)

///|
/// Returns the interruption filter that is applied when this rule is active.
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#getInterruptionFilter()>
pub fn AutomaticZenRule::interruption_filter(self : AutomaticZenRule) -> Int32 {
  let value = m_automatic_zen_rule__interruption_filter.invoke_i32_0(self.0)
  value
}

///|
let m_automatic_zen_rule__is_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule", b"isEnabled", b"()Z", false,
)

///|
/// Returns whether this rule is enabled.
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#isEnabled()>
pub fn AutomaticZenRule::is_enabled(self : AutomaticZenRule) -> Bool {
  let value = m_automatic_zen_rule__is_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_automatic_zen_rule__is_manual_invocation_allowed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule", b"isManualInvocationAllowed", b"()Z", false,
)

///|
/// Gets whether this rule can be manually activated by the user even when the triggering condition for the rule is not met.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#isManualInvocationAllowed()>
pub fn AutomaticZenRule::is_manual_invocation_allowed(
  self : AutomaticZenRule,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_automatic_zen_rule__is_manual_invocation_allowed.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn AutomaticZenRule::is_manual_invocation_allowed_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_automatic_zen_rule__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule", b"getName", b"()Ljava/lang/String;", false,
)

///|
/// Returns the name of this rule.
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#getName()>
pub fn AutomaticZenRule::name(self : AutomaticZenRule) -> String? {
  let value = m_automatic_zen_rule__name.invoke_string_0(self.0)
  value
}

///|
let m_automatic_zen_rule__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule", b"<init>", b"(Landroid/os/Parcel;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#AutomaticZenRule(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] AutomaticZenRule::new(
  source : T,
) -> AutomaticZenRule {
  let made = m_automatic_zen_rule__new.invoke_new_obj(
    source.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => AutomaticZenRule::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AutomaticZenRule::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_automatic_zen_rule__new_string_component_name_component_name_uri_zen_policy_int_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule", b"<init>", b"(Ljava/lang/String;Landroid/content/ComponentName;Landroid/content/ComponentName;Landroid/net/Uri;Landroid/service/notification/ZenPolicy;IZ)V",
  false,
)

///|
/// Creates an automatic zen rule.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#AutomaticZenRule(java.lang.String,%20android.content.ComponentName,%20android.content.ComponentName,%20android.net.Uri,%20android.service.notification.ZenPolicy,%20int,%20boolean)>
pub fn[
  T1 : @AndroidContent.IsComponentName,
  T2 : @AndroidContent.IsComponentName,
  T3 : @AndroidNet.IsUri,
  T4 : @AndroidServiceNotification.IsZenPolicy,
] AutomaticZenRule::new_string_component_name_component_name_uri_zen_policy_int_bool(
  name : String,
  owner : T1?,
  configuration_activity : T2?,
  condition_id : T3,
  policy : T4?,
  interruption_filter : Int32,
  enabled : Bool,
) -> AutomaticZenRule raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_automatic_zen_rule__new_string_component_name_component_name_uri_zen_policy_int_bool.borrow_args(
    7,
  )
  args.set_string(0, name)
  let held1 = match owner {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_component_name().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match configuration_activity {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_component_name().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = condition_id.as_uri().as_jobject()
  args.set_obj(3, held3)
  let held4 = match policy {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_zen_policy().as_jobject()
  }
  args.set_obj(4, held4)
  args.set_i32(5, interruption_filter)
  args.set_bool(6, enabled)
  let made = m_automatic_zen_rule__new_string_component_name_component_name_uri_zen_policy_int_bool.invoke_new(
    args,
  )
  args.drop_locals()
  m_automatic_zen_rule__new_string_component_name_component_name_uri_zen_policy_int_bool.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  match made {
    Some(obj) => AutomaticZenRule::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AutomaticZenRule::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn AutomaticZenRule::new_string_component_name_component_name_uri_zen_policy_int_bool_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_automatic_zen_rule__new_string_component_name_uri_int_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule", b"<init>", b"(Ljava/lang/String;Landroid/content/ComponentName;Landroid/net/Uri;IZ)V",
  false,
)

///|
/// Creates an automatic zen rule.
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#AutomaticZenRule(java.lang.String,%20android.content.ComponentName,%20android.net.Uri,%20int,%20boolean)>
pub fn[T1 : @AndroidContent.IsComponentName, T2 : @AndroidNet.IsUri] AutomaticZenRule::new_string_component_name_uri_int_bool(
  name : String,
  owner : T1,
  condition_id : T2,
  interruption_filter : Int32,
  enabled : Bool,
) -> AutomaticZenRule {
  let args = m_automatic_zen_rule__new_string_component_name_uri_int_bool.borrow_args(
    5,
  )
  args.set_string(0, name)
  let held1 = owner.as_component_name().as_jobject()
  args.set_obj(1, held1)
  let held2 = condition_id.as_uri().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, interruption_filter)
  args.set_bool(4, enabled)
  let made = m_automatic_zen_rule__new_string_component_name_uri_int_bool.invoke_new(
    args,
  )
  args.drop_locals()
  m_automatic_zen_rule__new_string_component_name_uri_int_bool.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => AutomaticZenRule::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AutomaticZenRule::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_automatic_zen_rule__owner : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule", b"getOwner", b"()Landroid/content/ComponentName;",
  false,
)

///|
/// Returns the `ComponentName` of the condition provider service that owns this rule.
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#getOwner()>
pub fn AutomaticZenRule::owner(
  self : AutomaticZenRule,
) -> @AndroidContent.ComponentName? {
  let value = m_automatic_zen_rule__owner.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.ComponentName::from_jobject(obj))
  }
}

///|
let m_automatic_zen_rule__set_condition_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule", b"setConditionId", b"(Landroid/net/Uri;)V", false,
)

///|
/// Sets the representation of the state that causes this rule to become active.
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#setConditionId(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] AutomaticZenRule::set_condition_id(
  self : AutomaticZenRule,
  condition_id : T,
) -> Unit {
  m_automatic_zen_rule__set_condition_id.invoke_void_obj(
    self.0,
    condition_id.as_uri().as_jobject(),
  )
}

///|
let m_automatic_zen_rule__set_configuration_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule", b"setConfigurationActivity", b"(Landroid/content/ComponentName;)V",
  false,
)

///|
/// Sets the configuration activity - an activity that handles `NotificationManager#ACTION_AUTOMATIC_ZEN_RULE` that shows the user more information about this rule and/or allows them to
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#setConfigurationActivity(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] AutomaticZenRule::set_configuration_activity(
  self : AutomaticZenRule,
  component_name : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match component_name {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_component_name().as_jobject()
  }
  m_automatic_zen_rule__set_configuration_activity.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
pub fn AutomaticZenRule::set_configuration_activity_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_automatic_zen_rule__set_device_effects : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule", b"setDeviceEffects", b"(Landroid/service/notification/ZenDeviceEffects;)V",
  false,
)

///|
/// Sets the `ZenDeviceEffects` associated to this rule.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#setDeviceEffects(android.service.notification.ZenDeviceEffects)>
pub fn[T : @AndroidServiceNotification.IsZenDeviceEffects] AutomaticZenRule::set_device_effects(
  self : AutomaticZenRule,
  device_effects : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let held0 = match device_effects {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_zen_device_effects().as_jobject()
  }
  m_automatic_zen_rule__set_device_effects.invoke_void_obj(self.0, held0)
}

///|
pub fn AutomaticZenRule::set_device_effects_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_automatic_zen_rule__set_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule", b"setEnabled", b"(Z)V", false,
)

///|
/// Enables this rule.
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#setEnabled(boolean)>
pub fn AutomaticZenRule::set_enabled(
  self : AutomaticZenRule,
  enabled : Bool,
) -> Unit {
  m_automatic_zen_rule__set_enabled.invoke_void_bool(self.0, enabled)
}

///|
let m_automatic_zen_rule__set_interruption_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule", b"setInterruptionFilter", b"(I)V", false,
)

///|
/// Sets the interruption filter that is applied when this rule is active.
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#setInterruptionFilter(int)>
pub fn AutomaticZenRule::set_interruption_filter(
  self : AutomaticZenRule,
  interruption_filter : Int32,
) -> Unit {
  m_automatic_zen_rule__set_interruption_filter.invoke_void_i32(
    self.0,
    interruption_filter,
  )
}

///|
let m_automatic_zen_rule__set_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule", b"setName", b"(Ljava/lang/String;)V", false,
)

///|
/// Sets the name of this rule.
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#setName(java.lang.String)>
pub fn AutomaticZenRule::set_name(
  self : AutomaticZenRule,
  name : String,
) -> Unit {
  let args = m_automatic_zen_rule__set_name.borrow_args(1)
  args.set_string(0, name)
  m_automatic_zen_rule__set_name.invoke_void(self.0, args)
  args.drop_locals()
  m_automatic_zen_rule__set_name.release_args()
}

///|
let m_automatic_zen_rule__set_zen_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule", b"setZenPolicy", b"(Landroid/service/notification/ZenPolicy;)V",
  false,
)

///|
/// Sets the zen policy.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#setZenPolicy(android.service.notification.ZenPolicy)>
pub fn[T : @AndroidServiceNotification.IsZenPolicy] AutomaticZenRule::set_zen_policy(
  self : AutomaticZenRule,
  zen_policy : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match zen_policy {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_zen_policy().as_jobject()
  }
  m_automatic_zen_rule__set_zen_policy.invoke_void_obj(self.0, held0)
}

///|
pub fn AutomaticZenRule::set_zen_policy_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_automatic_zen_rule__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#toString()>
pub fn AutomaticZenRule::to_string_(self : AutomaticZenRule) -> String? {
  let value = m_automatic_zen_rule__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_automatic_zen_rule__trigger_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule", b"getTriggerDescription", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the user visible description of when this rule is active (see `Condition#STATE_TRUE`).
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#getTriggerDescription()>
pub fn AutomaticZenRule::trigger_description(
  self : AutomaticZenRule,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_automatic_zen_rule__trigger_description.invoke_string_0(self.0)
  value
}

///|
pub fn AutomaticZenRule::trigger_description_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_automatic_zen_rule__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] AutomaticZenRule::write_to_parcel(
  self : AutomaticZenRule,
  dest : T,
  flags : Int32,
) -> Unit {
  m_automatic_zen_rule__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
let m_automatic_zen_rule__zen_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule", b"getZenPolicy", b"()Landroid/service/notification/ZenPolicy;",
  false,
)

///|
/// Gets the zen policy.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule#getZenPolicy()>
pub fn AutomaticZenRule::zen_policy(
  self : AutomaticZenRule,
) -> @AndroidServiceNotification.ZenPolicy? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_automatic_zen_rule__zen_policy.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidServiceNotification.ZenPolicy::from_jobject(obj))
  }
}

///|
pub fn AutomaticZenRule::zen_policy_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] AutomaticZenRule::cast(
  obj : T,
) -> AutomaticZenRule? {
  @JniRuntime.cast(obj.as_jobject())
}
