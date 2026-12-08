///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/CancellableUniqueTask>
/// java: androidx.wear.watchface.CancellableUniqueTask
pub struct CancellableUniqueTask(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CancellableUniqueTask with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CancellableUniqueTask with fn from_jobject(
  obj,
) {
  CancellableUniqueTask(obj)
}

///|
pub impl @JniRuntime.JavaObject for CancellableUniqueTask with fn static_class_name() {
  Some(b"androidx/wear/watchface/CancellableUniqueTask")
}

///|
pub impl Eq for CancellableUniqueTask with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CancellableUniqueTask with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CancellableUniqueTask with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CancellableUniqueTask with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CancellableUniqueTask with Eq::{equal, not_equal}

///|
pub extend CancellableUniqueTask with Hash::{hash_combine, hash}

///|
pub extend CancellableUniqueTask with Show::{output, to_string}

///|
pub impl @debug.Debug for CancellableUniqueTask with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CancellableUniqueTask",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CancellableUniqueTask with @debug.Debug::{to_repr}

///|
pub(open) trait IsCancellableUniqueTask {
  fn as_cancellable_unique_task(Self) -> CancellableUniqueTask
}

///|
pub impl IsCancellableUniqueTask for CancellableUniqueTask with fn as_cancellable_unique_task(
  self,
) {
  self
}

///|
pub extend CancellableUniqueTask with IsCancellableUniqueTask::{
  as_cancellable_unique_task,
}

///|
pub impl @JavaLang.IsObject for CancellableUniqueTask with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CancellableUniqueTask with @JavaLang.IsObject::{as_object}

///|
let m_cancellable_unique_task__cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/CancellableUniqueTask", b"cancel", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/CancellableUniqueTask#cancel()>
pub fn CancellableUniqueTask::cancel(self : CancellableUniqueTask) -> Unit {
  m_cancellable_unique_task__cancel.invoke_void_0(self.0)
}

///|
let m_cancellable_unique_task__is_pending : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/CancellableUniqueTask", b"isPending", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/CancellableUniqueTask#isPending()>
pub fn CancellableUniqueTask::is_pending(self : CancellableUniqueTask) -> Bool {
  let value = m_cancellable_unique_task__is_pending.invoke_bool_0(self.0)
  value
}

///|
let m_cancellable_unique_task__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/CancellableUniqueTask", b"<init>", b"(Landroid/os/Handler;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/CancellableUniqueTask#CancellableUniqueTask(android.os.Handler)>
pub fn[T : @AndroidOs.IsHandler] CancellableUniqueTask::new(
  handler : T,
) -> CancellableUniqueTask {
  let made = m_cancellable_unique_task__new.invoke_new_obj(
    handler.as_handler().as_jobject(),
  )
  match made {
    Some(obj) => CancellableUniqueTask::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CancellableUniqueTask::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_cancellable_unique_task__post_delayed_unique : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/CancellableUniqueTask", b"postDelayedUnique", b"(Ljava/time/Duration;Lkotlin/jvm/functions/Function0;)V",
  false,
)

///|
/// signature: (Ljava/time/Duration;Lkotlin/jvm/functions/Function0<Lkotlin/Unit;>;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/CancellableUniqueTask#postDelayedUnique(java.time.Duration,%20kotlin.jvm.functions.Function0)>
pub fn[T0 : @JavaTime.IsDuration, T1 : @KotlinJvmFunctions.IsFunction0] CancellableUniqueTask::post_delayed_unique(
  self : CancellableUniqueTask,
  delay : T0,
  task : T1,
) -> Unit {
  m_cancellable_unique_task__post_delayed_unique.invoke_void_obj_obj(
    self.0,
    delay.as_duration().as_jobject(),
    task.as_function0().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] CancellableUniqueTask::cast(
  obj : T,
) -> CancellableUniqueTask? {
  @JniRuntime.cast(obj.as_jobject())
}
