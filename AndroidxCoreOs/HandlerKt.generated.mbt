///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/HandlerKt>
/// java: androidx.core.os.HandlerKt
pub struct HandlerKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for HandlerKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for HandlerKt with fn from_jobject(obj) {
  HandlerKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for HandlerKt with fn static_class_name() {
  Some(b"androidx/core/os/HandlerKt")
}

///|
pub impl Eq for HandlerKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for HandlerKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for HandlerKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend HandlerKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend HandlerKt with Eq::{equal, not_equal}

///|
pub extend HandlerKt with Hash::{hash_combine, hash}

///|
pub extend HandlerKt with Show::{output, to_string}

///|
pub impl @debug.Debug for HandlerKt with fn to_repr(self) {
  @debug.Repr::opaque_("HandlerKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend HandlerKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsHandlerKt {
  fn as_handler_kt(Self) -> HandlerKt
}

///|
pub impl IsHandlerKt for HandlerKt with fn as_handler_kt(self) {
  self
}

///|
pub extend HandlerKt with IsHandlerKt::{as_handler_kt}

///|
pub impl @JavaLang.IsObject for HandlerKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend HandlerKt with @JavaLang.IsObject::{as_object}

///|
let m_handler_kt__post_at_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/HandlerKt", b"postAtTime", b"(Landroid/os/Handler;JLjava/lang/Object;Lkotlin/jvm/functions/Function0;)Ljava/lang/Runnable;",
  true,
)

///|
/// signature: (Landroid/os/Handler;JLjava/lang/Object;Lkotlin/jvm/functions/Function0<Lkotlin/Unit;>;)Ljava/lang/Runnable;
/// Docs: <https://developer.android.com/reference/androidx/core/os/HandlerKt#postAtTime(android.os.Handler,%20long,%20java.lang.Object,%20kotlin.jvm.functions.Function0)>
pub fn[
  T0 : @AndroidOs.IsHandler,
  T2 : @JavaLang.IsObject,
  T3 : @KotlinJvmFunctions.IsFunction0,
] HandlerKt::post_at_time(
  receiver : T0,
  uptime_millis : Int64,
  token : T2?,
  action : T3,
) -> @JavaLang.Runnable {
  let args = m_handler_kt__post_at_time.borrow_args(4)
  let held0 = receiver.as_handler().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, uptime_millis)
  let held2 = match token {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = action.as_function0().as_jobject()
  args.set_obj(3, held3)
  let value = m_handler_kt__post_at_time.invoke_static_obj(args)
  m_handler_kt__post_at_time.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.Runnable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.Runnable::from_jobject(obj)
  }
}

///|
let m_handler_kt__post_delayed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/HandlerKt", b"postDelayed", b"(Landroid/os/Handler;JLjava/lang/Object;Lkotlin/jvm/functions/Function0;)Ljava/lang/Runnable;",
  true,
)

///|
/// signature: (Landroid/os/Handler;JLjava/lang/Object;Lkotlin/jvm/functions/Function0<Lkotlin/Unit;>;)Ljava/lang/Runnable;
/// Docs: <https://developer.android.com/reference/androidx/core/os/HandlerKt#postDelayed(android.os.Handler,%20long,%20java.lang.Object,%20kotlin.jvm.functions.Function0)>
pub fn[
  T0 : @AndroidOs.IsHandler,
  T2 : @JavaLang.IsObject,
  T3 : @KotlinJvmFunctions.IsFunction0,
] HandlerKt::post_delayed(
  receiver : T0,
  delay_in_millis : Int64,
  token : T2?,
  action : T3,
) -> @JavaLang.Runnable {
  let args = m_handler_kt__post_delayed.borrow_args(4)
  let held0 = receiver.as_handler().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, delay_in_millis)
  let held2 = match token {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = action.as_function0().as_jobject()
  args.set_obj(3, held3)
  let value = m_handler_kt__post_delayed.invoke_static_obj(args)
  m_handler_kt__post_delayed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.Runnable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.Runnable::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] HandlerKt::cast(obj : T) -> HandlerKt? {
  @JniRuntime.cast(obj.as_jobject())
}
