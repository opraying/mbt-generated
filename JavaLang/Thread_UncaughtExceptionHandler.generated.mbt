/// Interface for handlers invoked when a `Thread` abruptly terminates due to an uncaught exception.
/// Docs: <https://developer.android.com/reference/java/lang/Thread.UncaughtExceptionHandler>
/// java: java.lang.Thread$UncaughtExceptionHandler
pub struct Thread_UncaughtExceptionHandler(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Thread_UncaughtExceptionHandler with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Thread_UncaughtExceptionHandler with from_jobject(obj) {
  Thread_UncaughtExceptionHandler(obj)
}

pub impl @JniRuntime.JavaObject for Thread_UncaughtExceptionHandler with static_class_name() {
  Some(b"java/lang/Thread$UncaughtExceptionHandler")
}

pub impl Eq for Thread_UncaughtExceptionHandler with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Thread_UncaughtExceptionHandler with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Thread_UncaughtExceptionHandler with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Thread_UncaughtExceptionHandler with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Thread_UncaughtExceptionHandler with Eq::{equal, not_equal}

pub extend Thread_UncaughtExceptionHandler with Hash::{hash_combine, hash}

pub extend Thread_UncaughtExceptionHandler with Show::{output, to_string}

pub impl @debug.Debug for Thread_UncaughtExceptionHandler with to_repr(self) {
  @debug.Repr::opaque_("Thread_UncaughtExceptionHandler", @debug.Repr::literal(self.0.to_string()))
}

pub extend Thread_UncaughtExceptionHandler with @debug.Debug::{to_repr}

pub(open) trait IsThread_UncaughtExceptionHandler {
  as_thread_uncaught_exception_handler(Self) -> Thread_UncaughtExceptionHandler
}

pub impl IsThread_UncaughtExceptionHandler for Thread_UncaughtExceptionHandler with as_thread_uncaught_exception_handler(self) {
  self
}

pub extend Thread_UncaughtExceptionHandler with IsThread_UncaughtExceptionHandler::{as_thread_uncaught_exception_handler}

pub impl IsObject for Thread_UncaughtExceptionHandler with as_object(self) {
  Object::from_jobject(self.0)
}

pub extend Thread_UncaughtExceptionHandler with IsObject::{as_object}

let m_thread_uncaught_exception_handler__uncaught_exception : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/lang/Thread$UncaughtExceptionHandler", b"uncaughtException", b"(Ljava/lang/Thread;Ljava/lang/Throwable;)V", false)
/// Method invoked when the given thread terminates due to the given uncaught exception.
/// Docs: <https://developer.android.com/reference/java/lang/Thread.UncaughtExceptionHandler#uncaughtException(java.lang.Thread,%20java.lang.Throwable)>
pub fn[T0 : IsThread, T1 : IsThrowable] Thread_UncaughtExceptionHandler::uncaught_exception(self : Thread_UncaughtExceptionHandler, t : T0, e : T1) -> Unit {
  let args = m_thread_uncaught_exception_handler__uncaught_exception.borrow_args(2)
  let held0 = t.as_thread().as_jobject()
  args.set_obj(0, held0)
  let held1 = e.as_throwable().as_jobject()
  args.set_obj(1, held1)
  m_thread_uncaught_exception_handler__uncaught_exception.invoke_void(self.0, args)
  m_thread_uncaught_exception_handler__uncaught_exception.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

pub fn[T : @JniRuntime.JavaObject] Thread_UncaughtExceptionHandler::cast(obj : T) -> Thread_UncaughtExceptionHandler? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.lang.Thread$UncaughtExceptionHandler.uncaughtException`.
pub fn Thread_UncaughtExceptionHandler::implement(uncaught_exception : (Thread, Throwable) -> Unit raise?) -> Thread_UncaughtExceptionHandler raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/lang/Thread$UncaughtExceptionHandler"], (__sig, __args) => {
    if __sig == "uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V" && __args.length() >= 2 {
      let __a0 : Thread = match __args[0] {
        None => {
          @JniRuntime.abort_null()
          Thread::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => Thread::from_jobject(obj)
      }
      let __a1 : Throwable = match __args[1] {
        None => {
          @JniRuntime.abort_null()
          Throwable::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => Throwable::from_jobject(obj)
      }
      uncaught_exception(__a0, __a1)
      None
    } else {
      None
    }
  })
  Thread_UncaughtExceptionHandler::from_jobject(__proxy)
}

