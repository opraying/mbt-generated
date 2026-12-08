///|
/// Builder class for `AsyncDifferConfig`.
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncDifferConfig.Builder>
/// java: androidx.recyclerview.widget.AsyncDifferConfig$Builder
pub struct AsyncDifferConfig_Builder[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for AsyncDifferConfig_Builder[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for AsyncDifferConfig_Builder[T] with fn from_jobject(
  obj,
) {
  AsyncDifferConfig_Builder(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for AsyncDifferConfig_Builder[T] with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/AsyncDifferConfig$Builder")
}

///|
pub impl[T] Eq for AsyncDifferConfig_Builder[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for AsyncDifferConfig_Builder[T] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for AsyncDifferConfig_Builder[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AsyncDifferConfig_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AsyncDifferConfig_Builder with Eq::{equal, not_equal}

///|
pub extend AsyncDifferConfig_Builder with Hash::{hash_combine, hash}

///|
pub extend AsyncDifferConfig_Builder with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for AsyncDifferConfig_Builder[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AsyncDifferConfig_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AsyncDifferConfig_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsAsyncDifferConfig_Builder {
  fn as_async_differ_config_builder(Self) -> AsyncDifferConfig_Builder[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T] IsAsyncDifferConfig_Builder for AsyncDifferConfig_Builder[T] with fn as_async_differ_config_builder(
  self,
) {
  AsyncDifferConfig_Builder::from_jobject(self.0)
}

///|
pub extend AsyncDifferConfig_Builder with IsAsyncDifferConfig_Builder::{
  as_async_differ_config_builder,
}

///|
pub impl[T] @JavaLang.IsObject for AsyncDifferConfig_Builder[T] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AsyncDifferConfig_Builder with @JavaLang.IsObject::{as_object}

///|
let m_async_differ_config_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/AsyncDifferConfig$Builder", b"build", b"()Landroidx/recyclerview/widget/AsyncDifferConfig;",
  false,
)

///|
/// Creates a `AsyncListDiffer` with the given parameters.
/// signature: ()Landroidx/recyclerview/widget/AsyncDifferConfig<TT;>;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncDifferConfig.Builder#build()>
pub fn[T] AsyncDifferConfig_Builder::build(
  self : AsyncDifferConfig_Builder[T],
) -> AsyncDifferConfig[T] {
  let value = m_async_differ_config_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      AsyncDifferConfig::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AsyncDifferConfig::from_jobject(obj)
  }
}

///|
let m_async_differ_config_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/AsyncDifferConfig$Builder", b"<init>", b"(Landroidx/recyclerview/widget/DiffUtil$ItemCallback;)V",
  false,
)

///|
/// signature: (Landroidx/recyclerview/widget/DiffUtil$ItemCallback<TT;>;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncDifferConfig.Builder#Builder(androidx.recyclerview.widget.DiffUtil.ItemCallback)>
pub fn[T, W : IsDiffUtil_ItemCallback] AsyncDifferConfig_Builder::new(
  diff_callback : W,
) -> AsyncDifferConfig_Builder[T] {
  let made = m_async_differ_config_builder__new.invoke_new_obj(
    diff_callback.as_diff_util_item_callback().as_jobject(),
  )
  match made {
    Some(obj) => AsyncDifferConfig_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AsyncDifferConfig_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_async_differ_config_builder__set_background_thread_executor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/AsyncDifferConfig$Builder", b"setBackgroundThreadExecutor",
  b"(Ljava/util/concurrent/Executor;)Landroidx/recyclerview/widget/AsyncDifferConfig$Builder;",
  false,
)

///|
/// If provided, defines the background executor used to calculate the diff between an old and a new list.
/// signature: (Ljava/util/concurrent/Executor;)Landroidx/recyclerview/widget/AsyncDifferConfig$Builder<TT;>;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncDifferConfig.Builder#setBackgroundThreadExecutor(java.util.concurrent.Executor)>
pub fn[T, W : @JavaUtilConcurrent.IsExecutor] AsyncDifferConfig_Builder::set_background_thread_executor(
  self : AsyncDifferConfig_Builder[T],
  executor : W?,
) -> AsyncDifferConfig_Builder[T] {
  let held0 = match executor {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_executor().as_jobject()
  }
  let value = m_async_differ_config_builder__set_background_thread_executor.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AsyncDifferConfig_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AsyncDifferConfig_Builder::from_jobject(obj)
  }
}

///|
let m_async_differ_config_builder__set_main_thread_executor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/AsyncDifferConfig$Builder", b"setMainThreadExecutor",
  b"(Ljava/util/concurrent/Executor;)Landroidx/recyclerview/widget/AsyncDifferConfig$Builder;",
  false,
)

///|
/// If provided, defines the main thread executor used to dispatch adapter update notifications on the main thread.
/// signature: (Ljava/util/concurrent/Executor;)Landroidx/recyclerview/widget/AsyncDifferConfig$Builder<TT;>;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncDifferConfig.Builder#setMainThreadExecutor(java.util.concurrent.Executor)>
pub fn[T, W : @JavaUtilConcurrent.IsExecutor] AsyncDifferConfig_Builder::set_main_thread_executor(
  self : AsyncDifferConfig_Builder[T],
  executor : W?,
) -> AsyncDifferConfig_Builder[T] {
  let held0 = match executor {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_executor().as_jobject()
  }
  let value = m_async_differ_config_builder__set_main_thread_executor.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AsyncDifferConfig_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AsyncDifferConfig_Builder::from_jobject(obj)
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T] AsyncDifferConfig_Builder::cast(
  obj : W,
) -> AsyncDifferConfig_Builder[T]? {
  @JniRuntime.cast(obj.as_jobject())
}
