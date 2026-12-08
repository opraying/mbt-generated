///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationDataEvaluatorKt>
/// java: androidx.wear.watchface.complications.data.ComplicationDataEvaluatorKt
pub struct ComplicationDataEvaluatorKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComplicationDataEvaluatorKt with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComplicationDataEvaluatorKt with fn from_jobject(
  obj,
) {
  ComplicationDataEvaluatorKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComplicationDataEvaluatorKt with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/data/ComplicationDataEvaluatorKt",
  )
}

///|
pub impl Eq for ComplicationDataEvaluatorKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComplicationDataEvaluatorKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComplicationDataEvaluatorKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationDataEvaluatorKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationDataEvaluatorKt with Eq::{equal, not_equal}

///|
pub extend ComplicationDataEvaluatorKt with Hash::{hash_combine, hash}

///|
pub extend ComplicationDataEvaluatorKt with Show::{output, to_string}

///|
pub impl @debug.Debug for ComplicationDataEvaluatorKt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComplicationDataEvaluatorKt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationDataEvaluatorKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsComplicationDataEvaluatorKt {
  fn as_complication_data_evaluator_kt(Self) -> ComplicationDataEvaluatorKt
}

///|
pub impl IsComplicationDataEvaluatorKt for ComplicationDataEvaluatorKt with fn as_complication_data_evaluator_kt(
  self,
) {
  self
}

///|
pub extend ComplicationDataEvaluatorKt with IsComplicationDataEvaluatorKt::{
  as_complication_data_evaluator_kt,
}

///|
pub impl @JavaLang.IsObject for ComplicationDataEvaluatorKt with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComplicationDataEvaluatorKt with @JavaLang.IsObject::{as_object}

///|
let m_complication_data_evaluator_kt__as_executor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationDataEvaluatorKt", b"asExecutor",
  b"(Lkotlin/coroutines/CoroutineContext;)Ljava/util/concurrent/Executor;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationDataEvaluatorKt#asExecutor(kotlin.coroutines.CoroutineContext)>
pub fn[T : @KotlinCoroutines.IsCoroutineContext] ComplicationDataEvaluatorKt::as_executor(
  receiver : T,
) -> @JavaUtilConcurrent.Executor {
  let value = m_complication_data_evaluator_kt__as_executor.invoke_static_obj_obj(
    receiver.as_coroutine_context().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtilConcurrent.Executor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtilConcurrent.Executor::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ComplicationDataEvaluatorKt::cast(
  obj : T,
) -> ComplicationDataEvaluatorKt? {
  @JniRuntime.cast(obj.as_jobject())
}
