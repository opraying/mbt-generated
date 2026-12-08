///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleCoroutineScopeImpl>
/// java: androidx.lifecycle.LifecycleCoroutineScopeImpl
pub struct LifecycleCoroutineScopeImpl(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LifecycleCoroutineScopeImpl with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LifecycleCoroutineScopeImpl with fn from_jobject(
  obj,
) {
  LifecycleCoroutineScopeImpl(obj)
}

///|
pub impl @JniRuntime.JavaObject for LifecycleCoroutineScopeImpl with fn static_class_name() {
  Some(b"androidx/lifecycle/LifecycleCoroutineScopeImpl")
}

///|
pub impl Eq for LifecycleCoroutineScopeImpl with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LifecycleCoroutineScopeImpl with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LifecycleCoroutineScopeImpl with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LifecycleCoroutineScopeImpl with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LifecycleCoroutineScopeImpl with Eq::{equal, not_equal}

///|
pub extend LifecycleCoroutineScopeImpl with Hash::{hash_combine, hash}

///|
pub extend LifecycleCoroutineScopeImpl with Show::{output, to_string}

///|
pub impl @debug.Debug for LifecycleCoroutineScopeImpl with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LifecycleCoroutineScopeImpl",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LifecycleCoroutineScopeImpl with @debug.Debug::{to_repr}

///|
pub(open) trait IsLifecycleCoroutineScopeImpl {
  fn as_lifecycle_coroutine_scope_impl(Self) -> LifecycleCoroutineScopeImpl
}

///|
pub impl IsLifecycleCoroutineScopeImpl for LifecycleCoroutineScopeImpl with fn as_lifecycle_coroutine_scope_impl(
  self,
) {
  self
}

///|
pub extend LifecycleCoroutineScopeImpl with IsLifecycleCoroutineScopeImpl::{
  as_lifecycle_coroutine_scope_impl,
}

///|
pub impl IsLifecycleCoroutineScope for LifecycleCoroutineScopeImpl with fn as_lifecycle_coroutine_scope(
  self,
) {
  LifecycleCoroutineScope::from_jobject(self.0)
}

///|
pub extend LifecycleCoroutineScopeImpl with IsLifecycleCoroutineScope::{
  as_lifecycle_coroutine_scope,
}

///|
pub impl IsLifecycleEventObserver for LifecycleCoroutineScopeImpl with fn as_lifecycle_event_observer(
  self,
) {
  LifecycleEventObserver::from_jobject(self.0)
}

///|
pub extend LifecycleCoroutineScopeImpl with IsLifecycleEventObserver::{
  as_lifecycle_event_observer,
}

///|
pub impl IsLifecycleObserver for LifecycleCoroutineScopeImpl with fn as_lifecycle_observer(
  self,
) {
  LifecycleObserver::from_jobject(self.0)
}

///|
pub extend LifecycleCoroutineScopeImpl with IsLifecycleObserver::{
  as_lifecycle_observer,
}

///|
pub impl @JavaLang.IsObject for LifecycleCoroutineScopeImpl with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LifecycleCoroutineScopeImpl with @JavaLang.IsObject::{as_object}

///|
pub impl @KotlinxCoroutines.IsCoroutineScope for LifecycleCoroutineScopeImpl with fn as_coroutine_scope(
  self,
) {
  @KotlinxCoroutines.CoroutineScope::from_jobject(self.0)
}

///|
pub extend LifecycleCoroutineScopeImpl with @KotlinxCoroutines.IsCoroutineScope::{
  as_coroutine_scope,
}

///|
let m_lifecycle_coroutine_scope_impl__coroutine_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LifecycleCoroutineScopeImpl", b"getCoroutineContext", b"()Lkotlin/coroutines/CoroutineContext;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleCoroutineScopeImpl#getCoroutineContext()>
pub fn LifecycleCoroutineScopeImpl::coroutine_context(
  self : LifecycleCoroutineScopeImpl,
) -> @KotlinCoroutines.CoroutineContext {
  let value = m_lifecycle_coroutine_scope_impl__coroutine_context.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinCoroutines.CoroutineContext::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @KotlinCoroutines.CoroutineContext::from_jobject(obj)
  }
}

///|
let m_lifecycle_coroutine_scope_impl__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LifecycleCoroutineScopeImpl", b"<init>", b"(Landroidx/lifecycle/Lifecycle;Lkotlin/coroutines/CoroutineContext;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleCoroutineScopeImpl#LifecycleCoroutineScopeImpl(androidx.lifecycle.Lifecycle,%20kotlin.coroutines.CoroutineContext)>
pub fn[T0 : IsLifecycle, T1 : @KotlinCoroutines.IsCoroutineContext] LifecycleCoroutineScopeImpl::new(
  lifecycle : T0,
  coroutine_context : T1,
) -> LifecycleCoroutineScopeImpl {
  let args = m_lifecycle_coroutine_scope_impl__new.borrow_args(2)
  let held0 = lifecycle.as_lifecycle().as_jobject()
  args.set_obj(0, held0)
  let held1 = coroutine_context.as_coroutine_context().as_jobject()
  args.set_obj(1, held1)
  let made = m_lifecycle_coroutine_scope_impl__new.invoke_new(args)
  m_lifecycle_coroutine_scope_impl__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => LifecycleCoroutineScopeImpl::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LifecycleCoroutineScopeImpl::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_lifecycle_coroutine_scope_impl__on_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LifecycleCoroutineScopeImpl", b"onStateChanged", b"(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Lifecycle$Event;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleCoroutineScopeImpl#onStateChanged(androidx.lifecycle.LifecycleOwner,%20androidx.lifecycle.Lifecycle.Event)>
pub fn[T0 : IsLifecycleOwner, T1 : IsLifecycle_Event] LifecycleCoroutineScopeImpl::on_state_changed(
  self : LifecycleCoroutineScopeImpl,
  source : T0,
  event : T1,
) -> Unit {
  m_lifecycle_coroutine_scope_impl__on_state_changed.invoke_void_obj_obj(
    self.0,
    source.as_lifecycle_owner().as_jobject(),
    event.as_lifecycle_event().as_jobject(),
  )
}

///|
let m_lifecycle_coroutine_scope_impl__register : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LifecycleCoroutineScopeImpl", b"register", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleCoroutineScopeImpl#register()>
pub fn LifecycleCoroutineScopeImpl::register(
  self : LifecycleCoroutineScopeImpl,
) -> Unit {
  m_lifecycle_coroutine_scope_impl__register.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] LifecycleCoroutineScopeImpl::cast(
  obj : T,
) -> LifecycleCoroutineScopeImpl? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (Lkotlin/jvm/functions/Function2<-Lkotlinx/coroutines/CoroutineScope;-Lkotlin/coroutines/Continuation<-Lkotlin/Unit;>;+Ljava/lang/Object;>;)Lkotlinx/coroutines/Job;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleCoroutineScope#launchWhenCreated(kotlin.jvm.functions.Function2)>
pub fn[T : @KotlinJvmFunctions.IsFunction2] LifecycleCoroutineScopeImpl::launch_when_created(
  self : LifecycleCoroutineScopeImpl,
  block : T,
) -> @KotlinxCoroutines.Job {
  self.as_lifecycle_coroutine_scope().launch_when_created(block)
}

///|
/// signature: (Lkotlin/jvm/functions/Function2<-Lkotlinx/coroutines/CoroutineScope;-Lkotlin/coroutines/Continuation<-Lkotlin/Unit;>;+Ljava/lang/Object;>;)Lkotlinx/coroutines/Job;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleCoroutineScope#launchWhenStarted(kotlin.jvm.functions.Function2)>
pub fn[T : @KotlinJvmFunctions.IsFunction2] LifecycleCoroutineScopeImpl::launch_when_started(
  self : LifecycleCoroutineScopeImpl,
  block : T,
) -> @KotlinxCoroutines.Job {
  self.as_lifecycle_coroutine_scope().launch_when_started(block)
}

///|
/// signature: (Lkotlin/jvm/functions/Function2<-Lkotlinx/coroutines/CoroutineScope;-Lkotlin/coroutines/Continuation<-Lkotlin/Unit;>;+Ljava/lang/Object;>;)Lkotlinx/coroutines/Job;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleCoroutineScope#launchWhenResumed(kotlin.jvm.functions.Function2)>
pub fn[T : @KotlinJvmFunctions.IsFunction2] LifecycleCoroutineScopeImpl::launch_when_resumed(
  self : LifecycleCoroutineScopeImpl,
  block : T,
) -> @KotlinxCoroutines.Job {
  self.as_lifecycle_coroutine_scope().launch_when_resumed(block)
}
