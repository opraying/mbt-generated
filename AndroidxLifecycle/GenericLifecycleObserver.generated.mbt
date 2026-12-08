///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/GenericLifecycleObserver>
/// java: androidx.lifecycle.GenericLifecycleObserver
pub struct GenericLifecycleObserver(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GenericLifecycleObserver with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GenericLifecycleObserver with fn from_jobject(
  obj,
) {
  GenericLifecycleObserver(obj)
}

///|
pub impl @JniRuntime.JavaObject for GenericLifecycleObserver with fn static_class_name() {
  Some(b"androidx/lifecycle/GenericLifecycleObserver")
}

///|
pub impl Eq for GenericLifecycleObserver with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GenericLifecycleObserver with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GenericLifecycleObserver with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GenericLifecycleObserver with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GenericLifecycleObserver with Eq::{equal, not_equal}

///|
pub extend GenericLifecycleObserver with Hash::{hash_combine, hash}

///|
pub extend GenericLifecycleObserver with Show::{output, to_string}

///|
pub impl @debug.Debug for GenericLifecycleObserver with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GenericLifecycleObserver",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GenericLifecycleObserver with @debug.Debug::{to_repr}

///|
pub(open) trait IsGenericLifecycleObserver {
  fn as_generic_lifecycle_observer(Self) -> GenericLifecycleObserver
}

///|
pub impl IsGenericLifecycleObserver for GenericLifecycleObserver with fn as_generic_lifecycle_observer(
  self,
) {
  self
}

///|
pub extend GenericLifecycleObserver with IsGenericLifecycleObserver::{
  as_generic_lifecycle_observer,
}

///|
pub impl IsLifecycleEventObserver for GenericLifecycleObserver with fn as_lifecycle_event_observer(
  self,
) {
  LifecycleEventObserver::from_jobject(self.0)
}

///|
pub extend GenericLifecycleObserver with IsLifecycleEventObserver::{
  as_lifecycle_event_observer,
}

///|
pub impl IsLifecycleObserver for GenericLifecycleObserver with fn as_lifecycle_observer(
  self,
) {
  LifecycleObserver::from_jobject(self.0)
}

///|
pub extend GenericLifecycleObserver with IsLifecycleObserver::{
  as_lifecycle_observer,
}

///|
pub impl @JavaLang.IsObject for GenericLifecycleObserver with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GenericLifecycleObserver with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] GenericLifecycleObserver::cast(
  obj : T,
) -> GenericLifecycleObserver? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleEventObserver#onStateChanged(androidx.lifecycle.LifecycleOwner,%20androidx.lifecycle.Lifecycle.Event)>
pub fn[T0 : IsLifecycleOwner, T1 : IsLifecycle_Event] GenericLifecycleObserver::on_state_changed(
  self : GenericLifecycleObserver,
  source : T0,
  event : T1,
) -> Unit {
  self.as_lifecycle_event_observer().on_state_changed(source, event)
}

///|
/// Proxy implementing `androidx.lifecycle.GenericLifecycleObserver.onStateChanged`.
pub fn GenericLifecycleObserver::implement(
  on_state_changed : (LifecycleOwner, Lifecycle_Event) -> Unit raise?,
) -> GenericLifecycleObserver raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/lifecycle/GenericLifecycleObserver"],
    (__sig, __args) => {
      if __sig ==
        "onStateChanged(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Lifecycle$Event;)V" &&
        __args.length() >= 2 {
        let __a0 : LifecycleOwner = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            LifecycleOwner::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => LifecycleOwner::from_jobject(obj)
        }
        let __a1 : Lifecycle_Event = match __args[1] {
          None => {
            @JniRuntime.abort_null()
            Lifecycle_Event::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => Lifecycle_Event::from_jobject(obj)
        }
        on_state_changed(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  GenericLifecycleObserver::from_jobject(__proxy)
}
