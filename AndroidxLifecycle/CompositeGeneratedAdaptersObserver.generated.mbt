/// Docs: <https://developer.android.com/reference/androidx/lifecycle/CompositeGeneratedAdaptersObserver>
/// java: androidx.lifecycle.CompositeGeneratedAdaptersObserver
pub struct CompositeGeneratedAdaptersObserver(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for CompositeGeneratedAdaptersObserver with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for CompositeGeneratedAdaptersObserver with from_jobject(obj) {
  CompositeGeneratedAdaptersObserver(obj)
}

pub impl @JniRuntime.JavaObject for CompositeGeneratedAdaptersObserver with static_class_name() {
  Some(b"androidx/lifecycle/CompositeGeneratedAdaptersObserver")
}

pub impl Eq for CompositeGeneratedAdaptersObserver with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for CompositeGeneratedAdaptersObserver with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for CompositeGeneratedAdaptersObserver with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend CompositeGeneratedAdaptersObserver with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend CompositeGeneratedAdaptersObserver with Eq::{equal, not_equal}

pub extend CompositeGeneratedAdaptersObserver with Hash::{hash_combine, hash}

pub extend CompositeGeneratedAdaptersObserver with Show::{output, to_string}

pub impl @debug.Debug for CompositeGeneratedAdaptersObserver with to_repr(self) {
  @debug.Repr::opaque_("CompositeGeneratedAdaptersObserver", @debug.Repr::literal(self.0.to_string()))
}

pub extend CompositeGeneratedAdaptersObserver with @debug.Debug::{to_repr}

pub(open) trait IsCompositeGeneratedAdaptersObserver {
  as_composite_generated_adapters_observer(Self) -> CompositeGeneratedAdaptersObserver
}

pub impl IsCompositeGeneratedAdaptersObserver for CompositeGeneratedAdaptersObserver with as_composite_generated_adapters_observer(self) {
  self
}

pub extend CompositeGeneratedAdaptersObserver with IsCompositeGeneratedAdaptersObserver::{as_composite_generated_adapters_observer}

pub impl IsLifecycleEventObserver for CompositeGeneratedAdaptersObserver with as_lifecycle_event_observer(self) {
  LifecycleEventObserver::from_jobject(self.0)
}

pub extend CompositeGeneratedAdaptersObserver with IsLifecycleEventObserver::{as_lifecycle_event_observer}

pub impl IsLifecycleObserver for CompositeGeneratedAdaptersObserver with as_lifecycle_observer(self) {
  LifecycleObserver::from_jobject(self.0)
}

pub extend CompositeGeneratedAdaptersObserver with IsLifecycleObserver::{as_lifecycle_observer}

pub impl @JavaLang.IsObject for CompositeGeneratedAdaptersObserver with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend CompositeGeneratedAdaptersObserver with @JavaLang.IsObject::{as_object}

let m_composite_generated_adapters_observer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/lifecycle/CompositeGeneratedAdaptersObserver", b"<init>", b"([Landroidx/lifecycle/GeneratedAdapter;)V", false)
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/CompositeGeneratedAdaptersObserver#CompositeGeneratedAdaptersObserver(androidx.lifecycle.GeneratedAdapter[])>
pub fn CompositeGeneratedAdaptersObserver::new(generated_adapters : @JniRuntime.JObjectArray[GeneratedAdapter]) -> CompositeGeneratedAdaptersObserver {
  let made = m_composite_generated_adapters_observer__new.invoke_new_obj(generated_adapters.as_jobject())
  match made {
    Some(obj) => CompositeGeneratedAdaptersObserver::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CompositeGeneratedAdaptersObserver::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_composite_generated_adapters_observer__on_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/lifecycle/CompositeGeneratedAdaptersObserver", b"onStateChanged", b"(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Lifecycle$Event;)V", false)
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/CompositeGeneratedAdaptersObserver#onStateChanged(androidx.lifecycle.LifecycleOwner,%20androidx.lifecycle.Lifecycle.Event)>
pub fn[T0 : IsLifecycleOwner, T1 : IsLifecycle_Event] CompositeGeneratedAdaptersObserver::on_state_changed(self : CompositeGeneratedAdaptersObserver, source : T0, event : T1) -> Unit {
  let args = m_composite_generated_adapters_observer__on_state_changed.borrow_args(2)
  let held0 = source.as_lifecycle_owner().as_jobject()
  args.set_obj(0, held0)
  let held1 = event.as_lifecycle_event().as_jobject()
  args.set_obj(1, held1)
  m_composite_generated_adapters_observer__on_state_changed.invoke_void(self.0, args)
  m_composite_generated_adapters_observer__on_state_changed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

pub fn[T : @JniRuntime.JavaObject] CompositeGeneratedAdaptersObserver::cast(obj : T) -> CompositeGeneratedAdaptersObserver? {
  @JniRuntime.cast(obj.as_jobject())
}

