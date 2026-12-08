///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsObserver>
/// java: androidx.wear.watchface.BroadcastsObserver
pub struct BroadcastsObserver(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BroadcastsObserver with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BroadcastsObserver with fn from_jobject(obj) {
  BroadcastsObserver(obj)
}

///|
pub impl @JniRuntime.JavaObject for BroadcastsObserver with fn static_class_name() {
  Some(b"androidx/wear/watchface/BroadcastsObserver")
}

///|
pub impl Eq for BroadcastsObserver with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BroadcastsObserver with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BroadcastsObserver with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BroadcastsObserver with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BroadcastsObserver with Eq::{equal, not_equal}

///|
pub extend BroadcastsObserver with Hash::{hash_combine, hash}

///|
pub extend BroadcastsObserver with Show::{output, to_string}

///|
pub impl @debug.Debug for BroadcastsObserver with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BroadcastsObserver",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BroadcastsObserver with @debug.Debug::{to_repr}

///|
pub(open) trait IsBroadcastsObserver {
  fn as_broadcasts_observer(Self) -> BroadcastsObserver
}

///|
pub impl IsBroadcastsObserver for BroadcastsObserver with fn as_broadcasts_observer(
  self,
) {
  self
}

///|
pub extend BroadcastsObserver with IsBroadcastsObserver::{
  as_broadcasts_observer,
}

///|
pub impl IsBroadcastsReceiver_BroadcastEventObserver for BroadcastsObserver with fn as_broadcasts_receiver_broadcast_event_observer(
  self,
) {
  BroadcastsReceiver_BroadcastEventObserver::from_jobject(self.0)
}

///|
pub extend BroadcastsObserver with IsBroadcastsReceiver_BroadcastEventObserver::{
  as_broadcasts_receiver_broadcast_event_observer,
}

///|
pub impl @JavaLang.IsObject for BroadcastsObserver with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BroadcastsObserver with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsObserver#AMBIENT_ENABLED_PATH>
pub const BroadcastsObserver_AMBIENT_ENABLED_PATH : String = "ambient_enabled"

///|
let f_broadcasts_observer__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/BroadcastsObserver", b"Companion", b"Landroidx/wear/watchface/BroadcastsObserver$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsObserver#Companion>
pub fn BroadcastsObserver::get_companion() -> BroadcastsObserver_Companion {
  match f_broadcasts_observer__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BroadcastsObserver_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BroadcastsObserver_Companion::from_jobject(obj)
  }
}

///|
let m_broadcasts_observer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BroadcastsObserver", b"<init>", b"(Landroidx/wear/watchface/WatchState;Landroidx/wear/watchface/WatchFaceHostApi;Lkotlinx/coroutines/Deferred;Lkotlinx/coroutines/CoroutineScope;)V",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/WatchState;Landroidx/wear/watchface/WatchFaceHostApi;Lkotlinx/coroutines/Deferred<Landroidx/wear/watchface/WatchFaceImpl;>;Lkotlinx/coroutines/CoroutineScope;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsObserver#BroadcastsObserver(androidx.wear.watchface.WatchState,%20androidx.wear.watchface.WatchFaceHostApi,%20kotlinx.coroutines.Deferred,%20kotlinx.coroutines.CoroutineScope)>
pub fn[
  T0 : IsWatchState,
  T1 : IsWatchFaceHostApi,
  T2 : @KotlinxCoroutines.IsDeferred,
  T3 : @KotlinxCoroutines.IsCoroutineScope,
] BroadcastsObserver::new(
  watch_state : T0,
  watch_face_host_api : T1,
  deferred_watch_face_impl : T2,
  ui_thread_coroutine_scope : T3,
) -> BroadcastsObserver {
  let args = m_broadcasts_observer__new.borrow_args(4)
  let held0 = watch_state.as_watch_state().as_jobject()
  args.set_obj(0, held0)
  let held1 = watch_face_host_api.as_watch_face_host_api().as_jobject()
  args.set_obj(1, held1)
  let held2 = deferred_watch_face_impl.as_deferred().as_jobject()
  args.set_obj(2, held2)
  let held3 = ui_thread_coroutine_scope.as_coroutine_scope().as_jobject()
  args.set_obj(3, held3)
  let made = m_broadcasts_observer__new.invoke_new(args)
  m_broadcasts_observer__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => BroadcastsObserver::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BroadcastsObserver::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_broadcasts_observer__on_action_ambient_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BroadcastsObserver", b"onActionAmbientStarted", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsObserver#onActionAmbientStarted()>
pub fn BroadcastsObserver::on_action_ambient_started(
  self : BroadcastsObserver,
) -> Unit {
  m_broadcasts_observer__on_action_ambient_started.invoke_void_0(self.0)
}

///|
let m_broadcasts_observer__on_action_ambient_stopped : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BroadcastsObserver", b"onActionAmbientStopped", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsObserver#onActionAmbientStopped()>
pub fn BroadcastsObserver::on_action_ambient_stopped(
  self : BroadcastsObserver,
) -> Unit {
  m_broadcasts_observer__on_action_ambient_stopped.invoke_void_0(self.0)
}

///|
let m_broadcasts_observer__on_action_battery_low : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BroadcastsObserver", b"onActionBatteryLow", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsObserver#onActionBatteryLow()>
pub fn BroadcastsObserver::on_action_battery_low(
  self : BroadcastsObserver,
) -> Unit {
  m_broadcasts_observer__on_action_battery_low.invoke_void_0(self.0)
}

///|
let m_broadcasts_observer__on_action_battery_okay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BroadcastsObserver", b"onActionBatteryOkay", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsObserver#onActionBatteryOkay()>
pub fn BroadcastsObserver::on_action_battery_okay(
  self : BroadcastsObserver,
) -> Unit {
  m_broadcasts_observer__on_action_battery_okay.invoke_void_0(self.0)
}

///|
let m_broadcasts_observer__on_action_power_connected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BroadcastsObserver", b"onActionPowerConnected", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsObserver#onActionPowerConnected()>
pub fn BroadcastsObserver::on_action_power_connected(
  self : BroadcastsObserver,
) -> Unit {
  m_broadcasts_observer__on_action_power_connected.invoke_void_0(self.0)
}

///|
let m_broadcasts_observer__on_action_power_disconnected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BroadcastsObserver", b"onActionPowerDisconnected", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsObserver#onActionPowerDisconnected()>
pub fn BroadcastsObserver::on_action_power_disconnected(
  self : BroadcastsObserver,
) -> Unit {
  m_broadcasts_observer__on_action_power_disconnected.invoke_void_0(self.0)
}

///|
let m_broadcasts_observer__on_action_screen_off : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BroadcastsObserver", b"onActionScreenOff", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsObserver#onActionScreenOff()>
pub fn BroadcastsObserver::on_action_screen_off(
  self : BroadcastsObserver,
) -> Unit {
  m_broadcasts_observer__on_action_screen_off.invoke_void_0(self.0)
}

///|
let m_broadcasts_observer__on_action_time_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BroadcastsObserver", b"onActionTimeChanged", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsObserver#onActionTimeChanged()>
pub fn BroadcastsObserver::on_action_time_changed(
  self : BroadcastsObserver,
) -> Unit {
  m_broadcasts_observer__on_action_time_changed.invoke_void_0(self.0)
}

///|
let m_broadcasts_observer__on_action_time_tick : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BroadcastsObserver", b"onActionTimeTick", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsObserver#onActionTimeTick()>
pub fn BroadcastsObserver::on_action_time_tick(
  self : BroadcastsObserver,
) -> Unit {
  m_broadcasts_observer__on_action_time_tick.invoke_void_0(self.0)
}

///|
let m_broadcasts_observer__on_action_time_zone_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BroadcastsObserver", b"onActionTimeZoneChanged", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsObserver#onActionTimeZoneChanged()>
pub fn BroadcastsObserver::on_action_time_zone_changed(
  self : BroadcastsObserver,
) -> Unit {
  m_broadcasts_observer__on_action_time_zone_changed.invoke_void_0(self.0)
}

///|
let m_broadcasts_observer__on_action_user_present : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BroadcastsObserver", b"onActionUserPresent", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsObserver#onActionUserPresent()>
pub fn BroadcastsObserver::on_action_user_present(
  self : BroadcastsObserver,
) -> Unit {
  m_broadcasts_observer__on_action_user_present.invoke_void_0(self.0)
}

///|
let m_broadcasts_observer__on_mock_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BroadcastsObserver", b"onMockTime", b"(Landroid/content/Intent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsObserver#onMockTime(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] BroadcastsObserver::on_mock_time(
  self : BroadcastsObserver,
  intent : T,
) -> Unit {
  m_broadcasts_observer__on_mock_time.invoke_void_obj(
    self.0,
    intent.as_intent().as_jobject(),
  )
}

///|
let m_broadcasts_observer__on_sys_ui_has_sent_watch_ui_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BroadcastsObserver", b"onSysUiHasSentWatchUiState", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsObserver#onSysUiHasSentWatchUiState()>
pub fn BroadcastsObserver::on_sys_ui_has_sent_watch_ui_state(
  self : BroadcastsObserver,
) -> Unit {
  m_broadcasts_observer__on_sys_ui_has_sent_watch_ui_state.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] BroadcastsObserver::cast(
  obj : T,
) -> BroadcastsObserver? {
  @JniRuntime.cast(obj.as_jobject())
}
