///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SingleGeneratedAdapterObserver>
/// java: androidx.lifecycle.SingleGeneratedAdapterObserver
pub struct SingleGeneratedAdapterObserver(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SingleGeneratedAdapterObserver with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SingleGeneratedAdapterObserver with fn from_jobject(
  obj,
) {
  SingleGeneratedAdapterObserver(obj)
}

///|
pub impl @JniRuntime.JavaObject for SingleGeneratedAdapterObserver with fn static_class_name() {
  Some(b"androidx/lifecycle/SingleGeneratedAdapterObserver")
}

///|
pub impl Eq for SingleGeneratedAdapterObserver with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SingleGeneratedAdapterObserver with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SingleGeneratedAdapterObserver with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SingleGeneratedAdapterObserver with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SingleGeneratedAdapterObserver with Eq::{equal, not_equal}

///|
pub extend SingleGeneratedAdapterObserver with Hash::{hash_combine, hash}

///|
pub extend SingleGeneratedAdapterObserver with Show::{output, to_string}

///|
pub impl @debug.Debug for SingleGeneratedAdapterObserver with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SingleGeneratedAdapterObserver",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SingleGeneratedAdapterObserver with @debug.Debug::{to_repr}

///|
pub(open) trait IsSingleGeneratedAdapterObserver {
  fn as_single_generated_adapter_observer(Self) -> SingleGeneratedAdapterObserver
}

///|
pub impl IsSingleGeneratedAdapterObserver for SingleGeneratedAdapterObserver with fn as_single_generated_adapter_observer(
  self,
) {
  self
}

///|
pub extend SingleGeneratedAdapterObserver with IsSingleGeneratedAdapterObserver::{
  as_single_generated_adapter_observer,
}

///|
pub impl IsLifecycleEventObserver for SingleGeneratedAdapterObserver with fn as_lifecycle_event_observer(
  self,
) {
  LifecycleEventObserver::from_jobject(self.0)
}

///|
pub extend SingleGeneratedAdapterObserver with IsLifecycleEventObserver::{
  as_lifecycle_event_observer,
}

///|
pub impl IsLifecycleObserver for SingleGeneratedAdapterObserver with fn as_lifecycle_observer(
  self,
) {
  LifecycleObserver::from_jobject(self.0)
}

///|
pub extend SingleGeneratedAdapterObserver with IsLifecycleObserver::{
  as_lifecycle_observer,
}

///|
pub impl @JavaLang.IsObject for SingleGeneratedAdapterObserver with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SingleGeneratedAdapterObserver with @JavaLang.IsObject::{as_object}

///|
let m_single_generated_adapter_observer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SingleGeneratedAdapterObserver", b"<init>", b"(Landroidx/lifecycle/GeneratedAdapter;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SingleGeneratedAdapterObserver#SingleGeneratedAdapterObserver(androidx.lifecycle.GeneratedAdapter)>
pub fn[T : IsGeneratedAdapter] SingleGeneratedAdapterObserver::new(
  generated_adapter : T,
) -> SingleGeneratedAdapterObserver {
  let made = m_single_generated_adapter_observer__new.invoke_new_obj(
    generated_adapter.as_generated_adapter().as_jobject(),
  )
  match made {
    Some(obj) => SingleGeneratedAdapterObserver::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SingleGeneratedAdapterObserver::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_single_generated_adapter_observer__on_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SingleGeneratedAdapterObserver", b"onStateChanged", b"(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Lifecycle$Event;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SingleGeneratedAdapterObserver#onStateChanged(androidx.lifecycle.LifecycleOwner,%20androidx.lifecycle.Lifecycle.Event)>
pub fn[T0 : IsLifecycleOwner, T1 : IsLifecycle_Event] SingleGeneratedAdapterObserver::on_state_changed(
  self : SingleGeneratedAdapterObserver,
  source : T0,
  event : T1,
) -> Unit {
  m_single_generated_adapter_observer__on_state_changed.invoke_void_obj_obj(
    self.0,
    source.as_lifecycle_owner().as_jobject(),
    event.as_lifecycle_event().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] SingleGeneratedAdapterObserver::cast(
  obj : T,
) -> SingleGeneratedAdapterObserver? {
  @JniRuntime.cast(obj.as_jobject())
}
