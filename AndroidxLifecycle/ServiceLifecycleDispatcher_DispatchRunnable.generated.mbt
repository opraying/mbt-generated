///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ServiceLifecycleDispatcher.DispatchRunnable>
/// java: androidx.lifecycle.ServiceLifecycleDispatcher$DispatchRunnable
pub struct ServiceLifecycleDispatcher_DispatchRunnable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ServiceLifecycleDispatcher_DispatchRunnable with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ServiceLifecycleDispatcher_DispatchRunnable with fn from_jobject(
  obj,
) {
  ServiceLifecycleDispatcher_DispatchRunnable(obj)
}

///|
pub impl @JniRuntime.JavaObject for ServiceLifecycleDispatcher_DispatchRunnable with fn static_class_name() {
  Some(b"androidx/lifecycle/ServiceLifecycleDispatcher$DispatchRunnable")
}

///|
pub impl Eq for ServiceLifecycleDispatcher_DispatchRunnable with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ServiceLifecycleDispatcher_DispatchRunnable with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ServiceLifecycleDispatcher_DispatchRunnable with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ServiceLifecycleDispatcher_DispatchRunnable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ServiceLifecycleDispatcher_DispatchRunnable with Eq::{
  equal,
  not_equal,
}

///|
pub extend ServiceLifecycleDispatcher_DispatchRunnable with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ServiceLifecycleDispatcher_DispatchRunnable with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ServiceLifecycleDispatcher_DispatchRunnable with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ServiceLifecycleDispatcher_DispatchRunnable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ServiceLifecycleDispatcher_DispatchRunnable with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsServiceLifecycleDispatcher_DispatchRunnable {
  fn as_service_lifecycle_dispatcher_dispatch_runnable(Self) -> ServiceLifecycleDispatcher_DispatchRunnable
}

///|
pub impl IsServiceLifecycleDispatcher_DispatchRunnable for ServiceLifecycleDispatcher_DispatchRunnable with fn as_service_lifecycle_dispatcher_dispatch_runnable(
  self,
) {
  self
}

///|
pub extend ServiceLifecycleDispatcher_DispatchRunnable with IsServiceLifecycleDispatcher_DispatchRunnable::{
  as_service_lifecycle_dispatcher_dispatch_runnable,
}

///|
pub impl @JavaLang.IsObject for ServiceLifecycleDispatcher_DispatchRunnable with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ServiceLifecycleDispatcher_DispatchRunnable with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLang.IsRunnable for ServiceLifecycleDispatcher_DispatchRunnable with fn as_runnable(
  self,
) {
  @JavaLang.Runnable::from_jobject(self.0)
}

///|
pub extend ServiceLifecycleDispatcher_DispatchRunnable with @JavaLang.IsRunnable::{
  as_runnable,
}

///|
let m_service_lifecycle_dispatcher_dispatch_runnable__event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ServiceLifecycleDispatcher$DispatchRunnable", b"getEvent",
  b"()Landroidx/lifecycle/Lifecycle$Event;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ServiceLifecycleDispatcher.DispatchRunnable#getEvent()>
pub fn ServiceLifecycleDispatcher_DispatchRunnable::event(
  self : ServiceLifecycleDispatcher_DispatchRunnable,
) -> Lifecycle_Event {
  let value = m_service_lifecycle_dispatcher_dispatch_runnable__event.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Lifecycle_Event::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Lifecycle_Event::from_jobject(obj)
  }
}

///|
let m_service_lifecycle_dispatcher_dispatch_runnable__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ServiceLifecycleDispatcher$DispatchRunnable", b"<init>", b"(Landroidx/lifecycle/LifecycleRegistry;Landroidx/lifecycle/Lifecycle$Event;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ServiceLifecycleDispatcher.DispatchRunnable#DispatchRunnable(androidx.lifecycle.LifecycleRegistry,%20androidx.lifecycle.Lifecycle.Event)>
pub fn[T0 : IsLifecycleRegistry, T1 : IsLifecycle_Event] ServiceLifecycleDispatcher_DispatchRunnable::new(
  registry : T0,
  event : T1,
) -> ServiceLifecycleDispatcher_DispatchRunnable {
  let args = m_service_lifecycle_dispatcher_dispatch_runnable__new.borrow_args(
    2,
  )
  let held0 = registry.as_lifecycle_registry().as_jobject()
  args.set_obj(0, held0)
  let held1 = event.as_lifecycle_event().as_jobject()
  args.set_obj(1, held1)
  let made = m_service_lifecycle_dispatcher_dispatch_runnable__new.invoke_new(
    args,
  )
  m_service_lifecycle_dispatcher_dispatch_runnable__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ServiceLifecycleDispatcher_DispatchRunnable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ServiceLifecycleDispatcher_DispatchRunnable::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_service_lifecycle_dispatcher_dispatch_runnable__run : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ServiceLifecycleDispatcher$DispatchRunnable", b"run", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ServiceLifecycleDispatcher.DispatchRunnable#run()>
pub fn ServiceLifecycleDispatcher_DispatchRunnable::run(
  self : ServiceLifecycleDispatcher_DispatchRunnable,
) -> Unit {
  m_service_lifecycle_dispatcher_dispatch_runnable__run.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] ServiceLifecycleDispatcher_DispatchRunnable::cast(
  obj : T,
) -> ServiceLifecycleDispatcher_DispatchRunnable? {
  @JniRuntime.cast(obj.as_jobject())
}
