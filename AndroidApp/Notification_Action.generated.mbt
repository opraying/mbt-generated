///|
/// Structure to encapsulate a named action that can be shown as part of this notification.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action>
/// java: android.app.Notification$Action
pub struct Notification_Action(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Notification_Action with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Notification_Action with fn from_jobject(
  obj,
) {
  Notification_Action(obj)
}

///|
pub impl @JniRuntime.JavaObject for Notification_Action with fn static_class_name() {
  Some(b"android/app/Notification$Action")
}

///|
pub impl Eq for Notification_Action with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Notification_Action with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Notification_Action with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Notification_Action with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Notification_Action with Eq::{equal, not_equal}

///|
pub extend Notification_Action with Hash::{hash_combine, hash}

///|
pub extend Notification_Action with Show::{output, to_string}

///|
pub impl @debug.Debug for Notification_Action with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Notification_Action",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Notification_Action with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotification_Action {
  fn as_notification_action(Self) -> Notification_Action
}

///|
pub impl IsNotification_Action for Notification_Action with fn as_notification_action(
  self,
) {
  self
}

///|
pub extend Notification_Action with IsNotification_Action::{
  as_notification_action,
}

///|
pub impl @AndroidOs.IsParcelable for Notification_Action with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend Notification_Action with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for Notification_Action with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Notification_Action with @JavaLang.IsObject::{as_object}

///|
let f_notification_action__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Notification$Action", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/Notification$Action;>;
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action#CREATOR>
pub fn Notification_Action::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_notification_action__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action#SEMANTIC_ACTION_ARCHIVE>
pub const Notification_Action_SEMANTIC_ACTION_ARCHIVE : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action#SEMANTIC_ACTION_CALL>
pub const Notification_Action_SEMANTIC_ACTION_CALL : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action#SEMANTIC_ACTION_DELETE>
pub const Notification_Action_SEMANTIC_ACTION_DELETE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action#SEMANTIC_ACTION_MARK_AS_READ>
pub const Notification_Action_SEMANTIC_ACTION_MARK_AS_READ : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action#SEMANTIC_ACTION_MARK_AS_UNREAD>
pub const Notification_Action_SEMANTIC_ACTION_MARK_AS_UNREAD : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action#SEMANTIC_ACTION_MUTE>
pub const Notification_Action_SEMANTIC_ACTION_MUTE : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action#SEMANTIC_ACTION_NONE>
pub const Notification_Action_SEMANTIC_ACTION_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action#SEMANTIC_ACTION_REPLY>
pub const Notification_Action_SEMANTIC_ACTION_REPLY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action#SEMANTIC_ACTION_THUMBS_DOWN>
pub const Notification_Action_SEMANTIC_ACTION_THUMBS_DOWN : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action#SEMANTIC_ACTION_THUMBS_UP>
pub const Notification_Action_SEMANTIC_ACTION_THUMBS_UP : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action#SEMANTIC_ACTION_UNMUTE>
pub const Notification_Action_SEMANTIC_ACTION_UNMUTE : Int32 = 7

///|
let f_notification_action__action_intent : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Notification$Action", b"actionIntent", b"Landroid/app/PendingIntent;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action#actionIntent>
pub fn Notification_Action::get_action_intent(
  self : Notification_Action,
) -> PendingIntent? {
  match f_notification_action__action_intent.get_obj(self.0) {
    None => None
    Some(obj) => Some(PendingIntent::from_jobject(obj))
  }
}

///|
pub fn Notification_Action::set_action_intent(
  self : Notification_Action,
  value : PendingIntent,
) -> Unit {
  f_notification_action__action_intent.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_notification_action__icon : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Notification$Action", b"icon", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action#icon>
pub fn Notification_Action::get_icon(self : Notification_Action) -> Int32 {
  f_notification_action__icon.get_i32(self.0)
}

///|
pub fn Notification_Action::set_icon(
  self : Notification_Action,
  value : Int32,
) -> Unit {
  f_notification_action__icon.set_i32(self.0, value)
}

///|
let f_notification_action__title : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Notification$Action", b"title", b"Ljava/lang/CharSequence;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action#title>
pub fn Notification_Action::get_title(
  self : Notification_Action,
) -> @JavaLang.CharSequence? {
  match f_notification_action__title.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn Notification_Action::set_title(
  self : Notification_Action,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_notification_action__title.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let m_notification_action__allow_generated_replies : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Action", b"getAllowGeneratedReplies", b"()Z", false,
)

///|
/// Return whether the platform should automatically generate possible replies for this `Action`
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action#getAllowGeneratedReplies()>
pub fn Notification_Action::allow_generated_replies(
  self : Notification_Action,
) -> Bool {
  let value = m_notification_action__allow_generated_replies.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_action__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Action", b"clone", b"()Landroid/app/Notification$Action;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action#clone()>
pub fn Notification_Action::clone(
  self : Notification_Action,
) -> Notification_Action? {
  let value = m_notification_action__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Notification_Action::from_jobject(obj))
  }
}

///|
let m_notification_action__data_only_remote_inputs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Action", b"getDataOnlyRemoteInputs", b"()[Landroid/app/RemoteInput;",
  false,
)

///|
/// Get the list of inputs to be collected from the user that ONLY accept data when this action is sent.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action#getDataOnlyRemoteInputs()>
pub fn Notification_Action::data_only_remote_inputs(
  self : Notification_Action,
) -> @JniRuntime.JObjectArray[RemoteInput]? {
  let value = m_notification_action__data_only_remote_inputs.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_notification_action__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Action", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action#describeContents()>
pub fn Notification_Action::describe_contents(
  self : Notification_Action,
) -> Int32 {
  let value = m_notification_action__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_notification_action__extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Action", b"getExtras", b"()Landroid/os/Bundle;", false,
)

///|
/// Get additional metadata carried around with this Action.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action#getExtras()>
pub fn Notification_Action::extras(
  self : Notification_Action,
) -> @AndroidOs.Bundle? {
  let value = m_notification_action__extras.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_notification_action__icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Action", b"getIcon", b"()Landroid/graphics/drawable/Icon;",
  false,
)

///|
/// Return an icon representing the action.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action#getIcon()>
pub fn Notification_Action::icon(
  self : Notification_Action,
) -> @AndroidGraphicsDrawable.Icon? {
  let value = m_notification_action__icon.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Icon::from_jobject(obj))
  }
}

///|
let m_notification_action__is_authentication_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Action", b"isAuthenticationRequired", b"()Z", false,
)

///|
/// Returns whether the OS should only send this action's `PendingIntent` on an unlocked device.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action#isAuthenticationRequired()>
pub fn Notification_Action::is_authentication_required(
  self : Notification_Action,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_notification_action__is_authentication_required.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn Notification_Action::is_authentication_required_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_notification_action__is_contextual : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Action", b"isContextual", b"()Z", false,
)

///|
/// Returns whether this is a contextual Action, i.e.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action#isContextual()>
pub fn Notification_Action::is_contextual(
  self : Notification_Action,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_notification_action__is_contextual.invoke_bool_0(self.0)
  value
}

///|
pub fn Notification_Action::is_contextual_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_notification_action__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Action", b"<init>", b"(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action#Action(int,%20java.lang.CharSequence,%20android.app.PendingIntent)>
pub fn[T1 : @JavaLang.ToCharSequence, T2 : IsPendingIntent] Notification_Action::new(
  icon : Int32,
  title : T1,
  intent : T2?,
) -> Notification_Action {
  let args = m_notification_action__new.borrow_args(3)
  args.set_i32(0, icon)
  let held1 = title.to_char_sequence()
  args.set_obj(1, held1)
  let held2 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent().as_jobject()
  }
  args.set_obj(2, held2)
  let made = m_notification_action__new.invoke_new(args)
  m_notification_action__new.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => Notification_Action::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Notification_Action::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_action__remote_inputs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Action", b"getRemoteInputs", b"()[Landroid/app/RemoteInput;",
  false,
)

///|
/// Get the list of inputs to be collected from the user when this action is sent.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action#getRemoteInputs()>
pub fn Notification_Action::remote_inputs(
  self : Notification_Action,
) -> @JniRuntime.JObjectArray[RemoteInput]? {
  let value = m_notification_action__remote_inputs.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_notification_action__semantic_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Action", b"getSemanticAction", b"()I", false,
)

///|
/// Returns the `SemanticAction` associated with this `Action`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action#getSemanticAction()>
pub fn Notification_Action::semantic_action(
  self : Notification_Action,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_notification_action__semantic_action.invoke_i32_0(self.0)
  value
}

///|
pub fn Notification_Action::semantic_action_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_notification_action__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Action", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] Notification_Action::write_to_parcel(
  self : Notification_Action,
  out : T,
  flags : Int32,
) -> Unit {
  m_notification_action__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Notification_Action::cast(
  obj : T,
) -> Notification_Action? {
  @JniRuntime.cast(obj.as_jobject())
}
