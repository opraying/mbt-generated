///|
/// Docs: <https://developer.android.com/reference/androidx/activity/OnBackPressedDispatcher>
/// java: androidx.activity.OnBackPressedDispatcher
pub struct OnBackPressedDispatcher(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OnBackPressedDispatcher with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OnBackPressedDispatcher with fn from_jobject(
  obj,
) {
  OnBackPressedDispatcher(obj)
}

///|
pub impl @JniRuntime.JavaObject for OnBackPressedDispatcher with fn static_class_name() {
  Some(b"androidx/activity/OnBackPressedDispatcher")
}

///|
pub impl Eq for OnBackPressedDispatcher with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OnBackPressedDispatcher with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OnBackPressedDispatcher with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OnBackPressedDispatcher with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OnBackPressedDispatcher with Eq::{equal, not_equal}

///|
pub extend OnBackPressedDispatcher with Hash::{hash_combine, hash}

///|
pub extend OnBackPressedDispatcher with Show::{output, to_string}

///|
pub impl @debug.Debug for OnBackPressedDispatcher with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OnBackPressedDispatcher",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OnBackPressedDispatcher with @debug.Debug::{to_repr}

///|
pub(open) trait IsOnBackPressedDispatcher {
  fn as_on_back_pressed_dispatcher(Self) -> OnBackPressedDispatcher
}

///|
pub impl IsOnBackPressedDispatcher for OnBackPressedDispatcher with fn as_on_back_pressed_dispatcher(
  self,
) {
  self
}

///|
pub extend OnBackPressedDispatcher with IsOnBackPressedDispatcher::{
  as_on_back_pressed_dispatcher,
}

///|
pub impl @JavaLang.IsObject for OnBackPressedDispatcher with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OnBackPressedDispatcher with @JavaLang.IsObject::{as_object}

///|
let m_on_back_pressed_dispatcher__add_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/OnBackPressedDispatcher", b"addCallback", b"(Landroidx/activity/OnBackPressedCallback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/OnBackPressedDispatcher#addCallback(androidx.activity.OnBackPressedCallback)>
pub fn[T : IsOnBackPressedCallback] OnBackPressedDispatcher::add_callback(
  self : OnBackPressedDispatcher,
  on_back_pressed_callback : T,
) -> Unit {
  m_on_back_pressed_dispatcher__add_callback.invoke_void_obj(
    self.0,
    on_back_pressed_callback.as_on_back_pressed_callback().as_jobject(),
  )
}

///|
let m_on_back_pressed_dispatcher__add_callback_lifecycle_owner_on_back_pressed_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/OnBackPressedDispatcher", b"addCallback", b"(Landroidx/lifecycle/LifecycleOwner;Landroidx/activity/OnBackPressedCallback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/OnBackPressedDispatcher#addCallback(androidx.lifecycle.LifecycleOwner,%20androidx.activity.OnBackPressedCallback)>
pub fn[T0 : @AndroidxLifecycle.IsLifecycleOwner, T1 : IsOnBackPressedCallback] OnBackPressedDispatcher::add_callback_lifecycle_owner_on_back_pressed_callback(
  self : OnBackPressedDispatcher,
  owner : T0,
  on_back_pressed_callback : T1,
) -> Unit {
  m_on_back_pressed_dispatcher__add_callback_lifecycle_owner_on_back_pressed_callback.invoke_void_obj_obj(
    self.0,
    owner.as_lifecycle_owner().as_jobject(),
    on_back_pressed_callback.as_on_back_pressed_callback().as_jobject(),
  )
}

///|
let m_on_back_pressed_dispatcher__dispatch_on_back_cancelled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/OnBackPressedDispatcher", b"dispatchOnBackCancelled", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/OnBackPressedDispatcher#dispatchOnBackCancelled()>
pub fn OnBackPressedDispatcher::dispatch_on_back_cancelled(
  self : OnBackPressedDispatcher,
) -> Unit {
  m_on_back_pressed_dispatcher__dispatch_on_back_cancelled.invoke_void_0(self.0)
}

///|
let m_on_back_pressed_dispatcher__dispatch_on_back_progressed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/OnBackPressedDispatcher", b"dispatchOnBackProgressed", b"(Landroidx/activity/BackEventCompat;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/OnBackPressedDispatcher#dispatchOnBackProgressed(androidx.activity.BackEventCompat)>
pub fn[T : IsBackEventCompat] OnBackPressedDispatcher::dispatch_on_back_progressed(
  self : OnBackPressedDispatcher,
  back_event : T,
) -> Unit {
  m_on_back_pressed_dispatcher__dispatch_on_back_progressed.invoke_void_obj(
    self.0,
    back_event.as_back_event_compat().as_jobject(),
  )
}

///|
let m_on_back_pressed_dispatcher__dispatch_on_back_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/OnBackPressedDispatcher", b"dispatchOnBackStarted", b"(Landroidx/activity/BackEventCompat;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/OnBackPressedDispatcher#dispatchOnBackStarted(androidx.activity.BackEventCompat)>
pub fn[T : IsBackEventCompat] OnBackPressedDispatcher::dispatch_on_back_started(
  self : OnBackPressedDispatcher,
  back_event : T,
) -> Unit {
  m_on_back_pressed_dispatcher__dispatch_on_back_started.invoke_void_obj(
    self.0,
    back_event.as_back_event_compat().as_jobject(),
  )
}

///|
let m_on_back_pressed_dispatcher__has_enabled_callbacks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/OnBackPressedDispatcher", b"hasEnabledCallbacks", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/OnBackPressedDispatcher#hasEnabledCallbacks()>
pub fn OnBackPressedDispatcher::has_enabled_callbacks(
  self : OnBackPressedDispatcher,
) -> Bool {
  let value = m_on_back_pressed_dispatcher__has_enabled_callbacks.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_on_back_pressed_dispatcher__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/OnBackPressedDispatcher", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/OnBackPressedDispatcher#OnBackPressedDispatcher()>
pub fn OnBackPressedDispatcher::new() -> OnBackPressedDispatcher {
  let made = m_on_back_pressed_dispatcher__new.invoke_new_0()
  match made {
    Some(obj) => OnBackPressedDispatcher::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OnBackPressedDispatcher::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_on_back_pressed_dispatcher__new_runnable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/OnBackPressedDispatcher", b"<init>", b"(Ljava/lang/Runnable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/OnBackPressedDispatcher#OnBackPressedDispatcher(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] OnBackPressedDispatcher::new_runnable(
  fallback_on_back_pressed : T?,
) -> OnBackPressedDispatcher {
  let held0 = match fallback_on_back_pressed {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_runnable().as_jobject()
  }
  let made = m_on_back_pressed_dispatcher__new_runnable.invoke_new_obj(held0)
  match made {
    Some(obj) => OnBackPressedDispatcher::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OnBackPressedDispatcher::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_on_back_pressed_dispatcher__new_runnable_consumer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/OnBackPressedDispatcher", b"<init>", b"(Ljava/lang/Runnable;Landroidx/core/util/Consumer;)V",
  false,
)

///|
/// signature: (Ljava/lang/Runnable;Landroidx/core/util/Consumer<Ljava/lang/Boolean;>;)V
/// Docs: <https://developer.android.com/reference/androidx/activity/OnBackPressedDispatcher#OnBackPressedDispatcher(java.lang.Runnable,%20androidx.core.util.Consumer)>
pub fn[T0 : @JavaLang.IsRunnable, T1 : @AndroidxCoreUtil.IsConsumer] OnBackPressedDispatcher::new_runnable_consumer(
  fallback_on_back_pressed : T0?,
  on_has_enabled_callbacks_changed : T1?,
) -> OnBackPressedDispatcher {
  let args = m_on_back_pressed_dispatcher__new_runnable_consumer.borrow_args(2)
  let held0 = match fallback_on_back_pressed {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_runnable().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match on_has_enabled_callbacks_changed {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_consumer().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_on_back_pressed_dispatcher__new_runnable_consumer.invoke_new(
    args,
  )
  m_on_back_pressed_dispatcher__new_runnable_consumer.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => OnBackPressedDispatcher::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OnBackPressedDispatcher::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_on_back_pressed_dispatcher__on_back_pressed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/OnBackPressedDispatcher", b"onBackPressed", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/OnBackPressedDispatcher#onBackPressed()>
pub fn OnBackPressedDispatcher::on_back_pressed(
  self : OnBackPressedDispatcher,
) -> Unit {
  m_on_back_pressed_dispatcher__on_back_pressed.invoke_void_0(self.0)
}

///|
let m_on_back_pressed_dispatcher__set_on_back_invoked_dispatcher : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/OnBackPressedDispatcher", b"setOnBackInvokedDispatcher", b"(Landroid/window/OnBackInvokedDispatcher;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/OnBackPressedDispatcher#setOnBackInvokedDispatcher(android.window.OnBackInvokedDispatcher)>
pub fn[T : @AndroidWindow.IsOnBackInvokedDispatcher] OnBackPressedDispatcher::set_on_back_invoked_dispatcher(
  self : OnBackPressedDispatcher,
  invoker : T,
) -> Unit {
  m_on_back_pressed_dispatcher__set_on_back_invoked_dispatcher.invoke_void_obj(
    self.0,
    invoker.as_on_back_invoked_dispatcher().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] OnBackPressedDispatcher::cast(
  obj : T,
) -> OnBackPressedDispatcher? {
  @JniRuntime.cast(obj.as_jobject())
}
