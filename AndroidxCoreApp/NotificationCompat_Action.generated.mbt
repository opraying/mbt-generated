///|
/// Structure to encapsulate a named action that can be shown as part of this notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action>
/// java: androidx.core.app.NotificationCompat$Action
pub struct NotificationCompat_Action(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Action with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Action with fn from_jobject(
  obj,
) {
  NotificationCompat_Action(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Action with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$Action")
}

///|
pub impl Eq for NotificationCompat_Action with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_Action with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_Action with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_Action with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_Action with Eq::{equal, not_equal}

///|
pub extend NotificationCompat_Action with Hash::{hash_combine, hash}

///|
pub extend NotificationCompat_Action with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationCompat_Action with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NotificationCompat_Action",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_Action with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationCompat_Action {
  fn as_notification_compat_action(Self) -> NotificationCompat_Action
}

///|
pub impl IsNotificationCompat_Action for NotificationCompat_Action with fn as_notification_compat_action(
  self,
) {
  self
}

///|
pub extend NotificationCompat_Action with IsNotificationCompat_Action::{
  as_notification_compat_action,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_Action with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_Action with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#EMPHASIS_AUTO>
pub const NotificationCompat_Action_EMPHASIS_AUTO : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#EMPHASIS_PRIMARY>
pub const NotificationCompat_Action_EMPHASIS_PRIMARY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#EMPHASIS_SECONDARY>
pub const NotificationCompat_Action_EMPHASIS_SECONDARY : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#SEMANTIC_ACTION_ARCHIVE>
pub const NotificationCompat_Action_SEMANTIC_ACTION_ARCHIVE : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#SEMANTIC_ACTION_CALL>
pub const NotificationCompat_Action_SEMANTIC_ACTION_CALL : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#SEMANTIC_ACTION_DELETE>
pub const NotificationCompat_Action_SEMANTIC_ACTION_DELETE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#SEMANTIC_ACTION_MARK_AS_READ>
pub const NotificationCompat_Action_SEMANTIC_ACTION_MARK_AS_READ : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#SEMANTIC_ACTION_MARK_AS_UNREAD>
pub const NotificationCompat_Action_SEMANTIC_ACTION_MARK_AS_UNREAD : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#SEMANTIC_ACTION_MUTE>
pub const NotificationCompat_Action_SEMANTIC_ACTION_MUTE : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#SEMANTIC_ACTION_NONE>
pub const NotificationCompat_Action_SEMANTIC_ACTION_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#SEMANTIC_ACTION_PAUSE>
pub const NotificationCompat_Action_SEMANTIC_ACTION_PAUSE : Int32 = 14

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#SEMANTIC_ACTION_PLAY>
pub const NotificationCompat_Action_SEMANTIC_ACTION_PLAY : Int32 = 13

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#SEMANTIC_ACTION_REPLY>
pub const NotificationCompat_Action_SEMANTIC_ACTION_REPLY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#SEMANTIC_ACTION_STOP>
pub const NotificationCompat_Action_SEMANTIC_ACTION_STOP : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#SEMANTIC_ACTION_THUMBS_DOWN>
pub const NotificationCompat_Action_SEMANTIC_ACTION_THUMBS_DOWN : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#SEMANTIC_ACTION_THUMBS_UP>
pub const NotificationCompat_Action_SEMANTIC_ACTION_THUMBS_UP : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#SEMANTIC_ACTION_UNMUTE>
pub const NotificationCompat_Action_SEMANTIC_ACTION_UNMUTE : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#STYLE_AUTO>
pub const NotificationCompat_Action_STYLE_AUTO : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#STYLE_ICON_AND_TEXT>
pub const NotificationCompat_Action_STYLE_ICON_AND_TEXT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#STYLE_ICON_ONLY>
pub const NotificationCompat_Action_STYLE_ICON_ONLY : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#STYLE_TEXT_ONLY>
pub const NotificationCompat_Action_STYLE_TEXT_ONLY : Int32 = 1

///|
let f_notification_compat_action__action_intent : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/app/NotificationCompat$Action", b"actionIntent", b"Landroid/app/PendingIntent;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#actionIntent>
pub fn NotificationCompat_Action::get_action_intent(
  self : NotificationCompat_Action,
) -> @AndroidApp.PendingIntent? {
  match f_notification_compat_action__action_intent.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidApp.PendingIntent::from_jobject(obj))
  }
}

///|
pub fn NotificationCompat_Action::set_action_intent(
  self : NotificationCompat_Action,
  value : @AndroidApp.PendingIntent,
) -> Unit {
  f_notification_compat_action__action_intent.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_notification_compat_action__icon : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/app/NotificationCompat$Action", b"icon", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#icon>
pub fn NotificationCompat_Action::get_icon(
  self : NotificationCompat_Action,
) -> Int32 {
  f_notification_compat_action__icon.get_i32(self.0)
}

///|
pub fn NotificationCompat_Action::set_icon(
  self : NotificationCompat_Action,
  value : Int32,
) -> Unit {
  f_notification_compat_action__icon.set_i32(self.0, value)
}

///|
let f_notification_compat_action__title : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/app/NotificationCompat$Action", b"title", b"Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#title>
pub fn NotificationCompat_Action::get_title(
  self : NotificationCompat_Action,
) -> @JavaLang.CharSequence? {
  match f_notification_compat_action__title.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn NotificationCompat_Action::set_title(
  self : NotificationCompat_Action,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_notification_compat_action__title.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let m_notification_compat_action__action_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action", b"getActionIntent", b"()Landroid/app/PendingIntent;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#getActionIntent()>
pub fn NotificationCompat_Action::action_intent(
  self : NotificationCompat_Action,
) -> @AndroidApp.PendingIntent? {
  let value = m_notification_compat_action__action_intent.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidApp.PendingIntent::from_jobject(obj))
  }
}

///|
let m_notification_compat_action__allow_generated_replies : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action", b"getAllowGeneratedReplies", b"()Z",
  false,
)

///|
/// Return whether the platform should automatically generate possible replies for this `Action`
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#getAllowGeneratedReplies()>
pub fn NotificationCompat_Action::allow_generated_replies(
  self : NotificationCompat_Action,
) -> Bool {
  let value = m_notification_compat_action__allow_generated_replies.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_action__data_only_remote_inputs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action", b"getDataOnlyRemoteInputs", b"()[Landroidx/core/app/RemoteInput;",
  false,
)

///|
/// Get the list of inputs to be collected from the user that ONLY accept data when this action is sent.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#getDataOnlyRemoteInputs()>
pub fn NotificationCompat_Action::data_only_remote_inputs(
  self : NotificationCompat_Action,
) -> @JniRuntime.JObjectArray[RemoteInput]? {
  let value = m_notification_compat_action__data_only_remote_inputs.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_notification_compat_action__emphasis_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action", b"getEmphasisHint", b"()I", false,
)

///|
/// Returns the apps hint about the importance of this action relative to others in this notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#getEmphasisHint()>
pub fn NotificationCompat_Action::emphasis_hint(
  self : NotificationCompat_Action,
) -> Int32 {
  let value = m_notification_compat_action__emphasis_hint.invoke_i32_0(self.0)
  value
}

///|
let m_notification_compat_action__extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action", b"getExtras", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Get additional metadata carried around with this Action.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#getExtras()>
pub fn NotificationCompat_Action::extras(
  self : NotificationCompat_Action,
) -> @AndroidOs.Bundle {
  let value = m_notification_compat_action__extras.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
  }
}

///|
let m_notification_compat_action__icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action", b"getIcon", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#getIcon()>
pub fn NotificationCompat_Action::icon(
  self : NotificationCompat_Action,
) -> Int32 {
  let value = m_notification_compat_action__icon.invoke_i32_0(self.0)
  value
}

///|
let m_notification_compat_action__icon_compat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action", b"getIconCompat", b"()Landroidx/core/graphics/drawable/IconCompat;",
  false,
)

///|
/// Return the icon associated with this Action.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#getIconCompat()>
pub fn NotificationCompat_Action::icon_compat(
  self : NotificationCompat_Action,
) -> @AndroidxCoreGraphicsDrawable.IconCompat? {
  let value = m_notification_compat_action__icon_compat.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxCoreGraphicsDrawable.IconCompat::from_jobject(obj))
  }
}

///|
let m_notification_compat_action__is_authentication_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action", b"isAuthenticationRequired", b"()Z",
  false,
)

///|
/// Returns whether the OS should only send this action's `PendingIntent` on an unlocked device.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#isAuthenticationRequired()>
pub fn NotificationCompat_Action::is_authentication_required(
  self : NotificationCompat_Action,
) -> Bool {
  let value = m_notification_compat_action__is_authentication_required.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_action__is_contextual : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action", b"isContextual", b"()Z", false,
)

///|
/// Returns whether this is a contextual Action, i.e.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#isContextual()>
pub fn NotificationCompat_Action::is_contextual(
  self : NotificationCompat_Action,
) -> Bool {
  let value = m_notification_compat_action__is_contextual.invoke_bool_0(self.0)
  value
}

///|
let m_notification_compat_action__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action", b"<init>", b"(Landroidx/core/graphics/drawable/IconCompat;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V",
  false,
)

///|
/// Note: For devices running an Android version strictly lower than API level 23 this constructor only supports resource-ID based IconCompat objects.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#Action(androidx.core.graphics.drawable.IconCompat,%20java.lang.CharSequence,%20android.app.PendingIntent)>
pub fn[
  T0 : @AndroidxCoreGraphicsDrawable.IsIconCompat,
  T1 : @JavaLang.ToCharSequence,
  T2 : @AndroidApp.IsPendingIntent,
] NotificationCompat_Action::new(
  icon : T0?,
  title : T1,
  intent : T2?,
) -> NotificationCompat_Action {
  let args = m_notification_compat_action__new.borrow_args(3)
  let held0 = match icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_icon_compat().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = title.to_char_sequence()
  args.set_obj(1, held1)
  let held2 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent().as_jobject()
  }
  args.set_obj(2, held2)
  let made = m_notification_compat_action__new.invoke_new(args)
  m_notification_compat_action__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => NotificationCompat_Action::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Action::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_compat_action__new_int_char_sequence_pending_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action", b"<init>", b"(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#Action(int,%20java.lang.CharSequence,%20android.app.PendingIntent)>
pub fn[T1 : @JavaLang.ToCharSequence, T2 : @AndroidApp.IsPendingIntent] NotificationCompat_Action::new_int_char_sequence_pending_intent(
  icon : Int32,
  title : T1,
  intent : T2?,
) -> NotificationCompat_Action {
  let args = m_notification_compat_action__new_int_char_sequence_pending_intent.borrow_args(
    3,
  )
  args.set_i32(0, icon)
  let held1 = title.to_char_sequence()
  args.set_obj(1, held1)
  let held2 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent().as_jobject()
  }
  args.set_obj(2, held2)
  let made = m_notification_compat_action__new_int_char_sequence_pending_intent.invoke_new(
    args,
  )
  m_notification_compat_action__new_int_char_sequence_pending_intent.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => NotificationCompat_Action::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Action::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_compat_action__remote_inputs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action", b"getRemoteInputs", b"()[Landroidx/core/app/RemoteInput;",
  false,
)

///|
/// Get the list of inputs to be collected from the user when this action is sent.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#getRemoteInputs()>
pub fn NotificationCompat_Action::remote_inputs(
  self : NotificationCompat_Action,
) -> @JniRuntime.JObjectArray[RemoteInput]? {
  let value = m_notification_compat_action__remote_inputs.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_notification_compat_action__semantic_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action", b"getSemanticAction", b"()I", false,
)

///|
/// Returns the `SemanticAction` associated with this `Action`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#getSemanticAction()>
pub fn NotificationCompat_Action::semantic_action(
  self : NotificationCompat_Action,
) -> Int32 {
  let value = m_notification_compat_action__semantic_action.invoke_i32_0(self.0)
  value
}

///|
let m_notification_compat_action__shows_user_interface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action", b"getShowsUserInterface", b"()Z",
  false,
)

///|
/// Return whether or not triggering this `Action`'s `PendingIntent` will open a user interface.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#getShowsUserInterface()>
pub fn NotificationCompat_Action::shows_user_interface(
  self : NotificationCompat_Action,
) -> Bool {
  let value = m_notification_compat_action__shows_user_interface.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_action__style_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action", b"getStyleHint", b"()I", false,
)

///|
/// Returns the apps hint about the preferred visual style of this action.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#getStyleHint()>
pub fn NotificationCompat_Action::style_hint(
  self : NotificationCompat_Action,
) -> Int32 {
  let value = m_notification_compat_action__style_hint.invoke_i32_0(self.0)
  value
}

///|
let m_notification_compat_action__title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action", b"getTitle", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action#getTitle()>
pub fn NotificationCompat_Action::title(
  self : NotificationCompat_Action,
) -> @JavaLang.CharSequence? {
  let value = m_notification_compat_action__title.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_Action::cast(
  obj : T,
) -> NotificationCompat_Action? {
  @JniRuntime.cast(obj.as_jobject())
}
