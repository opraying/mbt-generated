///|
/// This class provides thread-local variables.
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/java/lang/ThreadLocal>
/// java: java.lang.ThreadLocal
pub struct ThreadLocal[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for ThreadLocal[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for ThreadLocal[T] with fn from_jobject(obj) {
  ThreadLocal(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for ThreadLocal[T] with fn static_class_name() {
  Some(b"java/lang/ThreadLocal")
}

///|
pub impl[T] Eq for ThreadLocal[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for ThreadLocal[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for ThreadLocal[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ThreadLocal with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ThreadLocal with Eq::{equal, not_equal}

///|
pub extend ThreadLocal with Hash::{hash_combine, hash}

///|
pub extend ThreadLocal with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for ThreadLocal[T] with fn to_repr(self) {
  @debug.Repr::opaque_("ThreadLocal", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ThreadLocal with @debug.Debug::{to_repr}

///|
pub(open) trait IsThreadLocal {
  fn as_thread_local(Self) -> ThreadLocal[@JniRuntime.JObject]
}

///|
pub impl[T] IsThreadLocal for ThreadLocal[T] with fn as_thread_local(self) {
  ThreadLocal::from_jobject(self.0)
}

///|
pub extend ThreadLocal with IsThreadLocal::{as_thread_local}

///|
pub impl[T] IsObject for ThreadLocal[T] with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend ThreadLocal with IsObject::{as_object}

///|
let m_thread_local__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ThreadLocal", b"get", b"()Ljava/lang/Object;", false,
)

///|
/// Returns the value in the current thread's copy of this thread-local variable.
/// signature: ()TT;
/// Docs: <https://developer.android.com/reference/java/lang/ThreadLocal#get()>
pub fn[T : @JniRuntime.JavaObject] ThreadLocal::get(
  self : ThreadLocal[T],
) -> T? {
  let value = m_thread_local__get.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_thread_local__initial_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ThreadLocal", b"initialValue", b"()Ljava/lang/Object;", false,
)

///|
/// Returns the current thread's "initial value" for this thread-local variable.
/// signature: ()TT;
/// Docs: <https://developer.android.com/reference/java/lang/ThreadLocal#initialValue()>
pub fn[T : @JniRuntime.JavaObject] ThreadLocal::initial_value(
  self : ThreadLocal[T],
) -> T? {
  let value = m_thread_local__initial_value.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_thread_local__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ThreadLocal", b"<init>", b"()V", false,
)

///|
/// Creates a thread local variable.
/// Docs: <https://developer.android.com/reference/java/lang/ThreadLocal#ThreadLocal()>
pub fn[T] ThreadLocal::new() -> ThreadLocal[T] {
  let made = m_thread_local__new.invoke_new_0()
  match made {
    Some(obj) => ThreadLocal::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ThreadLocal::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_thread_local__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ThreadLocal", b"remove", b"()V", false,
)

///|
/// Removes the current thread's value for this thread-local variable.
/// Docs: <https://developer.android.com/reference/java/lang/ThreadLocal#remove()>
pub fn[T] ThreadLocal::remove(self : ThreadLocal[T]) -> Unit {
  m_thread_local__remove.invoke_void_0(self.0)
}

///|
let m_thread_local__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ThreadLocal", b"set", b"(Ljava/lang/Object;)V", false,
)

///|
/// Sets the current thread's copy of this thread-local variable to the specified value.
/// signature: (TT;)V
/// Docs: <https://developer.android.com/reference/java/lang/ThreadLocal#set(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] ThreadLocal::set(
  self : ThreadLocal[T],
  value : T,
) -> Unit {
  m_thread_local__set.invoke_void_obj(self.0, value.as_jobject())
}

///|
let m_thread_local__with_initial : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ThreadLocal", b"withInitial", b"(Ljava/util/function/Supplier;)Ljava/lang/ThreadLocal;",
  true,
)

///|
/// Creates a thread local variable.
/// signature: <S:Ljava/lang/Object;>(Ljava/util/function/Supplier<+TS;>;)Ljava/lang/ThreadLocal<TS;>;
/// Docs: <https://developer.android.com/reference/java/lang/ThreadLocal#withInitial(java.util.function.Supplier)>
pub fn[T : @JavaUtilFunction.IsSupplier] ThreadLocal::with_initial(
  supplier : T,
) -> ThreadLocal[@JniRuntime.JObject] {
  let value = m_thread_local__with_initial.invoke_static_obj_obj(
    supplier.as_supplier().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ThreadLocal::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ThreadLocal::from_jobject(obj)
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T] ThreadLocal::cast(
  obj : W,
) -> ThreadLocal[T]? {
  @JniRuntime.cast(obj.as_jobject())
}
