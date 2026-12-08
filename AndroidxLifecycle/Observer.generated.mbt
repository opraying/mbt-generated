///|
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Observer>
/// java: androidx.lifecycle.Observer
pub struct Observer[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for Observer[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for Observer[T] with fn from_jobject(obj) {
  Observer(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for Observer[T] with fn static_class_name() {
  Some(b"androidx/lifecycle/Observer")
}

///|
pub impl[T] Eq for Observer[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for Observer[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for Observer[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Observer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Observer with Eq::{equal, not_equal}

///|
pub extend Observer with Hash::{hash_combine, hash}

///|
pub extend Observer with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for Observer[T] with fn to_repr(self) {
  @debug.Repr::opaque_("Observer", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Observer with @debug.Debug::{to_repr}

///|
pub(open) trait IsObserver {
  fn as_observer(Self) -> Observer[@JniRuntime.JObject]
}

///|
pub impl[T] IsObserver for Observer[T] with fn as_observer(self) {
  Observer::from_jobject(self.0)
}

///|
pub extend Observer with IsObserver::{as_observer}

///|
pub impl[T] @JavaLang.IsObject for Observer[T] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Observer with @JavaLang.IsObject::{as_object}

///|
let m_observer__on_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/Observer", b"onChanged", b"(Ljava/lang/Object;)V", false,
)

///|
/// signature: (TT;)V
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Observer#onChanged(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] Observer::on_changed(
  self : Observer[T],
  arg0 : T,
) -> Unit {
  m_observer__on_changed.invoke_void_obj(self.0, arg0.as_jobject())
}

///|
pub fn[W : @JniRuntime.JavaObject, T] Observer::cast(obj : W) -> Observer[T]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.lifecycle.Observer.onChanged`.
pub fn[T : @JniRuntime.JavaObject] Observer::implement(
  on_changed : (T?) -> Unit raise?,
) -> Observer[T] raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"androidx/lifecycle/Observer"], (
    __sig,
    __args,
  ) => {
    if __sig == "onChanged(Ljava/lang/Object;)V" && __args.length() >= 1 {
      let __a0 : T? = match __args[0] {
        None => None
        Some(obj) => Some(T::from_jobject(obj))
      }
      on_changed(__a0)
      None
    } else {
      None
    }
  })
  Observer::from_jobject(__proxy)
}
