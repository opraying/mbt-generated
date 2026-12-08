///|
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/WeakReference>
/// java: androidx.lifecycle.WeakReference
pub struct WeakReference[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for WeakReference[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for WeakReference[T] with fn from_jobject(
  obj,
) {
  WeakReference(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for WeakReference[T] with fn static_class_name() {
  Some(b"androidx/lifecycle/WeakReference")
}

///|
pub impl[T] Eq for WeakReference[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for WeakReference[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for WeakReference[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WeakReference with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WeakReference with Eq::{equal, not_equal}

///|
pub extend WeakReference with Hash::{hash_combine, hash}

///|
pub extend WeakReference with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for WeakReference[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WeakReference",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WeakReference with @debug.Debug::{to_repr}

///|
pub(open) trait IsWeakReference {
  fn as_weak_reference(Self) -> WeakReference[@JniRuntime.JObject]
}

///|
pub impl[T] IsWeakReference for WeakReference[T] with fn as_weak_reference(self) {
  WeakReference::from_jobject(self.0)
}

///|
pub extend WeakReference with IsWeakReference::{as_weak_reference}

///|
pub impl[T] @JavaLang.IsObject for WeakReference[T] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WeakReference with @JavaLang.IsObject::{as_object}

///|
let m_weak_reference__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/WeakReference", b"get", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TT;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/WeakReference#get()>
pub fn[T : @JniRuntime.JavaObject] WeakReference::get(
  self : WeakReference[T],
) -> T? {
  let value = m_weak_reference__get.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_weak_reference__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/WeakReference", b"<init>", b"(Ljava/lang/Object;)V", false,
)

///|
/// signature: (TT;)V
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/WeakReference#WeakReference(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] WeakReference::new(
  reference : T,
) -> WeakReference[T] {
  let made = m_weak_reference__new.invoke_new_obj(reference.as_jobject())
  match made {
    Some(obj) => WeakReference::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WeakReference::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T] WeakReference::cast(
  obj : W,
) -> WeakReference[T]? {
  @JniRuntime.cast(obj.as_jobject())
}
