///|
/// Helper for accessing features in `Message`.
/// Docs: <https://developer.android.com/reference/androidx/core/os/MessageCompat>
/// java: androidx.core.os.MessageCompat
pub struct MessageCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MessageCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MessageCompat with fn from_jobject(obj) {
  MessageCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for MessageCompat with fn static_class_name() {
  Some(b"androidx/core/os/MessageCompat")
}

///|
pub impl Eq for MessageCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MessageCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MessageCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MessageCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MessageCompat with Eq::{equal, not_equal}

///|
pub extend MessageCompat with Hash::{hash_combine, hash}

///|
pub extend MessageCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for MessageCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MessageCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MessageCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsMessageCompat {
  fn as_message_compat(Self) -> MessageCompat
}

///|
pub impl IsMessageCompat for MessageCompat with fn as_message_compat(self) {
  self
}

///|
pub extend MessageCompat with IsMessageCompat::{as_message_compat}

///|
pub impl @JavaLang.IsObject for MessageCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MessageCompat with @JavaLang.IsObject::{as_object}

///|
let m_message_compat__is_asynchronous : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/MessageCompat", b"isAsynchronous", b"(Landroid/os/Message;)Z",
  true,
)

///|
/// Returns true if the message is asynchronous, meaning that it is not subject to `Looper` synchronization barriers.
/// Docs: <https://developer.android.com/reference/androidx/core/os/MessageCompat#isAsynchronous(android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] MessageCompat::is_asynchronous(
  message : T,
) -> Bool {
  let value = m_message_compat__is_asynchronous.invoke_static_bool_obj(
    message.as_message().as_jobject(),
  )
  value
}

///|
let m_message_compat__set_asynchronous : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/MessageCompat", b"setAsynchronous", b"(Landroid/os/Message;Z)V",
  true,
)

///|
/// Sets whether the message is asynchronous, meaning that it is not subject to `Looper` synchronization barriers.
/// Docs: <https://developer.android.com/reference/androidx/core/os/MessageCompat#setAsynchronous(android.os.Message,%20boolean)>
pub fn[T : @AndroidOs.IsMessage] MessageCompat::set_asynchronous(
  message : T,
  async_ : Bool,
) -> Unit {
  let args = m_message_compat__set_asynchronous.borrow_args(2)
  let held0 = message.as_message().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, async_)
  m_message_compat__set_asynchronous.invoke_static_void(args)
  m_message_compat__set_asynchronous.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] MessageCompat::cast(
  obj : T,
) -> MessageCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
