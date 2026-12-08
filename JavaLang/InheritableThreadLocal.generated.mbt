///|
/// This class extends `ThreadLocal` to provide inheritance of values from parent thread to child thread: when a child thread is created, the child receives initial values for all inheritable
/// signature: <T:Ljava/lang/Object;>Ljava/lang/ThreadLocal<TT;>;
/// Docs: <https://developer.android.com/reference/java/lang/InheritableThreadLocal>
/// java: java.lang.InheritableThreadLocal
pub struct InheritableThreadLocal[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for InheritableThreadLocal[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for InheritableThreadLocal[T] with fn from_jobject(
  obj,
) {
  InheritableThreadLocal(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for InheritableThreadLocal[T] with fn static_class_name() {
  Some(b"java/lang/InheritableThreadLocal")
}

///|
pub impl[T] Eq for InheritableThreadLocal[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for InheritableThreadLocal[T] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for InheritableThreadLocal[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InheritableThreadLocal with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InheritableThreadLocal with Eq::{equal, not_equal}

///|
pub extend InheritableThreadLocal with Hash::{hash_combine, hash}

///|
pub extend InheritableThreadLocal with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for InheritableThreadLocal[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InheritableThreadLocal",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InheritableThreadLocal with @debug.Debug::{to_repr}

///|
pub(open) trait IsInheritableThreadLocal {
  fn as_inheritable_thread_local(Self) -> InheritableThreadLocal[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T] IsInheritableThreadLocal for InheritableThreadLocal[T] with fn as_inheritable_thread_local(
  self,
) {
  InheritableThreadLocal::from_jobject(self.0)
}

///|
pub extend InheritableThreadLocal with IsInheritableThreadLocal::{
  as_inheritable_thread_local,
}

///|
pub impl[T] IsObject for InheritableThreadLocal[T] with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend InheritableThreadLocal with IsObject::{as_object}

///|
pub impl[T] IsThreadLocal for InheritableThreadLocal[T] with fn as_thread_local(
  self,
) {
  ThreadLocal::from_jobject(self.0)
}

///|
pub extend InheritableThreadLocal with IsThreadLocal::{as_thread_local}

///|
let m_inheritable_thread_local__child_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/InheritableThreadLocal", b"childValue", b"(Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Computes the child's initial value for this inheritable thread-local variable as a function of the parent's value at the time the child thread is created.
/// signature: (TT;)TT;
/// Docs: <https://developer.android.com/reference/java/lang/InheritableThreadLocal#childValue(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] InheritableThreadLocal::child_value(
  self : InheritableThreadLocal[T],
  parent_value : T,
) -> T? {
  let value = m_inheritable_thread_local__child_value.invoke_obj_obj(
    self.0,
    parent_value.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_inheritable_thread_local__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/InheritableThreadLocal", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/InheritableThreadLocal#InheritableThreadLocal()>
pub fn[T] InheritableThreadLocal::new() -> InheritableThreadLocal[T] {
  let made = m_inheritable_thread_local__new.invoke_new_0()
  match made {
    Some(obj) => InheritableThreadLocal::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InheritableThreadLocal::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T] InheritableThreadLocal::cast(
  obj : W,
) -> InheritableThreadLocal[T]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the current thread's "initial value" for this thread-local variable.
/// signature: ()TT;
/// Docs: <https://developer.android.com/reference/java/lang/ThreadLocal#initialValue()>
pub fn[T : @JniRuntime.JavaObject] InheritableThreadLocal::initial_value(
  self : InheritableThreadLocal[T],
) -> T? {
  let super_ : ThreadLocal[T] = ThreadLocal::from_jobject(self.0)
  super_.initial_value()
}

///|
/// Returns the value in the current thread's copy of this thread-local variable.
/// signature: ()TT;
/// Docs: <https://developer.android.com/reference/java/lang/ThreadLocal#get()>
pub fn[T : @JniRuntime.JavaObject] InheritableThreadLocal::get(
  self : InheritableThreadLocal[T],
) -> T? {
  let super_ : ThreadLocal[T] = ThreadLocal::from_jobject(self.0)
  super_.get()
}

///|
/// Sets the current thread's copy of this thread-local variable to the specified value.
/// signature: (TT;)V
/// Docs: <https://developer.android.com/reference/java/lang/ThreadLocal#set(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] InheritableThreadLocal::set(
  self : InheritableThreadLocal[T],
  value : T,
) -> Unit {
  let super_ : ThreadLocal[T] = ThreadLocal::from_jobject(self.0)
  super_.set(value)
}

///|
/// Removes the current thread's value for this thread-local variable.
/// Docs: <https://developer.android.com/reference/java/lang/ThreadLocal#remove()>
pub fn[T] InheritableThreadLocal::remove(
  self : InheritableThreadLocal[T],
) -> Unit {
  let super_ : ThreadLocal[T] = ThreadLocal::from_jobject(self.0)
  super_.remove()
}
