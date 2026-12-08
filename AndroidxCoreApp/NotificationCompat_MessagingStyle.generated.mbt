///|
/// Helper class for generating large-format notifications that include multiple back-and-forth messages of varying types between any number of people.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MessagingStyle>
/// java: androidx.core.app.NotificationCompat$MessagingStyle
pub struct NotificationCompat_MessagingStyle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_MessagingStyle with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_MessagingStyle with fn from_jobject(
  obj,
) {
  NotificationCompat_MessagingStyle(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_MessagingStyle with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$MessagingStyle")
}

///|
pub impl Eq for NotificationCompat_MessagingStyle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_MessagingStyle with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_MessagingStyle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_MessagingStyle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_MessagingStyle with Eq::{equal, not_equal}

///|
pub extend NotificationCompat_MessagingStyle with Hash::{hash_combine, hash}

///|
pub extend NotificationCompat_MessagingStyle with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationCompat_MessagingStyle with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NotificationCompat_MessagingStyle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_MessagingStyle with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationCompat_MessagingStyle {
  fn as_notification_compat_messaging_style(Self) -> NotificationCompat_MessagingStyle
}

///|
pub impl IsNotificationCompat_MessagingStyle for NotificationCompat_MessagingStyle with fn as_notification_compat_messaging_style(
  self,
) {
  self
}

///|
pub extend NotificationCompat_MessagingStyle with IsNotificationCompat_MessagingStyle::{
  as_notification_compat_messaging_style,
}

///|
pub impl IsNotificationCompat_Style for NotificationCompat_MessagingStyle with fn as_notification_compat_style(
  self,
) {
  NotificationCompat_Style::from_jobject(self.0)
}

///|
pub extend NotificationCompat_MessagingStyle with IsNotificationCompat_Style::{
  as_notification_compat_style,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_MessagingStyle with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_MessagingStyle with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MessagingStyle#MAXIMUM_RETAINED_MESSAGES>
pub const NotificationCompat_MessagingStyle_MAXIMUM_RETAINED_MESSAGES : Int32 = 25

///|
let m_notification_compat_messaging_style__add_compat_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MessagingStyle", b"addCompatExtras", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MessagingStyle#addCompatExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] NotificationCompat_MessagingStyle::add_compat_extras(
  self : NotificationCompat_MessagingStyle,
  extras : T,
) -> Unit {
  m_notification_compat_messaging_style__add_compat_extras.invoke_void_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
}

///|
let m_notification_compat_messaging_style__add_historic_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MessagingStyle", b"addHistoricMessage",
  b"(Landroidx/core/app/NotificationCompat$MessagingStyle$Message;)Landroidx/core/app/NotificationCompat$MessagingStyle;",
  false,
)

///|
/// Adds a `Message` for historic context in this notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MessagingStyle#addHistoricMessage(androidx.core.app.NotificationCompat.MessagingStyle.Message)>
pub fn[T : IsNotificationCompat_MessagingStyle_Message] NotificationCompat_MessagingStyle::add_historic_message(
  self : NotificationCompat_MessagingStyle,
  message : T,
) -> NotificationCompat_MessagingStyle? {
  let value = m_notification_compat_messaging_style__add_historic_message.invoke_obj_obj(
    self.0,
    message.as_notification_compat_messaging_style_message().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(NotificationCompat_MessagingStyle::from_jobject(obj))
  }
}

///|
let m_notification_compat_messaging_style__add_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MessagingStyle", b"addMessage", b"(Landroidx/core/app/NotificationCompat$MessagingStyle$Message;)Landroidx/core/app/NotificationCompat$MessagingStyle;",
  false,
)

///|
/// Adds a `Message` for display in this notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MessagingStyle#addMessage(androidx.core.app.NotificationCompat.MessagingStyle.Message)>
pub fn[T : IsNotificationCompat_MessagingStyle_Message] NotificationCompat_MessagingStyle::add_message(
  self : NotificationCompat_MessagingStyle,
  message : T,
) -> NotificationCompat_MessagingStyle? {
  let value = m_notification_compat_messaging_style__add_message.invoke_obj_obj(
    self.0,
    message.as_notification_compat_messaging_style_message().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(NotificationCompat_MessagingStyle::from_jobject(obj))
  }
}

///|
let m_notification_compat_messaging_style__add_message_char_sequence_long_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MessagingStyle", b"addMessage", b"(Ljava/lang/CharSequence;JLjava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$MessagingStyle;",
  false,
)

///|
/// Adds a message for display by this notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MessagingStyle#addMessage(java.lang.CharSequence,%20long,%20java.lang.CharSequence)>
pub fn[T0 : @JavaLang.ToCharSequence, T2 : @JavaLang.ToCharSequence] NotificationCompat_MessagingStyle::add_message_char_sequence_long_char_sequence(
  self : NotificationCompat_MessagingStyle,
  text : T0,
  timestamp : Int64,
  sender : T2,
) -> NotificationCompat_MessagingStyle {
  let args = m_notification_compat_messaging_style__add_message_char_sequence_long_char_sequence.borrow_args(
    3,
  )
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i64(1, timestamp)
  let held2 = sender.to_char_sequence()
  args.set_obj(2, held2)
  let value = m_notification_compat_messaging_style__add_message_char_sequence_long_char_sequence.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_messaging_style__add_message_char_sequence_long_char_sequence.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_MessagingStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_MessagingStyle::from_jobject(obj)
  }
}

///|
let m_notification_compat_messaging_style__add_message_char_sequence_long_person : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MessagingStyle", b"addMessage", b"(Ljava/lang/CharSequence;JLandroidx/core/app/Person;)Landroidx/core/app/NotificationCompat$MessagingStyle;",
  false,
)

///|
/// Adds a message for display by this notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MessagingStyle#addMessage(java.lang.CharSequence,%20long,%20androidx.core.app.Person)>
pub fn[T0 : @JavaLang.ToCharSequence, T2 : IsPerson] NotificationCompat_MessagingStyle::add_message_char_sequence_long_person(
  self : NotificationCompat_MessagingStyle,
  text : T0,
  timestamp : Int64,
  person : T2?,
) -> NotificationCompat_MessagingStyle {
  let args = m_notification_compat_messaging_style__add_message_char_sequence_long_person.borrow_args(
    3,
  )
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i64(1, timestamp)
  let held2 = match person {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_person().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_notification_compat_messaging_style__add_message_char_sequence_long_person.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_messaging_style__add_message_char_sequence_long_person.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_MessagingStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_MessagingStyle::from_jobject(obj)
  }
}

///|
let m_notification_compat_messaging_style__apply : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MessagingStyle", b"apply", b"(Landroidx/core/app/NotificationBuilderWithBuilderAccessor;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MessagingStyle#apply(androidx.core.app.NotificationBuilderWithBuilderAccessor)>
pub fn[T : IsNotificationBuilderWithBuilderAccessor] NotificationCompat_MessagingStyle::apply(
  self : NotificationCompat_MessagingStyle,
  builder : T,
) -> Unit {
  m_notification_compat_messaging_style__apply.invoke_void_obj(
    self.0,
    builder.as_notification_builder_with_builder_accessor().as_jobject(),
  )
}

///|
let m_notification_compat_messaging_style__class_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MessagingStyle", b"getClassName", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MessagingStyle#getClassName()>
pub fn NotificationCompat_MessagingStyle::class_name(
  self : NotificationCompat_MessagingStyle,
) -> String {
  let value = m_notification_compat_messaging_style__class_name.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_notification_compat_messaging_style__clear_compat_extra_keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MessagingStyle", b"clearCompatExtraKeys",
  b"(Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MessagingStyle#clearCompatExtraKeys(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] NotificationCompat_MessagingStyle::clear_compat_extra_keys(
  self : NotificationCompat_MessagingStyle,
  extras : T,
) -> Unit {
  m_notification_compat_messaging_style__clear_compat_extra_keys.invoke_void_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
}

///|
let m_notification_compat_messaging_style__conversation_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MessagingStyle", b"getConversationTitle",
  b"()Ljava/lang/CharSequence;", false,
)

///|
/// Return the title to be displayed on this conversation.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MessagingStyle#getConversationTitle()>
pub fn NotificationCompat_MessagingStyle::conversation_title(
  self : NotificationCompat_MessagingStyle,
) -> @JavaLang.CharSequence? {
  let value = m_notification_compat_messaging_style__conversation_title.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_notification_compat_messaging_style__extract_messaging_style_from_notification : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MessagingStyle", b"extractMessagingStyleFromNotification",
  b"(Landroid/app/Notification;)Landroidx/core/app/NotificationCompat$MessagingStyle;",
  true,
)

///|
/// Retrieves a `MessagingStyle` from a `Notification`, enabling an application that has set a `MessagingStyle` using `NotificationCompat` or `Notification.Builder` to send messaging information
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MessagingStyle#extractMessagingStyleFromNotification(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat_MessagingStyle::extract_messaging_style_from_notification(
  notification : T,
) -> NotificationCompat_MessagingStyle? {
  let value = m_notification_compat_messaging_style__extract_messaging_style_from_notification.invoke_static_obj_obj(
    notification.as_notification().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(NotificationCompat_MessagingStyle::from_jobject(obj))
  }
}

///|
let m_notification_compat_messaging_style__historic_messages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MessagingStyle", b"getHistoricMessages",
  b"()Ljava/util/List;", false,
)

///|
/// Gets the list of historic `Message`s in the notification.
/// signature: ()Ljava/util/List<Landroidx/core/app/NotificationCompat$MessagingStyle$Message;>;
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MessagingStyle#getHistoricMessages()>
pub fn NotificationCompat_MessagingStyle::historic_messages(
  self : NotificationCompat_MessagingStyle,
) -> @JavaUtil.List[NotificationCompat_MessagingStyle_Message] {
  let value = m_notification_compat_messaging_style__historic_messages.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_notification_compat_messaging_style__is_group_conversation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MessagingStyle", b"isGroupConversation",
  b"()Z", false,
)

///|
/// Returns `true` if this notification represents a group conversation, otherwise `false`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MessagingStyle#isGroupConversation()>
pub fn NotificationCompat_MessagingStyle::is_group_conversation(
  self : NotificationCompat_MessagingStyle,
) -> Bool {
  let value = m_notification_compat_messaging_style__is_group_conversation.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_messaging_style__messages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MessagingStyle", b"getMessages", b"()Ljava/util/List;",
  false,
)

///|
/// Gets the list of `Message` objects that represent the notification.
/// signature: ()Ljava/util/List<Landroidx/core/app/NotificationCompat$MessagingStyle$Message;>;
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MessagingStyle#getMessages()>
pub fn NotificationCompat_MessagingStyle::messages(
  self : NotificationCompat_MessagingStyle,
) -> @JavaUtil.List[NotificationCompat_MessagingStyle_Message] {
  let value = m_notification_compat_messaging_style__messages.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_notification_compat_messaging_style__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MessagingStyle", b"<init>", b"(Landroidx/core/app/Person;)V",
  false,
)

///|
/// Creates a new `MessagingStyle` object.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MessagingStyle#MessagingStyle(androidx.core.app.Person)>
pub fn[T : IsPerson] NotificationCompat_MessagingStyle::new(
  user : T,
) -> NotificationCompat_MessagingStyle {
  let made = m_notification_compat_messaging_style__new.invoke_new_obj(
    user.as_person().as_jobject(),
  )
  match made {
    Some(obj) => NotificationCompat_MessagingStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_MessagingStyle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_compat_messaging_style__new_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MessagingStyle", b"<init>", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MessagingStyle#MessagingStyle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NotificationCompat_MessagingStyle::new_char_sequence(
  user_display_name : T,
) -> NotificationCompat_MessagingStyle {
  let made = m_notification_compat_messaging_style__new_char_sequence.invoke_new_obj(
    user_display_name.to_char_sequence(),
  )
  match made {
    Some(obj) => NotificationCompat_MessagingStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_MessagingStyle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_compat_messaging_style__restore_from_compat_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MessagingStyle", b"restoreFromCompatExtras",
  b"(Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MessagingStyle#restoreFromCompatExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] NotificationCompat_MessagingStyle::restore_from_compat_extras(
  self : NotificationCompat_MessagingStyle,
  extras : T,
) -> Unit {
  m_notification_compat_messaging_style__restore_from_compat_extras.invoke_void_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
}

///|
let m_notification_compat_messaging_style__set_conversation_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MessagingStyle", b"setConversationTitle",
  b"(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$MessagingStyle;",
  false,
)

///|
/// Sets the title to be displayed on this conversation.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MessagingStyle#setConversationTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NotificationCompat_MessagingStyle::set_conversation_title(
  self : NotificationCompat_MessagingStyle,
  conversation_title : T,
) -> NotificationCompat_MessagingStyle {
  let value = m_notification_compat_messaging_style__set_conversation_title.invoke_obj_obj(
    self.0,
    conversation_title.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_MessagingStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_MessagingStyle::from_jobject(obj)
  }
}

///|
let m_notification_compat_messaging_style__set_group_conversation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MessagingStyle", b"setGroupConversation",
  b"(Z)Landroidx/core/app/NotificationCompat$MessagingStyle;", false,
)

///|
/// Sets whether this conversation notification represents a group.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MessagingStyle#setGroupConversation(boolean)>
pub fn NotificationCompat_MessagingStyle::set_group_conversation(
  self : NotificationCompat_MessagingStyle,
  is_group_conversation : Bool,
) -> NotificationCompat_MessagingStyle {
  let args = m_notification_compat_messaging_style__set_group_conversation.borrow_args(
    1,
  )
  args.set_bool(0, is_group_conversation)
  let value = m_notification_compat_messaging_style__set_group_conversation.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_messaging_style__set_group_conversation.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_MessagingStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_MessagingStyle::from_jobject(obj)
  }
}

///|
let m_notification_compat_messaging_style__user : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MessagingStyle", b"getUser", b"()Landroidx/core/app/Person;",
  false,
)

///|
/// Returns the person to be used for any replies sent by the user.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MessagingStyle#getUser()>
pub fn NotificationCompat_MessagingStyle::user(
  self : NotificationCompat_MessagingStyle,
) -> Person {
  let value = m_notification_compat_messaging_style__user.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Person::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Person::from_jobject(obj)
  }
}

///|
let m_notification_compat_messaging_style__user_display_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MessagingStyle", b"getUserDisplayName",
  b"()Ljava/lang/CharSequence;", false,
)

///|
/// Returns the name to be displayed for any replies sent by the user.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MessagingStyle#getUserDisplayName()>
pub fn NotificationCompat_MessagingStyle::user_display_name(
  self : NotificationCompat_MessagingStyle,
) -> @JavaLang.CharSequence? {
  let value = m_notification_compat_messaging_style__user_display_name.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_MessagingStyle::cast(
  obj : T,
) -> NotificationCompat_MessagingStyle? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Link this rich notification style with a notification builder.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#setBuilder(androidx.core.app.NotificationCompat.Builder)>
pub fn[T : IsNotificationCompat_Builder] NotificationCompat_MessagingStyle::set_builder(
  self : NotificationCompat_MessagingStyle,
  builder : T,
) -> Unit {
  self.as_notification_compat_style().set_builder(builder)
}

///|
/// If this Style object has been set on a notification builder, this method will build that notification and return it.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#build()>
pub fn NotificationCompat_MessagingStyle::build(
  self : NotificationCompat_MessagingStyle,
) -> @AndroidApp.Notification? {
  self.as_notification_compat_style().build()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#displayCustomViewInline()>
pub fn NotificationCompat_MessagingStyle::display_custom_view_inline(
  self : NotificationCompat_MessagingStyle,
) -> Bool {
  self.as_notification_compat_style().display_custom_view_inline()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#makeContentView(androidx.core.app.NotificationBuilderWithBuilderAccessor)>
pub fn[T : IsNotificationBuilderWithBuilderAccessor] NotificationCompat_MessagingStyle::make_content_view(
  self : NotificationCompat_MessagingStyle,
  builder : T,
) -> @AndroidWidget.RemoteViews? {
  self.as_notification_compat_style().make_content_view(builder)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#makeBigContentView(androidx.core.app.NotificationBuilderWithBuilderAccessor)>
pub fn[T : IsNotificationBuilderWithBuilderAccessor] NotificationCompat_MessagingStyle::make_big_content_view(
  self : NotificationCompat_MessagingStyle,
  builder : T,
) -> @AndroidWidget.RemoteViews? {
  self.as_notification_compat_style().make_big_content_view(builder)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#makeHeadsUpContentView(androidx.core.app.NotificationBuilderWithBuilderAccessor)>
pub fn[T : IsNotificationBuilderWithBuilderAccessor] NotificationCompat_MessagingStyle::make_heads_up_content_view(
  self : NotificationCompat_MessagingStyle,
  builder : T,
) -> @AndroidWidget.RemoteViews? {
  self.as_notification_compat_style().make_heads_up_content_view(builder)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#applyStandardTemplate(boolean,%20int,%20boolean)>
pub fn NotificationCompat_MessagingStyle::apply_standard_template(
  self : NotificationCompat_MessagingStyle,
  show_small_icon : Bool,
  res_id : Int32,
  fit_in1u : Bool,
) -> @AndroidWidget.RemoteViews {
  self
  .as_notification_compat_style()
  .apply_standard_template(show_small_icon, res_id, fit_in1u)
}

///|
/// Create a bitmap using the given icon together with a color filter created from the given color.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#createColoredBitmap(int,%20int)>
pub fn NotificationCompat_MessagingStyle::create_colored_bitmap(
  self : NotificationCompat_MessagingStyle,
  icon_id : Int32,
  color : Int32,
) -> @AndroidGraphics.Bitmap? {
  self.as_notification_compat_style().create_colored_bitmap(icon_id, color)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#buildIntoRemoteViews(android.widget.RemoteViews,%20android.widget.RemoteViews)>
pub fn[T0 : @AndroidWidget.IsRemoteViews, T1 : @AndroidWidget.IsRemoteViews] NotificationCompat_MessagingStyle::build_into_remote_views(
  self : NotificationCompat_MessagingStyle,
  outer_view : T0,
  inner_view : T1,
) -> Unit {
  self
  .as_notification_compat_style()
  .build_into_remote_views(outer_view, inner_view)
}
