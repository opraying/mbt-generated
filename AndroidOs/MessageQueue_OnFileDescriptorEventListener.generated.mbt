///|
/// A listener which is invoked when file descriptor related events occur.
/// Docs: <https://developer.android.com/reference/android/os/MessageQueue.OnFileDescriptorEventListener>
/// java: android.os.MessageQueue$OnFileDescriptorEventListener
pub struct MessageQueue_OnFileDescriptorEventListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MessageQueue_OnFileDescriptorEventListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MessageQueue_OnFileDescriptorEventListener with fn from_jobject(
  obj,
) {
  MessageQueue_OnFileDescriptorEventListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for MessageQueue_OnFileDescriptorEventListener with fn static_class_name() {
  Some(b"android/os/MessageQueue$OnFileDescriptorEventListener")
}

///|
pub impl Eq for MessageQueue_OnFileDescriptorEventListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for MessageQueue_OnFileDescriptorEventListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MessageQueue_OnFileDescriptorEventListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MessageQueue_OnFileDescriptorEventListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MessageQueue_OnFileDescriptorEventListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend MessageQueue_OnFileDescriptorEventListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend MessageQueue_OnFileDescriptorEventListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for MessageQueue_OnFileDescriptorEventListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MessageQueue_OnFileDescriptorEventListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MessageQueue_OnFileDescriptorEventListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsMessageQueue_OnFileDescriptorEventListener {
  fn as_message_queue_on_file_descriptor_event_listener(Self) -> MessageQueue_OnFileDescriptorEventListener
}

///|
pub impl IsMessageQueue_OnFileDescriptorEventListener for MessageQueue_OnFileDescriptorEventListener with fn as_message_queue_on_file_descriptor_event_listener(
  self,
) {
  self
}

///|
pub extend MessageQueue_OnFileDescriptorEventListener with IsMessageQueue_OnFileDescriptorEventListener::{
  as_message_queue_on_file_descriptor_event_listener,
}

///|
pub impl @JavaLang.IsObject for MessageQueue_OnFileDescriptorEventListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MessageQueue_OnFileDescriptorEventListener with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/os/MessageQueue.OnFileDescriptorEventListener#EVENT_ERROR>
pub const MessageQueue_OnFileDescriptorEventListener_EVENT_ERROR : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/os/MessageQueue.OnFileDescriptorEventListener#EVENT_INPUT>
pub const MessageQueue_OnFileDescriptorEventListener_EVENT_INPUT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/os/MessageQueue.OnFileDescriptorEventListener#EVENT_OUTPUT>
pub const MessageQueue_OnFileDescriptorEventListener_EVENT_OUTPUT : Int32 = 2

///|
let m_message_queue_on_file_descriptor_event_listener__on_file_descriptor_events : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/MessageQueue$OnFileDescriptorEventListener", b"onFileDescriptorEvents",
  b"(Ljava/io/FileDescriptor;I)I", false,
)

///|
/// Called when a file descriptor receives events.
/// Docs: <https://developer.android.com/reference/android/os/MessageQueue.OnFileDescriptorEventListener#onFileDescriptorEvents(java.io.FileDescriptor,%20int)>
pub fn[T : @JavaIo.IsFileDescriptor] MessageQueue_OnFileDescriptorEventListener::on_file_descriptor_events(
  self : MessageQueue_OnFileDescriptorEventListener,
  fd : T,
  events : Int32,
) -> Int32 {
  let value = m_message_queue_on_file_descriptor_event_listener__on_file_descriptor_events.invoke_i32_obj_i32(
    self.0,
    fd.as_file_descriptor().as_jobject(),
    events,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] MessageQueue_OnFileDescriptorEventListener::cast(
  obj : T,
) -> MessageQueue_OnFileDescriptorEventListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.os.MessageQueue$OnFileDescriptorEventListener.onFileDescriptorEvents`.
pub fn MessageQueue_OnFileDescriptorEventListener::implement(
  on_file_descriptor_events : (@JavaIo.FileDescriptor, Int32) -> Int32 raise?,
) -> MessageQueue_OnFileDescriptorEventListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/os/MessageQueue$OnFileDescriptorEventListener"],
    (__sig, __args) => {
      if __sig == "onFileDescriptorEvents(Ljava/io/FileDescriptor;I)I" &&
        __args.length() >= 2 {
        let __a0 : @JavaIo.FileDescriptor = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            @JavaIo.FileDescriptor::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @JavaIo.FileDescriptor::from_jobject(obj)
        }
        let __a1 = @JniRuntime.unbox_int(__args[1])
        Some(@JniRuntime.box_int(on_file_descriptor_events(__a0, __a1)))
      } else {
        None
      }
    },
  )
  MessageQueue_OnFileDescriptorEventListener::from_jobject(__proxy)
}
