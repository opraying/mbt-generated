///|
/// signature: <T:Ljava/lang/Object;>Landroidx/lifecycle/MutableLiveData<TT;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/MediatorLiveData>
/// java: androidx.lifecycle.MediatorLiveData
pub struct MediatorLiveData[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for MediatorLiveData[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for MediatorLiveData[T] with fn from_jobject(
  obj,
) {
  MediatorLiveData(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for MediatorLiveData[T] with fn static_class_name() {
  Some(b"androidx/lifecycle/MediatorLiveData")
}

///|
pub impl[T] Eq for MediatorLiveData[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for MediatorLiveData[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for MediatorLiveData[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediatorLiveData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediatorLiveData with Eq::{equal, not_equal}

///|
pub extend MediatorLiveData with Hash::{hash_combine, hash}

///|
pub extend MediatorLiveData with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for MediatorLiveData[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediatorLiveData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediatorLiveData with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediatorLiveData {
  fn as_mediator_live_data(Self) -> MediatorLiveData[@JniRuntime.JObject]
}

///|
pub impl[T] IsMediatorLiveData for MediatorLiveData[T] with fn as_mediator_live_data(
  self,
) {
  MediatorLiveData::from_jobject(self.0)
}

///|
pub extend MediatorLiveData with IsMediatorLiveData::{as_mediator_live_data}

///|
pub impl[T] IsLiveData for MediatorLiveData[T] with fn as_live_data(self) {
  LiveData::from_jobject(self.0)
}

///|
pub extend MediatorLiveData with IsLiveData::{as_live_data}

///|
pub impl[T] IsMutableLiveData for MediatorLiveData[T] with fn as_mutable_live_data(
  self,
) {
  MutableLiveData::from_jobject(self.0)
}

///|
pub extend MediatorLiveData with IsMutableLiveData::{as_mutable_live_data}

///|
pub impl[T] @JavaLang.IsObject for MediatorLiveData[T] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediatorLiveData with @JavaLang.IsObject::{as_object}

///|
let m_mediator_live_data__add_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/MediatorLiveData", b"addSource", b"(Landroidx/lifecycle/LiveData;Landroidx/lifecycle/Observer;)V",
  false,
)

///|
/// signature: <S:Ljava/lang/Object;>(Landroidx/lifecycle/LiveData<TS;>;Landroidx/lifecycle/Observer<-TS;>;)V
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/MediatorLiveData#addSource(androidx.lifecycle.LiveData,%20androidx.lifecycle.Observer)>
pub fn[T, T0 : IsLiveData, T1 : IsObserver] MediatorLiveData::add_source(
  self : MediatorLiveData[T],
  source : T0,
  on_changed : T1,
) -> Unit {
  m_mediator_live_data__add_source.invoke_void_obj_obj(
    self.0,
    source.as_live_data().as_jobject(),
    on_changed.as_observer().as_jobject(),
  )
}

///|
let m_mediator_live_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/MediatorLiveData", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/MediatorLiveData#MediatorLiveData()>
pub fn[T] MediatorLiveData::new() -> MediatorLiveData[T] {
  let made = m_mediator_live_data__new.invoke_new_0()
  match made {
    Some(obj) => MediatorLiveData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediatorLiveData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_mediator_live_data__new_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/MediatorLiveData", b"<init>", b"(Ljava/lang/Object;)V", false,
)

///|
/// signature: (TT;)V
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/MediatorLiveData#MediatorLiveData(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] MediatorLiveData::new_object(
  value : T,
) -> MediatorLiveData[T] {
  let made = m_mediator_live_data__new_object.invoke_new_obj(value.as_jobject())
  match made {
    Some(obj) => MediatorLiveData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediatorLiveData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_mediator_live_data__on_active : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/MediatorLiveData", b"onActive", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/MediatorLiveData#onActive()>
pub fn[T] MediatorLiveData::on_active(self : MediatorLiveData[T]) -> Unit {
  m_mediator_live_data__on_active.invoke_void_0(self.0)
}

///|
let m_mediator_live_data__on_inactive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/MediatorLiveData", b"onInactive", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/MediatorLiveData#onInactive()>
pub fn[T] MediatorLiveData::on_inactive(self : MediatorLiveData[T]) -> Unit {
  m_mediator_live_data__on_inactive.invoke_void_0(self.0)
}

///|
let m_mediator_live_data__remove_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/MediatorLiveData", b"removeSource", b"(Landroidx/lifecycle/LiveData;)V",
  false,
)

///|
/// signature: <S:Ljava/lang/Object;>(Landroidx/lifecycle/LiveData<TS;>;)V
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/MediatorLiveData#removeSource(androidx.lifecycle.LiveData)>
pub fn[T, W : IsLiveData] MediatorLiveData::remove_source(
  self : MediatorLiveData[T],
  to_remote : W,
) -> Unit {
  m_mediator_live_data__remove_source.invoke_void_obj(
    self.0,
    to_remote.as_live_data().as_jobject(),
  )
}

///|
pub fn[W : @JniRuntime.JavaObject, T] MediatorLiveData::cast(
  obj : W,
) -> MediatorLiveData[T]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (TT;)V
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/MutableLiveData#postValue(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] MediatorLiveData::post_value(
  self : MediatorLiveData[T],
  value : T,
) -> Unit {
  let super_ : MutableLiveData[T] = MutableLiveData::from_jobject(self.0)
  super_.post_value(value)
}

///|
/// signature: (TT;)V
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/MutableLiveData#setValue(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] MediatorLiveData::set_value(
  self : MediatorLiveData[T],
  value : T,
) -> Unit {
  let super_ : MutableLiveData[T] = MutableLiveData::from_jobject(self.0)
  super_.set_value(value)
}

///|
/// Adds the given observer to the observers list within the lifespan of the given owner.
/// signature: (Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#observe(androidx.lifecycle.LifecycleOwner,%20androidx.lifecycle.Observer)>
pub fn[T, T0 : IsLifecycleOwner, T1 : IsObserver] MediatorLiveData::observe(
  self : MediatorLiveData[T],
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
pub fn[T, W : IsObserver] MediatorLiveData::observe_forever(
  self : MediatorLiveData[T],
  observer : W,
) -> Unit {
  let super_ : LiveData[T] = LiveData::from_jobject(self.0)
  super_.observe_forever(observer)
}

///|
/// Removes the given observer from the observers list.
/// signature: (Landroidx/lifecycle/Observer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#removeObserver(androidx.lifecycle.Observer)>
pub fn[T, W : IsObserver] MediatorLiveData::remove_observer(
  self : MediatorLiveData[T],
  observer : W,
) -> Unit {
  let super_ : LiveData[T] = LiveData::from_jobject(self.0)
  super_.remove_observer(observer)
}

///|
/// Removes all observers that are tied to the given `LifecycleOwner`.
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#removeObservers(androidx.lifecycle.LifecycleOwner)>
pub fn[T, W : IsLifecycleOwner] MediatorLiveData::remove_observers(
  self : MediatorLiveData[T],
  owner : W,
) -> Unit {
  let super_ : LiveData[T] = LiveData::from_jobject(self.0)
  super_.remove_observers(owner)
}

///|
/// Returns the current value.
/// signature: ()TT;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#getValue()>
pub fn[T : @JniRuntime.JavaObject] MediatorLiveData::value(
  self : MediatorLiveData[T],
) -> T? {
  let super_ : LiveData[T] = LiveData::from_jobject(self.0)
  super_.value()
}

///|
/// Returns whether an explicit value has been set on this LiveData.
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#isInitialized()>
pub fn[T] MediatorLiveData::is_initialized(self : MediatorLiveData[T]) -> Bool {
  let super_ : LiveData[T] = LiveData::from_jobject(self.0)
  super_.is_initialized()
}

///|
/// Returns true if this LiveData has observers.
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#hasObservers()>
pub fn[T] MediatorLiveData::has_observers(self : MediatorLiveData[T]) -> Bool {
  let super_ : LiveData[T] = LiveData::from_jobject(self.0)
  super_.has_observers()
}

///|
/// Returns true if this LiveData has active observers.
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#hasActiveObservers()>
pub fn[T] MediatorLiveData::has_active_observers(
  self : MediatorLiveData[T],
) -> Bool {
  let super_ : LiveData[T] = LiveData::from_jobject(self.0)
  super_.has_active_observers()
}
