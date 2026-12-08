///|
/// signature: <T:Ljava/lang/Object;>Landroidx/lifecycle/MutableLiveData<TT;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandle.SavingStateLiveData>
/// java: androidx.lifecycle.SavedStateHandle$SavingStateLiveData
pub struct SavedStateHandle_SavingStateLiveData[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for SavedStateHandle_SavingStateLiveData[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for SavedStateHandle_SavingStateLiveData[T] with fn from_jobject(
  obj,
) {
  SavedStateHandle_SavingStateLiveData(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for SavedStateHandle_SavingStateLiveData[T] with fn static_class_name() {
  Some(b"androidx/lifecycle/SavedStateHandle$SavingStateLiveData")
}

///|
pub impl[T] Eq for SavedStateHandle_SavingStateLiveData[T] with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl[T] Hash for SavedStateHandle_SavingStateLiveData[T] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for SavedStateHandle_SavingStateLiveData[T] with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SavedStateHandle_SavingStateLiveData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SavedStateHandle_SavingStateLiveData with Eq::{equal, not_equal}

///|
pub extend SavedStateHandle_SavingStateLiveData with Hash::{hash_combine, hash}

///|
pub extend SavedStateHandle_SavingStateLiveData with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for SavedStateHandle_SavingStateLiveData[T] with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "SavedStateHandle_SavingStateLiveData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SavedStateHandle_SavingStateLiveData with @debug.Debug::{to_repr}

///|
pub(open) trait IsSavedStateHandle_SavingStateLiveData {
  fn as_saved_state_handle_saving_state_live_data(Self) -> SavedStateHandle_SavingStateLiveData[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T] IsSavedStateHandle_SavingStateLiveData for SavedStateHandle_SavingStateLiveData[
  T,
] with fn as_saved_state_handle_saving_state_live_data(self) {
  SavedStateHandle_SavingStateLiveData::from_jobject(self.0)
}

///|
pub extend SavedStateHandle_SavingStateLiveData with IsSavedStateHandle_SavingStateLiveData::{
  as_saved_state_handle_saving_state_live_data,
}

///|
pub impl[T] IsLiveData for SavedStateHandle_SavingStateLiveData[T] with fn as_live_data(
  self,
) {
  LiveData::from_jobject(self.0)
}

///|
pub extend SavedStateHandle_SavingStateLiveData with IsLiveData::{as_live_data}

///|
pub impl[T] IsMutableLiveData for SavedStateHandle_SavingStateLiveData[T] with fn as_mutable_live_data(
  self,
) {
  MutableLiveData::from_jobject(self.0)
}

///|
pub extend SavedStateHandle_SavingStateLiveData with IsMutableLiveData::{
  as_mutable_live_data,
}

///|
pub impl[T] @JavaLang.IsObject for SavedStateHandle_SavingStateLiveData[T] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SavedStateHandle_SavingStateLiveData with @JavaLang.IsObject::{
  as_object,
}

///|
let m_saved_state_handle_saving_state_live_data__detach : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateHandle$SavingStateLiveData", b"detach", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandle.SavingStateLiveData#detach()>
pub fn[T] SavedStateHandle_SavingStateLiveData::detach(
  self : SavedStateHandle_SavingStateLiveData[T],
) -> Unit {
  m_saved_state_handle_saving_state_live_data__detach.invoke_void_0(self.0)
}

///|
let m_saved_state_handle_saving_state_live_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateHandle$SavingStateLiveData", b"<init>", b"(Landroidx/lifecycle/SavedStateHandle;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandle.SavingStateLiveData#SavingStateLiveData(androidx.lifecycle.SavedStateHandle,%20java.lang.String)>
pub fn[T, W : IsSavedStateHandle] SavedStateHandle_SavingStateLiveData::new(
  handle : W?,
  key : String,
) -> SavedStateHandle_SavingStateLiveData[T] {
  let args = m_saved_state_handle_saving_state_live_data__new.borrow_args(2)
  let held0 = match handle {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_saved_state_handle().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string(1, key)
  let made = m_saved_state_handle_saving_state_live_data__new.invoke_new(args)
  args.drop_locals()
  m_saved_state_handle_saving_state_live_data__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => SavedStateHandle_SavingStateLiveData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SavedStateHandle_SavingStateLiveData::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_saved_state_handle_saving_state_live_data__new_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateHandle$SavingStateLiveData", b"<init>", b"(Landroidx/lifecycle/SavedStateHandle;Ljava/lang/String;Ljava/lang/Object;)V",
  false,
)

///|
/// signature: (Landroidx/lifecycle/SavedStateHandle;Ljava/lang/String;TT;)V
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandle.SavingStateLiveData#SavingStateLiveData(androidx.lifecycle.SavedStateHandle,%20java.lang.String,%20java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject, W : IsSavedStateHandle] SavedStateHandle_SavingStateLiveData::new_object(
  handle : W?,
  key : String,
  value : T,
) -> SavedStateHandle_SavingStateLiveData[T] {
  let args = m_saved_state_handle_saving_state_live_data__new_object.borrow_args(
    3,
  )
  let held0 = match handle {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_saved_state_handle().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string(1, key)
  let held2 = value.as_jobject()
  args.set_obj(2, held2)
  let made = m_saved_state_handle_saving_state_live_data__new_object.invoke_new(
    args,
  )
  args.drop_locals()
  m_saved_state_handle_saving_state_live_data__new_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => SavedStateHandle_SavingStateLiveData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SavedStateHandle_SavingStateLiveData::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_saved_state_handle_saving_state_live_data__set_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateHandle$SavingStateLiveData", b"setValue", b"(Ljava/lang/Object;)V",
  false,
)

///|
/// signature: (TT;)V
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandle.SavingStateLiveData#setValue(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] SavedStateHandle_SavingStateLiveData::set_value(
  self : SavedStateHandle_SavingStateLiveData[T],
  value : T,
) -> Unit {
  m_saved_state_handle_saving_state_live_data__set_value.invoke_void_obj(
    self.0,
    value.as_jobject(),
  )
}

///|
pub fn[W : @JniRuntime.JavaObject, T] SavedStateHandle_SavingStateLiveData::cast(
  obj : W,
) -> SavedStateHandle_SavingStateLiveData[T]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (TT;)V
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/MutableLiveData#postValue(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] SavedStateHandle_SavingStateLiveData::post_value(
  self : SavedStateHandle_SavingStateLiveData[T],
  value : T,
) -> Unit {
  let super_ : MutableLiveData[T] = MutableLiveData::from_jobject(self.0)
  super_.post_value(value)
}

///|
/// Adds the given observer to the observers list within the lifespan of the given owner.
/// signature: (Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#observe(androidx.lifecycle.LifecycleOwner,%20androidx.lifecycle.Observer)>
pub fn[T, T0 : IsLifecycleOwner, T1 : IsObserver] SavedStateHandle_SavingStateLiveData::observe(
  self : SavedStateHandle_SavingStateLiveData[T],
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
pub fn[T, W : IsObserver] SavedStateHandle_SavingStateLiveData::observe_forever(
  self : SavedStateHandle_SavingStateLiveData[T],
  observer : W,
) -> Unit {
  let super_ : LiveData[T] = LiveData::from_jobject(self.0)
  super_.observe_forever(observer)
}

///|
/// Removes the given observer from the observers list.
/// signature: (Landroidx/lifecycle/Observer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#removeObserver(androidx.lifecycle.Observer)>
pub fn[T, W : IsObserver] SavedStateHandle_SavingStateLiveData::remove_observer(
  self : SavedStateHandle_SavingStateLiveData[T],
  observer : W,
) -> Unit {
  let super_ : LiveData[T] = LiveData::from_jobject(self.0)
  super_.remove_observer(observer)
}

///|
/// Removes all observers that are tied to the given `LifecycleOwner`.
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#removeObservers(androidx.lifecycle.LifecycleOwner)>
pub fn[T, W : IsLifecycleOwner] SavedStateHandle_SavingStateLiveData::remove_observers(
  self : SavedStateHandle_SavingStateLiveData[T],
  owner : W,
) -> Unit {
  let super_ : LiveData[T] = LiveData::from_jobject(self.0)
  super_.remove_observers(owner)
}

///|
/// Returns the current value.
/// signature: ()TT;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#getValue()>
pub fn[T : @JniRuntime.JavaObject] SavedStateHandle_SavingStateLiveData::value(
  self : SavedStateHandle_SavingStateLiveData[T],
) -> T? {
  let super_ : LiveData[T] = LiveData::from_jobject(self.0)
  super_.value()
}

///|
/// Returns whether an explicit value has been set on this LiveData.
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#isInitialized()>
pub fn[T] SavedStateHandle_SavingStateLiveData::is_initialized(
  self : SavedStateHandle_SavingStateLiveData[T],
) -> Bool {
  let super_ : LiveData[T] = LiveData::from_jobject(self.0)
  super_.is_initialized()
}

///|
/// Called when the number of active observers change from 0 to 1.
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#onActive()>
pub fn[T] SavedStateHandle_SavingStateLiveData::on_active(
  self : SavedStateHandle_SavingStateLiveData[T],
) -> Unit {
  let super_ : LiveData[T] = LiveData::from_jobject(self.0)
  super_.on_active()
}

///|
/// Called when the number of active observers change from 1 to 0.
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#onInactive()>
pub fn[T] SavedStateHandle_SavingStateLiveData::on_inactive(
  self : SavedStateHandle_SavingStateLiveData[T],
) -> Unit {
  let super_ : LiveData[T] = LiveData::from_jobject(self.0)
  super_.on_inactive()
}

///|
/// Returns true if this LiveData has observers.
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#hasObservers()>
pub fn[T] SavedStateHandle_SavingStateLiveData::has_observers(
  self : SavedStateHandle_SavingStateLiveData[T],
) -> Bool {
  let super_ : LiveData[T] = LiveData::from_jobject(self.0)
  super_.has_observers()
}

///|
/// Returns true if this LiveData has active observers.
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveData#hasActiveObservers()>
pub fn[T] SavedStateHandle_SavingStateLiveData::has_active_observers(
  self : SavedStateHandle_SavingStateLiveData[T],
) -> Bool {
  let super_ : LiveData[T] = LiveData::from_jobject(self.0)
  super_.has_active_observers()
}
