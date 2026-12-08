///|
/// Defines a message containing a description and arbitrary data object that can be sent to a `Handler`.
/// Docs: <https://developer.android.com/reference/android/os/Message>
/// java: android.os.Message
pub struct Message(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Message with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Message with fn from_jobject(obj) {
  Message(obj)
}

///|
pub impl @JniRuntime.JavaObject for Message with fn static_class_name() {
  Some(b"android/os/Message")
}

///|
pub impl Eq for Message with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Message with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Message with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Message with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Message with Eq::{equal, not_equal}

///|
pub extend Message with Hash::{hash_combine, hash}

///|
pub extend Message with Show::{output, to_string}

///|
pub impl @debug.Debug for Message with fn to_repr(self) {
  @debug.Repr::opaque_("Message", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Message with @debug.Debug::{to_repr}

///|
pub(open) trait IsMessage {
  fn as_message(Self) -> Message
}

///|
pub impl IsMessage for Message with fn as_message(self) {
  self
}

///|
pub extend Message with IsMessage::{as_message}

///|
pub impl IsParcelable for Message with fn as_parcelable(self) {
  Parcelable::from_jobject(self.0)
}

///|
pub extend Message with IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for Message with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Message with @JavaLang.IsObject::{as_object}

///|
let f_message__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Message", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/os/Message;>;
/// Docs: <https://developer.android.com/reference/android/os/Message#CREATOR>
pub fn Message::get_creator() -> Parcelable_Creator[@JniRuntime.JObject] {
  match f_message__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Parcelable_Creator::from_jobject(obj)
  }
}

///|
let f_message__arg1 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Message", b"arg1", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Message#arg1>
pub fn Message::get_arg1(self : Message) -> Int32 {
  f_message__arg1.get_i32(self.0)
}

///|
pub fn Message::set_arg1(self : Message, value : Int32) -> Unit {
  f_message__arg1.set_i32(self.0, value)
}

///|
let f_message__arg2 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Message", b"arg2", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Message#arg2>
pub fn Message::get_arg2(self : Message) -> Int32 {
  f_message__arg2.get_i32(self.0)
}

///|
pub fn Message::set_arg2(self : Message, value : Int32) -> Unit {
  f_message__arg2.set_i32(self.0, value)
}

///|
let f_message__obj : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Message", b"obj", b"Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Message#obj>
pub fn Message::get_obj(self : Message) -> @JavaLang.Object? {
  match f_message__obj.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
pub fn Message::set_obj(self : Message, value : @JavaLang.Object) -> Unit {
  f_message__obj.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_message__reply_to : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Message", b"replyTo", b"Landroid/os/Messenger;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Message#replyTo>
pub fn Message::get_reply_to(self : Message) -> Messenger? {
  match f_message__reply_to.get_obj(self.0) {
    None => None
    Some(obj) => Some(Messenger::from_jobject(obj))
  }
}

///|
pub fn Message::set_reply_to(self : Message, value : Messenger) -> Unit {
  f_message__reply_to.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_message__sending_uid : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Message", b"sendingUid", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Message#sendingUid>
pub fn Message::get_sending_uid(self : Message) -> Int32 {
  f_message__sending_uid.get_i32(self.0)
}

///|
pub fn Message::set_sending_uid(self : Message, value : Int32) -> Unit {
  f_message__sending_uid.set_i32(self.0, value)
}

///|
let f_message__what : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Message", b"what", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Message#what>
pub fn Message::get_what(self : Message) -> Int32 {
  f_message__what.get_i32(self.0)
}

///|
pub fn Message::set_what(self : Message, value : Int32) -> Unit {
  f_message__what.set_i32(self.0, value)
}

///|
let m_message__callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Message", b"getCallback", b"()Ljava/lang/Runnable;", false,
)

///|
/// Retrieve callback object that will execute when this message is handled.
/// Docs: <https://developer.android.com/reference/android/os/Message#getCallback()>
pub fn Message::callback(self : Message) -> @JavaLang.Runnable? {
  let value = m_message__callback.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Runnable::from_jobject(obj))
  }
}

///|
let m_message__copy_from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Message", b"copyFrom", b"(Landroid/os/Message;)V", false,
)

///|
/// Make this message like o.
/// Docs: <https://developer.android.com/reference/android/os/Message#copyFrom(android.os.Message)>
pub fn[T : IsMessage] Message::copy_from(self : Message, o : T) -> Unit {
  m_message__copy_from.invoke_void_obj(self.0, o.as_message().as_jobject())
}

///|
let m_message__data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Message", b"getData", b"()Landroid/os/Bundle;", false,
)

///|
/// Obtains a Bundle of arbitrary data associated with this event, lazily creating it if necessary.
/// Docs: <https://developer.android.com/reference/android/os/Message#getData()>
pub fn Message::data(self : Message) -> Bundle? {
  let value = m_message__data.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Bundle::from_jobject(obj))
  }
}

///|
let m_message__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Message", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Message#describeContents()>
pub fn Message::describe_contents(self : Message) -> Int32 {
  let value = m_message__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_message__is_asynchronous : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Message", b"isAsynchronous", b"()Z", false,
)

///|
/// Returns true if the message is asynchronous, meaning that it is not subject to `Looper` synchronization barriers.
/// Docs: <https://developer.android.com/reference/android/os/Message#isAsynchronous()>
pub fn Message::is_asynchronous(self : Message) -> Bool {
  let value = m_message__is_asynchronous.invoke_bool_0(self.0)
  value
}

///|
let m_message__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Message", b"<init>", b"()V", false,
)

///|
/// Constructor (but the preferred way to get a Message is to call `#obtain() Message.obtain()`).
/// Docs: <https://developer.android.com/reference/android/os/Message#Message()>
pub fn Message::new() -> Message {
  let made = m_message__new.invoke_new_0()
  match made {
    Some(obj) => Message::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Message::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_message__obtain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Message", b"obtain", b"()Landroid/os/Message;", true,
)

///|
/// Return a new Message instance from the global pool.
/// Docs: <https://developer.android.com/reference/android/os/Message#obtain()>
pub fn Message::obtain() -> Message? {
  let value = m_message__obtain.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(Message::from_jobject(obj))
  }
}

///|
let m_message__obtain_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Message", b"obtain", b"(Landroid/os/Handler;)Landroid/os/Message;",
  true,
)

///|
/// Same as `#obtain()`, but sets the value for the target member on the Message returned.
/// Docs: <https://developer.android.com/reference/android/os/Message#obtain(android.os.Handler)>
pub fn[T : IsHandler] Message::obtain_handler(h : T) -> Message? {
  let value = m_message__obtain_handler.invoke_static_obj_obj(
    h.as_handler().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Message::from_jobject(obj))
  }
}

///|
let m_message__obtain_handler_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Message", b"obtain", b"(Landroid/os/Handler;I)Landroid/os/Message;",
  true,
)

///|
/// Same as `#obtain()`, but sets the values for both target and what members on the Message.
/// Docs: <https://developer.android.com/reference/android/os/Message#obtain(android.os.Handler,%20int)>
pub fn[T : IsHandler] Message::obtain_handler_int(
  h : T,
  what : Int32,
) -> Message? {
  let args = m_message__obtain_handler_int.borrow_args(2)
  let held0 = h.as_handler().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, what)
  let value = m_message__obtain_handler_int.invoke_static_obj(args)
  m_message__obtain_handler_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Message::from_jobject(obj))
  }
}

///|
let m_message__obtain_handler_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Message", b"obtain", b"(Landroid/os/Handler;III)Landroid/os/Message;",
  true,
)

///|
/// Same as `#obtain()`, but sets the values of the target, what, arg1, and arg2 members.
/// Docs: <https://developer.android.com/reference/android/os/Message#obtain(android.os.Handler,%20int,%20int,%20int)>
pub fn[T : IsHandler] Message::obtain_handler_int_int_int(
  h : T,
  what : Int32,
  arg1 : Int32,
  arg2 : Int32,
) -> Message? {
  let args = m_message__obtain_handler_int_int_int.borrow_args(4)
  let held0 = h.as_handler().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, what)
  args.set_i32(2, arg1)
  args.set_i32(3, arg2)
  let value = m_message__obtain_handler_int_int_int.invoke_static_obj(args)
  m_message__obtain_handler_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Message::from_jobject(obj))
  }
}

///|
let m_message__obtain_handler_int_int_int_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Message", b"obtain", b"(Landroid/os/Handler;IIILjava/lang/Object;)Landroid/os/Message;",
  true,
)

///|
/// Same as `#obtain()`, but sets the values of the target, what, arg1, arg2, and obj members.
/// Docs: <https://developer.android.com/reference/android/os/Message#obtain(android.os.Handler,%20int,%20int,%20int,%20java.lang.Object)>
pub fn[T0 : IsHandler, T4 : @JavaLang.IsObject] Message::obtain_handler_int_int_int_object(
  h : T0,
  what : Int32,
  arg1 : Int32,
  arg2 : Int32,
  obj : T4,
) -> Message? {
  let args = m_message__obtain_handler_int_int_int_object.borrow_args(5)
  let held0 = h.as_handler().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, what)
  args.set_i32(2, arg1)
  args.set_i32(3, arg2)
  let held4 = obj.as_object().as_jobject()
  args.set_obj(4, held4)
  let value = m_message__obtain_handler_int_int_int_object.invoke_static_obj(
    args,
  )
  m_message__obtain_handler_int_int_int_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held4)
  match value {
    None => None
    Some(obj) => Some(Message::from_jobject(obj))
  }
}

///|
let m_message__obtain_handler_int_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Message", b"obtain", b"(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;",
  true,
)

///|
/// Same as `#obtain()`, but sets the values of the target, what, and obj members.
/// Docs: <https://developer.android.com/reference/android/os/Message#obtain(android.os.Handler,%20int,%20java.lang.Object)>
pub fn[T0 : IsHandler, T2 : @JavaLang.IsObject] Message::obtain_handler_int_object(
  h : T0,
  what : Int32,
  obj : T2,
) -> Message? {
  let args = m_message__obtain_handler_int_object.borrow_args(3)
  let held0 = h.as_handler().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, what)
  let held2 = obj.as_object().as_jobject()
  args.set_obj(2, held2)
  let value = m_message__obtain_handler_int_object.invoke_static_obj(args)
  m_message__obtain_handler_int_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(Message::from_jobject(obj))
  }
}

///|
let m_message__obtain_handler_runnable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Message", b"obtain", b"(Landroid/os/Handler;Ljava/lang/Runnable;)Landroid/os/Message;",
  true,
)

///|
/// Same as `#obtain(Handler)`, but assigns a callback Runnable on the Message that is returned.
/// Docs: <https://developer.android.com/reference/android/os/Message#obtain(android.os.Handler,%20java.lang.Runnable)>
pub fn[T0 : IsHandler, T1 : @JavaLang.IsRunnable] Message::obtain_handler_runnable(
  h : T0,
  callback : T1,
) -> Message? {
  let args = m_message__obtain_handler_runnable.borrow_args(2)
  let held0 = h.as_handler().as_jobject()
  args.set_obj(0, held0)
  let held1 = callback.as_runnable().as_jobject()
  args.set_obj(1, held1)
  let value = m_message__obtain_handler_runnable.invoke_static_obj(args)
  m_message__obtain_handler_runnable.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(Message::from_jobject(obj))
  }
}

///|
let m_message__obtain_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Message", b"obtain", b"(Landroid/os/Message;)Landroid/os/Message;",
  true,
)

///|
/// Same as `#obtain()`, but copies the values of an existing message (including its target) into the new one.
/// Docs: <https://developer.android.com/reference/android/os/Message#obtain(android.os.Message)>
pub fn[T : IsMessage] Message::obtain_message(orig : T) -> Message? {
  let value = m_message__obtain_message.invoke_static_obj_obj(
    orig.as_message().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Message::from_jobject(obj))
  }
}

///|
let m_message__peek_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Message", b"peekData", b"()Landroid/os/Bundle;", false,
)

///|
/// Like getData(), but does not lazily create the Bundle.
/// Docs: <https://developer.android.com/reference/android/os/Message#peekData()>
pub fn Message::peek_data(self : Message) -> Bundle? {
  let value = m_message__peek_data.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Bundle::from_jobject(obj))
  }
}

///|
let m_message__recycle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Message", b"recycle", b"()V", false,
)

///|
/// Return a Message instance to the global pool.
/// Docs: <https://developer.android.com/reference/android/os/Message#recycle()>
pub fn Message::recycle(self : Message) -> Unit {
  m_message__recycle.invoke_void_0(self.0)
}

///|
let m_message__send_to_target : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Message", b"sendToTarget", b"()V", false,
)

///|
/// Sends this Message to the Handler specified by `#getTarget`.
/// Docs: <https://developer.android.com/reference/android/os/Message#sendToTarget()>
pub fn Message::send_to_target(self : Message) -> Unit {
  m_message__send_to_target.invoke_void_0(self.0)
}

///|
let m_message__set_asynchronous : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Message", b"setAsynchronous", b"(Z)V", false,
)

///|
/// Sets whether the message is asynchronous, meaning that it is not subject to `Looper` synchronization barriers.
/// Docs: <https://developer.android.com/reference/android/os/Message#setAsynchronous(boolean)>
pub fn Message::set_asynchronous(self : Message, async_ : Bool) -> Unit {
  m_message__set_asynchronous.invoke_void_bool(self.0, async_)
}

///|
let m_message__set_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Message", b"setData", b"(Landroid/os/Bundle;)V", false,
)

///|
/// Sets a Bundle of arbitrary data values.
/// Docs: <https://developer.android.com/reference/android/os/Message#setData(android.os.Bundle)>
pub fn[T : IsBundle] Message::set_data(self : Message, data : T) -> Unit {
  m_message__set_data.invoke_void_obj(self.0, data.as_bundle().as_jobject())
}

///|
let m_message__set_target : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Message", b"setTarget", b"(Landroid/os/Handler;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Message#setTarget(android.os.Handler)>
pub fn[T : IsHandler] Message::set_target(self : Message, target : T) -> Unit {
  m_message__set_target.invoke_void_obj(
    self.0,
    target.as_handler().as_jobject(),
  )
}

///|
let m_message__target : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Message", b"getTarget", b"()Landroid/os/Handler;", false,
)

///|
/// Retrieve the `android.os.Handler Handler` implementation that will receive this message.
/// Docs: <https://developer.android.com/reference/android/os/Message#getTarget()>
pub fn Message::target(self : Message) -> Handler? {
  let value = m_message__target.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Handler::from_jobject(obj))
  }
}

///|
let m_message__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Message", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Message#toString()>
pub fn Message::to_string_(self : Message) -> String? {
  let value = m_message__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_message__when : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Message", b"getWhen", b"()J", false,
)

///|
/// Return the targeted delivery time of this message, in milliseconds.
/// Docs: <https://developer.android.com/reference/android/os/Message#getWhen()>
pub fn Message::when(self : Message) -> Int64 {
  let value = m_message__when.invoke_i64_0(self.0)
  value
}

///|
let m_message__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Message", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Message#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : IsParcel] Message::write_to_parcel(
  self : Message,
  dest : T,
  flags : Int32,
) -> Unit {
  m_message__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Message::cast(obj : T) -> Message? {
  @JniRuntime.cast(obj.as_jobject())
}
