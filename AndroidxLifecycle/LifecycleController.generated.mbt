///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleController>
/// java: androidx.lifecycle.LifecycleController
pub struct LifecycleController(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LifecycleController with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LifecycleController with fn from_jobject(
  obj,
) {
  LifecycleController(obj)
}

///|
pub impl @JniRuntime.JavaObject for LifecycleController with fn static_class_name() {
  Some(b"androidx/lifecycle/LifecycleController")
}

///|
pub impl Eq for LifecycleController with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LifecycleController with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LifecycleController with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LifecycleController with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LifecycleController with Eq::{equal, not_equal}

///|
pub extend LifecycleController with Hash::{hash_combine, hash}

///|
pub extend LifecycleController with Show::{output, to_string}

///|
pub impl @debug.Debug for LifecycleController with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LifecycleController",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LifecycleController with @debug.Debug::{to_repr}

///|
pub(open) trait IsLifecycleController {
  fn as_lifecycle_controller(Self) -> LifecycleController
}

///|
pub impl IsLifecycleController for LifecycleController with fn as_lifecycle_controller(
  self,
) {
  self
}

///|
pub extend LifecycleController with IsLifecycleController::{
  as_lifecycle_controller,
}

///|
pub impl @JavaLang.IsObject for LifecycleController with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LifecycleController with @JavaLang.IsObject::{as_object}

///|
let m_lifecycle_controller__finish : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LifecycleController", b"finish", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleController#finish()>
pub fn LifecycleController::finish(self : LifecycleController) -> Unit {
  m_lifecycle_controller__finish.invoke_void_0(self.0)
}

///|
let m_lifecycle_controller__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LifecycleController", b"<init>", b"(Landroidx/lifecycle/Lifecycle;Landroidx/lifecycle/Lifecycle$State;Landroidx/lifecycle/DispatchQueue;Lkotlinx/coroutines/Job;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleController#LifecycleController(androidx.lifecycle.Lifecycle,%20androidx.lifecycle.Lifecycle.State,%20androidx.lifecycle.DispatchQueue,%20kotlinx.coroutines.Job)>
pub fn[
  T0 : IsLifecycle,
  T1 : IsLifecycle_State,
  T2 : IsDispatchQueue,
  T3 : @KotlinxCoroutines.IsJob,
] LifecycleController::new(
  lifecycle : T0,
  min_state : T1,
  dispatch_queue : T2,
  parent_job : T3,
) -> LifecycleController {
  let args = m_lifecycle_controller__new.borrow_args(4)
  let held0 = lifecycle.as_lifecycle().as_jobject()
  args.set_obj(0, held0)
  let held1 = min_state.as_lifecycle_state().as_jobject()
  args.set_obj(1, held1)
  let held2 = dispatch_queue.as_dispatch_queue().as_jobject()
  args.set_obj(2, held2)
  let held3 = parent_job.as_job().as_jobject()
  args.set_obj(3, held3)
  let made = m_lifecycle_controller__new.invoke_new(args)
  m_lifecycle_controller__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => LifecycleController::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LifecycleController::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LifecycleController::cast(
  obj : T,
) -> LifecycleController? {
  @JniRuntime.cast(obj.as_jobject())
}
