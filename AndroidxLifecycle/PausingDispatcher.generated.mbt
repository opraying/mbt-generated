///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/PausingDispatcher>
/// java: androidx.lifecycle.PausingDispatcher
pub struct PausingDispatcher(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PausingDispatcher with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PausingDispatcher with fn from_jobject(obj) {
  PausingDispatcher(obj)
}

///|
pub impl @JniRuntime.JavaObject for PausingDispatcher with fn static_class_name() {
  Some(b"androidx/lifecycle/PausingDispatcher")
}

///|
pub impl Eq for PausingDispatcher with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PausingDispatcher with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PausingDispatcher with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PausingDispatcher with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PausingDispatcher with Eq::{equal, not_equal}

///|
pub extend PausingDispatcher with Hash::{hash_combine, hash}

///|
pub extend PausingDispatcher with Show::{output, to_string}

///|
pub impl @debug.Debug for PausingDispatcher with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PausingDispatcher",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PausingDispatcher with @debug.Debug::{to_repr}

///|
pub(open) trait IsPausingDispatcher {
  fn as_pausing_dispatcher(Self) -> PausingDispatcher
}

///|
pub impl IsPausingDispatcher for PausingDispatcher with fn as_pausing_dispatcher(
  self,
) {
  self
}

///|
pub extend PausingDispatcher with IsPausingDispatcher::{as_pausing_dispatcher}

///|
pub impl @JavaLang.IsObject for PausingDispatcher with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PausingDispatcher with @JavaLang.IsObject::{as_object}

///|
pub impl @KotlinCoroutines.IsAbstractCoroutineContextElement for PausingDispatcher with fn as_abstract_coroutine_context_element(
  self,
) {
  @KotlinCoroutines.AbstractCoroutineContextElement::from_jobject(self.0)
}

///|
pub extend PausingDispatcher with @KotlinCoroutines.IsAbstractCoroutineContextElement::{
  as_abstract_coroutine_context_element,
}

///|
pub impl @KotlinCoroutines.IsContinuationInterceptor for PausingDispatcher with fn as_continuation_interceptor(
  self,
) {
  @KotlinCoroutines.ContinuationInterceptor::from_jobject(self.0)
}

///|
pub extend PausingDispatcher with @KotlinCoroutines.IsContinuationInterceptor::{
  as_continuation_interceptor,
}

///|
pub impl @KotlinCoroutines.IsCoroutineContext for PausingDispatcher with fn as_coroutine_context(
  self,
) {
  @KotlinCoroutines.CoroutineContext::from_jobject(self.0)
}

///|
pub extend PausingDispatcher with @KotlinCoroutines.IsCoroutineContext::{
  as_coroutine_context,
}

///|
pub impl @KotlinCoroutines.IsCoroutineContext_Element for PausingDispatcher with fn as_coroutine_context_element(
  self,
) {
  @KotlinCoroutines.CoroutineContext_Element::from_jobject(self.0)
}

///|
pub extend PausingDispatcher with @KotlinCoroutines.IsCoroutineContext_Element::{
  as_coroutine_context_element,
}

///|
pub impl @KotlinxCoroutines.IsCoroutineDispatcher for PausingDispatcher with fn as_coroutine_dispatcher(
  self,
) {
  @KotlinxCoroutines.CoroutineDispatcher::from_jobject(self.0)
}

///|
pub extend PausingDispatcher with @KotlinxCoroutines.IsCoroutineDispatcher::{
  as_coroutine_dispatcher,
}

///|
let f_pausing_dispatcher__dispatch_queue : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/lifecycle/PausingDispatcher", b"dispatchQueue", b"Landroidx/lifecycle/DispatchQueue;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/PausingDispatcher#dispatchQueue>
pub fn PausingDispatcher::get_dispatch_queue(
  self : PausingDispatcher,
) -> DispatchQueue {
  match f_pausing_dispatcher__dispatch_queue.get_obj(self.0) {
    None => {
      @JniRuntime.abort_null()
      DispatchQueue::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DispatchQueue::from_jobject(obj)
  }
}

///|
let m_pausing_dispatcher__dispatch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/PausingDispatcher", b"dispatch", b"(Lkotlin/coroutines/CoroutineContext;Ljava/lang/Runnable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/PausingDispatcher#dispatch(kotlin.coroutines.CoroutineContext,%20java.lang.Runnable)>
pub fn[T0 : @KotlinCoroutines.IsCoroutineContext, T1 : @JavaLang.IsRunnable] PausingDispatcher::dispatch(
  self : PausingDispatcher,
  context : T0,
  block : T1,
) -> Unit {
  m_pausing_dispatcher__dispatch.invoke_void_obj_obj(
    self.0,
    context.as_coroutine_context().as_jobject(),
    block.as_runnable().as_jobject(),
  )
}

///|
let m_pausing_dispatcher__is_dispatch_needed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/PausingDispatcher", b"isDispatchNeeded", b"(Lkotlin/coroutines/CoroutineContext;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/PausingDispatcher#isDispatchNeeded(kotlin.coroutines.CoroutineContext)>
pub fn[T : @KotlinCoroutines.IsCoroutineContext] PausingDispatcher::is_dispatch_needed(
  self : PausingDispatcher,
  context : T,
) -> Bool {
  let value = m_pausing_dispatcher__is_dispatch_needed.invoke_bool_obj(
    self.0,
    context.as_coroutine_context().as_jobject(),
  )
  value
}

///|
let m_pausing_dispatcher__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/PausingDispatcher", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/PausingDispatcher#PausingDispatcher()>
pub fn PausingDispatcher::new() -> PausingDispatcher {
  let made = m_pausing_dispatcher__new.invoke_new_0()
  match made {
    Some(obj) => PausingDispatcher::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PausingDispatcher::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PausingDispatcher::cast(
  obj : T,
) -> PausingDispatcher? {
  @JniRuntime.cast(obj.as_jobject())
}
