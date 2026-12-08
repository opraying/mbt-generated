///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MessagingStyle.Message>
/// java: androidx.core.app.NotificationCompat$MessagingStyle$Message
pub struct NotificationCompat_MessagingStyle_Message(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_MessagingStyle_Message with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_MessagingStyle_Message with fn from_jobject(
  obj,
) {
  NotificationCompat_MessagingStyle_Message(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_MessagingStyle_Message with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$MessagingStyle$Message")
}

///|
pub impl Eq for NotificationCompat_MessagingStyle_Message with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_MessagingStyle_Message with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_MessagingStyle_Message with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_MessagingStyle_Message with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_MessagingStyle_Message with Eq::{equal, not_equal}

///|
pub extend NotificationCompat_MessagingStyle_Message with Hash::{
  hash_combine,
  hash,
}

///|
pub extend NotificationCompat_MessagingStyle_Message with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for NotificationCompat_MessagingStyle_Message with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NotificationCompat_MessagingStyle_Message",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_MessagingStyle_Message with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsNotificationCompat_MessagingStyle_Message {
  fn as_notification_compat_messaging_style_message(Self) -> NotificationCompat_MessagingStyle_Message
}

///|
pub impl IsNotificationCompat_MessagingStyle_Message for NotificationCompat_MessagingStyle_Message with fn as_notification_compat_messaging_style_message(
  self,
) {
  self
}

///|
pub extend NotificationCompat_MessagingStyle_Message with IsNotificationCompat_MessagingStyle_Message::{
  as_notification_compat_messaging_style_message,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_MessagingStyle_Message with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_MessagingStyle_Message with @JavaLang.IsObject::{
  as_object,
}

///|
let m_notification_compat_messaging_style_message__data_mime_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MessagingStyle$Message", b"getDataMimeType",
  b"()Ljava/lang/String;", false,
)

///|
/// Get the MIME type of the data pointed to by the URI.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MessagingStyle.Message#getDataMimeType()>
pub fn NotificationCompat_MessagingStyle_Message::data_mime_type(
  self : NotificationCompat_MessagingStyle_Message,
) -> String? {
  let value = m_notification_compat_messaging_style_message__data_mime_type.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_messaging_style_message__data_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MessagingStyle$Message", b"getDataUri",
  b"()Landroid/net/Uri;", false,
)

///|
/// Get the the Uri pointing to the content of the message.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MessagingStyle.Message#getDataUri()>
pub fn NotificationCompat_MessagingStyle_Message::data_uri(
  self : NotificationCompat_MessagingStyle_Message,
) -> @AndroidNet.Uri? {
  let value = m_notification_compat_messaging_style_message__data_uri.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_notification_compat_messaging_style_message__extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MessagingStyle$Message", b"getExtras", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Get the extras Bundle for this message.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MessagingStyle.Message#getExtras()>
pub fn NotificationCompat_MessagingStyle_Message::extras(
  self : NotificationCompat_MessagingStyle_Message,
) -> @AndroidOs.Bundle {
  let value = m_notification_compat_messaging_style_message__extras.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
  }
}

///|
let m_notification_compat_messaging_style_message__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MessagingStyle$Message", b"<init>", b"(Ljava/lang/CharSequence;JLandroidx/core/app/Person;)V",
  false,
)

///|
/// Creates a new `Message` with the given text, timestamp, and sender.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MessagingStyle.Message#Message(java.lang.CharSequence,%20long,%20androidx.core.app.Person)>
pub fn[T0 : @JavaLang.ToCharSequence, T2 : IsPerson] NotificationCompat_MessagingStyle_Message::new(
  text : T0,
  timestamp : Int64,
  person : T2?,
) -> NotificationCompat_MessagingStyle_Message {
  let args = m_notification_compat_messaging_style_message__new.borrow_args(3)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i64(1, timestamp)
  let held2 = match person {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_person().as_jobject()
  }
  args.set_obj(2, held2)
  let made = m_notification_compat_messaging_style_message__new.invoke_new(args)
  m_notification_compat_messaging_style_message__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => NotificationCompat_MessagingStyle_Message::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_MessagingStyle_Message::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_notification_compat_messaging_style_message__new_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MessagingStyle$Message", b"<init>", b"(Ljava/lang/CharSequence;JLjava/lang/CharSequence;)V",
  false,
)

///|
/// Constructor
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MessagingStyle.Message#Message(java.lang.CharSequence,%20long,%20java.lang.CharSequence)>
pub fn[T0 : @JavaLang.ToCharSequence, T2 : @JavaLang.ToCharSequence] NotificationCompat_MessagingStyle_Message::new_char_sequence(
  text : T0,
  timestamp : Int64,
  sender : T2,
) -> NotificationCompat_MessagingStyle_Message {
  let args = m_notification_compat_messaging_style_message__new_char_sequence.borrow_args(
    3,
  )
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i64(1, timestamp)
  let held2 = sender.to_char_sequence()
  args.set_obj(2, held2)
  let made = m_notification_compat_messaging_style_message__new_char_sequence.invoke_new(
    args,
  )
  m_notification_compat_messaging_style_message__new_char_sequence.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => NotificationCompat_MessagingStyle_Message::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_MessagingStyle_Message::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_notification_compat_messaging_style_message__person : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MessagingStyle$Message", b"getPerson", b"()Landroidx/core/app/Person;",
  false,
)

///|
/// Returns the `Person` sender of this message.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MessagingStyle.Message#getPerson()>
pub fn NotificationCompat_MessagingStyle_Message::person(
  self : NotificationCompat_MessagingStyle_Message,
) -> Person? {
  let value = m_notification_compat_messaging_style_message__person.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(Person::from_jobject(obj))
  }
}

///|
let m_notification_compat_messaging_style_message__sender : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MessagingStyle$Message", b"getSender", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Get the text used to display the contact's name in the messaging experience
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MessagingStyle.Message#getSender()>
pub fn NotificationCompat_MessagingStyle_Message::sender(
  self : NotificationCompat_MessagingStyle_Message,
) -> @JavaLang.CharSequence? {
  let value = m_notification_compat_messaging_style_message__sender.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_notification_compat_messaging_style_message__set_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MessagingStyle$Message", b"setData", b"(Ljava/lang/String;Landroid/net/Uri;)Landroidx/core/app/NotificationCompat$MessagingStyle$Message;",
  false,
)

///|
/// Sets a binary blob of data and an associated MIME type for a message.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MessagingStyle.Message#setData(java.lang.String,%20android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] NotificationCompat_MessagingStyle_Message::set_data(
  self : NotificationCompat_MessagingStyle_Message,
  data_mime_type : String?,
  data_uri : T?,
) -> NotificationCompat_MessagingStyle_Message {
  let args = m_notification_compat_messaging_style_message__set_data.borrow_args(
    2,
  )
  args.set_string_opt(0, data_mime_type)
  let held1 = match data_uri {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_uri().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_notification_compat_messaging_style_message__set_data.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_compat_messaging_style_message__set_data.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_MessagingStyle_Message::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_MessagingStyle_Message::from_jobject(obj)
  }
}

///|
let m_notification_compat_messaging_style_message__text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MessagingStyle$Message", b"getText", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Get the text to be used for this message, or the fallback text if a type and content Uri have been set
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MessagingStyle.Message#getText()>
pub fn NotificationCompat_MessagingStyle_Message::text(
  self : NotificationCompat_MessagingStyle_Message,
) -> @JavaLang.CharSequence? {
  let value = m_notification_compat_messaging_style_message__text.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_notification_compat_messaging_style_message__timestamp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MessagingStyle$Message", b"getTimestamp",
  b"()J", false,
)

///|
/// Get the time at which this message arrived in ms since Unix epoch.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MessagingStyle.Message#getTimestamp()>
pub fn NotificationCompat_MessagingStyle_Message::timestamp(
  self : NotificationCompat_MessagingStyle_Message,
) -> Int64 {
  let value = m_notification_compat_messaging_style_message__timestamp.invoke_i64_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_MessagingStyle_Message::cast(
  obj : T,
) -> NotificationCompat_MessagingStyle_Message? {
  @JniRuntime.cast(obj.as_jobject())
}
