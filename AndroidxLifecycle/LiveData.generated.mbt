///|
/// LiveData is a data holder class that can be observed within a given lifecycle.
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData>
/// java: androidx.lifecycle.LiveData
pub struct LiveData[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for LiveData[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for LiveData[T] with fn from_jobject(obj) {
  LiveData(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for LiveData[T] with fn static_class_name() {
  Some(b"androidx/lifecycle/LiveData")
}

///|
pub impl[T] Eq for LiveData[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for LiveData[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for LiveData[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LiveData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LiveData with Eq::{equal, not_equal}

///|
pub extend LiveData with Hash::{hash_combine, hash}

///|
pub extend LiveData with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for LiveData[T] with fn to_repr(self) {
  @debug.Repr::opaque_("LiveData", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend LiveData with @debug.Debug::{to_repr}

///|
pub(open) trait IsLiveData {
  fn as_live_data(Self) -> LiveData[@JniRuntime.JObject]
}

///|
pub impl[T] IsLiveData for LiveData[T] with fn as_live_data(self) {
  LiveData::from_jobject(self.0)
}

///|
pub extend LiveData with IsLiveData::{as_live_data}

///|
pub impl[T] @JavaLang.IsObject for LiveData[T] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LiveData with @JavaLang.IsObject::{as_object}

///|
let m_live_data__has_active_observers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LiveData", b"hasActiveObservers", b"()Z", false,
)

///|
/// Returns true if this LiveData has active observers.
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#hasActiveObservers()>
pub fn[T] LiveData::has_active_observers(self : LiveData[T]) -> Bool {
  let value = m_live_data__has_active_observers.invoke_bool_0(self.0)
  value
}

///|
let m_live_data__has_observers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LiveData", b"hasObservers", b"()Z", false,
)

///|
/// Returns true if this LiveData has observers.
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#hasObservers()>
pub fn[T] LiveData::has_observers(self : LiveData[T]) -> Bool {
  let value = m_live_data__has_observers.invoke_bool_0(self.0)
  value
}

///|
let m_live_data__is_initialized : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LiveData", b"isInitialized", b"()Z", false,
)

///|
/// Returns whether an explicit value has been set on this LiveData.
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#isInitialized()>
pub fn[T] LiveData::is_initialized(self : LiveData[T]) -> Bool {
  let value = m_live_data__is_initialized.invoke_bool_0(self.0)
  value
}

///|
let m_live_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LiveData", b"<init>", b"()V", false,
)

///|
/// Creates a LiveData with no value assigned to it.
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#LiveData()>
pub fn[T] LiveData::new() -> LiveData[T] {
  let made = m_live_data__new.invoke_new_0()
  match made {
    Some(obj) => LiveData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LiveData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_live_data__new_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LiveData", b"<init>", b"(Ljava/lang/Object;)V", false,
)

///|
/// Creates a LiveData initialized with the given `value`.
/// signature: (TT;)V
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#LiveData(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] LiveData::new_object(
  value : T,
) -> LiveData[T] {
  let made = m_live_data__new_object.invoke_new_obj(value.as_jobject())
  match made {
    Some(obj) => LiveData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LiveData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_live_data__observe : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LiveData", b"observe", b"(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V",
  false,
)

///|
/// Adds the given observer to the observers list within the lifespan of the given owner.
/// signature: (Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#observe(androidx.lifecycle.LifecycleOwner,%20androidx.lifecycle.Observer)>
pub fn[T, T0 : IsLifecycleOwner, T1 : IsObserver] LiveData::observe(
  self : LiveData[T],
  owner : T0,
  observer : T1,
) -> Unit {
  m_live_data__observe.invoke_void_obj_obj(
    self.0,
    owner.as_lifecycle_owner().as_jobject(),
    observer.as_observer().as_jobject(),
  )
}

///|
let m_live_data__observe_forever : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LiveData", b"observeForever", b"(Landroidx/lifecycle/Observer;)V",
  false,
)

///|
/// Adds the given observer to the observers list.
/// signature: (Landroidx/lifecycle/Observer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#observeForever(androidx.lifecycle.Observer)>
pub fn[T, W : IsObserver] LiveData::observe_forever(
  self : LiveData[T],
  observer : W,
) -> Unit {
  m_live_data__observe_forever.invoke_void_obj(
    self.0,
    observer.as_observer().as_jobject(),
  )
}

///|
let m_live_data__on_active : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LiveData", b"onActive", b"()V", false,
)

///|
/// Called when the number of active observers change from 0 to 1.
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#onActive()>
pub fn[T] LiveData::on_active(self : LiveData[T]) -> Unit {
  m_live_data__on_active.invoke_void_0(self.0)
}

///|
let m_live_data__on_inactive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LiveData", b"onInactive", b"()V", false,
)

///|
/// Called when the number of active observers change from 1 to 0.
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#onInactive()>
pub fn[T] LiveData::on_inactive(self : LiveData[T]) -> Unit {
  m_live_data__on_inactive.invoke_void_0(self.0)
}

///|
let m_live_data__post_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LiveData", b"postValue", b"(Ljava/lang/Object;)V", false,
)

///|
/// Posts a task to a main thread to set the given value.
/// signature: (TT;)V
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#postValue(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] LiveData::post_value(
  self : LiveData[T],
  value : T,
) -> Unit {
  m_live_data__post_value.invoke_void_obj(self.0, value.as_jobject())
}

///|
let m_live_data__remove_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LiveData", b"removeObserver", b"(Landroidx/lifecycle/Observer;)V",
  false,
)

///|
/// Removes the given observer from the observers list.
/// signature: (Landroidx/lifecycle/Observer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#removeObserver(androidx.lifecycle.Observer)>
pub fn[T, W : IsObserver] LiveData::remove_observer(
  self : LiveData[T],
  observer : W,
) -> Unit {
  m_live_data__remove_observer.invoke_void_obj(
    self.0,
    observer.as_observer().as_jobject(),
  )
}

///|
let m_live_data__remove_observers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LiveData", b"removeObservers", b"(Landroidx/lifecycle/LifecycleOwner;)V",
  false,
)

///|
/// Removes all observers that are tied to the given `LifecycleOwner`.
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#removeObservers(androidx.lifecycle.LifecycleOwner)>
pub fn[T, W : IsLifecycleOwner] LiveData::remove_observers(
  self : LiveData[T],
  owner : W,
) -> Unit {
  m_live_data__remove_observers.invoke_void_obj(
    self.0,
    owner.as_lifecycle_owner().as_jobject(),
  )
}

///|
let m_live_data__set_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LiveData", b"setValue", b"(Ljava/lang/Object;)V", false,
)

///|
/// Sets the value. If there are active observers, the value will be dispatched to them.
/// signature: (TT;)V
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#setValue(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] LiveData::set_value(
  self : LiveData[T],
  value : T,
) -> Unit {
  m_live_data__set_value.invoke_void_obj(self.0, value.as_jobject())
}

///|
let m_live_data__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LiveData", b"getValue", b"()Ljava/lang/Object;", false,
)

///|
/// Returns the current value.
/// signature: ()TT;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#getValue()>
pub fn[T : @JniRuntime.JavaObject] LiveData::value(self : LiveData[T]) -> T? {
  let value = m_live_data__value.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T] LiveData::cast(obj : W) -> LiveData[T]? {
  @JniRuntime.cast(obj.as_jobject())
}
