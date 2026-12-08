///|
/// Configuration object for `ListAdapter`, `AsyncListDiffer`, and similar background-thread list diffing adapter logic.
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncDifferConfig>
/// java: androidx.recyclerview.widget.AsyncDifferConfig
pub struct AsyncDifferConfig[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for AsyncDifferConfig[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for AsyncDifferConfig[T] with fn from_jobject(
  obj,
) {
  AsyncDifferConfig(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for AsyncDifferConfig[T] with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/AsyncDifferConfig")
}

///|
pub impl[T] Eq for AsyncDifferConfig[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for AsyncDifferConfig[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for AsyncDifferConfig[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AsyncDifferConfig with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AsyncDifferConfig with Eq::{equal, not_equal}

///|
pub extend AsyncDifferConfig with Hash::{hash_combine, hash}

///|
pub extend AsyncDifferConfig with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for AsyncDifferConfig[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AsyncDifferConfig",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AsyncDifferConfig with @debug.Debug::{to_repr}

///|
pub(open) trait IsAsyncDifferConfig {
  fn as_async_differ_config(Self) -> AsyncDifferConfig[@JniRuntime.JObject]
}

///|
pub impl[T] IsAsyncDifferConfig for AsyncDifferConfig[T] with fn as_async_differ_config(
  self,
) {
  AsyncDifferConfig::from_jobject(self.0)
}

///|
pub extend AsyncDifferConfig with IsAsyncDifferConfig::{as_async_differ_config}

///|
pub impl[T] @JavaLang.IsObject for AsyncDifferConfig[T] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AsyncDifferConfig with @JavaLang.IsObject::{as_object}

///|
let m_async_differ_config__background_thread_executor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/AsyncDifferConfig", b"getBackgroundThreadExecutor",
  b"()Ljava/util/concurrent/Executor;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncDifferConfig#getBackgroundThreadExecutor()>
pub fn[T] AsyncDifferConfig::background_thread_executor(
  self : AsyncDifferConfig[T],
) -> @JavaUtilConcurrent.Executor {
  let value = m_async_differ_config__background_thread_executor.invoke_obj_0(
    self.0,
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
let m_async_differ_config__diff_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/AsyncDifferConfig", b"getDiffCallback", b"()Landroidx/recyclerview/widget/DiffUtil$ItemCallback;",
  false,
)

///|
/// signature: ()Landroidx/recyclerview/widget/DiffUtil$ItemCallback<TT;>;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncDifferConfig#getDiffCallback()>
pub fn[T] AsyncDifferConfig::diff_callback(
  self : AsyncDifferConfig[T],
) -> DiffUtil_ItemCallback[T] {
  let value = m_async_differ_config__diff_callback.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DiffUtil_ItemCallback::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DiffUtil_ItemCallback::from_jobject(obj)
  }
}

///|
let m_async_differ_config__main_thread_executor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/AsyncDifferConfig", b"getMainThreadExecutor", b"()Ljava/util/concurrent/Executor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncDifferConfig#getMainThreadExecutor()>
pub fn[T] AsyncDifferConfig::main_thread_executor(
  self : AsyncDifferConfig[T],
) -> @JavaUtilConcurrent.Executor? {
  let value = m_async_differ_config__main_thread_executor.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtilConcurrent.Executor::from_jobject(obj))
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T] AsyncDifferConfig::cast(
  obj : W,
) -> AsyncDifferConfig[T]? {
  @JniRuntime.cast(obj.as_jobject())
}
