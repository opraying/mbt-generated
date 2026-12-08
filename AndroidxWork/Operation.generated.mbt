///|
/// An object that provides information about the execution of an asynchronous command being performed by `WorkManager`.
/// Docs: <https://developer.android.com/reference/androidx/work/Operation>
/// java: androidx.work.Operation
pub struct Operation(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Operation with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Operation with fn from_jobject(obj) {
  Operation(obj)
}

///|
pub impl @JniRuntime.JavaObject for Operation with fn static_class_name() {
  Some(b"androidx/work/Operation")
}

///|
pub impl Eq for Operation with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Operation with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Operation with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Operation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Operation with Eq::{equal, not_equal}

///|
pub extend Operation with Hash::{hash_combine, hash}

///|
pub extend Operation with Show::{output, to_string}

///|
pub impl @debug.Debug for Operation with fn to_repr(self) {
  @debug.Repr::opaque_("Operation", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Operation with @debug.Debug::{to_repr}

///|
pub(open) trait IsOperation {
  fn as_operation(Self) -> Operation
}

///|
pub impl IsOperation for Operation with fn as_operation(self) {
  self
}

///|
pub extend Operation with IsOperation::{as_operation}

///|
pub impl @JavaLang.IsObject for Operation with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Operation with @JavaLang.IsObject::{as_object}

///|
let f_operation__in_progress : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/Operation", b"IN_PROGRESS", b"Landroidx/work/Operation$State$IN_PROGRESS;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Operation#IN_PROGRESS>
pub fn Operation::get_in_progress() -> Operation_State_IN_PROGRESS? {
  match f_operation__in_progress.get_static_obj() {
    None => None
    Some(obj) => Some(Operation_State_IN_PROGRESS::from_jobject(obj))
  }
}

///|
let f_operation__success : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/Operation", b"SUCCESS", b"Landroidx/work/Operation$State$SUCCESS;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Operation#SUCCESS>
pub fn Operation::get_success() -> Operation_State_SUCCESS? {
  match f_operation__success.get_static_obj() {
    None => None
    Some(obj) => Some(Operation_State_SUCCESS::from_jobject(obj))
  }
}

///|
let m_operation__result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Operation", b"getResult", b"()Lcom/google/common/util/concurrent/ListenableFuture;",
  false,
)

///|
/// Gets a `ListenableFuture` for the terminal state of the `Operation`.
/// signature: ()Lcom/google/common/util/concurrent/ListenableFuture<Landroidx/work/Operation$State$SUCCESS;>;
/// Docs: <https://developer.android.com/reference/androidx/work/Operation#getResult()>
pub fn Operation::result(
  self : Operation,
) -> @ComGoogleCommonUtilConcurrent.ListenableFuture[Operation_State_SUCCESS] {
  let value = m_operation__result.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @ComGoogleCommonUtilConcurrent.ListenableFuture::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @ComGoogleCommonUtilConcurrent.ListenableFuture::from_jobject(obj)
  }
}

///|
let m_operation__state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Operation", b"getState", b"()Landroidx/lifecycle/LiveData;", false,
)

///|
/// Gets a `LiveData` of the Operation `State`.
/// signature: ()Landroidx/lifecycle/LiveData<Landroidx/work/Operation$State;>;
/// Docs: <https://developer.android.com/reference/androidx/work/Operation#getState()>
pub fn Operation::state(
  self : Operation,
) -> @AndroidxLifecycle.LiveData[Operation_State] {
  let value = m_operation__state.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxLifecycle.LiveData::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxLifecycle.LiveData::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Operation::cast(obj : T) -> Operation? {
  @JniRuntime.cast(obj.as_jobject())
}
