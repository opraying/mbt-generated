///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleCoroutineScope>
/// java: androidx.lifecycle.LifecycleCoroutineScope
pub struct LifecycleCoroutineScope(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LifecycleCoroutineScope with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LifecycleCoroutineScope with fn from_jobject(
  obj,
) {
  LifecycleCoroutineScope(obj)
}

///|
pub impl @JniRuntime.JavaObject for LifecycleCoroutineScope with fn static_class_name() {
  Some(b"androidx/lifecycle/LifecycleCoroutineScope")
}

///|
pub impl Eq for LifecycleCoroutineScope with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LifecycleCoroutineScope with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LifecycleCoroutineScope with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LifecycleCoroutineScope with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LifecycleCoroutineScope with Eq::{equal, not_equal}

///|
pub extend LifecycleCoroutineScope with Hash::{hash_combine, hash}

///|
pub extend LifecycleCoroutineScope with Show::{output, to_string}

///|
pub impl @debug.Debug for LifecycleCoroutineScope with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LifecycleCoroutineScope",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LifecycleCoroutineScope with @debug.Debug::{to_repr}

///|
pub(open) trait IsLifecycleCoroutineScope {
  fn as_lifecycle_coroutine_scope(Self) -> LifecycleCoroutineScope
}

///|
pub impl IsLifecycleCoroutineScope for LifecycleCoroutineScope with fn as_lifecycle_coroutine_scope(
  self,
) {
  self
}

///|
pub extend LifecycleCoroutineScope with IsLifecycleCoroutineScope::{
  as_lifecycle_coroutine_scope,
}

///|
pub impl @JavaLang.IsObject for LifecycleCoroutineScope with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LifecycleCoroutineScope with @JavaLang.IsObject::{as_object}

///|
pub impl @KotlinxCoroutines.IsCoroutineScope for LifecycleCoroutineScope with fn as_coroutine_scope(
  self,
) {
  @KotlinxCoroutines.CoroutineScope::from_jobject(self.0)
}

///|
pub extend LifecycleCoroutineScope with @KotlinxCoroutines.IsCoroutineScope::{
  as_coroutine_scope,
}

///|
let m_lifecycle_coroutine_scope__launch_when_created : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LifecycleCoroutineScope", b"launchWhenCreated", b"(Lkotlin/jvm/functions/Function2;)Lkotlinx/coroutines/Job;",
  false,
)

///|
/// signature: (Lkotlin/jvm/functions/Function2<-Lkotlinx/coroutines/CoroutineScope;-Lkotlin/coroutines/Continuation<-Lkotlin/Unit;>;+Ljava/lang/Object;>;)Lkotlinx/coroutines/Job;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleCoroutineScope#launchWhenCreated(kotlin.jvm.functions.Function2)>
pub fn[T : @KotlinJvmFunctions.IsFunction2] LifecycleCoroutineScope::launch_when_created(
  self : LifecycleCoroutineScope,
  block : T,
) -> @KotlinxCoroutines.Job {
  let value = m_lifecycle_coroutine_scope__launch_when_created.invoke_obj_obj(
    self.0,
    block.as_function2().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinxCoroutines.Job::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinxCoroutines.Job::from_jobject(obj)
  }
}

///|
let m_lifecycle_coroutine_scope__launch_when_resumed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LifecycleCoroutineScope", b"launchWhenResumed", b"(Lkotlin/jvm/functions/Function2;)Lkotlinx/coroutines/Job;",
  false,
)

///|
/// signature: (Lkotlin/jvm/functions/Function2<-Lkotlinx/coroutines/CoroutineScope;-Lkotlin/coroutines/Continuation<-Lkotlin/Unit;>;+Ljava/lang/Object;>;)Lkotlinx/coroutines/Job;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleCoroutineScope#launchWhenResumed(kotlin.jvm.functions.Function2)>
pub fn[T : @KotlinJvmFunctions.IsFunction2] LifecycleCoroutineScope::launch_when_resumed(
  self : LifecycleCoroutineScope,
  block : T,
) -> @KotlinxCoroutines.Job {
  let value = m_lifecycle_coroutine_scope__launch_when_resumed.invoke_obj_obj(
    self.0,
    block.as_function2().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinxCoroutines.Job::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinxCoroutines.Job::from_jobject(obj)
  }
}

///|
let m_lifecycle_coroutine_scope__launch_when_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LifecycleCoroutineScope", b"launchWhenStarted", b"(Lkotlin/jvm/functions/Function2;)Lkotlinx/coroutines/Job;",
  false,
)

///|
/// signature: (Lkotlin/jvm/functions/Function2<-Lkotlinx/coroutines/CoroutineScope;-Lkotlin/coroutines/Continuation<-Lkotlin/Unit;>;+Ljava/lang/Object;>;)Lkotlinx/coroutines/Job;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleCoroutineScope#launchWhenStarted(kotlin.jvm.functions.Function2)>
pub fn[T : @KotlinJvmFunctions.IsFunction2] LifecycleCoroutineScope::launch_when_started(
  self : LifecycleCoroutineScope,
  block : T,
) -> @KotlinxCoroutines.Job {
  let value = m_lifecycle_coroutine_scope__launch_when_started.invoke_obj_obj(
    self.0,
    block.as_function2().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinxCoroutines.Job::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinxCoroutines.Job::from_jobject(obj)
  }
}

///|
let m_lifecycle_coroutine_scope__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LifecycleCoroutineScope", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleCoroutineScope#LifecycleCoroutineScope()>
pub fn LifecycleCoroutineScope::new() -> LifecycleCoroutineScope {
  let made = m_lifecycle_coroutine_scope__new.invoke_new_0()
  match made {
    Some(obj) => LifecycleCoroutineScope::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LifecycleCoroutineScope::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LifecycleCoroutineScope::cast(
  obj : T,
) -> LifecycleCoroutineScope? {
  @JniRuntime.cast(obj.as_jobject())
}
