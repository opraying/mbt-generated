///|
/// Interface to receive notification of when an InputQueue is associated and dissociated with a thread.
/// Docs: <https://developer.android.com/reference/android/view/InputQueue.Callback>
/// java: android.view.InputQueue$Callback
pub struct InputQueue_Callback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InputQueue_Callback with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InputQueue_Callback with fn from_jobject(
  obj,
) {
  InputQueue_Callback(obj)
}

///|
pub impl @JniRuntime.JavaObject for InputQueue_Callback with fn static_class_name() {
  Some(b"android/view/InputQueue$Callback")
}

///|
pub impl Eq for InputQueue_Callback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InputQueue_Callback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InputQueue_Callback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InputQueue_Callback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InputQueue_Callback with Eq::{equal, not_equal}

///|
pub extend InputQueue_Callback with Hash::{hash_combine, hash}

///|
pub extend InputQueue_Callback with Show::{output, to_string}

///|
pub impl @debug.Debug for InputQueue_Callback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InputQueue_Callback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InputQueue_Callback with @debug.Debug::{to_repr}

///|
pub(open) trait IsInputQueue_Callback {
  fn as_input_queue_callback(Self) -> InputQueue_Callback
}

///|
pub impl IsInputQueue_Callback for InputQueue_Callback with fn as_input_queue_callback(
  self,
) {
  self
}

///|
pub extend InputQueue_Callback with IsInputQueue_Callback::{
  as_input_queue_callback,
}

///|
pub impl @JavaLang.IsObject for InputQueue_Callback with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InputQueue_Callback with @JavaLang.IsObject::{as_object}

///|
let m_input_queue_callback__on_input_queue_created : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputQueue$Callback", b"onInputQueueCreated", b"(Landroid/view/InputQueue;)V",
  false,
)

///|
/// Called when the given InputQueue is now associated with the thread making this call, so it can start receiving events from it.
/// Docs: <https://developer.android.com/reference/android/view/InputQueue.Callback#onInputQueueCreated(android.view.InputQueue)>
pub fn[T : IsInputQueue] InputQueue_Callback::on_input_queue_created(
  self : InputQueue_Callback,
  queue : T,
) -> Unit {
  m_input_queue_callback__on_input_queue_created.invoke_void_obj(
    self.0,
    queue.as_input_queue().as_jobject(),
  )
}

///|
let m_input_queue_callback__on_input_queue_destroyed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputQueue$Callback", b"onInputQueueDestroyed", b"(Landroid/view/InputQueue;)V",
  false,
)

///|
/// Called when the given InputQueue is no longer associated with the thread and thus not dispatching events.
/// Docs: <https://developer.android.com/reference/android/view/InputQueue.Callback#onInputQueueDestroyed(android.view.InputQueue)>
pub fn[T : IsInputQueue] InputQueue_Callback::on_input_queue_destroyed(
  self : InputQueue_Callback,
  queue : T,
) -> Unit {
  m_input_queue_callback__on_input_queue_destroyed.invoke_void_obj(
    self.0,
    queue.as_input_queue().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] InputQueue_Callback::cast(
  obj : T,
) -> InputQueue_Callback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.InputQueue$Callback`.
pub fn InputQueue_Callback::implement(
  on_input_queue_created? : (InputQueue?) -> Unit raise?,
  on_input_queue_destroyed? : (InputQueue?) -> Unit raise?,
) -> InputQueue_Callback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/InputQueue$Callback"],
    (__sig, __args) => {
      if __sig == "onInputQueueCreated(Landroid/view/InputQueue;)V" &&
        __args.length() >= 1 {
        match on_input_queue_created {
          None => None
          Some(__cb) => {
            let __a0 : InputQueue? = match __args[0] {
              None => None
              Some(obj) => Some(InputQueue::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "onInputQueueDestroyed(Landroid/view/InputQueue;)V" &&
        __args.length() >= 1 {
        match on_input_queue_destroyed {
          None => None
          Some(__cb) => {
            let __a0 : InputQueue? = match __args[0] {
              None => None
              Some(obj) => Some(InputQueue::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else {
        None
      }
    },
  )
  InputQueue_Callback::from_jobject(__proxy)
}
