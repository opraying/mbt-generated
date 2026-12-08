///|
/// Wearable extender for notification actions.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action.WearableExtender>
/// java: androidx.core.app.NotificationCompat$Action$WearableExtender
pub struct NotificationCompat_Action_WearableExtender(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Action_WearableExtender with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Action_WearableExtender with fn from_jobject(
  obj,
) {
  NotificationCompat_Action_WearableExtender(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Action_WearableExtender with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$Action$WearableExtender")
}

///|
pub impl Eq for NotificationCompat_Action_WearableExtender with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_Action_WearableExtender with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_Action_WearableExtender with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_Action_WearableExtender with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_Action_WearableExtender with Eq::{
  equal,
  not_equal,
}

///|
pub extend NotificationCompat_Action_WearableExtender with Hash::{
  hash_combine,
  hash,
}

///|
pub extend NotificationCompat_Action_WearableExtender with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for NotificationCompat_Action_WearableExtender with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NotificationCompat_Action_WearableExtender",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_Action_WearableExtender with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsNotificationCompat_Action_WearableExtender {
  fn as_notification_compat_action_wearable_extender(Self) -> NotificationCompat_Action_WearableExtender
}

///|
pub impl IsNotificationCompat_Action_WearableExtender for NotificationCompat_Action_WearableExtender with fn as_notification_compat_action_wearable_extender(
  self,
) {
  self
}

///|
pub extend NotificationCompat_Action_WearableExtender with IsNotificationCompat_Action_WearableExtender::{
  as_notification_compat_action_wearable_extender,
}

///|
pub impl IsNotificationCompat_Action_Extender for NotificationCompat_Action_WearableExtender with fn as_notification_compat_action_extender(
  self,
) {
  NotificationCompat_Action_Extender::from_jobject(self.0)
}

///|
pub extend NotificationCompat_Action_WearableExtender with IsNotificationCompat_Action_Extender::{
  as_notification_compat_action_extender,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_Action_WearableExtender with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_Action_WearableExtender with @JavaLang.IsObject::{
  as_object,
}

///|
let m_notification_compat_action_wearable_extender__cancel_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action$WearableExtender", b"getCancelLabel",
  b"()Ljava/lang/CharSequence;", false,
)

///|
/// Get the label to display to cancel the action.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action.WearableExtender#getCancelLabel()>
pub fn NotificationCompat_Action_WearableExtender::cancel_label(
  self : NotificationCompat_Action_WearableExtender,
) -> @JavaLang.CharSequence? {
  let value = m_notification_compat_action_wearable_extender__cancel_label.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_notification_compat_action_wearable_extender__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action$WearableExtender", b"clone", b"()Landroidx/core/app/NotificationCompat$Action$WearableExtender;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action.WearableExtender#clone()>
pub fn NotificationCompat_Action_WearableExtender::clone(
  self : NotificationCompat_Action_WearableExtender,
) -> NotificationCompat_Action_WearableExtender {
  let value = m_notification_compat_action_wearable_extender__clone.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Action_WearableExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_Action_WearableExtender::from_jobject(obj)
  }
}

///|
let m_notification_compat_action_wearable_extender__confirm_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action$WearableExtender", b"getConfirmLabel",
  b"()Ljava/lang/CharSequence;", false,
)

///|
/// Get the label to display to confirm that the action should be executed.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action.WearableExtender#getConfirmLabel()>
pub fn NotificationCompat_Action_WearableExtender::confirm_label(
  self : NotificationCompat_Action_WearableExtender,
) -> @JavaLang.CharSequence? {
  let value = m_notification_compat_action_wearable_extender__confirm_label.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_notification_compat_action_wearable_extender__extend_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action$WearableExtender", b"extend", b"(Landroidx/core/app/NotificationCompat$Action$Builder;)Landroidx/core/app/NotificationCompat$Action$Builder;",
  false,
)

///|
/// Apply wearable extensions to a notification action that is being built.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action.WearableExtender#extend(androidx.core.app.NotificationCompat.Action.Builder)>
pub fn[T : IsNotificationCompat_Action_Builder] NotificationCompat_Action_WearableExtender::extend_(
  self : NotificationCompat_Action_WearableExtender,
  builder : T,
) -> NotificationCompat_Action_Builder {
  let value = m_notification_compat_action_wearable_extender__extend_.invoke_obj_obj(
    self.0,
    builder.as_notification_compat_action_builder().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Action_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Action_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_action_wearable_extender__hint_display_action_inline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action$WearableExtender", b"getHintDisplayActionInline",
  b"()Z", false,
)

///|
/// Get a hint that this Action should be displayed inline - i.e.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action.WearableExtender#getHintDisplayActionInline()>
pub fn NotificationCompat_Action_WearableExtender::hint_display_action_inline(
  self : NotificationCompat_Action_WearableExtender,
) -> Bool {
  let value = m_notification_compat_action_wearable_extender__hint_display_action_inline.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_action_wearable_extender__hint_launches_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action$WearableExtender", b"getHintLaunchesActivity",
  b"()Z", false,
)

///|
/// Get a hint that this Action will launch an `Activity` directly, telling the platform that it can generate the appropriate transitions
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action.WearableExtender#getHintLaunchesActivity()>
pub fn NotificationCompat_Action_WearableExtender::hint_launches_activity(
  self : NotificationCompat_Action_WearableExtender,
) -> Bool {
  let value = m_notification_compat_action_wearable_extender__hint_launches_activity.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_action_wearable_extender__in_progress_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action$WearableExtender", b"getInProgressLabel",
  b"()Ljava/lang/CharSequence;", false,
)

///|
/// Get the label to display while the wearable is preparing to automatically execute the action.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action.WearableExtender#getInProgressLabel()>
pub fn NotificationCompat_Action_WearableExtender::in_progress_label(
  self : NotificationCompat_Action_WearableExtender,
) -> @JavaLang.CharSequence? {
  let value = m_notification_compat_action_wearable_extender__in_progress_label.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_notification_compat_action_wearable_extender__is_available_offline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action$WearableExtender", b"isAvailableOffline",
  b"()Z", false,
)

///|
/// Get whether this action is available when the wearable device is not connected to a companion device.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action.WearableExtender#isAvailableOffline()>
pub fn NotificationCompat_Action_WearableExtender::is_available_offline(
  self : NotificationCompat_Action_WearableExtender,
) -> Bool {
  let value = m_notification_compat_action_wearable_extender__is_available_offline.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_action_wearable_extender__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action$WearableExtender", b"<init>", b"()V",
  false,
)

///|
/// Create a `NotificationCompat.Action.WearableExtender` with default options.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action.WearableExtender#WearableExtender()>
pub fn NotificationCompat_Action_WearableExtender::new() -> NotificationCompat_Action_WearableExtender {
  let made = m_notification_compat_action_wearable_extender__new.invoke_new_0()
  match made {
    Some(obj) => NotificationCompat_Action_WearableExtender::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Action_WearableExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_notification_compat_action_wearable_extender__new_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action$WearableExtender", b"<init>", b"(Landroidx/core/app/NotificationCompat$Action;)V",
  false,
)

///|
/// Create a `NotificationCompat.Action.WearableExtender` by reading wearable options present in an existing notification action.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action.WearableExtender#WearableExtender(androidx.core.app.NotificationCompat.Action)>
pub fn[T : IsNotificationCompat_Action] NotificationCompat_Action_WearableExtender::new_action(
  action : T,
) -> NotificationCompat_Action_WearableExtender {
  let made = m_notification_compat_action_wearable_extender__new_action.invoke_new_obj(
    action.as_notification_compat_action().as_jobject(),
  )
  match made {
    Some(obj) => NotificationCompat_Action_WearableExtender::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Action_WearableExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_notification_compat_action_wearable_extender__set_available_offline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action$WearableExtender", b"setAvailableOffline",
  b"(Z)Landroidx/core/app/NotificationCompat$Action$WearableExtender;", false,
)

///|
/// Set whether this action is available when the wearable device is not connected to a companion device.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action.WearableExtender#setAvailableOffline(boolean)>
pub fn NotificationCompat_Action_WearableExtender::set_available_offline(
  self : NotificationCompat_Action_WearableExtender,
  available_offline : Bool,
) -> NotificationCompat_Action_WearableExtender {
  let args = m_notification_compat_action_wearable_extender__set_available_offline.borrow_args(
    1,
  )
  args.set_bool(0, available_offline)
  let value = m_notification_compat_action_wearable_extender__set_available_offline.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_action_wearable_extender__set_available_offline.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Action_WearableExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_Action_WearableExtender::from_jobject(obj)
  }
}

///|
let m_notification_compat_action_wearable_extender__set_cancel_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action$WearableExtender", b"setCancelLabel",
  b"(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Action$WearableExtender;",
  false,
)

///|
/// Set a label to display to cancel the action.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action.WearableExtender#setCancelLabel(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NotificationCompat_Action_WearableExtender::set_cancel_label(
  self : NotificationCompat_Action_WearableExtender,
  label : T,
) -> NotificationCompat_Action_WearableExtender {
  let value = m_notification_compat_action_wearable_extender__set_cancel_label.invoke_obj_obj(
    self.0,
    label.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Action_WearableExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_Action_WearableExtender::from_jobject(obj)
  }
}

///|
let m_notification_compat_action_wearable_extender__set_confirm_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action$WearableExtender", b"setConfirmLabel",
  b"(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Action$WearableExtender;",
  false,
)

///|
/// Set a label to display to confirm that the action should be executed.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action.WearableExtender#setConfirmLabel(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NotificationCompat_Action_WearableExtender::set_confirm_label(
  self : NotificationCompat_Action_WearableExtender,
  label : T,
) -> NotificationCompat_Action_WearableExtender {
  let value = m_notification_compat_action_wearable_extender__set_confirm_label.invoke_obj_obj(
    self.0,
    label.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Action_WearableExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_Action_WearableExtender::from_jobject(obj)
  }
}

///|
let m_notification_compat_action_wearable_extender__set_hint_display_action_inline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action$WearableExtender", b"setHintDisplayActionInline",
  b"(Z)Landroidx/core/app/NotificationCompat$Action$WearableExtender;", false,
)

///|
/// Set a hint that this Action should be displayed inline - i.e.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action.WearableExtender#setHintDisplayActionInline(boolean)>
pub fn NotificationCompat_Action_WearableExtender::set_hint_display_action_inline(
  self : NotificationCompat_Action_WearableExtender,
  hint_display_inline : Bool,
) -> NotificationCompat_Action_WearableExtender {
  let args = m_notification_compat_action_wearable_extender__set_hint_display_action_inline.borrow_args(
    1,
  )
  args.set_bool(0, hint_display_inline)
  let value = m_notification_compat_action_wearable_extender__set_hint_display_action_inline.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_action_wearable_extender__set_hint_display_action_inline.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Action_WearableExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_Action_WearableExtender::from_jobject(obj)
  }
}

///|
let m_notification_compat_action_wearable_extender__set_hint_launches_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action$WearableExtender", b"setHintLaunchesActivity",
  b"(Z)Landroidx/core/app/NotificationCompat$Action$WearableExtender;", false,
)

///|
/// Set a hint that this Action will launch an `Activity` directly, telling the platform that it can generate the appropriate transitions.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action.WearableExtender#setHintLaunchesActivity(boolean)>
pub fn NotificationCompat_Action_WearableExtender::set_hint_launches_activity(
  self : NotificationCompat_Action_WearableExtender,
  hint_launches_activity : Bool,
) -> NotificationCompat_Action_WearableExtender {
  let args = m_notification_compat_action_wearable_extender__set_hint_launches_activity.borrow_args(
    1,
  )
  args.set_bool(0, hint_launches_activity)
  let value = m_notification_compat_action_wearable_extender__set_hint_launches_activity.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_action_wearable_extender__set_hint_launches_activity.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Action_WearableExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_Action_WearableExtender::from_jobject(obj)
  }
}

///|
let m_notification_compat_action_wearable_extender__set_in_progress_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action$WearableExtender", b"setInProgressLabel",
  b"(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Action$WearableExtender;",
  false,
)

///|
/// Set a label to display while the wearable is preparing to automatically execute the action.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action.WearableExtender#setInProgressLabel(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NotificationCompat_Action_WearableExtender::set_in_progress_label(
  self : NotificationCompat_Action_WearableExtender,
  label : T,
) -> NotificationCompat_Action_WearableExtender {
  let value = m_notification_compat_action_wearable_extender__set_in_progress_label.invoke_obj_obj(
    self.0,
    label.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Action_WearableExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_Action_WearableExtender::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_Action_WearableExtender::cast(
  obj : T,
) -> NotificationCompat_Action_WearableExtender? {
  @JniRuntime.cast(obj.as_jobject())
}
