///|
/// Docs: <https://developer.android.com/reference/androidx/activity/OnBackPressedDispatcherKt>
/// java: androidx.activity.OnBackPressedDispatcherKt
pub struct OnBackPressedDispatcherKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OnBackPressedDispatcherKt with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OnBackPressedDispatcherKt with fn from_jobject(
  obj,
) {
  OnBackPressedDispatcherKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for OnBackPressedDispatcherKt with fn static_class_name() {
  Some(b"androidx/activity/OnBackPressedDispatcherKt")
}

///|
pub impl Eq for OnBackPressedDispatcherKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OnBackPressedDispatcherKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OnBackPressedDispatcherKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OnBackPressedDispatcherKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OnBackPressedDispatcherKt with Eq::{equal, not_equal}

///|
pub extend OnBackPressedDispatcherKt with Hash::{hash_combine, hash}

///|
pub extend OnBackPressedDispatcherKt with Show::{output, to_string}

///|
pub impl @debug.Debug for OnBackPressedDispatcherKt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OnBackPressedDispatcherKt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OnBackPressedDispatcherKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsOnBackPressedDispatcherKt {
  fn as_on_back_pressed_dispatcher_kt(Self) -> OnBackPressedDispatcherKt
}

///|
pub impl IsOnBackPressedDispatcherKt for OnBackPressedDispatcherKt with fn as_on_back_pressed_dispatcher_kt(
  self,
) {
  self
}

///|
pub extend OnBackPressedDispatcherKt with IsOnBackPressedDispatcherKt::{
  as_on_back_pressed_dispatcher_kt,
}

///|
pub impl @JavaLang.IsObject for OnBackPressedDispatcherKt with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OnBackPressedDispatcherKt with @JavaLang.IsObject::{as_object}

///|
let m_on_back_pressed_dispatcher_kt__add_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/OnBackPressedDispatcherKt", b"addCallback", b"(Landroidx/activity/OnBackPressedDispatcher;Landroidx/lifecycle/LifecycleOwner;ZLkotlin/jvm/functions/Function1;)Landroidx/activity/OnBackPressedCallback;",
  true,
)

///|
/// signature: (Landroidx/activity/OnBackPressedDispatcher;Landroidx/lifecycle/LifecycleOwner;ZLkotlin/jvm/functions/Function1<-Landroidx/activity/OnBackPressedCallback;Lkotlin/Unit;>;)Landroidx/activity/OnBackPressedCallback;
/// Docs: <https://developer.android.com/reference/androidx/activity/OnBackPressedDispatcherKt#addCallback(androidx.activity.OnBackPressedDispatcher,%20androidx.lifecycle.LifecycleOwner,%20boolean,%20kotlin.jvm.functions.Function1)>
pub fn[
  T0 : IsOnBackPressedDispatcher,
  T1 : @AndroidxLifecycle.IsLifecycleOwner,
  T3 : @KotlinJvmFunctions.IsFunction1,
] OnBackPressedDispatcherKt::add_callback(
  receiver : T0,
  owner : T1?,
  enabled : Bool,
  on_back_pressed : T3,
) -> OnBackPressedCallback {
  let args = m_on_back_pressed_dispatcher_kt__add_callback.borrow_args(4)
  let held0 = receiver.as_on_back_pressed_dispatcher().as_jobject()
  args.set_obj(0, held0)
  let held1 = match owner {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_lifecycle_owner().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_bool(2, enabled)
  let held3 = on_back_pressed.as_function1().as_jobject()
  args.set_obj(3, held3)
  let value = m_on_back_pressed_dispatcher_kt__add_callback.invoke_static_obj(
    args,
  )
  m_on_back_pressed_dispatcher_kt__add_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      OnBackPressedCallback::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => OnBackPressedCallback::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] OnBackPressedDispatcherKt::cast(
  obj : T,
) -> OnBackPressedDispatcherKt? {
  @JniRuntime.cast(obj.as_jobject())
}
