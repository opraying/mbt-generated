///|
/// Helper class for generating large-format notifications that include multiple back-and-forth messages of varying types between any number of people.
/// Docs: <https://developer.android.com/reference/android/app/Notification.MessagingStyle>
/// java: android.app.Notification$MessagingStyle
pub struct Notification_MessagingStyle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Notification_MessagingStyle with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Notification_MessagingStyle with fn from_jobject(
  obj,
) {
  Notification_MessagingStyle(obj)
}

///|
pub impl @JniRuntime.JavaObject for Notification_MessagingStyle with fn static_class_name() {
  Some(b"android/app/Notification$MessagingStyle")
}

///|
pub impl Eq for Notification_MessagingStyle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Notification_MessagingStyle with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Notification_MessagingStyle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Notification_MessagingStyle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Notification_MessagingStyle with Eq::{equal, not_equal}

///|
pub extend Notification_MessagingStyle with Hash::{hash_combine, hash}

///|
pub extend Notification_MessagingStyle with Show::{output, to_string}

///|
pub impl @debug.Debug for Notification_MessagingStyle with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Notification_MessagingStyle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Notification_MessagingStyle with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotification_MessagingStyle {
  fn as_notification_messaging_style(Self) -> Notification_MessagingStyle
}

///|
pub impl IsNotification_MessagingStyle for Notification_MessagingStyle with fn as_notification_messaging_style(
  self,
) {
  self
}

///|
pub extend Notification_MessagingStyle with IsNotification_MessagingStyle::{
  as_notification_messaging_style,
}

///|
pub impl IsNotification_Style for Notification_MessagingStyle with fn as_notification_style(
  self,
) {
  Notification_Style::from_jobject(self.0)
}

///|
pub extend Notification_MessagingStyle with IsNotification_Style::{
  as_notification_style,
}

///|
pub impl @JavaLang.IsObject for Notification_MessagingStyle with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Notification_MessagingStyle with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.MessagingStyle#MAXIMUM_RETAINED_MESSAGES>
pub const Notification_MessagingStyle_MAXIMUM_RETAINED_MESSAGES : Int32 = 25

///|
let m_notification_messaging_style__add_historic_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$MessagingStyle", b"addHistoricMessage", b"(Landroid/app/Notification$MessagingStyle$Message;)Landroid/app/Notification$MessagingStyle;",
  false,
)

///|
/// Adds a `Message` for historic context in this notification.
/// Docs: <https://developer.android.com/reference/android/app/Notification.MessagingStyle#addHistoricMessage(android.app.Notification.MessagingStyle.Message)>
pub fn[T : IsNotification_MessagingStyle_Message] Notification_MessagingStyle::add_historic_message(
  self : Notification_MessagingStyle,
  message : T,
) -> Notification_MessagingStyle? {
  let value = m_notification_messaging_style__add_historic_message.invoke_obj_obj(
    self.0,
    message.as_notification_messaging_style_message().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Notification_MessagingStyle::from_jobject(obj))
  }
}

///|
let m_notification_messaging_style__add_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$MessagingStyle", b"addMessage", b"(Landroid/app/Notification$MessagingStyle$Message;)Landroid/app/Notification$MessagingStyle;",
  false,
)

///|
/// Adds a `Message` for display in this notification.
/// Docs: <https://developer.android.com/reference/android/app/Notification.MessagingStyle#addMessage(android.app.Notification.MessagingStyle.Message)>
pub fn[T : IsNotification_MessagingStyle_Message] Notification_MessagingStyle::add_message(
  self : Notification_MessagingStyle,
  message : T,
) -> Notification_MessagingStyle? {
  let value = m_notification_messaging_style__add_message.invoke_obj_obj(
    self.0,
    message.as_notification_messaging_style_message().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Notification_MessagingStyle::from_jobject(obj))
  }
}

///|
let m_notification_messaging_style__add_message_char_sequence_long_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$MessagingStyle", b"addMessage", b"(Ljava/lang/CharSequence;JLjava/lang/CharSequence;)Landroid/app/Notification$MessagingStyle;",
  false,
)

///|
/// Adds a message for display by this notification.
/// Docs: <https://developer.android.com/reference/android/app/Notification.MessagingStyle#addMessage(java.lang.CharSequence,%20long,%20java.lang.CharSequence)>
pub fn[T0 : @JavaLang.ToCharSequence, T2 : @JavaLang.ToCharSequence] Notification_MessagingStyle::add_message_char_sequence_long_char_sequence(
  self : Notification_MessagingStyle,
  text : T0,
  timestamp : Int64,
  sender : T2,
) -> Notification_MessagingStyle? {
  let args = m_notification_messaging_style__add_message_char_sequence_long_char_sequence.borrow_args(
    3,
  )
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i64(1, timestamp)
  let held2 = sender.to_char_sequence()
  args.set_obj(2, held2)
  let value = m_notification_messaging_style__add_message_char_sequence_long_char_sequence.invoke_obj(
    self.0,
    args,
  )
  m_notification_messaging_style__add_message_char_sequence_long_char_sequence.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(Notification_MessagingStyle::from_jobject(obj))
  }
}

///|
let m_notification_messaging_style__add_message_char_sequence_long_person : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$MessagingStyle", b"addMessage", b"(Ljava/lang/CharSequence;JLandroid/app/Person;)Landroid/app/Notification$MessagingStyle;",
  false,
)

///|
/// Adds a message for display by this notification.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.MessagingStyle#addMessage(java.lang.CharSequence,%20long,%20android.app.Person)>
pub fn[T0 : @JavaLang.ToCharSequence, T2 : IsPerson] Notification_MessagingStyle::add_message_char_sequence_long_person(
  self : Notification_MessagingStyle,
  text : T0,
  timestamp : Int64,
  sender : T2?,
) -> Notification_MessagingStyle? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_notification_messaging_style__add_message_char_sequence_long_person.borrow_args(
    3,
  )
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i64(1, timestamp)
  let held2 = match sender {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_person().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_notification_messaging_style__add_message_char_sequence_long_person.invoke_obj(
    self.0,
    args,
  )
  m_notification_messaging_style__add_message_char_sequence_long_person.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(Notification_MessagingStyle::from_jobject(obj))
  }
}

///|
pub fn Notification_MessagingStyle::add_message_char_sequence_long_person_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_notification_messaging_style__conversation_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$MessagingStyle", b"getConversationTitle", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Return the title to be displayed on this conversation.
/// Docs: <https://developer.android.com/reference/android/app/Notification.MessagingStyle#getConversationTitle()>
pub fn Notification_MessagingStyle::conversation_title(
  self : Notification_MessagingStyle,
) -> @JavaLang.CharSequence? {
  let value = m_notification_messaging_style__conversation_title.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_notification_messaging_style__historic_messages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$MessagingStyle", b"getHistoricMessages", b"()Ljava/util/List;",
  false,
)

///|
/// Gets the list of historic `Message`s in the notification.
/// signature: ()Ljava/util/List<Landroid/app/Notification$MessagingStyle$Message;>;
/// Docs: <https://developer.android.com/reference/android/app/Notification.MessagingStyle#getHistoricMessages()>
pub fn Notification_MessagingStyle::historic_messages(
  self : Notification_MessagingStyle,
) -> @JavaUtil.List[Notification_MessagingStyle_Message]? {
  let value = m_notification_messaging_style__historic_messages.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_notification_messaging_style__is_group_conversation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$MessagingStyle", b"isGroupConversation", b"()Z", false,
)

///|
/// Returns `true` if this notification represents a group conversation, otherwise `false`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.MessagingStyle#isGroupConversation()>
pub fn Notification_MessagingStyle::is_group_conversation(
  self : Notification_MessagingStyle,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_notification_messaging_style__is_group_conversation.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn Notification_MessagingStyle::is_group_conversation_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_notification_messaging_style__messages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$MessagingStyle", b"getMessages", b"()Ljava/util/List;",
  false,
)

///|
/// Gets the list of `Message` objects that represent the notification.
/// signature: ()Ljava/util/List<Landroid/app/Notification$MessagingStyle$Message;>;
/// Docs: <https://developer.android.com/reference/android/app/Notification.MessagingStyle#getMessages()>
pub fn Notification_MessagingStyle::messages(
  self : Notification_MessagingStyle,
) -> @JavaUtil.List[Notification_MessagingStyle_Message]? {
  let value = m_notification_messaging_style__messages.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_notification_messaging_style__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$MessagingStyle", b"<init>", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.MessagingStyle#MessagingStyle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Notification_MessagingStyle::new(
  user_display_name : T,
) -> Notification_MessagingStyle {
  let made = m_notification_messaging_style__new.invoke_new_obj(
    user_display_name.to_char_sequence(),
  )
  match made {
    Some(obj) => Notification_MessagingStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Notification_MessagingStyle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_messaging_style__new_person : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$MessagingStyle", b"<init>", b"(Landroid/app/Person;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.MessagingStyle#MessagingStyle(android.app.Person)>
pub fn[T : IsPerson] Notification_MessagingStyle::new_person(
  user : T,
) -> Notification_MessagingStyle raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let made = m_notification_messaging_style__new_person.invoke_new_obj(
    user.as_person().as_jobject(),
  )
  match made {
    Some(obj) => Notification_MessagingStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Notification_MessagingStyle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Notification_MessagingStyle::new_person_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_notification_messaging_style__set_conversation_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$MessagingStyle", b"setConversationTitle", b"(Ljava/lang/CharSequence;)Landroid/app/Notification$MessagingStyle;",
  false,
)

///|
/// Sets the title to be displayed on this conversation.
/// Docs: <https://developer.android.com/reference/android/app/Notification.MessagingStyle#setConversationTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Notification_MessagingStyle::set_conversation_title(
  self : Notification_MessagingStyle,
  conversation_title : T,
) -> Notification_MessagingStyle? {
  let value = m_notification_messaging_style__set_conversation_title.invoke_obj_obj(
    self.0,
    conversation_title.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(Notification_MessagingStyle::from_jobject(obj))
  }
}

///|
let m_notification_messaging_style__set_group_conversation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$MessagingStyle", b"setGroupConversation", b"(Z)Landroid/app/Notification$MessagingStyle;",
  false,
)

///|
/// Sets whether this conversation notification represents a group.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.MessagingStyle#setGroupConversation(boolean)>
pub fn Notification_MessagingStyle::set_group_conversation(
  self : Notification_MessagingStyle,
  is_group_conversation : Bool,
) -> Notification_MessagingStyle? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_notification_messaging_style__set_group_conversation.borrow_args(
    1,
  )
  args.set_bool(0, is_group_conversation)
  let value = m_notification_messaging_style__set_group_conversation.invoke_obj(
    self.0,
    args,
  )
  m_notification_messaging_style__set_group_conversation.release_args()
  match value {
    None => None
    Some(obj) => Some(Notification_MessagingStyle::from_jobject(obj))
  }
}

///|
pub fn Notification_MessagingStyle::set_group_conversation_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_notification_messaging_style__user : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$MessagingStyle", b"getUser", b"()Landroid/app/Person;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.MessagingStyle#getUser()>
pub fn Notification_MessagingStyle::user(
  self : Notification_MessagingStyle,
) -> Person raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_notification_messaging_style__user.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Person::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Person::from_jobject(obj)
  }
}

///|
pub fn Notification_MessagingStyle::user_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_notification_messaging_style__user_display_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$MessagingStyle", b"getUserDisplayName", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns the name to be displayed for any replies sent by the user
/// Docs: <https://developer.android.com/reference/android/app/Notification.MessagingStyle#getUserDisplayName()>
pub fn Notification_MessagingStyle::user_display_name(
  self : Notification_MessagingStyle,
) -> @JavaLang.CharSequence? {
  let value = m_notification_messaging_style__user_display_name.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Notification_MessagingStyle::cast(
  obj : T,
) -> Notification_MessagingStyle? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Overrides ContentTitle in the big form of the template.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#internalSetBigContentTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Notification_MessagingStyle::internal_set_big_content_title(
  self : Notification_MessagingStyle,
  title : T,
) -> Unit {
  self.as_notification_style().internal_set_big_content_title(title)
}

///|
/// Set the first line of text after the detail section in the big form of the template.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#internalSetSummaryText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Notification_MessagingStyle::internal_set_summary_text(
  self : Notification_MessagingStyle,
  cs : T,
) -> Unit {
  self.as_notification_style().internal_set_summary_text(cs)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#setBuilder(android.app.Notification.Builder)>
pub fn[T : IsNotification_Builder] Notification_MessagingStyle::set_builder(
  self : Notification_MessagingStyle,
  builder : T,
) -> Unit {
  self.as_notification_style().set_builder(builder)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#checkBuilder()>
pub fn Notification_MessagingStyle::check_builder(
  self : Notification_MessagingStyle,
) -> Unit {
  self.as_notification_style().check_builder()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#getStandardView(int)>
pub fn Notification_MessagingStyle::get_standard_view(
  self : Notification_MessagingStyle,
  layout_id : Int32,
) -> @AndroidWidget.RemoteViews? {
  self.as_notification_style().get_standard_view(layout_id)
}

///|
/// Calls `android.app.Notification.Builder#build()` on the Builder this Style is attached to.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#build()>
pub fn Notification_MessagingStyle::build(
  self : Notification_MessagingStyle,
) -> Notification? {
  self.as_notification_style().build()
}
