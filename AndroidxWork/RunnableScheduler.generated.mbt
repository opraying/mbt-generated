///|
/// Can be used to schedule `Runnable`s after a delay in milliseconds.
/// Docs: <https://developer.android.com/reference/androidx/work/RunnableScheduler>
/// java: androidx.work.RunnableScheduler
pub struct RunnableScheduler(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RunnableScheduler with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RunnableScheduler with fn from_jobject(obj) {
  RunnableScheduler(obj)
}

///|
pub impl @JniRuntime.JavaObject for RunnableScheduler with fn static_class_name() {
  Some(b"androidx/work/RunnableScheduler")
}

///|
pub impl Eq for RunnableScheduler with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RunnableScheduler with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RunnableScheduler with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RunnableScheduler with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RunnableScheduler with Eq::{equal, not_equal}

///|
pub extend RunnableScheduler with Hash::{hash_combine, hash}

///|
pub extend RunnableScheduler with Show::{output, to_string}

///|
pub impl @debug.Debug for RunnableScheduler with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RunnableScheduler",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RunnableScheduler with @debug.Debug::{to_repr}

///|
pub(open) trait IsRunnableScheduler {
  fn as_runnable_scheduler(Self) -> RunnableScheduler
}

///|
pub impl IsRunnableScheduler for RunnableScheduler with fn as_runnable_scheduler(
  self,
) {
  self
}

///|
pub extend RunnableScheduler with IsRunnableScheduler::{as_runnable_scheduler}

///|
pub impl @JavaLang.IsObject for RunnableScheduler with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RunnableScheduler with @JavaLang.IsObject::{as_object}

///|
let m_runnable_scheduler__cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/RunnableScheduler", b"cancel", b"(Ljava/lang/Runnable;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/RunnableScheduler#cancel(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] RunnableScheduler::cancel(
  self : RunnableScheduler,
  runnable : T,
) -> Unit {
  m_runnable_scheduler__cancel.invoke_void_obj(
    self.0,
    runnable.as_runnable().as_jobject(),
  )
}

///|
let m_runnable_scheduler__schedule_with_delay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/RunnableScheduler", b"scheduleWithDelay", b"(JLjava/lang/Runnable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/RunnableScheduler#scheduleWithDelay(long,%20java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] RunnableScheduler::schedule_with_delay(
  self : RunnableScheduler,
  delayInMillis : Int64,
  runnable : T,
) -> Unit {
  let args = m_runnable_scheduler__schedule_with_delay.borrow_args(2)
  args.set_i64(0, delayInMillis)
  let held1 = runnable.as_runnable().as_jobject()
  args.set_obj(1, held1)
  m_runnable_scheduler__schedule_with_delay.invoke_void(self.0, args)
  m_runnable_scheduler__schedule_with_delay.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] RunnableScheduler::cast(
  obj : T,
) -> RunnableScheduler? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.work.RunnableScheduler`.
pub fn RunnableScheduler::implement(
  schedule_with_delay? : (Int64, @JavaLang.Runnable?) -> Unit raise?,
  cancel? : (@JavaLang.Runnable?) -> Unit raise?,
) -> RunnableScheduler raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/work/RunnableScheduler"],
    (__sig, __args) => {
      if __sig == "scheduleWithDelay(JLjava/lang/Runnable;)V" &&
        __args.length() >= 2 {
        match schedule_with_delay {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_long(__args[0])
            let __a1 : @JavaLang.Runnable? = match __args[1] {
              None => None
              Some(obj) => Some(@JavaLang.Runnable::from_jobject(obj))
            }
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig == "cancel(Ljava/lang/Runnable;)V" && __args.length() >= 1 {
        match cancel {
          None => None
          Some(__cb) => {
            let __a0 : @JavaLang.Runnable? = match __args[0] {
              None => None
              Some(obj) => Some(@JavaLang.Runnable::from_jobject(obj))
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
  RunnableScheduler::from_jobject(__proxy)
}
