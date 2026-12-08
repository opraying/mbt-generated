///|
/// signature: <V:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/AtomicReference>
/// java: androidx.lifecycle.AtomicReference
pub struct AtomicReference[V](@JniRuntime.JObject)

///|
pub impl[V] @JniRuntime.JavaObject for AtomicReference[V] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[V] @JniRuntime.JavaObject for AtomicReference[V] with fn from_jobject(
  obj,
) {
  AtomicReference(obj)
}

///|
pub impl[V] @JniRuntime.JavaObject for AtomicReference[V] with fn static_class_name() {
  Some(b"androidx/lifecycle/AtomicReference")
}

///|
pub impl[V] Eq for AtomicReference[V] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[V] Hash for AtomicReference[V] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[V] Show for AtomicReference[V] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AtomicReference with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AtomicReference with Eq::{equal, not_equal}

///|
pub extend AtomicReference with Hash::{hash_combine, hash}

///|
pub extend AtomicReference with Show::{output, to_string}

///|
pub impl[V] @debug.Debug for AtomicReference[V] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AtomicReference",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AtomicReference with @debug.Debug::{to_repr}

///|
pub(open) trait IsAtomicReference {
  fn as_atomic_reference(Self) -> AtomicReference[@JniRuntime.JObject]
}

///|
pub impl[V] IsAtomicReference for AtomicReference[V] with fn as_atomic_reference(
  self,
) {
  AtomicReference::from_jobject(self.0)
}

///|
pub extend AtomicReference with IsAtomicReference::{as_atomic_reference}

///|
pub impl[V] @JavaLang.IsObject for AtomicReference[V] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AtomicReference with @JavaLang.IsObject::{as_object}

///|
let m_atomic_reference__compare_and_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/AtomicReference", b"compareAndSet", b"(Ljava/lang/Object;Ljava/lang/Object;)Z",
  false,
)

///|
/// signature: (TV;TV;)Z
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/AtomicReference#compareAndSet(java.lang.Object,%20java.lang.Object)>
pub fn[V : @JniRuntime.JavaObject] AtomicReference::compare_and_set(
  self : AtomicReference[V],
  expected_value : V,
  new_value : V,
) -> Bool {
  let args = m_atomic_reference__compare_and_set.borrow_args(2)
  let held0 = expected_value.as_jobject()
  args.set_obj(0, held0)
  let held1 = new_value.as_jobject()
  args.set_obj(1, held1)
  let value = m_atomic_reference__compare_and_set.invoke_bool(self.0, args)
  m_atomic_reference__compare_and_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_atomic_reference__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/AtomicReference", b"get", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TV;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/AtomicReference#get()>
pub fn[V : @JniRuntime.JavaObject] AtomicReference::get(
  self : AtomicReference[V],
) -> V? {
  let value = m_atomic_reference__get.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_atomic_reference__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/AtomicReference", b"<init>", b"(Ljava/lang/Object;)V", false,
)

///|
/// signature: (TV;)V
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/AtomicReference#AtomicReference(java.lang.Object)>
pub fn[V : @JniRuntime.JavaObject] AtomicReference::new(
  initial_value : V,
) -> AtomicReference[V] {
  let made = m_atomic_reference__new.invoke_new_obj(initial_value.as_jobject())
  match made {
    Some(obj) => AtomicReference::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AtomicReference::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject, V] AtomicReference::cast(
  obj : T,
) -> AtomicReference[V]? {
  @JniRuntime.cast(obj.as_jobject())
}
