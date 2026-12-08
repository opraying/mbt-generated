///|
/// Helper for accessing features in `Executor`.
/// Docs: <https://developer.android.com/reference/androidx/core/os/ExecutorCompat>
/// java: androidx.core.os.ExecutorCompat
pub struct ExecutorCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ExecutorCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ExecutorCompat with fn from_jobject(obj) {
  ExecutorCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for ExecutorCompat with fn static_class_name() {
  Some(b"androidx/core/os/ExecutorCompat")
}

///|
pub impl Eq for ExecutorCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ExecutorCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ExecutorCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ExecutorCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ExecutorCompat with Eq::{equal, not_equal}

///|
pub extend ExecutorCompat with Hash::{hash_combine, hash}

///|
pub extend ExecutorCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for ExecutorCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ExecutorCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ExecutorCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsExecutorCompat {
  fn as_executor_compat(Self) -> ExecutorCompat
}

///|
pub impl IsExecutorCompat for ExecutorCompat with fn as_executor_compat(self) {
  self
}

///|
pub extend ExecutorCompat with IsExecutorCompat::{as_executor_compat}

///|
pub impl @JavaLang.IsObject for ExecutorCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ExecutorCompat with @JavaLang.IsObject::{as_object}

///|
let m_executor_compat__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/ExecutorCompat", b"create", b"(Landroid/os/Handler;)Ljava/util/concurrent/Executor;",
  true,
)

///|
/// Creates an adapter `Executor` that posts all executed tasks onto the given `Handler`.
/// Docs: <https://developer.android.com/reference/androidx/core/os/ExecutorCompat#create(android.os.Handler)>
pub fn[T : @AndroidOs.IsHandler] ExecutorCompat::create(
  handler : T,
) -> @JavaUtilConcurrent.Executor {
  let value = m_executor_compat__create.invoke_static_obj_obj(
    handler.as_handler().as_jobject(),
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
pub fn[T : @JniRuntime.JavaObject] ExecutorCompat::cast(
  obj : T,
) -> ExecutorCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
