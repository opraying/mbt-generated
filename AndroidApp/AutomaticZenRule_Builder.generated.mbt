///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule.Builder>
/// java: android.app.AutomaticZenRule$Builder
pub struct AutomaticZenRule_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AutomaticZenRule_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AutomaticZenRule_Builder with fn from_jobject(
  obj,
) {
  AutomaticZenRule_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for AutomaticZenRule_Builder with fn static_class_name() {
  Some(b"android/app/AutomaticZenRule$Builder")
}

///|
pub impl Eq for AutomaticZenRule_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AutomaticZenRule_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AutomaticZenRule_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AutomaticZenRule_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AutomaticZenRule_Builder with Eq::{equal, not_equal}

///|
pub extend AutomaticZenRule_Builder with Hash::{hash_combine, hash}

///|
pub extend AutomaticZenRule_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for AutomaticZenRule_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AutomaticZenRule_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AutomaticZenRule_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsAutomaticZenRule_Builder {
  fn as_automatic_zen_rule_builder(Self) -> AutomaticZenRule_Builder
}

///|
pub impl IsAutomaticZenRule_Builder for AutomaticZenRule_Builder with fn as_automatic_zen_rule_builder(
  self,
) {
  self
}

///|
pub extend AutomaticZenRule_Builder with IsAutomaticZenRule_Builder::{
  as_automatic_zen_rule_builder,
}

///|
pub impl @JavaLang.IsObject for AutomaticZenRule_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AutomaticZenRule_Builder with @JavaLang.IsObject::{as_object}

///|
let m_automatic_zen_rule_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule$Builder", b"build", b"()Landroid/app/AutomaticZenRule;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule.Builder#build()>
pub fn AutomaticZenRule_Builder::build(
  self : AutomaticZenRule_Builder,
) -> AutomaticZenRule raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_automatic_zen_rule_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      AutomaticZenRule::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AutomaticZenRule::from_jobject(obj)
  }
}

///|
pub fn AutomaticZenRule_Builder::build_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_automatic_zen_rule_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule$Builder", b"<init>", b"(Landroid/app/AutomaticZenRule;)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule.Builder#Builder(android.app.AutomaticZenRule)>
pub fn[T : IsAutomaticZenRule] AutomaticZenRule_Builder::new(
  rule : T,
) -> AutomaticZenRule_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let made = m_automatic_zen_rule_builder__new.invoke_new_obj(
    rule.as_automatic_zen_rule().as_jobject(),
  )
  match made {
    Some(obj) => AutomaticZenRule_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AutomaticZenRule_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn AutomaticZenRule_Builder::new_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_automatic_zen_rule_builder__new_string_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule$Builder", b"<init>", b"(Ljava/lang/String;Landroid/net/Uri;)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule.Builder#Builder(java.lang.String,%20android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] AutomaticZenRule_Builder::new_string_uri(
  name : String,
  condition_id : T,
) -> AutomaticZenRule_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_automatic_zen_rule_builder__new_string_uri.borrow_args(2)
  args.set_string(0, name)
  let held1 = condition_id.as_uri().as_jobject()
  args.set_obj(1, held1)
  let made = m_automatic_zen_rule_builder__new_string_uri.invoke_new(args)
  args.drop_locals()
  m_automatic_zen_rule_builder__new_string_uri.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => AutomaticZenRule_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AutomaticZenRule_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn AutomaticZenRule_Builder::new_string_uri_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_automatic_zen_rule_builder__set_condition_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule$Builder", b"setConditionId", b"(Landroid/net/Uri;)Landroid/app/AutomaticZenRule$Builder;",
  false,
)

///|
/// Sets the representation of the state that causes this rule to become active.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule.Builder#setConditionId(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] AutomaticZenRule_Builder::set_condition_id(
  self : AutomaticZenRule_Builder,
  condition_id : T,
) -> AutomaticZenRule_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_automatic_zen_rule_builder__set_condition_id.invoke_obj_obj(
    self.0,
    condition_id.as_uri().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AutomaticZenRule_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AutomaticZenRule_Builder::from_jobject(obj)
  }
}

///|
pub fn AutomaticZenRule_Builder::set_condition_id_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_automatic_zen_rule_builder__set_configuration_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule$Builder", b"setConfigurationActivity", b"(Landroid/content/ComponentName;)Landroid/app/AutomaticZenRule$Builder;",
  false,
)

///|
/// Sets the configuration activity - an activity that handles `NotificationManager#ACTION_AUTOMATIC_ZEN_RULE` that shows the user more information about this rule and/or allows them to
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule.Builder#setConfigurationActivity(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] AutomaticZenRule_Builder::set_configuration_activity(
  self : AutomaticZenRule_Builder,
  configuration_activity : T?,
) -> AutomaticZenRule_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let held0 = match configuration_activity {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_component_name().as_jobject()
  }
  let value = m_automatic_zen_rule_builder__set_configuration_activity.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AutomaticZenRule_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AutomaticZenRule_Builder::from_jobject(obj)
  }
}

///|
pub fn AutomaticZenRule_Builder::set_configuration_activity_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_automatic_zen_rule_builder__set_device_effects : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule$Builder", b"setDeviceEffects", b"(Landroid/service/notification/ZenDeviceEffects;)Landroid/app/AutomaticZenRule$Builder;",
  false,
)

///|
/// Sets the `ZenDeviceEffects` associated to this rule.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule.Builder#setDeviceEffects(android.service.notification.ZenDeviceEffects)>
pub fn[T : @AndroidServiceNotification.IsZenDeviceEffects] AutomaticZenRule_Builder::set_device_effects(
  self : AutomaticZenRule_Builder,
  device_effects : T?,
) -> AutomaticZenRule_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let held0 = match device_effects {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_zen_device_effects().as_jobject()
  }
  let value = m_automatic_zen_rule_builder__set_device_effects.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AutomaticZenRule_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AutomaticZenRule_Builder::from_jobject(obj)
  }
}

///|
pub fn AutomaticZenRule_Builder::set_device_effects_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_automatic_zen_rule_builder__set_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule$Builder", b"setEnabled", b"(Z)Landroid/app/AutomaticZenRule$Builder;",
  false,
)

///|
/// Enables this rule. Rules are enabled by default.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule.Builder#setEnabled(boolean)>
pub fn AutomaticZenRule_Builder::set_enabled(
  self : AutomaticZenRule_Builder,
  enabled : Bool,
) -> AutomaticZenRule_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_automatic_zen_rule_builder__set_enabled.borrow_args(1)
  args.set_bool(0, enabled)
  let value = m_automatic_zen_rule_builder__set_enabled.invoke_obj(self.0, args)
  m_automatic_zen_rule_builder__set_enabled.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AutomaticZenRule_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AutomaticZenRule_Builder::from_jobject(obj)
  }
}

///|
pub fn AutomaticZenRule_Builder::set_enabled_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_automatic_zen_rule_builder__set_icon_res_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule$Builder", b"setIconResId", b"(I)Landroid/app/AutomaticZenRule$Builder;",
  false,
)

///|
/// Sets a resource id of a tintable vector drawable representing the rule in image form.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule.Builder#setIconResId(int)>
pub fn AutomaticZenRule_Builder::set_icon_res_id(
  self : AutomaticZenRule_Builder,
  icon_res_id : Int32,
) -> AutomaticZenRule_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_automatic_zen_rule_builder__set_icon_res_id.invoke_obj_i32(
    self.0,
    icon_res_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AutomaticZenRule_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AutomaticZenRule_Builder::from_jobject(obj)
  }
}

///|
pub fn AutomaticZenRule_Builder::set_icon_res_id_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_automatic_zen_rule_builder__set_interruption_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule$Builder", b"setInterruptionFilter", b"(I)Landroid/app/AutomaticZenRule$Builder;",
  false,
)

///|
/// Sets the interruption filter that is applied when this rule is active.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule.Builder#setInterruptionFilter(int)>
pub fn AutomaticZenRule_Builder::set_interruption_filter(
  self : AutomaticZenRule_Builder,
  interruption_filter : Int32,
) -> AutomaticZenRule_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_automatic_zen_rule_builder__set_interruption_filter.invoke_obj_i32(
    self.0,
    interruption_filter,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AutomaticZenRule_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AutomaticZenRule_Builder::from_jobject(obj)
  }
}

///|
pub fn AutomaticZenRule_Builder::set_interruption_filter_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_automatic_zen_rule_builder__set_manual_invocation_allowed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule$Builder", b"setManualInvocationAllowed", b"(Z)Landroid/app/AutomaticZenRule$Builder;",
  false,
)

///|
/// Sets whether this rule can be manually activated by the user even when the triggering condition for the rule is not met.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule.Builder#setManualInvocationAllowed(boolean)>
pub fn AutomaticZenRule_Builder::set_manual_invocation_allowed(
  self : AutomaticZenRule_Builder,
  allow_manual_invocation : Bool,
) -> AutomaticZenRule_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_automatic_zen_rule_builder__set_manual_invocation_allowed.borrow_args(
    1,
  )
  args.set_bool(0, allow_manual_invocation)
  let value = m_automatic_zen_rule_builder__set_manual_invocation_allowed.invoke_obj(
    self.0,
    args,
  )
  m_automatic_zen_rule_builder__set_manual_invocation_allowed.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AutomaticZenRule_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AutomaticZenRule_Builder::from_jobject(obj)
  }
}

///|
pub fn AutomaticZenRule_Builder::set_manual_invocation_allowed_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_automatic_zen_rule_builder__set_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule$Builder", b"setName", b"(Ljava/lang/String;)Landroid/app/AutomaticZenRule$Builder;",
  false,
)

///|
/// Sets the name of this rule.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule.Builder#setName(java.lang.String)>
pub fn AutomaticZenRule_Builder::set_name(
  self : AutomaticZenRule_Builder,
  name : String,
) -> AutomaticZenRule_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_automatic_zen_rule_builder__set_name.borrow_args(1)
  args.set_string(0, name)
  let value = m_automatic_zen_rule_builder__set_name.invoke_obj(self.0, args)
  args.drop_locals()
  m_automatic_zen_rule_builder__set_name.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AutomaticZenRule_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AutomaticZenRule_Builder::from_jobject(obj)
  }
}

///|
pub fn AutomaticZenRule_Builder::set_name_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_automatic_zen_rule_builder__set_owner : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule$Builder", b"setOwner", b"(Landroid/content/ComponentName;)Landroid/app/AutomaticZenRule$Builder;",
  false,
)

///|
/// Sets the component name of the `android.service.notification.ConditionProviderService` that manages this rule (but note that `android.service.notification.ConditionProviderService`
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule.Builder#setOwner(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] AutomaticZenRule_Builder::set_owner(
  self : AutomaticZenRule_Builder,
  owner : T?,
) -> AutomaticZenRule_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let held0 = match owner {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_component_name().as_jobject()
  }
  let value = m_automatic_zen_rule_builder__set_owner.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AutomaticZenRule_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AutomaticZenRule_Builder::from_jobject(obj)
  }
}

///|
pub fn AutomaticZenRule_Builder::set_owner_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_automatic_zen_rule_builder__set_trigger_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule$Builder", b"setTriggerDescription", b"(Ljava/lang/String;)Landroid/app/AutomaticZenRule$Builder;",
  false,
)

///|
/// Sets a user visible description of when this rule will be active (see `Condition#STATE_TRUE`).
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule.Builder#setTriggerDescription(java.lang.String)>
pub fn AutomaticZenRule_Builder::set_trigger_description(
  self : AutomaticZenRule_Builder,
  description : String?,
) -> AutomaticZenRule_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_automatic_zen_rule_builder__set_trigger_description.borrow_args(
    1,
  )
  args.set_string_opt(0, description)
  let value = m_automatic_zen_rule_builder__set_trigger_description.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_automatic_zen_rule_builder__set_trigger_description.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AutomaticZenRule_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AutomaticZenRule_Builder::from_jobject(obj)
  }
}

///|
pub fn AutomaticZenRule_Builder::set_trigger_description_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_automatic_zen_rule_builder__set_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule$Builder", b"setType", b"(I)Landroid/app/AutomaticZenRule$Builder;",
  false,
)

///|
/// Sets the type of the rule.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule.Builder#setType(int)>
pub fn AutomaticZenRule_Builder::set_type(
  self : AutomaticZenRule_Builder,
  type_ : Int32,
) -> AutomaticZenRule_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_automatic_zen_rule_builder__set_type.invoke_obj_i32(
    self.0,
    type_,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AutomaticZenRule_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AutomaticZenRule_Builder::from_jobject(obj)
  }
}

///|
pub fn AutomaticZenRule_Builder::set_type_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_automatic_zen_rule_builder__set_zen_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AutomaticZenRule$Builder", b"setZenPolicy", b"(Landroid/service/notification/ZenPolicy;)Landroid/app/AutomaticZenRule$Builder;",
  false,
)

///|
/// Sets the zen policy.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AutomaticZenRule.Builder#setZenPolicy(android.service.notification.ZenPolicy)>
pub fn[T : @AndroidServiceNotification.IsZenPolicy] AutomaticZenRule_Builder::set_zen_policy(
  self : AutomaticZenRule_Builder,
  policy : T?,
) -> AutomaticZenRule_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let held0 = match policy {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_zen_policy().as_jobject()
  }
  let value = m_automatic_zen_rule_builder__set_zen_policy.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AutomaticZenRule_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AutomaticZenRule_Builder::from_jobject(obj)
  }
}

///|
pub fn AutomaticZenRule_Builder::set_zen_policy_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] AutomaticZenRule_Builder::cast(
  obj : T,
) -> AutomaticZenRule_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
