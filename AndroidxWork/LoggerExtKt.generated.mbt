///|
/// Docs: <https://developer.android.com/reference/androidx/work/LoggerExtKt>
/// java: androidx.work.LoggerExtKt
pub struct LoggerExtKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LoggerExtKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LoggerExtKt with fn from_jobject(obj) {
  LoggerExtKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for LoggerExtKt with fn static_class_name() {
  Some(b"androidx/work/LoggerExtKt")
}

///|
pub impl Eq for LoggerExtKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LoggerExtKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LoggerExtKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LoggerExtKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LoggerExtKt with Eq::{equal, not_equal}

///|
pub extend LoggerExtKt with Hash::{hash_combine, hash}

///|
pub extend LoggerExtKt with Show::{output, to_string}

///|
pub impl @debug.Debug for LoggerExtKt with fn to_repr(self) {
  @debug.Repr::opaque_("LoggerExtKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend LoggerExtKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsLoggerExtKt {
  fn as_logger_ext_kt(Self) -> LoggerExtKt
}

///|
pub impl IsLoggerExtKt for LoggerExtKt with fn as_logger_ext_kt(self) {
  self
}

///|
pub extend LoggerExtKt with IsLoggerExtKt::{as_logger_ext_kt}

///|
pub impl @JavaLang.IsObject for LoggerExtKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LoggerExtKt with @JavaLang.IsObject::{as_object}

///|
let m_logger_ext_kt__logd : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/LoggerExtKt", b"logd", b"(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V",
  true,
)

///|
/// signature: (Ljava/lang/String;Lkotlin/jvm/functions/Function0<Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/androidx/work/LoggerExtKt#logd(java.lang.String,%20kotlin.jvm.functions.Function0)>
pub fn[T : @KotlinJvmFunctions.IsFunction0] LoggerExtKt::logd(
  tag : String,
  block : T,
) -> Unit {
  let args = m_logger_ext_kt__logd.borrow_args(2)
  args.set_string(0, tag)
  let held1 = block.as_function0().as_jobject()
  args.set_obj(1, held1)
  m_logger_ext_kt__logd.invoke_static_void(args)
  args.drop_locals()
  m_logger_ext_kt__logd.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_logger_ext_kt__logd_throwable_function0 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/LoggerExtKt", b"logd", b"(Ljava/lang/String;Ljava/lang/Throwable;Lkotlin/jvm/functions/Function0;)V",
  true,
)

///|
/// signature: (Ljava/lang/String;Ljava/lang/Throwable;Lkotlin/jvm/functions/Function0<Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/androidx/work/LoggerExtKt#logd(java.lang.String,%20java.lang.Throwable,%20kotlin.jvm.functions.Function0)>
pub fn[T1 : @JavaLang.IsThrowable, T2 : @KotlinJvmFunctions.IsFunction0] LoggerExtKt::logd_throwable_function0(
  tag : String,
  t : T1,
  block : T2,
) -> Unit {
  let args = m_logger_ext_kt__logd_throwable_function0.borrow_args(3)
  args.set_string(0, tag)
  let held1 = t.as_throwable().as_jobject()
  args.set_obj(1, held1)
  let held2 = block.as_function0().as_jobject()
  args.set_obj(2, held2)
  m_logger_ext_kt__logd_throwable_function0.invoke_static_void(args)
  args.drop_locals()
  m_logger_ext_kt__logd_throwable_function0.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_logger_ext_kt__loge : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/LoggerExtKt", b"loge", b"(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V",
  true,
)

///|
/// signature: (Ljava/lang/String;Lkotlin/jvm/functions/Function0<Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/androidx/work/LoggerExtKt#loge(java.lang.String,%20kotlin.jvm.functions.Function0)>
pub fn[T : @KotlinJvmFunctions.IsFunction0] LoggerExtKt::loge(
  tag : String,
  block : T,
) -> Unit {
  let args = m_logger_ext_kt__loge.borrow_args(2)
  args.set_string(0, tag)
  let held1 = block.as_function0().as_jobject()
  args.set_obj(1, held1)
  m_logger_ext_kt__loge.invoke_static_void(args)
  args.drop_locals()
  m_logger_ext_kt__loge.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_logger_ext_kt__loge_throwable_function0 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/LoggerExtKt", b"loge", b"(Ljava/lang/String;Ljava/lang/Throwable;Lkotlin/jvm/functions/Function0;)V",
  true,
)

///|
/// signature: (Ljava/lang/String;Ljava/lang/Throwable;Lkotlin/jvm/functions/Function0<Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/androidx/work/LoggerExtKt#loge(java.lang.String,%20java.lang.Throwable,%20kotlin.jvm.functions.Function0)>
pub fn[T1 : @JavaLang.IsThrowable, T2 : @KotlinJvmFunctions.IsFunction0] LoggerExtKt::loge_throwable_function0(
  tag : String,
  t : T1,
  block : T2,
) -> Unit {
  let args = m_logger_ext_kt__loge_throwable_function0.borrow_args(3)
  args.set_string(0, tag)
  let held1 = t.as_throwable().as_jobject()
  args.set_obj(1, held1)
  let held2 = block.as_function0().as_jobject()
  args.set_obj(2, held2)
  m_logger_ext_kt__loge_throwable_function0.invoke_static_void(args)
  args.drop_locals()
  m_logger_ext_kt__loge_throwable_function0.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_logger_ext_kt__logi : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/LoggerExtKt", b"logi", b"(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V",
  true,
)

///|
/// signature: (Ljava/lang/String;Lkotlin/jvm/functions/Function0<Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/androidx/work/LoggerExtKt#logi(java.lang.String,%20kotlin.jvm.functions.Function0)>
pub fn[T : @KotlinJvmFunctions.IsFunction0] LoggerExtKt::logi(
  tag : String,
  block : T,
) -> Unit {
  let args = m_logger_ext_kt__logi.borrow_args(2)
  args.set_string(0, tag)
  let held1 = block.as_function0().as_jobject()
  args.set_obj(1, held1)
  m_logger_ext_kt__logi.invoke_static_void(args)
  args.drop_locals()
  m_logger_ext_kt__logi.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_logger_ext_kt__logi_throwable_function0 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/LoggerExtKt", b"logi", b"(Ljava/lang/String;Ljava/lang/Throwable;Lkotlin/jvm/functions/Function0;)V",
  true,
)

///|
/// signature: (Ljava/lang/String;Ljava/lang/Throwable;Lkotlin/jvm/functions/Function0<Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/androidx/work/LoggerExtKt#logi(java.lang.String,%20java.lang.Throwable,%20kotlin.jvm.functions.Function0)>
pub fn[T1 : @JavaLang.IsThrowable, T2 : @KotlinJvmFunctions.IsFunction0] LoggerExtKt::logi_throwable_function0(
  tag : String,
  t : T1,
  block : T2,
) -> Unit {
  let args = m_logger_ext_kt__logi_throwable_function0.borrow_args(3)
  args.set_string(0, tag)
  let held1 = t.as_throwable().as_jobject()
  args.set_obj(1, held1)
  let held2 = block.as_function0().as_jobject()
  args.set_obj(2, held2)
  m_logger_ext_kt__logi_throwable_function0.invoke_static_void(args)
  args.drop_locals()
  m_logger_ext_kt__logi_throwable_function0.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn[T : @JniRuntime.JavaObject] LoggerExtKt::cast(obj : T) -> LoggerExtKt? {
  @JniRuntime.cast(obj.as_jobject())
}
