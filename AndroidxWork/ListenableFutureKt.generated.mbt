///|
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableFutureKt>
/// java: androidx.work.ListenableFutureKt
pub struct ListenableFutureKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ListenableFutureKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ListenableFutureKt with fn from_jobject(obj) {
  ListenableFutureKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for ListenableFutureKt with fn static_class_name() {
  Some(b"androidx/work/ListenableFutureKt")
}

///|
pub impl Eq for ListenableFutureKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ListenableFutureKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ListenableFutureKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ListenableFutureKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ListenableFutureKt with Eq::{equal, not_equal}

///|
pub extend ListenableFutureKt with Hash::{hash_combine, hash}

///|
pub extend ListenableFutureKt with Show::{output, to_string}

///|
pub impl @debug.Debug for ListenableFutureKt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ListenableFutureKt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ListenableFutureKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsListenableFutureKt {
  fn as_listenable_future_kt(Self) -> ListenableFutureKt
}

///|
pub impl IsListenableFutureKt for ListenableFutureKt with fn as_listenable_future_kt(
  self,
) {
  self
}

///|
pub extend ListenableFutureKt with IsListenableFutureKt::{
  as_listenable_future_kt,
}

///|
pub impl @JavaLang.IsObject for ListenableFutureKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ListenableFutureKt with @JavaLang.IsObject::{as_object}

///|
let m_listenable_future_kt__execute_async : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableFutureKt", b"executeAsync", b"(Ljava/util/concurrent/Executor;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Lcom/google/common/util/concurrent/ListenableFuture;",
  true,
)

///|
/// signature: <V:Ljava/lang/Object;>(Ljava/util/concurrent/Executor;Ljava/lang/String;Lkotlin/jvm/functions/Function0<+TV;>;)Lcom/google/common/util/concurrent/ListenableFuture<TV;>;
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableFutureKt#executeAsync(java.util.concurrent.Executor,%20java.lang.String,%20kotlin.jvm.functions.Function0)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T2 : @KotlinJvmFunctions.IsFunction0,
] ListenableFutureKt::execute_async(
  receiver : T0,
  debug_tag : String,
  block : T2,
) -> @ComGoogleCommonUtilConcurrent.ListenableFuture[@JniRuntime.JObject] {
  let args = m_listenable_future_kt__execute_async.borrow_args(3)
  let held0 = receiver.as_executor().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, debug_tag)
  let held2 = block.as_function0().as_jobject()
  args.set_obj(2, held2)
  let value = m_listenable_future_kt__execute_async.invoke_static_obj(args)
  args.drop_locals()
  m_listenable_future_kt__execute_async.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      @ComGoogleCommonUtilConcurrent.ListenableFuture::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @ComGoogleCommonUtilConcurrent.ListenableFuture::from_jobject(obj)
  }
}

///|
let m_listenable_future_kt__launch_future : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableFutureKt", b"launchFuture", b"(Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;)Lcom/google/common/util/concurrent/ListenableFuture;",
  true,
)

///|
/// signature: <T:Ljava/lang/Object;>(Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2<-Lkotlinx/coroutines/CoroutineScope;-Lkotlin/coroutines/Continuation<-TT;>;+Ljava/lang/Object;>;)Lcom/google/common/util/concurrent/ListenableFuture<TT;>;
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableFutureKt#launchFuture(kotlin.coroutines.CoroutineContext,%20kotlinx.coroutines.CoroutineStart,%20kotlin.jvm.functions.Function2)>
pub fn[
  T0 : @KotlinCoroutines.IsCoroutineContext,
  T1 : @KotlinxCoroutines.IsCoroutineStart,
  T2 : @KotlinJvmFunctions.IsFunction2,
] ListenableFutureKt::launch_future(
  context : T0,
  start : T1,
  block : T2,
) -> @ComGoogleCommonUtilConcurrent.ListenableFuture[@JniRuntime.JObject] {
  let args = m_listenable_future_kt__launch_future.borrow_args(3)
  let held0 = context.as_coroutine_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = start.as_coroutine_start().as_jobject()
  args.set_obj(1, held1)
  let held2 = block.as_function2().as_jobject()
  args.set_obj(2, held2)
  let value = m_listenable_future_kt__launch_future.invoke_static_obj(args)
  m_listenable_future_kt__launch_future.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      @ComGoogleCommonUtilConcurrent.ListenableFuture::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @ComGoogleCommonUtilConcurrent.ListenableFuture::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ListenableFutureKt::cast(
  obj : T,
) -> ListenableFutureKt? {
  @JniRuntime.cast(obj.as_jobject())
}
