///|
/// This class represents an observable object, or "data" in the model-view paradigm.
/// Docs: <https://developer.android.com/reference/java/util/Observable>
/// java: java.util.Observable
pub struct Observable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Observable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Observable with fn from_jobject(obj) {
  Observable(obj)
}

///|
pub impl @JniRuntime.JavaObject for Observable with fn static_class_name() {
  Some(b"java/util/Observable")
}

///|
pub impl Eq for Observable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Observable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Observable with fn output(self, logger) {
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
pub impl @debug.Debug for Observable with fn to_repr(self) {
  @debug.Repr::opaque_("Observable", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Observable with @debug.Debug::{to_repr}

///|
pub(open) trait IsObservable {
  fn as_observable(Self) -> Observable
}

///|
pub impl IsObservable for Observable with fn as_observable(self) {
  self
}

///|
pub extend Observable with IsObservable::{as_observable}

///|
pub impl @JavaLang.IsObject for Observable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Observable with @JavaLang.IsObject::{as_object}

///|
let m_observable__add_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Observable", b"addObserver", b"(Ljava/util/Observer;)V", false,
)

///|
/// Adds an observer to the set of observers for this object, provided that it is not the same as some observer already in the set.
/// Docs: <https://developer.android.com/reference/java/util/Observable#addObserver(java.util.Observer)>
pub fn[T : IsObserver] Observable::add_observer(
  self : Observable,
  o : T,
) -> Unit {
  m_observable__add_observer.invoke_void_obj(
    self.0,
    o.as_observer().as_jobject(),
  )
}

///|
let m_observable__clear_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Observable", b"clearChanged", b"()V", false,
)

///|
/// Indicates that this object has no longer changed, or that it has already notified all of its observers of its most recent change, so that the `hasChanged` method will now return `false`.
/// Docs: <https://developer.android.com/reference/java/util/Observable#clearChanged()>
pub fn Observable::clear_changed(self : Observable) -> Unit {
  m_observable__clear_changed.invoke_void_0(self.0)
}

///|
let m_observable__count_observers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Observable", b"countObservers", b"()I", false,
)

///|
/// Returns the number of observers of this `Observable` object.
/// Docs: <https://developer.android.com/reference/java/util/Observable#countObservers()>
pub fn Observable::count_observers(self : Observable) -> Int32 {
  let value = m_observable__count_observers.invoke_i32_0(self.0)
  value
}

///|
let m_observable__delete_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Observable", b"deleteObserver", b"(Ljava/util/Observer;)V", false,
)

///|
/// Deletes an observer from the set of observers of this object.
/// Docs: <https://developer.android.com/reference/java/util/Observable#deleteObserver(java.util.Observer)>
pub fn[T : IsObserver] Observable::delete_observer(
  self : Observable,
  o : T,
) -> Unit {
  m_observable__delete_observer.invoke_void_obj(
    self.0,
    o.as_observer().as_jobject(),
  )
}

///|
let m_observable__delete_observers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Observable", b"deleteObservers", b"()V", false,
)

///|
/// Clears the observer list so that this object no longer has any observers.
/// Docs: <https://developer.android.com/reference/java/util/Observable#deleteObservers()>
pub fn Observable::delete_observers(self : Observable) -> Unit {
  m_observable__delete_observers.invoke_void_0(self.0)
}

///|
let m_observable__has_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Observable", b"hasChanged", b"()Z", false,
)

///|
/// Tests if this object has changed.
/// Docs: <https://developer.android.com/reference/java/util/Observable#hasChanged()>
pub fn Observable::has_changed(self : Observable) -> Bool {
  let value = m_observable__has_changed.invoke_bool_0(self.0)
  value
}

///|
let m_observable__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Observable", b"<init>", b"()V", false,
)

///|
/// Construct an Observable with zero Observers.
/// Docs: <https://developer.android.com/reference/java/util/Observable#Observable()>
pub fn Observable::new() -> Observable {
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
let m_observable__notify_observers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Observable", b"notifyObservers", b"()V", false,
)

///|
/// If this object has changed, as indicated by the `hasChanged` method, then notify all of its observers and then call the `clearChanged` method to indicate that this object has no longer
/// Docs: <https://developer.android.com/reference/java/util/Observable#notifyObservers()>
pub fn Observable::notify_observers(self : Observable) -> Unit {
  m_observable__notify_observers.invoke_void_0(self.0)
}

///|
let m_observable__notify_observers_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Observable", b"notifyObservers", b"(Ljava/lang/Object;)V", false,
)

///|
/// If this object has changed, as indicated by the `hasChanged` method, then notify all of its observers and then call the `clearChanged` method to indicate that this object has no longer
/// Docs: <https://developer.android.com/reference/java/util/Observable#notifyObservers(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Observable::notify_observers_object(
  self : Observable,
  arg : T,
) -> Unit {
  m_observable__notify_observers_object.invoke_void_obj(
    self.0,
    arg.as_object().as_jobject(),
  )
}

///|
let m_observable__set_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Observable", b"setChanged", b"()V", false,
)

///|
/// Marks this `Observable` object as having been changed; the `hasChanged` method will now return `true`.
/// Docs: <https://developer.android.com/reference/java/util/Observable#setChanged()>
pub fn Observable::set_changed(self : Observable) -> Unit {
  m_observable__set_changed.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] Observable::cast(obj : T) -> Observable? {
  @JniRuntime.cast(obj.as_jobject())
}
