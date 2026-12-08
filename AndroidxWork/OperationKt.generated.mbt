///|
/// Docs: <https://developer.android.com/reference/androidx/work/OperationKt>
/// java: androidx.work.OperationKt
pub struct OperationKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OperationKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OperationKt with fn from_jobject(obj) {
  OperationKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for OperationKt with fn static_class_name() {
  Some(b"androidx/work/OperationKt")
}

///|
pub impl Eq for OperationKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OperationKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OperationKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OperationKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OperationKt with Eq::{equal, not_equal}

///|
pub extend OperationKt with Hash::{hash_combine, hash}

///|
pub extend OperationKt with Show::{output, to_string}

///|
pub impl @debug.Debug for OperationKt with fn to_repr(self) {
  @debug.Repr::opaque_("OperationKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend OperationKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsOperationKt {
  fn as_operation_kt(Self) -> OperationKt
}

///|
pub impl IsOperationKt for OperationKt with fn as_operation_kt(self) {
  self
}

///|
pub extend OperationKt with IsOperationKt::{as_operation_kt}

///|
pub impl @JavaLang.IsObject for OperationKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OperationKt with @JavaLang.IsObject::{as_object}

///|
let m_operation_kt__launch_operation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/OperationKt", b"launchOperation", b"(Landroidx/work/Tracer;Ljava/lang/String;Ljava/util/concurrent/Executor;Lkotlin/jvm/functions/Function0;)Landroidx/work/Operation;",
  true,
)

///|
/// signature: (Landroidx/work/Tracer;Ljava/lang/String;Ljava/util/concurrent/Executor;Lkotlin/jvm/functions/Function0<Lkotlin/Unit;>;)Landroidx/work/Operation;
/// Docs: <https://developer.android.com/reference/androidx/work/OperationKt#launchOperation(androidx.work.Tracer,%20java.lang.String,%20java.util.concurrent.Executor,%20kotlin.jvm.functions.Function0)>
pub fn[
  T0 : IsTracer,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : @KotlinJvmFunctions.IsFunction0,
] OperationKt::launch_operation(
  tracer : T0,
  label : String,
  executor : T2,
  block : T3,
) -> Operation {
  let args = m_operation_kt__launch_operation.borrow_args(4)
  let held0 = tracer.as_tracer().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, label)
  let held2 = executor.as_executor().as_jobject()
  args.set_obj(2, held2)
  let held3 = block.as_function0().as_jobject()
  args.set_obj(3, held3)
  let value = m_operation_kt__launch_operation.invoke_static_obj(args)
  args.drop_locals()
  m_operation_kt__launch_operation.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      Operation::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Operation::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] OperationKt::cast(obj : T) -> OperationKt? {
  @JniRuntime.cast(obj.as_jobject())
}
