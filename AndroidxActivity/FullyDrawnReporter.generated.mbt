///|
/// Docs: <https://developer.android.com/reference/androidx/activity/FullyDrawnReporter>
/// java: androidx.activity.FullyDrawnReporter
pub struct FullyDrawnReporter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FullyDrawnReporter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FullyDrawnReporter with fn from_jobject(obj) {
  FullyDrawnReporter(obj)
}

///|
pub impl @JniRuntime.JavaObject for FullyDrawnReporter with fn static_class_name() {
  Some(b"androidx/activity/FullyDrawnReporter")
}

///|
pub impl Eq for FullyDrawnReporter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FullyDrawnReporter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FullyDrawnReporter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FullyDrawnReporter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FullyDrawnReporter with Eq::{equal, not_equal}

///|
pub extend FullyDrawnReporter with Hash::{hash_combine, hash}

///|
pub extend FullyDrawnReporter with Show::{output, to_string}

///|
pub impl @debug.Debug for FullyDrawnReporter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FullyDrawnReporter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FullyDrawnReporter with @debug.Debug::{to_repr}

///|
pub(open) trait IsFullyDrawnReporter {
  fn as_fully_drawn_reporter(Self) -> FullyDrawnReporter
}

///|
pub impl IsFullyDrawnReporter for FullyDrawnReporter with fn as_fully_drawn_reporter(
  self,
) {
  self
}

///|
pub extend FullyDrawnReporter with IsFullyDrawnReporter::{
  as_fully_drawn_reporter,
}

///|
pub impl @JavaLang.IsObject for FullyDrawnReporter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FullyDrawnReporter with @JavaLang.IsObject::{as_object}

///|
let m_fully_drawn_reporter__add_on_report_drawn_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/FullyDrawnReporter", b"addOnReportDrawnListener", b"(Lkotlin/jvm/functions/Function0;)V",
  false,
)

///|
/// signature: (Lkotlin/jvm/functions/Function0<Lkotlin/Unit;>;)V
/// Docs: <https://developer.android.com/reference/androidx/activity/FullyDrawnReporter#addOnReportDrawnListener(kotlin.jvm.functions.Function0)>
pub fn[T : @KotlinJvmFunctions.IsFunction0] FullyDrawnReporter::add_on_report_drawn_listener(
  self : FullyDrawnReporter,
  callback : T,
) -> Unit {
  m_fully_drawn_reporter__add_on_report_drawn_listener.invoke_void_obj(
    self.0,
    callback.as_function0().as_jobject(),
  )
}

///|
let m_fully_drawn_reporter__add_reporter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/FullyDrawnReporter", b"addReporter", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/FullyDrawnReporter#addReporter()>
pub fn FullyDrawnReporter::add_reporter(self : FullyDrawnReporter) -> Unit {
  m_fully_drawn_reporter__add_reporter.invoke_void_0(self.0)
}

///|
let m_fully_drawn_reporter__fully_drawn_reported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/FullyDrawnReporter", b"fullyDrawnReported", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/FullyDrawnReporter#fullyDrawnReported()>
pub fn FullyDrawnReporter::fully_drawn_reported(
  self : FullyDrawnReporter,
) -> Unit {
  m_fully_drawn_reporter__fully_drawn_reported.invoke_void_0(self.0)
}

///|
let m_fully_drawn_reporter__is_fully_drawn_reported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/FullyDrawnReporter", b"isFullyDrawnReported", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/FullyDrawnReporter#isFullyDrawnReported()>
pub fn FullyDrawnReporter::is_fully_drawn_reported(
  self : FullyDrawnReporter,
) -> Bool {
  let value = m_fully_drawn_reporter__is_fully_drawn_reported.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_fully_drawn_reporter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/FullyDrawnReporter", b"<init>", b"(Ljava/util/concurrent/Executor;Lkotlin/jvm/functions/Function0;)V",
  false,
)

///|
/// signature: (Ljava/util/concurrent/Executor;Lkotlin/jvm/functions/Function0<Lkotlin/Unit;>;)V
/// Docs: <https://developer.android.com/reference/androidx/activity/FullyDrawnReporter#FullyDrawnReporter(java.util.concurrent.Executor,%20kotlin.jvm.functions.Function0)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : @KotlinJvmFunctions.IsFunction0,
] FullyDrawnReporter::new(
  executor : T0,
  report_fully_drawn : T1,
) -> FullyDrawnReporter {
  let args = m_fully_drawn_reporter__new.borrow_args(2)
  let held0 = executor.as_executor().as_jobject()
  args.set_obj(0, held0)
  let held1 = report_fully_drawn.as_function0().as_jobject()
  args.set_obj(1, held1)
  let made = m_fully_drawn_reporter__new.invoke_new(args)
  m_fully_drawn_reporter__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => FullyDrawnReporter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FullyDrawnReporter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_fully_drawn_reporter__remove_on_report_drawn_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/FullyDrawnReporter", b"removeOnReportDrawnListener", b"(Lkotlin/jvm/functions/Function0;)V",
  false,
)

///|
/// signature: (Lkotlin/jvm/functions/Function0<Lkotlin/Unit;>;)V
/// Docs: <https://developer.android.com/reference/androidx/activity/FullyDrawnReporter#removeOnReportDrawnListener(kotlin.jvm.functions.Function0)>
pub fn[T : @KotlinJvmFunctions.IsFunction0] FullyDrawnReporter::remove_on_report_drawn_listener(
  self : FullyDrawnReporter,
  callback : T,
) -> Unit {
  m_fully_drawn_reporter__remove_on_report_drawn_listener.invoke_void_obj(
    self.0,
    callback.as_function0().as_jobject(),
  )
}

///|
let m_fully_drawn_reporter__remove_reporter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/FullyDrawnReporter", b"removeReporter", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/FullyDrawnReporter#removeReporter()>
pub fn FullyDrawnReporter::remove_reporter(self : FullyDrawnReporter) -> Unit {
  m_fully_drawn_reporter__remove_reporter.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] FullyDrawnReporter::cast(
  obj : T,
) -> FullyDrawnReporter? {
  @JniRuntime.cast(obj.as_jobject())
}
