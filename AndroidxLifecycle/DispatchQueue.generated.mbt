///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/DispatchQueue>
/// java: androidx.lifecycle.DispatchQueue
pub struct DispatchQueue(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DispatchQueue with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DispatchQueue with fn from_jobject(obj) {
  DispatchQueue(obj)
}

///|
pub impl @JniRuntime.JavaObject for DispatchQueue with fn static_class_name() {
  Some(b"androidx/lifecycle/DispatchQueue")
}

///|
pub impl Eq for DispatchQueue with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DispatchQueue with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DispatchQueue with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DispatchQueue with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DispatchQueue with Eq::{equal, not_equal}

///|
pub extend DispatchQueue with Hash::{hash_combine, hash}

///|
pub extend DispatchQueue with Show::{output, to_string}

///|
pub impl @debug.Debug for DispatchQueue with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DispatchQueue",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DispatchQueue with @debug.Debug::{to_repr}

///|
pub(open) trait IsDispatchQueue {
  fn as_dispatch_queue(Self) -> DispatchQueue
}

///|
pub impl IsDispatchQueue for DispatchQueue with fn as_dispatch_queue(self) {
  self
}

///|
pub extend DispatchQueue with IsDispatchQueue::{as_dispatch_queue}

///|
pub impl @JavaLang.IsObject for DispatchQueue with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DispatchQueue with @JavaLang.IsObject::{as_object}

///|
let m_dispatch_queue__can_run : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/DispatchQueue", b"canRun", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/DispatchQueue#canRun()>
pub fn DispatchQueue::can_run(self : DispatchQueue) -> Bool {
  let value = m_dispatch_queue__can_run.invoke_bool_0(self.0)
  value
}

///|
let m_dispatch_queue__dispatch_and_enqueue : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/DispatchQueue", b"dispatchAndEnqueue", b"(Lkotlin/coroutines/CoroutineContext;Ljava/lang/Runnable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/DispatchQueue#dispatchAndEnqueue(kotlin.coroutines.CoroutineContext,%20java.lang.Runnable)>
pub fn[T0 : @KotlinCoroutines.IsCoroutineContext, T1 : @JavaLang.IsRunnable] DispatchQueue::dispatch_and_enqueue(
  self : DispatchQueue,
  context : T0,
  runnable : T1,
) -> Unit {
  m_dispatch_queue__dispatch_and_enqueue.invoke_void_obj_obj(
    self.0,
    context.as_coroutine_context().as_jobject(),
    runnable.as_runnable().as_jobject(),
  )
}

///|
let m_dispatch_queue__drain_queue : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/DispatchQueue", b"drainQueue", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/DispatchQueue#drainQueue()>
pub fn DispatchQueue::drain_queue(self : DispatchQueue) -> Unit {
  m_dispatch_queue__drain_queue.invoke_void_0(self.0)
}

///|
let m_dispatch_queue__finish : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/DispatchQueue", b"finish", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/DispatchQueue#finish()>
pub fn DispatchQueue::finish(self : DispatchQueue) -> Unit {
  m_dispatch_queue__finish.invoke_void_0(self.0)
}

///|
let m_dispatch_queue__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/DispatchQueue", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/DispatchQueue#DispatchQueue()>
pub fn DispatchQueue::new() -> DispatchQueue {
  let made = m_dispatch_queue__new.invoke_new_0()
  match made {
    Some(obj) => DispatchQueue::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DispatchQueue::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_dispatch_queue__pause : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/DispatchQueue", b"pause", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/DispatchQueue#pause()>
pub fn DispatchQueue::pause(self : DispatchQueue) -> Unit {
  m_dispatch_queue__pause.invoke_void_0(self.0)
}

///|
let m_dispatch_queue__resume_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/DispatchQueue", b"resume", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/DispatchQueue#resume()>
pub fn DispatchQueue::resume_(self : DispatchQueue) -> Unit {
  m_dispatch_queue__resume_.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] DispatchQueue::cast(
  obj : T,
) -> DispatchQueue? {
  @JniRuntime.cast(obj.as_jobject())
}
