///|
/// signature: Landroidx/navigationevent/NavigationEventHandler<Landroidx/navigationevent/NavigationEventInfo;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/OnBackPressedCallback.OnBackPressedEventHandler>
/// java: androidx.activity.OnBackPressedCallback$OnBackPressedEventHandler
pub struct OnBackPressedCallback_OnBackPressedEventHandler(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OnBackPressedCallback_OnBackPressedEventHandler with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OnBackPressedCallback_OnBackPressedEventHandler with fn from_jobject(
  obj,
) {
  OnBackPressedCallback_OnBackPressedEventHandler(obj)
}

///|
pub impl @JniRuntime.JavaObject for OnBackPressedCallback_OnBackPressedEventHandler with fn static_class_name() {
  Some(b"androidx/activity/OnBackPressedCallback$OnBackPressedEventHandler")
}

///|
pub impl Eq for OnBackPressedCallback_OnBackPressedEventHandler with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for OnBackPressedCallback_OnBackPressedEventHandler with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OnBackPressedCallback_OnBackPressedEventHandler with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OnBackPressedCallback_OnBackPressedEventHandler with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OnBackPressedCallback_OnBackPressedEventHandler with Eq::{
  equal,
  not_equal,
}

///|
pub extend OnBackPressedCallback_OnBackPressedEventHandler with Hash::{
  hash_combine,
  hash,
}

///|
pub extend OnBackPressedCallback_OnBackPressedEventHandler with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for OnBackPressedCallback_OnBackPressedEventHandler with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "OnBackPressedCallback_OnBackPressedEventHandler",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OnBackPressedCallback_OnBackPressedEventHandler with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsOnBackPressedCallback_OnBackPressedEventHandler {
  fn as_on_back_pressed_callback_on_back_pressed_event_handler(Self) -> OnBackPressedCallback_OnBackPressedEventHandler
}

///|
pub impl IsOnBackPressedCallback_OnBackPressedEventHandler for OnBackPressedCallback_OnBackPressedEventHandler with fn as_on_back_pressed_callback_on_back_pressed_event_handler(
  self,
) {
  self
}

///|
pub extend OnBackPressedCallback_OnBackPressedEventHandler with IsOnBackPressedCallback_OnBackPressedEventHandler::{
  as_on_back_pressed_callback_on_back_pressed_event_handler,
}

///|
pub impl @AndroidxNavigationevent.IsNavigationEventHandler for OnBackPressedCallback_OnBackPressedEventHandler with fn as_navigation_event_handler(
  self,
) {
  @AndroidxNavigationevent.NavigationEventHandler::from_jobject(self.0)
}

///|
pub extend OnBackPressedCallback_OnBackPressedEventHandler with @AndroidxNavigationevent.IsNavigationEventHandler::{
  as_navigation_event_handler,
}

///|
pub impl @JavaLang.IsObject for OnBackPressedCallback_OnBackPressedEventHandler with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OnBackPressedCallback_OnBackPressedEventHandler with @JavaLang.IsObject::{
  as_object,
}

///|
let m_on_back_pressed_callback_on_back_pressed_event_handler__is_lifecycle_active : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/OnBackPressedCallback$OnBackPressedEventHandler", b"isLifecycleActive",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/OnBackPressedCallback.OnBackPressedEventHandler#isLifecycleActive()>
pub fn OnBackPressedCallback_OnBackPressedEventHandler::is_lifecycle_active(
  self : OnBackPressedCallback_OnBackPressedEventHandler,
) -> Bool {
  let value = m_on_back_pressed_callback_on_back_pressed_event_handler__is_lifecycle_active.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_on_back_pressed_callback_on_back_pressed_event_handler__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/OnBackPressedCallback$OnBackPressedEventHandler", b"<init>",
  b"(Landroidx/activity/OnBackPressedCallback;Landroidx/navigationevent/NavigationEventInfo;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/OnBackPressedCallback.OnBackPressedEventHandler#OnBackPressedEventHandler(androidx.activity.OnBackPressedCallback,%20androidx.navigationevent.NavigationEventInfo)>
pub fn[
  T0 : IsOnBackPressedCallback,
  T1 : @AndroidxNavigationevent.IsNavigationEventInfo,
] OnBackPressedCallback_OnBackPressedEventHandler::new(
  on_back_pressed_callback : T0,
  info : T1,
) -> OnBackPressedCallback_OnBackPressedEventHandler {
  let args = m_on_back_pressed_callback_on_back_pressed_event_handler__new.borrow_args(
    2,
  )
  let held0 = on_back_pressed_callback
    .as_on_back_pressed_callback()
    .as_jobject()
  args.set_obj(0, held0)
  let held1 = info.as_navigation_event_info().as_jobject()
  args.set_obj(1, held1)
  let made = m_on_back_pressed_callback_on_back_pressed_event_handler__new.invoke_new(
    args,
  )
  m_on_back_pressed_callback_on_back_pressed_event_handler__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) =>
      OnBackPressedCallback_OnBackPressedEventHandler::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OnBackPressedCallback_OnBackPressedEventHandler::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_on_back_pressed_callback_on_back_pressed_event_handler__on_back_cancelled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/OnBackPressedCallback$OnBackPressedEventHandler", b"onBackCancelled",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/OnBackPressedCallback.OnBackPressedEventHandler#onBackCancelled()>
pub fn OnBackPressedCallback_OnBackPressedEventHandler::on_back_cancelled(
  self : OnBackPressedCallback_OnBackPressedEventHandler,
) -> Unit {
  m_on_back_pressed_callback_on_back_pressed_event_handler__on_back_cancelled.invoke_void_0(
    self.0,
  )
}

///|
let m_on_back_pressed_callback_on_back_pressed_event_handler__on_back_completed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/OnBackPressedCallback$OnBackPressedEventHandler", b"onBackCompleted",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/OnBackPressedCallback.OnBackPressedEventHandler#onBackCompleted()>
pub fn OnBackPressedCallback_OnBackPressedEventHandler::on_back_completed(
  self : OnBackPressedCallback_OnBackPressedEventHandler,
) -> Unit {
  m_on_back_pressed_callback_on_back_pressed_event_handler__on_back_completed.invoke_void_0(
    self.0,
  )
}

///|
let m_on_back_pressed_callback_on_back_pressed_event_handler__on_back_progressed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/OnBackPressedCallback$OnBackPressedEventHandler", b"onBackProgressed",
  b"(Landroidx/navigationevent/NavigationEvent;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/OnBackPressedCallback.OnBackPressedEventHandler#onBackProgressed(androidx.navigationevent.NavigationEvent)>
pub fn[T : @AndroidxNavigationevent.IsNavigationEvent] OnBackPressedCallback_OnBackPressedEventHandler::on_back_progressed(
  self : OnBackPressedCallback_OnBackPressedEventHandler,
  event : T,
) -> Unit {
  m_on_back_pressed_callback_on_back_pressed_event_handler__on_back_progressed.invoke_void_obj(
    self.0,
    event.as_navigation_event().as_jobject(),
  )
}

///|
let m_on_back_pressed_callback_on_back_pressed_event_handler__on_back_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/OnBackPressedCallback$OnBackPressedEventHandler", b"onBackStarted",
  b"(Landroidx/navigationevent/NavigationEvent;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/OnBackPressedCallback.OnBackPressedEventHandler#onBackStarted(androidx.navigationevent.NavigationEvent)>
pub fn[T : @AndroidxNavigationevent.IsNavigationEvent] OnBackPressedCallback_OnBackPressedEventHandler::on_back_started(
  self : OnBackPressedCallback_OnBackPressedEventHandler,
  event : T,
) -> Unit {
  m_on_back_pressed_callback_on_back_pressed_event_handler__on_back_started.invoke_void_obj(
    self.0,
    event.as_navigation_event().as_jobject(),
  )
}

///|
let m_on_back_pressed_callback_on_back_pressed_event_handler__set_lifecycle_active : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/OnBackPressedCallback$OnBackPressedEventHandler", b"setLifecycleActive",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/OnBackPressedCallback.OnBackPressedEventHandler#setLifecycleActive(boolean)>
pub fn OnBackPressedCallback_OnBackPressedEventHandler::set_lifecycle_active(
  self : OnBackPressedCallback_OnBackPressedEventHandler,
  value : Bool,
) -> Unit {
  m_on_back_pressed_callback_on_back_pressed_event_handler__set_lifecycle_active.invoke_void_bool(
    self.0,
    value,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] OnBackPressedCallback_OnBackPressedEventHandler::cast(
  obj : T,
) -> OnBackPressedCallback_OnBackPressedEventHandler? {
  @JniRuntime.cast(obj.as_jobject())
}
