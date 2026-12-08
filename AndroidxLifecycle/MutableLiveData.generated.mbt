///|
/// `LiveData` which publicly exposes `#setValue(T)` and `#postValue(T)` method.
/// signature: <T:Ljava/lang/Object;>Landroidx/lifecycle/LiveData<TT;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/MutableLiveData>
/// java: androidx.lifecycle.MutableLiveData
pub struct MutableLiveData[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for MutableLiveData[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for MutableLiveData[T] with fn from_jobject(
  obj,
) {
  MutableLiveData(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for MutableLiveData[T] with fn static_class_name() {
  Some(b"androidx/lifecycle/MutableLiveData")
}

///|
pub impl[T] Eq for MutableLiveData[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for MutableLiveData[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for MutableLiveData[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MutableLiveData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MutableLiveData with Eq::{equal, not_equal}

///|
pub extend MutableLiveData with Hash::{hash_combine, hash}

///|
pub extend MutableLiveData with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for MutableLiveData[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MutableLiveData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MutableLiveData with @debug.Debug::{to_repr}

///|
pub(open) trait IsMutableLiveData {
  fn as_mutable_live_data(Self) -> MutableLiveData[@JniRuntime.JObject]
}

///|
pub impl[T] IsMutableLiveData for MutableLiveData[T] with fn as_mutable_live_data(
  self,
) {
  MutableLiveData::from_jobject(self.0)
}

///|
pub extend MutableLiveData with IsMutableLiveData::{as_mutable_live_data}

///|
pub impl[T] IsLiveData for MutableLiveData[T] with fn as_live_data(self) {
  LiveData::from_jobject(self.0)
}

///|
pub extend MutableLiveData with IsLiveData::{as_live_data}

///|
pub impl[T] @JavaLang.IsObject for MutableLiveData[T] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MutableLiveData with @JavaLang.IsObject::{as_object}

///|
let m_mutable_live_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/MutableLiveData", b"<init>", b"()V", false,
)

///|
/// Creates a MutableLiveData with no value assigned to it.
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/MutableLiveData#MutableLiveData()>
pub fn[T] MutableLiveData::new() -> MutableLiveData[T] {
  let made = m_mutable_live_data__new.invoke_new_0()
  match made {
    Some(obj) => MutableLiveData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MutableLiveData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_mutable_live_data__new_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/MutableLiveData", b"<init>", b"(Ljava/lang/Object;)V", false,
)

///|
/// Creates a MutableLiveData initialized with the given `value`.
/// signature: (TT;)V
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/MutableLiveData#MutableLiveData(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] MutableLiveData::new_object(
  value : T,
) -> MutableLiveData[T] {
  let made = m_mutable_live_data__new_object.invoke_new_obj(value.as_jobject())
  match made {
    Some(obj) => MutableLiveData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MutableLiveData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_mutable_live_data__post_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/MutableLiveData", b"postValue", b"(Ljava/lang/Object;)V",
  false,
)

///|
/// signature: (TT;)V
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/MutableLiveData#postValue(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] MutableLiveData::post_value(
  self : MutableLiveData[T],
  value : T,
) -> Unit {
  m_mutable_live_data__post_value.invoke_void_obj(self.0, value.as_jobject())
}

///|
let m_mutable_live_data__set_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/MutableLiveData", b"setValue", b"(Ljava/lang/Object;)V", false,
)

///|
/// signature: (TT;)V
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/MutableLiveData#setValue(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] MutableLiveData::set_value(
  self : MutableLiveData[T],
  value : T,
) -> Unit {
  m_mutable_live_data__set_value.invoke_void_obj(self.0, value.as_jobject())
}

///|
pub fn[W : @JniRuntime.JavaObject, T] MutableLiveData::cast(
  obj : W,
) -> MutableLiveData[T]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Adds the given observer to the observers list within the lifespan of the given owner.
/// signature: (Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#observe(androidx.lifecycle.LifecycleOwner,%20androidx.lifecycle.Observer)>
pub fn[T, T0 : IsLifecycleOwner, T1 : IsObserver] MutableLiveData::observe(
  self : MutableLiveData[T],
  owner : T0,
  observer : T1,
) -> Unit {
  let super_ : LiveData[T] = LiveData::from_jobject(self.0)
  super_.observe(owner, observer)
}

///|
/// Adds the given observer to the observers list.
/// signature: (Landroidx/lifecycle/Observer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#observeForever(androidx.lifecycle.Observer)>
pub fn[T, W : IsObserver] MutableLiveData::observe_forever(
  self : MutableLiveData[T],
  observer : W,
) -> Unit {
  let super_ : LiveData[T] = LiveData::from_jobject(self.0)
  super_.observe_forever(observer)
}

///|
/// Removes the given observer from the observers list.
/// signature: (Landroidx/lifecycle/Observer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#removeObserver(androidx.lifecycle.Observer)>
pub fn[T, W : IsObserver] MutableLiveData::remove_observer(
  self : MutableLiveData[T],
  observer : W,
) -> Unit {
  let super_ : LiveData[T] = LiveData::from_jobject(self.0)
  super_.remove_observer(observer)
}

///|
/// Removes all observers that are tied to the given `LifecycleOwner`.
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#removeObservers(androidx.lifecycle.LifecycleOwner)>
pub fn[T, W : IsLifecycleOwner] MutableLiveData::remove_observers(
  self : MutableLiveData[T],
  owner : W,
) -> Unit {
  let super_ : LiveData[T] = LiveData::from_jobject(self.0)
  super_.remove_observers(owner)
}

///|
/// Returns the current value.
/// signature: ()TT;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#getValue()>
pub fn[T : @JniRuntime.JavaObject] MutableLiveData::value(
  self : MutableLiveData[T],
) -> T? {
  let super_ : LiveData[T] = LiveData::from_jobject(self.0)
  super_.value()
}

///|
/// Returns whether an explicit value has been set on this LiveData.
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#isInitialized()>
pub fn[T] MutableLiveData::is_initialized(self : MutableLiveData[T]) -> Bool {
  let super_ : LiveData[T] = LiveData::from_jobject(self.0)
  super_.is_initialized()
}

///|
/// Called when the number of active observers change from 0 to 1.
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#onActive()>
pub fn[T] MutableLiveData::on_active(self : MutableLiveData[T]) -> Unit {
  let super_ : LiveData[T] = LiveData::from_jobject(self.0)
  super_.on_active()
}

///|
/// Called when the number of active observers change from 1 to 0.
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#onInactive()>
pub fn[T] MutableLiveData::on_inactive(self : MutableLiveData[T]) -> Unit {
  let super_ : LiveData[T] = LiveData::from_jobject(self.0)
  super_.on_inactive()
}

///|
/// Returns true if this LiveData has observers.
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#hasObservers()>
pub fn[T] MutableLiveData::has_observers(self : MutableLiveData[T]) -> Bool {
  let super_ : LiveData[T] = LiveData::from_jobject(self.0)
  super_.has_observers()
}

///|
/// Returns true if this LiveData has active observers.
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#hasActiveObservers()>
pub fn[T] MutableLiveData::has_active_observers(
  self : MutableLiveData[T],
) -> Bool {
  let super_ : LiveData[T] = LiveData::from_jobject(self.0)
  super_.has_active_observers()
}
