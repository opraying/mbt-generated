///|
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ComputableLiveData>
/// java: androidx.lifecycle.ComputableLiveData
pub struct ComputableLiveData[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for ComputableLiveData[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for ComputableLiveData[T] with fn from_jobject(
  obj,
) {
  ComputableLiveData(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for ComputableLiveData[T] with fn static_class_name() {
  Some(b"androidx/lifecycle/ComputableLiveData")
}

///|
pub impl[T] Eq for ComputableLiveData[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for ComputableLiveData[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for ComputableLiveData[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComputableLiveData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComputableLiveData with Eq::{equal, not_equal}

///|
pub extend ComputableLiveData with Hash::{hash_combine, hash}

///|
pub extend ComputableLiveData with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for ComputableLiveData[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComputableLiveData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComputableLiveData with @debug.Debug::{to_repr}

///|
pub(open) trait IsComputableLiveData {
  fn as_computable_live_data(Self) -> ComputableLiveData[@JniRuntime.JObject]
}

///|
pub impl[T] IsComputableLiveData for ComputableLiveData[T] with fn as_computable_live_data(
  self,
) {
  ComputableLiveData::from_jobject(self.0)
}

///|
pub extend ComputableLiveData with IsComputableLiveData::{
  as_computable_live_data,
}

///|
pub impl[T] @JavaLang.IsObject for ComputableLiveData[T] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComputableLiveData with @JavaLang.IsObject::{as_object}

///|
let f_computable_live_data__invalidation_runnable : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/lifecycle/ComputableLiveData", b"invalidationRunnable", b"Ljava/lang/Runnable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ComputableLiveData#invalidationRunnable>
pub fn[T] ComputableLiveData::get_invalidation_runnable(
  self : ComputableLiveData[T],
) -> @JavaLang.Runnable {
  match f_computable_live_data__invalidation_runnable.get_obj(self.0) {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.Runnable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.Runnable::from_jobject(obj)
  }
}

///|
let f_computable_live_data__refresh_runnable : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/lifecycle/ComputableLiveData", b"refreshRunnable", b"Ljava/lang/Runnable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ComputableLiveData#refreshRunnable>
pub fn[T] ComputableLiveData::get_refresh_runnable(
  self : ComputableLiveData[T],
) -> @JavaLang.Runnable {
  match f_computable_live_data__refresh_runnable.get_obj(self.0) {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.Runnable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.Runnable::from_jobject(obj)
  }
}

///|
let m_computable_live_data__compute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ComputableLiveData", b"compute", b"()Ljava/lang/Object;",
  false,
)

///|
/// signature: ()TT;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ComputableLiveData#compute()>
pub fn[T : @JniRuntime.JavaObject] ComputableLiveData::compute(
  self : ComputableLiveData[T],
) -> T? {
  let value = m_computable_live_data__compute.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_computable_live_data__invalidate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ComputableLiveData", b"invalidate", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ComputableLiveData#invalidate()>
pub fn[T] ComputableLiveData::invalidate(self : ComputableLiveData[T]) -> Unit {
  m_computable_live_data__invalidate.invoke_void_0(self.0)
}

///|
let m_computable_live_data__live_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ComputableLiveData", b"getLiveData", b"()Landroidx/lifecycle/LiveData;",
  false,
)

///|
/// signature: ()Landroidx/lifecycle/LiveData<TT;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ComputableLiveData#getLiveData()>
pub fn[T] ComputableLiveData::live_data(
  self : ComputableLiveData[T],
) -> LiveData[T] {
  let value = m_computable_live_data__live_data.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      LiveData::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LiveData::from_jobject(obj)
  }
}

///|
let m_computable_live_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ComputableLiveData", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ComputableLiveData#ComputableLiveData()>
pub fn[T] ComputableLiveData::new() -> ComputableLiveData[T] {
  let made = m_computable_live_data__new.invoke_new_0()
  match made {
    Some(obj) => ComputableLiveData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ComputableLiveData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_computable_live_data__new_executor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ComputableLiveData", b"<init>", b"(Ljava/util/concurrent/Executor;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ComputableLiveData#ComputableLiveData(java.util.concurrent.Executor)>
pub fn[T, W : @JavaUtilConcurrent.IsExecutor] ComputableLiveData::new_executor(
  executor : W,
) -> ComputableLiveData[T] {
  let made = m_computable_live_data__new_executor.invoke_new_obj(
    executor.as_executor().as_jobject(),
  )
  match made {
    Some(obj) => ComputableLiveData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ComputableLiveData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T] ComputableLiveData::cast(
  obj : W,
) -> ComputableLiveData[T]? {
  @JniRuntime.cast(obj.as_jobject())
}
