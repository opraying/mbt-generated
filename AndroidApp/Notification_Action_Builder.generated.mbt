///|
/// Builder class for `Action` objects.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action.Builder>
/// java: android.app.Notification$Action$Builder
pub struct Notification_Action_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Notification_Action_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Notification_Action_Builder with fn from_jobject(
  obj,
) {
  Notification_Action_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for Notification_Action_Builder with fn static_class_name() {
  Some(b"android/app/Notification$Action$Builder")
}

///|
pub impl Eq for Notification_Action_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Notification_Action_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Notification_Action_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Notification_Action_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Notification_Action_Builder with Eq::{equal, not_equal}

///|
pub extend Notification_Action_Builder with Hash::{hash_combine, hash}

///|
pub extend Notification_Action_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for Notification_Action_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Notification_Action_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Notification_Action_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotification_Action_Builder {
  fn as_notification_action_builder(Self) -> Notification_Action_Builder
}

///|
pub impl IsNotification_Action_Builder for Notification_Action_Builder with fn as_notification_action_builder(
  self,
) {
  self
}

///|
pub extend Notification_Action_Builder with IsNotification_Action_Builder::{
  as_notification_action_builder,
}

///|
pub impl @JavaLang.IsObject for Notification_Action_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Notification_Action_Builder with @JavaLang.IsObject::{as_object}

///|
let m_notification_action_builder__add_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Action$Builder", b"addExtras", b"(Landroid/os/Bundle;)Landroid/app/Notification$Action$Builder;",
  false,
)

///|
/// Merge additional metadata into this builder.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action.Builder#addExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Notification_Action_Builder::add_extras(
  self : Notification_Action_Builder,
  extras : T,
) -> Notification_Action_Builder {
  let value = m_notification_action_builder__add_extras.invoke_obj_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Action_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Action_Builder::from_jobject(obj)
  }
}

///|
let m_notification_action_builder__add_remote_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Action$Builder", b"addRemoteInput", b"(Landroid/app/RemoteInput;)Landroid/app/Notification$Action$Builder;",
  false,
)

///|
/// Add an input to be collected from the user when this action is sent.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action.Builder#addRemoteInput(android.app.RemoteInput)>
pub fn[T : IsRemoteInput] Notification_Action_Builder::add_remote_input(
  self : Notification_Action_Builder,
  remote_input : T,
) -> Notification_Action_Builder {
  let value = m_notification_action_builder__add_remote_input.invoke_obj_obj(
    self.0,
    remote_input.as_remote_input().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Action_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Action_Builder::from_jobject(obj)
  }
}

///|
let m_notification_action_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Action$Builder", b"build", b"()Landroid/app/Notification$Action;",
  false,
)

///|
/// Combine all of the options that have been set and return a new `Action` object.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action.Builder#build()>
pub fn Notification_Action_Builder::build(
  self : Notification_Action_Builder,
) -> Notification_Action {
  let value = m_notification_action_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Action::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Action::from_jobject(obj)
  }
}

///|
let m_notification_action_builder__extend_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Action$Builder", b"extend", b"(Landroid/app/Notification$Action$Extender;)Landroid/app/Notification$Action$Builder;",
  false,
)

///|
/// Apply an extender to this action builder.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action.Builder#extend(android.app.Notification.Action.Extender)>
pub fn[T : IsNotification_Action_Extender] Notification_Action_Builder::extend_(
  self : Notification_Action_Builder,
  extender : T,
) -> Notification_Action_Builder {
  let value = m_notification_action_builder__extend_.invoke_obj_obj(
    self.0,
    extender.as_notification_action_extender().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Action_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Action_Builder::from_jobject(obj)
  }
}

///|
let m_notification_action_builder__extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Action$Builder", b"getExtras", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Get the metadata Bundle used by this Builder.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action.Builder#getExtras()>
pub fn Notification_Action_Builder::extras(
  self : Notification_Action_Builder,
) -> @AndroidOs.Bundle {
  let value = m_notification_action_builder__extras.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
  }
}

///|
let m_notification_action_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Action$Builder", b"<init>", b"(Landroid/app/Notification$Action;)V",
  false,
)

///|
/// Construct a new builder for `Action` object using the fields from an `Action`.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action.Builder#Builder(android.app.Notification.Action)>
pub fn[T : IsNotification_Action] Notification_Action_Builder::new(
  action : T,
) -> Notification_Action_Builder {
  let made = m_notification_action_builder__new.invoke_new_obj(
    action.as_notification_action().as_jobject(),
  )
  match made {
    Some(obj) => Notification_Action_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Notification_Action_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_action_builder__new_icon_char_sequence_pending_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Action$Builder", b"<init>", b"(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V",
  false,
)

///|
/// Construct a new builder for `Action` object.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action.Builder#Builder(android.graphics.drawable.Icon,%20java.lang.CharSequence,%20android.app.PendingIntent)>
pub fn[
  T0 : @AndroidGraphicsDrawable.IsIcon,
  T1 : @JavaLang.ToCharSequence,
  T2 : IsPendingIntent,
] Notification_Action_Builder::new_icon_char_sequence_pending_intent(
  icon : T0,
  title : T1,
  intent : T2?,
) -> Notification_Action_Builder {
  let args = m_notification_action_builder__new_icon_char_sequence_pending_intent.borrow_args(
    3,
  )
  let held0 = icon.as_icon().as_jobject()
  args.set_obj(0, held0)
  let held1 = title.to_char_sequence()
  args.set_obj(1, held1)
  let held2 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent().as_jobject()
  }
  args.set_obj(2, held2)
  let made = m_notification_action_builder__new_icon_char_sequence_pending_intent.invoke_new(
    args,
  )
  m_notification_action_builder__new_icon_char_sequence_pending_intent.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => Notification_Action_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Notification_Action_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_action_builder__new_int_char_sequence_pending_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Action$Builder", b"<init>", b"(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V",
  false,
)

///|
/// Construct a new builder for `Action` object.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action.Builder#Builder(int,%20java.lang.CharSequence,%20android.app.PendingIntent)>
pub fn[T1 : @JavaLang.ToCharSequence, T2 : IsPendingIntent] Notification_Action_Builder::new_int_char_sequence_pending_intent(
  icon : Int32,
  title : T1,
  intent : T2?,
) -> Notification_Action_Builder {
  let args = m_notification_action_builder__new_int_char_sequence_pending_intent.borrow_args(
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
  let made = m_notification_action_builder__new_int_char_sequence_pending_intent.invoke_new(
    args,
  )
  m_notification_action_builder__new_int_char_sequence_pending_intent.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => Notification_Action_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Notification_Action_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_action_builder__set_allow_generated_replies : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Action$Builder", b"setAllowGeneratedReplies", b"(Z)Landroid/app/Notification$Action$Builder;",
  false,
)

///|
/// Set whether the platform should automatically generate possible replies to add to `RemoteInput#getChoices()`.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action.Builder#setAllowGeneratedReplies(boolean)>
pub fn Notification_Action_Builder::set_allow_generated_replies(
  self : Notification_Action_Builder,
  allow_generated_replies : Bool,
) -> Notification_Action_Builder {
  let args = m_notification_action_builder__set_allow_generated_replies.borrow_args(
    1,
  )
  args.set_bool(0, allow_generated_replies)
  let value = m_notification_action_builder__set_allow_generated_replies.invoke_obj(
    self.0,
    args,
  )
  m_notification_action_builder__set_allow_generated_replies.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Action_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Action_Builder::from_jobject(obj)
  }
}

///|
let m_notification_action_builder__set_authentication_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Action$Builder", b"setAuthenticationRequired", b"(Z)Landroid/app/Notification$Action$Builder;",
  false,
)

///|
/// Sets whether the OS should only send this action's `PendingIntent` on an unlocked device.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action.Builder#setAuthenticationRequired(boolean)>
pub fn Notification_Action_Builder::set_authentication_required(
  self : Notification_Action_Builder,
  authentication_required : Bool,
) -> Notification_Action_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_notification_action_builder__set_authentication_required.borrow_args(
    1,
  )
  args.set_bool(0, authentication_required)
  let value = m_notification_action_builder__set_authentication_required.invoke_obj(
    self.0,
    args,
  )
  m_notification_action_builder__set_authentication_required.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Action_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Action_Builder::from_jobject(obj)
  }
}

///|
pub fn Notification_Action_Builder::set_authentication_required_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_notification_action_builder__set_contextual : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Action$Builder", b"setContextual", b"(Z)Landroid/app/Notification$Action$Builder;",
  false,
)

///|
/// Sets whether this `Action` is a contextual action, i.e.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action.Builder#setContextual(boolean)>
pub fn Notification_Action_Builder::set_contextual(
  self : Notification_Action_Builder,
  is_contextual : Bool,
) -> Notification_Action_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_notification_action_builder__set_contextual.borrow_args(1)
  args.set_bool(0, is_contextual)
  let value = m_notification_action_builder__set_contextual.invoke_obj(
    self.0,
    args,
  )
  m_notification_action_builder__set_contextual.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Action_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Action_Builder::from_jobject(obj)
  }
}

///|
pub fn Notification_Action_Builder::set_contextual_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_notification_action_builder__set_semantic_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Action$Builder", b"setSemanticAction", b"(I)Landroid/app/Notification$Action$Builder;",
  false,
)

///|
/// Sets the `SemanticAction` for this `Action`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action.Builder#setSemanticAction(int)>
pub fn Notification_Action_Builder::set_semantic_action(
  self : Notification_Action_Builder,
  semantic_action : Int32,
) -> Notification_Action_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_notification_action_builder__set_semantic_action.invoke_obj_i32(
    self.0,
    semantic_action,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Action_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Action_Builder::from_jobject(obj)
  }
}

///|
pub fn Notification_Action_Builder::set_semantic_action_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] Notification_Action_Builder::cast(
  obj : T,
) -> Notification_Action_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
