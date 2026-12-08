///|
/// Builder class for `Action` objects.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action.Builder>
/// java: androidx.core.app.NotificationCompat$Action$Builder
pub struct NotificationCompat_Action_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Action_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Action_Builder with fn from_jobject(
  obj,
) {
  NotificationCompat_Action_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Action_Builder with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$Action$Builder")
}

///|
pub impl Eq for NotificationCompat_Action_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_Action_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_Action_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_Action_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_Action_Builder with Eq::{equal, not_equal}

///|
pub extend NotificationCompat_Action_Builder with Hash::{hash_combine, hash}

///|
pub extend NotificationCompat_Action_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationCompat_Action_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NotificationCompat_Action_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_Action_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationCompat_Action_Builder {
  fn as_notification_compat_action_builder(Self) -> NotificationCompat_Action_Builder
}

///|
pub impl IsNotificationCompat_Action_Builder for NotificationCompat_Action_Builder with fn as_notification_compat_action_builder(
  self,
) {
  self
}

///|
pub extend NotificationCompat_Action_Builder with IsNotificationCompat_Action_Builder::{
  as_notification_compat_action_builder,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_Action_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_Action_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_notification_compat_action_builder__add_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action$Builder", b"addExtras", b"(Landroid/os/Bundle;)Landroidx/core/app/NotificationCompat$Action$Builder;",
  false,
)

///|
/// Merge additional metadata into this builder.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action.Builder#addExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] NotificationCompat_Action_Builder::add_extras(
  self : NotificationCompat_Action_Builder,
  extras : T?,
) -> NotificationCompat_Action_Builder {
  let held0 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  let value = m_notification_compat_action_builder__add_extras.invoke_obj_obj(
    self.0,
    held0,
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
let m_notification_compat_action_builder__add_remote_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action$Builder", b"addRemoteInput", b"(Landroidx/core/app/RemoteInput;)Landroidx/core/app/NotificationCompat$Action$Builder;",
  false,
)

///|
/// Add an input to be collected from the user when this action is sent.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action.Builder#addRemoteInput(androidx.core.app.RemoteInput)>
pub fn[T : IsRemoteInput] NotificationCompat_Action_Builder::add_remote_input(
  self : NotificationCompat_Action_Builder,
  remote_input : T?,
) -> NotificationCompat_Action_Builder {
  let held0 = match remote_input {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_remote_input().as_jobject()
  }
  let value = m_notification_compat_action_builder__add_remote_input.invoke_obj_obj(
    self.0,
    held0,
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
let m_notification_compat_action_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action$Builder", b"build", b"()Landroidx/core/app/NotificationCompat$Action;",
  false,
)

///|
/// Combine all of the options that have been set and return a new `Action` object.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action.Builder#build()>
pub fn NotificationCompat_Action_Builder::build(
  self : NotificationCompat_Action_Builder,
) -> NotificationCompat_Action {
  let value = m_notification_compat_action_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Action::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Action::from_jobject(obj)
  }
}

///|
let m_notification_compat_action_builder__extend_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action$Builder", b"extend", b"(Landroidx/core/app/NotificationCompat$Action$Extender;)Landroidx/core/app/NotificationCompat$Action$Builder;",
  false,
)

///|
/// Apply an extender to this action builder.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action.Builder#extend(androidx.core.app.NotificationCompat.Action.Extender)>
pub fn[T : IsNotificationCompat_Action_Extender] NotificationCompat_Action_Builder::extend_(
  self : NotificationCompat_Action_Builder,
  extender : T,
) -> NotificationCompat_Action_Builder {
  let value = m_notification_compat_action_builder__extend_.invoke_obj_obj(
    self.0,
    extender.as_notification_compat_action_extender().as_jobject(),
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
let m_notification_compat_action_builder__extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action$Builder", b"getExtras", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Get the metadata Bundle used by this Builder.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action.Builder#getExtras()>
pub fn NotificationCompat_Action_Builder::extras(
  self : NotificationCompat_Action_Builder,
) -> @AndroidOs.Bundle {
  let value = m_notification_compat_action_builder__extras.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
  }
}

///|
let m_notification_compat_action_builder__from_android_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action$Builder", b"fromAndroidAction", b"(Landroid/app/Notification$Action;)Landroidx/core/app/NotificationCompat$Action$Builder;",
  true,
)

///|
/// Creates a `Builder` from an `android.app.Notification.Action`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action.Builder#fromAndroidAction(android.app.Notification.Action)>
pub fn[T : @AndroidApp.IsNotification_Action] NotificationCompat_Action_Builder::from_android_action(
  action : T,
) -> NotificationCompat_Action_Builder {
  let value = m_notification_compat_action_builder__from_android_action.invoke_static_obj_obj(
    action.as_notification_action().as_jobject(),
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
let m_notification_compat_action_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action$Builder", b"<init>", b"(Landroidx/core/app/NotificationCompat$Action;)V",
  false,
)

///|
/// Construct a new builder for `Action` object using the fields from an `Action`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action.Builder#Builder(androidx.core.app.NotificationCompat.Action)>
pub fn[T : IsNotificationCompat_Action] NotificationCompat_Action_Builder::new(
  action : T,
) -> NotificationCompat_Action_Builder {
  let made = m_notification_compat_action_builder__new.invoke_new_obj(
    action.as_notification_compat_action().as_jobject(),
  )
  match made {
    Some(obj) => NotificationCompat_Action_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Action_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_compat_action_builder__new_icon_compat_char_sequence_pending_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action$Builder", b"<init>", b"(Landroidx/core/graphics/drawable/IconCompat;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V",
  false,
)

///|
/// Construct a new builder for `Action` object.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action.Builder#Builder(androidx.core.graphics.drawable.IconCompat,%20java.lang.CharSequence,%20android.app.PendingIntent)>
pub fn[
  T0 : @AndroidxCoreGraphicsDrawable.IsIconCompat,
  T1 : @JavaLang.ToCharSequence,
  T2 : @AndroidApp.IsPendingIntent,
] NotificationCompat_Action_Builder::new_icon_compat_char_sequence_pending_intent(
  icon : T0?,
  title : T1,
  intent : T2?,
) -> NotificationCompat_Action_Builder {
  let args = m_notification_compat_action_builder__new_icon_compat_char_sequence_pending_intent.borrow_args(
    3,
  )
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
  let made = m_notification_compat_action_builder__new_icon_compat_char_sequence_pending_intent.invoke_new(
    args,
  )
  m_notification_compat_action_builder__new_icon_compat_char_sequence_pending_intent.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => NotificationCompat_Action_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Action_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_compat_action_builder__new_int_char_sequence_pending_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action$Builder", b"<init>", b"(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V",
  false,
)

///|
/// Construct a new builder for `Action` object.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action.Builder#Builder(int,%20java.lang.CharSequence,%20android.app.PendingIntent)>
pub fn[T1 : @JavaLang.ToCharSequence, T2 : @AndroidApp.IsPendingIntent] NotificationCompat_Action_Builder::new_int_char_sequence_pending_intent(
  icon : Int32,
  title : T1,
  intent : T2?,
) -> NotificationCompat_Action_Builder {
  let args = m_notification_compat_action_builder__new_int_char_sequence_pending_intent.borrow_args(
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
  let made = m_notification_compat_action_builder__new_int_char_sequence_pending_intent.invoke_new(
    args,
  )
  m_notification_compat_action_builder__new_int_char_sequence_pending_intent.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => NotificationCompat_Action_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Action_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_compat_action_builder__set_allow_generated_replies : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action$Builder", b"setAllowGeneratedReplies",
  b"(Z)Landroidx/core/app/NotificationCompat$Action$Builder;", false,
)

///|
/// Set whether the platform should automatically generate possible replies to add to `RemoteInput#getChoices()`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action.Builder#setAllowGeneratedReplies(boolean)>
pub fn NotificationCompat_Action_Builder::set_allow_generated_replies(
  self : NotificationCompat_Action_Builder,
  allow_generated_replies : Bool,
) -> NotificationCompat_Action_Builder {
  let args = m_notification_compat_action_builder__set_allow_generated_replies.borrow_args(
    1,
  )
  args.set_bool(0, allow_generated_replies)
  let value = m_notification_compat_action_builder__set_allow_generated_replies.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_action_builder__set_allow_generated_replies.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Action_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Action_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_action_builder__set_authentication_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action$Builder", b"setAuthenticationRequired",
  b"(Z)Landroidx/core/app/NotificationCompat$Action$Builder;", false,
)

///|
/// From API 31, sets whether the OS should only send this action's `PendingIntent` on an unlocked device.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action.Builder#setAuthenticationRequired(boolean)>
pub fn NotificationCompat_Action_Builder::set_authentication_required(
  self : NotificationCompat_Action_Builder,
  authentication_required : Bool,
) -> NotificationCompat_Action_Builder {
  let args = m_notification_compat_action_builder__set_authentication_required.borrow_args(
    1,
  )
  args.set_bool(0, authentication_required)
  let value = m_notification_compat_action_builder__set_authentication_required.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_action_builder__set_authentication_required.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Action_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Action_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_action_builder__set_contextual : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action$Builder", b"setContextual", b"(Z)Landroidx/core/app/NotificationCompat$Action$Builder;",
  false,
)

///|
/// Sets whether this `Action` is a contextual action, i.e.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action.Builder#setContextual(boolean)>
pub fn NotificationCompat_Action_Builder::set_contextual(
  self : NotificationCompat_Action_Builder,
  is_contextual : Bool,
) -> NotificationCompat_Action_Builder {
  let args = m_notification_compat_action_builder__set_contextual.borrow_args(1)
  args.set_bool(0, is_contextual)
  let value = m_notification_compat_action_builder__set_contextual.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_action_builder__set_contextual.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Action_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Action_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_action_builder__set_emphasis_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action$Builder", b"setEmphasisHint", b"(I)Landroidx/core/app/NotificationCompat$Action$Builder;",
  false,
)

///|
/// Sets a hint about the importance of this action relative to others in this notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action.Builder#setEmphasisHint(int)>
pub fn NotificationCompat_Action_Builder::set_emphasis_hint(
  self : NotificationCompat_Action_Builder,
  emphasis : Int32,
) -> NotificationCompat_Action_Builder {
  let value = m_notification_compat_action_builder__set_emphasis_hint.invoke_obj_i32(
    self.0,
    emphasis,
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
let m_notification_compat_action_builder__set_semantic_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action$Builder", b"setSemanticAction", b"(I)Landroidx/core/app/NotificationCompat$Action$Builder;",
  false,
)

///|
/// Sets the `SemanticAction` for this `Action`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action.Builder#setSemanticAction(int)>
pub fn NotificationCompat_Action_Builder::set_semantic_action(
  self : NotificationCompat_Action_Builder,
  semantic_action : Int32,
) -> NotificationCompat_Action_Builder {
  let value = m_notification_compat_action_builder__set_semantic_action.invoke_obj_i32(
    self.0,
    semantic_action,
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
let m_notification_compat_action_builder__set_shows_user_interface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action$Builder", b"setShowsUserInterface",
  b"(Z)Landroidx/core/app/NotificationCompat$Action$Builder;", false,
)

///|
/// Set whether or not this `Action`'s `PendingIntent` will open a user interface.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action.Builder#setShowsUserInterface(boolean)>
pub fn NotificationCompat_Action_Builder::set_shows_user_interface(
  self : NotificationCompat_Action_Builder,
  shows_user_interface : Bool,
) -> NotificationCompat_Action_Builder {
  let args = m_notification_compat_action_builder__set_shows_user_interface.borrow_args(
    1,
  )
  args.set_bool(0, shows_user_interface)
  let value = m_notification_compat_action_builder__set_shows_user_interface.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_action_builder__set_shows_user_interface.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Action_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Action_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_action_builder__set_style_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action$Builder", b"setStyleHint", b"(I)Landroidx/core/app/NotificationCompat$Action$Builder;",
  false,
)

///|
/// Sets a preferred visual style of this action.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action.Builder#setStyleHint(int)>
pub fn NotificationCompat_Action_Builder::set_style_hint(
  self : NotificationCompat_Action_Builder,
  style : Int32,
) -> NotificationCompat_Action_Builder {
  let value = m_notification_compat_action_builder__set_style_hint.invoke_obj_i32(
    self.0,
    style,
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
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_Action_Builder::cast(
  obj : T,
) -> NotificationCompat_Action_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
