///|
/// Docs: <https://developer.android.com/reference/androidx/activity/OnBackPressedDispatcherOwner>
/// java: androidx.activity.OnBackPressedDispatcherOwner
pub struct OnBackPressedDispatcherOwner(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OnBackPressedDispatcherOwner with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OnBackPressedDispatcherOwner with fn from_jobject(
  obj,
) {
  OnBackPressedDispatcherOwner(obj)
}

///|
pub impl @JniRuntime.JavaObject for OnBackPressedDispatcherOwner with fn static_class_name() {
  Some(b"androidx/activity/OnBackPressedDispatcherOwner")
}

///|
pub impl Eq for OnBackPressedDispatcherOwner with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OnBackPressedDispatcherOwner with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OnBackPressedDispatcherOwner with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OnBackPressedDispatcherOwner with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OnBackPressedDispatcherOwner with Eq::{equal, not_equal}

///|
pub extend OnBackPressedDispatcherOwner with Hash::{hash_combine, hash}

///|
pub extend OnBackPressedDispatcherOwner with Show::{output, to_string}

///|
pub impl @debug.Debug for OnBackPressedDispatcherOwner with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OnBackPressedDispatcherOwner",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OnBackPressedDispatcherOwner with @debug.Debug::{to_repr}

///|
pub(open) trait IsOnBackPressedDispatcherOwner {
  fn as_on_back_pressed_dispatcher_owner(Self) -> OnBackPressedDispatcherOwner
}

///|
pub impl IsOnBackPressedDispatcherOwner for OnBackPressedDispatcherOwner with fn as_on_back_pressed_dispatcher_owner(
  self,
) {
  self
}

///|
pub extend OnBackPressedDispatcherOwner with IsOnBackPressedDispatcherOwner::{
  as_on_back_pressed_dispatcher_owner,
}

///|
pub impl @AndroidxLifecycle.IsLifecycleOwner for OnBackPressedDispatcherOwner with fn as_lifecycle_owner(
  self,
) {
  @AndroidxLifecycle.LifecycleOwner::from_jobject(self.0)
}

///|
pub extend OnBackPressedDispatcherOwner with @AndroidxLifecycle.IsLifecycleOwner::{
  as_lifecycle_owner,
}

///|
pub impl @JavaLang.IsObject for OnBackPressedDispatcherOwner with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OnBackPressedDispatcherOwner with @JavaLang.IsObject::{as_object}

///|
let m_on_back_pressed_dispatcher_owner__on_back_pressed_dispatcher : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/OnBackPressedDispatcherOwner", b"getOnBackPressedDispatcher",
  b"()Landroidx/activity/OnBackPressedDispatcher;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/OnBackPressedDispatcherOwner#getOnBackPressedDispatcher()>
pub fn OnBackPressedDispatcherOwner::on_back_pressed_dispatcher(
  self : OnBackPressedDispatcherOwner,
) -> OnBackPressedDispatcher {
  let value = m_on_back_pressed_dispatcher_owner__on_back_pressed_dispatcher.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      OnBackPressedDispatcher::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => OnBackPressedDispatcher::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] OnBackPressedDispatcherOwner::cast(
  obj : T,
) -> OnBackPressedDispatcherOwner? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleOwner#getLifecycle()>
pub fn OnBackPressedDispatcherOwner::lifecycle(
  self : OnBackPressedDispatcherOwner,
) -> @AndroidxLifecycle.Lifecycle {
  self.as_lifecycle_owner().lifecycle()
}

///|
/// Proxy implementing `androidx.activity.OnBackPressedDispatcherOwner`.
pub fn OnBackPressedDispatcherOwner::implement(
  on_back_pressed_dispatcher~ : () -> OnBackPressedDispatcher raise?,
  lifecycle~ : () -> @AndroidxLifecycle.Lifecycle raise?,
) -> OnBackPressedDispatcherOwner raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/activity/OnBackPressedDispatcherOwner"],
    (__sig, _args) => {
      if __sig ==
        "getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;" {
        Some(on_back_pressed_dispatcher().as_jobject())
      } else if __sig == "getLifecycle()Landroidx/lifecycle/Lifecycle;" {
        Some(lifecycle().as_jobject())
      } else {
        None
      }
    },
  )
  OnBackPressedDispatcherOwner::from_jobject(__proxy)
}
