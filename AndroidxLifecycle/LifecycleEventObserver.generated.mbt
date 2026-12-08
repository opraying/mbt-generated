///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleEventObserver>
/// java: androidx.lifecycle.LifecycleEventObserver
pub struct LifecycleEventObserver(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LifecycleEventObserver with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LifecycleEventObserver with fn from_jobject(
  obj,
) {
  LifecycleEventObserver(obj)
}

///|
pub impl @JniRuntime.JavaObject for LifecycleEventObserver with fn static_class_name() {
  Some(b"androidx/lifecycle/LifecycleEventObserver")
}

///|
pub impl Eq for LifecycleEventObserver with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LifecycleEventObserver with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LifecycleEventObserver with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LifecycleEventObserver with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LifecycleEventObserver with Eq::{equal, not_equal}

///|
pub extend LifecycleEventObserver with Hash::{hash_combine, hash}

///|
pub extend LifecycleEventObserver with Show::{output, to_string}

///|
pub impl @debug.Debug for LifecycleEventObserver with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LifecycleEventObserver",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LifecycleEventObserver with @debug.Debug::{to_repr}

///|
pub(open) trait IsLifecycleEventObserver {
  fn as_lifecycle_event_observer(Self) -> LifecycleEventObserver
}

///|
pub impl IsLifecycleEventObserver for LifecycleEventObserver with fn as_lifecycle_event_observer(
  self,
) {
  self
}

///|
pub extend LifecycleEventObserver with IsLifecycleEventObserver::{
  as_lifecycle_event_observer,
}

///|
pub impl IsLifecycleObserver for LifecycleEventObserver with fn as_lifecycle_observer(
  self,
) {
  LifecycleObserver::from_jobject(self.0)
}

///|
pub extend LifecycleEventObserver with IsLifecycleObserver::{
  as_lifecycle_observer,
}

///|
pub impl @JavaLang.IsObject for LifecycleEventObserver with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LifecycleEventObserver with @JavaLang.IsObject::{as_object}

///|
let m_lifecycle_event_observer__on_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LifecycleEventObserver", b"onStateChanged", b"(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Lifecycle$Event;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleEventObserver#onStateChanged(androidx.lifecycle.LifecycleOwner,%20androidx.lifecycle.Lifecycle.Event)>
pub fn[T0 : IsLifecycleOwner, T1 : IsLifecycle_Event] LifecycleEventObserver::on_state_changed(
  self : LifecycleEventObserver,
  source : T0,
  event : T1,
) -> Unit {
  m_lifecycle_event_observer__on_state_changed.invoke_void_obj_obj(
    self.0,
    source.as_lifecycle_owner().as_jobject(),
    event.as_lifecycle_event().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] LifecycleEventObserver::cast(
  obj : T,
) -> LifecycleEventObserver? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.lifecycle.LifecycleEventObserver.onStateChanged`.
pub fn LifecycleEventObserver::implement(
  on_state_changed : (LifecycleOwner, Lifecycle_Event) -> Unit raise?,
) -> LifecycleEventObserver raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/lifecycle/LifecycleEventObserver"],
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
  LifecycleEventObserver::from_jobject(__proxy)
}
