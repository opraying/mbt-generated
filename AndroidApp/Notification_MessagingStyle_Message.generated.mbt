///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.MessagingStyle.Message>
/// java: android.app.Notification$MessagingStyle$Message
pub struct Notification_MessagingStyle_Message(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Notification_MessagingStyle_Message with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Notification_MessagingStyle_Message with fn from_jobject(
  obj,
) {
  Notification_MessagingStyle_Message(obj)
}

///|
pub impl @JniRuntime.JavaObject for Notification_MessagingStyle_Message with fn static_class_name() {
  Some(b"android/app/Notification$MessagingStyle$Message")
}

///|
pub impl Eq for Notification_MessagingStyle_Message with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Notification_MessagingStyle_Message with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Notification_MessagingStyle_Message with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Notification_MessagingStyle_Message with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Notification_MessagingStyle_Message with Eq::{equal, not_equal}

///|
pub extend Notification_MessagingStyle_Message with Hash::{hash_combine, hash}

///|
pub extend Notification_MessagingStyle_Message with Show::{output, to_string}

///|
pub impl @debug.Debug for Notification_MessagingStyle_Message with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "Notification_MessagingStyle_Message",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Notification_MessagingStyle_Message with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotification_MessagingStyle_Message {
  fn as_notification_messaging_style_message(Self) -> Notification_MessagingStyle_Message
}

///|
pub impl IsNotification_MessagingStyle_Message for Notification_MessagingStyle_Message with fn as_notification_messaging_style_message(
  self,
) {
  self
}

///|
pub extend Notification_MessagingStyle_Message with IsNotification_MessagingStyle_Message::{
  as_notification_messaging_style_message,
}

///|
pub impl @JavaLang.IsObject for Notification_MessagingStyle_Message with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Notification_MessagingStyle_Message with @JavaLang.IsObject::{
  as_object,
}

///|
let m_notification_messaging_style_message__data_mime_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$MessagingStyle$Message", b"getDataMimeType", b"()Ljava/lang/String;",
  false,
)

///|
/// Get the MIME type of the data pointed to by the Uri
/// Docs: <https://developer.android.com/reference/android/app/Notification.MessagingStyle.Message#getDataMimeType()>
pub fn Notification_MessagingStyle_Message::data_mime_type(
  self : Notification_MessagingStyle_Message,
) -> String? {
  let value = m_notification_messaging_style_message__data_mime_type.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_notification_messaging_style_message__data_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$MessagingStyle$Message", b"getDataUri", b"()Landroid/net/Uri;",
  false,
)

///|
/// Get the Uri pointing to the content of the message.
/// Docs: <https://developer.android.com/reference/android/app/Notification.MessagingStyle.Message#getDataUri()>
pub fn Notification_MessagingStyle_Message::data_uri(
  self : Notification_MessagingStyle_Message,
) -> @AndroidNet.Uri? {
  let value = m_notification_messaging_style_message__data_uri.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_notification_messaging_style_message__extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$MessagingStyle$Message", b"getExtras", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Get the extras Bundle for this message.
/// Docs: <https://developer.android.com/reference/android/app/Notification.MessagingStyle.Message#getExtras()>
pub fn Notification_MessagingStyle_Message::extras(
  self : Notification_MessagingStyle_Message,
) -> @AndroidOs.Bundle? {
  let value = m_notification_messaging_style_message__extras.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_notification_messaging_style_message__get_messages_from_bundle_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$MessagingStyle$Message", b"getMessagesFromBundleArray",
  b"([Landroid/os/Parcelable;)Ljava/util/List;", true,
)

///|
/// Returns a list of messages read from the given bundle list, e.g.
/// signature: ([Landroid/os/Parcelable;)Ljava/util/List<Landroid/app/Notification$MessagingStyle$Message;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.MessagingStyle.Message#getMessagesFromBundleArray(android.os.Parcelable[])>
pub fn Notification_MessagingStyle_Message::get_messages_from_bundle_array(
  bundles : @JniRuntime.JObjectArray[@AndroidOs.Parcelable]?,
) -> @JavaUtil.List[Notification_MessagingStyle_Message] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match bundles {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_notification_messaging_style_message__get_messages_from_bundle_array.invoke_static_obj_obj(
    held0,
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
pub fn Notification_MessagingStyle_Message::get_messages_from_bundle_array_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_notification_messaging_style_message__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$MessagingStyle$Message", b"<init>", b"(Ljava/lang/CharSequence;JLjava/lang/CharSequence;)V",
  false,
)

///|
/// Constructor
/// Docs: <https://developer.android.com/reference/android/app/Notification.MessagingStyle.Message#Message(java.lang.CharSequence,%20long,%20java.lang.CharSequence)>
pub fn[T0 : @JavaLang.ToCharSequence, T2 : @JavaLang.ToCharSequence] Notification_MessagingStyle_Message::new(
  text : T0,
  timestamp : Int64,
  sender : T2,
) -> Notification_MessagingStyle_Message {
  let args = m_notification_messaging_style_message__new.borrow_args(3)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i64(1, timestamp)
  let held2 = sender.to_char_sequence()
  args.set_obj(2, held2)
  let made = m_notification_messaging_style_message__new.invoke_new(args)
  m_notification_messaging_style_message__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => Notification_MessagingStyle_Message::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Notification_MessagingStyle_Message::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_notification_messaging_style_message__new_person : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$MessagingStyle$Message", b"<init>", b"(Ljava/lang/CharSequence;JLandroid/app/Person;)V",
  false,
)

///|
/// Constructor
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.MessagingStyle.Message#Message(java.lang.CharSequence,%20long,%20android.app.Person)>
pub fn[T0 : @JavaLang.ToCharSequence, T2 : IsPerson] Notification_MessagingStyle_Message::new_person(
  text : T0,
  timestamp : Int64,
  sender : T2?,
) -> Notification_MessagingStyle_Message raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_notification_messaging_style_message__new_person.borrow_args(3)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i64(1, timestamp)
  let held2 = match sender {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_person().as_jobject()
  }
  args.set_obj(2, held2)
  let made = m_notification_messaging_style_message__new_person.invoke_new(args)
  m_notification_messaging_style_message__new_person.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => Notification_MessagingStyle_Message::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Notification_MessagingStyle_Message::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn Notification_MessagingStyle_Message::new_person_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_notification_messaging_style_message__sender : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$MessagingStyle$Message", b"getSender", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Get the text used to display the contact's name in the messaging experience
/// Docs: <https://developer.android.com/reference/android/app/Notification.MessagingStyle.Message#getSender()>
pub fn Notification_MessagingStyle_Message::sender(
  self : Notification_MessagingStyle_Message,
) -> @JavaLang.CharSequence? {
  let value = m_notification_messaging_style_message__sender.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_notification_messaging_style_message__sender_person : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$MessagingStyle$Message", b"getSenderPerson", b"()Landroid/app/Person;",
  false,
)

///|
/// Get the sender associated with this message.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.MessagingStyle.Message#getSenderPerson()>
pub fn Notification_MessagingStyle_Message::sender_person(
  self : Notification_MessagingStyle_Message,
) -> Person? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_notification_messaging_style_message__sender_person.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(Person::from_jobject(obj))
  }
}

///|
pub fn Notification_MessagingStyle_Message::sender_person_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_notification_messaging_style_message__set_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$MessagingStyle$Message", b"setData", b"(Ljava/lang/String;Landroid/net/Uri;)Landroid/app/Notification$MessagingStyle$Message;",
  false,
)

///|
/// Sets a binary blob of data and an associated MIME type for a message.
/// Docs: <https://developer.android.com/reference/android/app/Notification.MessagingStyle.Message#setData(java.lang.String,%20android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] Notification_MessagingStyle_Message::set_data(
  self : Notification_MessagingStyle_Message,
  data_mime_type : String,
  data_uri : T,
) -> Notification_MessagingStyle_Message? {
  let args = m_notification_messaging_style_message__set_data.borrow_args(2)
  args.set_string(0, data_mime_type)
  let held1 = data_uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let value = m_notification_messaging_style_message__set_data.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_messaging_style_message__set_data.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(Notification_MessagingStyle_Message::from_jobject(obj))
  }
}

///|
let m_notification_messaging_style_message__text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$MessagingStyle$Message", b"getText", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Get the text to be used for this message, or the fallback text if a type and content Uri have been set
/// Docs: <https://developer.android.com/reference/android/app/Notification.MessagingStyle.Message#getText()>
pub fn Notification_MessagingStyle_Message::text(
  self : Notification_MessagingStyle_Message,
) -> @JavaLang.CharSequence? {
  let value = m_notification_messaging_style_message__text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_notification_messaging_style_message__timestamp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$MessagingStyle$Message", b"getTimestamp", b"()J", false,
)

///|
/// Get the time at which this message arrived
/// Docs: <https://developer.android.com/reference/android/app/Notification.MessagingStyle.Message#getTimestamp()>
pub fn Notification_MessagingStyle_Message::timestamp(
  self : Notification_MessagingStyle_Message,
) -> Int64 {
  let value = m_notification_messaging_style_message__timestamp.invoke_i64_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Notification_MessagingStyle_Message::cast(
  obj : T,
) -> Notification_MessagingStyle_Message? {
  @JniRuntime.cast(obj.as_jobject())
}
