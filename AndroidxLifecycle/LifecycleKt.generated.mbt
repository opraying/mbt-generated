///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleKt>
/// java: androidx.lifecycle.LifecycleKt
pub struct LifecycleKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LifecycleKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LifecycleKt with fn from_jobject(obj) {
  LifecycleKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for LifecycleKt with fn static_class_name() {
  Some(b"androidx/lifecycle/LifecycleKt")
}

///|
pub impl Eq for LifecycleKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LifecycleKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LifecycleKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LifecycleKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LifecycleKt with Eq::{equal, not_equal}

///|
pub extend LifecycleKt with Hash::{hash_combine, hash}

///|
pub extend LifecycleKt with Show::{output, to_string}

///|
pub impl @debug.Debug for LifecycleKt with fn to_repr(self) {
  @debug.Repr::opaque_("LifecycleKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend LifecycleKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsLifecycleKt {
  fn as_lifecycle_kt(Self) -> LifecycleKt
}

///|
pub impl IsLifecycleKt for LifecycleKt with fn as_lifecycle_kt(self) {
  self
}

///|
pub extend LifecycleKt with IsLifecycleKt::{as_lifecycle_kt}

///|
pub impl @JavaLang.IsObject for LifecycleKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LifecycleKt with @JavaLang.IsObject::{as_object}

///|
let m_lifecycle_kt__add_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LifecycleKt", b"addObserver", b"(Landroidx/lifecycle/Lifecycle;Lkotlin/jvm/functions/Function3;)Landroidx/lifecycle/LifecycleObserver;",
  true,
)

///|
/// signature: (Landroidx/lifecycle/Lifecycle;Lkotlin/jvm/functions/Function3<-Landroidx/lifecycle/LifecycleObserver;-Landroidx/lifecycle/LifecycleOwner;-Landroidx/lifecycle/Lifecycle$Event;Lkotlin/Unit;>;)Landroidx/lifecycle/LifecycleObserver;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleKt#addObserver(androidx.lifecycle.Lifecycle,%20kotlin.jvm.functions.Function3)>
pub fn[T0 : IsLifecycle, T1 : @KotlinJvmFunctions.IsFunction3] LifecycleKt::add_observer(
  receiver : T0,
  action : T1,
) -> LifecycleObserver {
  let args = m_lifecycle_kt__add_observer.borrow_args(2)
  let held0 = receiver.as_lifecycle().as_jobject()
  args.set_obj(0, held0)
  let held1 = action.as_function3().as_jobject()
  args.set_obj(1, held1)
  let value = m_lifecycle_kt__add_observer.invoke_static_obj(args)
  m_lifecycle_kt__add_observer.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      LifecycleObserver::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LifecycleObserver::from_jobject(obj)
  }
}

///|
let m_lifecycle_kt__get_coroutine_scope : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LifecycleKt", b"getCoroutineScope", b"(Landroidx/lifecycle/Lifecycle;)Landroidx/lifecycle/LifecycleCoroutineScope;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleKt#getCoroutineScope(androidx.lifecycle.Lifecycle)>
pub fn[T : IsLifecycle] LifecycleKt::get_coroutine_scope(
  receiver : T,
) -> LifecycleCoroutineScope {
  let value = m_lifecycle_kt__get_coroutine_scope.invoke_static_obj_obj(
    receiver.as_lifecycle().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LifecycleCoroutineScope::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LifecycleCoroutineScope::from_jobject(obj)
  }
}

///|
let m_lifecycle_kt__get_event_flow : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LifecycleKt", b"getEventFlow", b"(Landroidx/lifecycle/Lifecycle;)Lkotlinx/coroutines/flow/Flow;",
  true,
)

///|
/// signature: (Landroidx/lifecycle/Lifecycle;)Lkotlinx/coroutines/flow/Flow<Landroidx/lifecycle/Lifecycle$Event;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleKt#getEventFlow(androidx.lifecycle.Lifecycle)>
pub fn[T : IsLifecycle] LifecycleKt::get_event_flow(
  receiver : T,
) -> @KotlinxCoroutinesFlow.Flow[Lifecycle_Event] {
  let value = m_lifecycle_kt__get_event_flow.invoke_static_obj_obj(
    receiver.as_lifecycle().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinxCoroutinesFlow.Flow::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinxCoroutinesFlow.Flow::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LifecycleKt::cast(obj : T) -> LifecycleKt? {
  @JniRuntime.cast(obj.as_jobject())
}
