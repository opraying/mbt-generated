/// A listener which is invoked when file descriptor related events occur.
/// Docs: <https://developer.android.com/reference/android/os/MessageQueue.OnFileDescriptorEventListener>
/// java: android.os.MessageQueue$OnFileDescriptorEventListener
pub struct MessageQueue_OnFileDescriptorEventListener(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for MessageQueue_OnFileDescriptorEventListener with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for MessageQueue_OnFileDescriptorEventListener with from_jobject(obj) {
  MessageQueue_OnFileDescriptorEventListener(obj)
}

pub impl @JniRuntime.JavaObject for MessageQueue_OnFileDescriptorEventListener with static_class_name() {
  Some(b"android/os/MessageQueue$OnFileDescriptorEventListener")
}

pub impl Eq for MessageQueue_OnFileDescriptorEventListener with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for MessageQueue_OnFileDescriptorEventListener with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for MessageQueue_OnFileDescriptorEventListener with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend MessageQueue_OnFileDescriptorEventListener with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend MessageQueue_OnFileDescriptorEventListener with Eq::{equal, not_equal}

pub extend MessageQueue_OnFileDescriptorEventListener with Hash::{hash_combine, hash}

pub extend MessageQueue_OnFileDescriptorEventListener with Show::{output, to_string}

pub impl @debug.Debug for MessageQueue_OnFileDescriptorEventListener with to_repr(self) {
  @debug.Repr::opaque_("MessageQueue_OnFileDescriptorEventListener", @debug.Repr::literal(self.0.to_string()))
}

pub extend MessageQueue_OnFileDescriptorEventListener with @debug.Debug::{to_repr}

pub(open) trait IsMessageQueue_OnFileDescriptorEventListener {
  as_message_queue_on_file_descriptor_event_listener(Self) -> MessageQueue_OnFileDescriptorEventListener
}

pub impl IsMessageQueue_OnFileDescriptorEventListener for MessageQueue_OnFileDescriptorEventListener with as_message_queue_on_file_descriptor_event_listener(self) {
  self
}

pub extend MessageQueue_OnFileDescriptorEventListener with IsMessageQueue_OnFileDescriptorEventListener::{as_message_queue_on_file_descriptor_event_listener}

pub impl @JavaLang.IsObject for MessageQueue_OnFileDescriptorEventListener with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend MessageQueue_OnFileDescriptorEventListener with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/android/os/MessageQueue.OnFileDescriptorEventListener#EVENT_ERROR>
pub const MessageQueue_OnFileDescriptorEventListener_EVENT_ERROR : Int = 4

/// Docs: <https://developer.android.com/reference/android/os/MessageQueue.OnFileDescriptorEventListener#EVENT_INPUT>
pub const MessageQueue_OnFileDescriptorEventListener_EVENT_INPUT : Int = 1

/// Docs: <https://developer.android.com/reference/android/os/MessageQueue.OnFileDescriptorEventListener#EVENT_OUTPUT>
pub const MessageQueue_OnFileDescriptorEventListener_EVENT_OUTPUT : Int = 2

let m_message_queue_on_file_descriptor_event_listener__on_file_descriptor_events : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/MessageQueue$OnFileDescriptorEventListener", b"onFileDescriptorEvents", b"(Ljava/io/FileDescriptor;I)I", false)
/// Called when a file descriptor receives events.
/// Docs: <https://developer.android.com/reference/android/os/MessageQueue.OnFileDescriptorEventListener#onFileDescriptorEvents(java.io.FileDescriptor,%20int)>
pub fn[T : @JavaIo.IsFileDescriptor] MessageQueue_OnFileDescriptorEventListener::on_file_descriptor_events(self : MessageQueue_OnFileDescriptorEventListener, fd : T, events : Int) -> Int {
  let args = m_message_queue_on_file_descriptor_event_listener__on_file_descriptor_events.borrow_args(2)
  let held0 = fd.as_file_descriptor().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, events)
  let value = m_message_queue_on_file_descriptor_event_listener__on_file_descriptor_events.invoke_i32(self.0, args)
  m_message_queue_on_file_descriptor_event_listener__on_file_descriptor_events.release_args()
  @JniRuntime.keepalive(held0)
  value
}

pub fn[T : @JniRuntime.JavaObject] MessageQueue_OnFileDescriptorEventListener::cast(obj : T) -> MessageQueue_OnFileDescriptorEventListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.os.MessageQueue$OnFileDescriptorEventListener.onFileDescriptorEvents`.
pub fn MessageQueue_OnFileDescriptorEventListener::implement(on_file_descriptor_events : (@JavaIo.FileDescriptor, Int) -> Int raise?) -> MessageQueue_OnFileDescriptorEventListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/os/MessageQueue$OnFileDescriptorEventListener"], (__sig, __args) => {
    if __sig == "onFileDescriptorEvents(Ljava/io/FileDescriptor;I)I" && __args.length() >= 2 {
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
  })
  MessageQueue_OnFileDescriptorEventListener::from_jobject(__proxy)
}

