///|
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/android/database/Observable>
/// java: android.database.Observable
pub struct Observable[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for Observable[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for Observable[T] with fn from_jobject(obj) {
  Observable(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for Observable[T] with fn static_class_name() {
  Some(b"android/database/Observable")
}

///|
pub impl[T] Eq for Observable[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for Observable[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for Observable[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Observable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Observable with Eq::{equal, not_equal}

///|
pub extend Observable with Hash::{hash_combine, hash}

///|
pub extend Observable with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for Observable[T] with fn to_repr(self) {
  @debug.Repr::opaque_("Observable", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Observable with @debug.Debug::{to_repr}

///|
pub(open) trait IsObservable {
  fn as_observable(Self) -> Observable[@JniRuntime.JObject]
}

///|
pub impl[T] IsObservable for Observable[T] with fn as_observable(self) {
  Observable::from_jobject(self.0)
}

///|
pub extend Observable with IsObservable::{as_observable}

///|
pub impl[T] @JavaLang.IsObject for Observable[T] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Observable with @JavaLang.IsObject::{as_object}

///|
let f_observable__m_observers : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/database/Observable", b"mObservers", b"Ljava/util/ArrayList;", false,
)

///|
/// signature: Ljava/util/ArrayList<TT;>;
/// Docs: <https://developer.android.com/reference/android/database/Observable#mObservers>
pub fn[T] Observable::get_m_observers(
  self : Observable[T],
) -> @JavaUtil.ArrayList[@JniRuntime.JObject]? {
  match f_observable__m_observers.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaUtil.ArrayList::from_jobject(obj))
  }
}

///|
let m_observable__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Observable", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Observable#Observable()>
pub fn[T] Observable::new() -> Observable[T] {
  let made = m_observable__new.invoke_new_0()
  match made {
    Some(obj) => Observable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Observable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_observable__register_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Observable", b"registerObserver", b"(Ljava/lang/Object;)V",
  false,
)

///|
/// signature: (TT;)V
/// Docs: <https://developer.android.com/reference/android/database/Observable#registerObserver(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] Observable::register_observer(
  self : Observable[T],
  observer : T,
) -> Unit {
  m_observable__register_observer.invoke_void_obj(self.0, observer.as_jobject())
}

///|
let m_observable__unregister_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Observable", b"unregisterAll", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Observable#unregisterAll()>
pub fn[T] Observable::unregister_all(self : Observable[T]) -> Unit {
  m_observable__unregister_all.invoke_void_0(self.0)
}

///|
let m_observable__unregister_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Observable", b"unregisterObserver", b"(Ljava/lang/Object;)V",
  false,
)

///|
/// signature: (TT;)V
/// Docs: <https://developer.android.com/reference/android/database/Observable#unregisterObserver(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] Observable::unregister_observer(
  self : Observable[T],
  observer : T,
) -> Unit {
  m_observable__unregister_observer.invoke_void_obj(
    self.0,
    observer.as_jobject(),
  )
}

///|
pub fn[W : @JniRuntime.JavaObject, T] Observable::cast(
  obj : W,
) -> Observable[T]? {
  @JniRuntime.cast(obj.as_jobject())
}
