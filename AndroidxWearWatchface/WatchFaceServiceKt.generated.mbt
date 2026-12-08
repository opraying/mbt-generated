///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceServiceKt>
/// java: androidx.wear.watchface.WatchFaceServiceKt
pub struct WatchFaceServiceKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WatchFaceServiceKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceServiceKt with fn from_jobject(obj) {
  WatchFaceServiceKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceServiceKt with fn static_class_name() {
  Some(b"androidx/wear/watchface/WatchFaceServiceKt")
}

///|
pub impl Eq for WatchFaceServiceKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WatchFaceServiceKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WatchFaceServiceKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchFaceServiceKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchFaceServiceKt with Eq::{equal, not_equal}

///|
pub extend WatchFaceServiceKt with Hash::{hash_combine, hash}

///|
pub extend WatchFaceServiceKt with Show::{output, to_string}

///|
pub impl @debug.Debug for WatchFaceServiceKt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WatchFaceServiceKt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WatchFaceServiceKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsWatchFaceServiceKt {
  fn as_watch_face_service_kt(Self) -> WatchFaceServiceKt
}

///|
pub impl IsWatchFaceServiceKt for WatchFaceServiceKt with fn as_watch_face_service_kt(
  self,
) {
  self
}

///|
pub extend WatchFaceServiceKt with IsWatchFaceServiceKt::{
  as_watch_face_service_kt,
}

///|
pub impl @JavaLang.IsObject for WatchFaceServiceKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WatchFaceServiceKt with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceServiceKt#DEFAULT_INSTANCE_ID>
pub const WatchFaceServiceKt_DEFAULT_INSTANCE_ID : String = "defaultInstance"

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceServiceKt#SURFACE_DRAW_TIMEOUT_MS>
pub const WatchFaceServiceKt_SURFACE_DRAW_TIMEOUT_MS : Int64 = 100L

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceServiceKt#SYSTEM_SUPPORTS_CONSISTENT_IDS_PREFIX>
pub const WatchFaceServiceKt_SYSTEM_SUPPORTS_CONSISTENT_IDS_PREFIX : String = "wfId-"

///|
let m_watch_face_service_kt__run_blocking_with_tracing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceServiceKt", b"runBlockingWithTracing", b"(Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)Ljava/lang/Object;",
  true,
)

///|
/// signature: <R:Ljava/lang/Object;>(Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlin/jvm/functions/Function1<-Lkotlin/coroutines/Continuation<-TR;>;+Ljava/lang/Object;>;)TR;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceServiceKt#runBlockingWithTracing(kotlinx.coroutines.CoroutineScope,%20java.lang.String,%20kotlin.jvm.functions.Function1)>
pub fn[
  T0 : @KotlinxCoroutines.IsCoroutineScope,
  T2 : @KotlinJvmFunctions.IsFunction1,
] WatchFaceServiceKt::run_blocking_with_tracing(
  receiver : T0,
  trace_event_name : String,
  task : T2,
) -> @JavaLang.Object? {
  let args = m_watch_face_service_kt__run_blocking_with_tracing.borrow_args(3)
  let held0 = receiver.as_coroutine_scope().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, trace_event_name)
  let held2 = task.as_function1().as_jobject()
  args.set_obj(2, held2)
  let value = m_watch_face_service_kt__run_blocking_with_tracing.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_watch_face_service_kt__run_blocking_with_tracing.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_watch_face_service_kt__run_on_handler_with_tracing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceServiceKt", b"runOnHandlerWithTracing", b"(Landroid/os/Handler;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Ljava/lang/Object;",
  true,
)

///|
/// signature: (Landroid/os/Handler;Ljava/lang/String;Lkotlin/jvm/functions/Function0<Lkotlin/Unit;>;)Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceServiceKt#runOnHandlerWithTracing(android.os.Handler,%20java.lang.String,%20kotlin.jvm.functions.Function0)>
pub fn[T0 : @AndroidOs.IsHandler, T2 : @KotlinJvmFunctions.IsFunction0] WatchFaceServiceKt::run_on_handler_with_tracing(
  receiver : T0,
  trace_event_name : String,
  task : T2,
) -> @JavaLang.Object {
  let args = m_watch_face_service_kt__run_on_handler_with_tracing.borrow_args(3)
  let held0 = receiver.as_handler().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, trace_event_name)
  let held2 = task.as_function0().as_jobject()
  args.set_obj(2, held2)
  let value = m_watch_face_service_kt__run_on_handler_with_tracing.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_watch_face_service_kt__run_on_handler_with_tracing.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.Object::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.Object::from_jobject(obj)
  }
}

///|
let m_watch_face_service_kt__sanitize_watch_face_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceServiceKt", b"sanitizeWatchFaceId", b"(Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceServiceKt#sanitizeWatchFaceId(java.lang.String)>
pub fn WatchFaceServiceKt::sanitize_watch_face_id(
  instance_id : String?,
) -> String {
  let args = m_watch_face_service_kt__sanitize_watch_face_id.borrow_args(1)
  args.set_string_opt(0, instance_id)
  let value = m_watch_face_service_kt__sanitize_watch_face_id.invoke_static_string(
    args,
  )
  args.drop_locals()
  m_watch_face_service_kt__sanitize_watch_face_id.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WatchFaceServiceKt::cast(
  obj : T,
) -> WatchFaceServiceKt? {
  @JniRuntime.cast(obj.as_jobject())
}
