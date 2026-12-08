///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsReceiver.BroadcastEventObserver>
/// java: androidx.wear.watchface.BroadcastsReceiver$BroadcastEventObserver
pub struct BroadcastsReceiver_BroadcastEventObserver(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BroadcastsReceiver_BroadcastEventObserver with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BroadcastsReceiver_BroadcastEventObserver with fn from_jobject(
  obj,
) {
  BroadcastsReceiver_BroadcastEventObserver(obj)
}

///|
pub impl @JniRuntime.JavaObject for BroadcastsReceiver_BroadcastEventObserver with fn static_class_name() {
  Some(b"androidx/wear/watchface/BroadcastsReceiver$BroadcastEventObserver")
}

///|
pub impl Eq for BroadcastsReceiver_BroadcastEventObserver with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for BroadcastsReceiver_BroadcastEventObserver with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BroadcastsReceiver_BroadcastEventObserver with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BroadcastsReceiver_BroadcastEventObserver with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BroadcastsReceiver_BroadcastEventObserver with Eq::{equal, not_equal}

///|
pub extend BroadcastsReceiver_BroadcastEventObserver with Hash::{
  hash_combine,
  hash,
}

///|
pub extend BroadcastsReceiver_BroadcastEventObserver with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for BroadcastsReceiver_BroadcastEventObserver with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "BroadcastsReceiver_BroadcastEventObserver",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BroadcastsReceiver_BroadcastEventObserver with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsBroadcastsReceiver_BroadcastEventObserver {
  fn as_broadcasts_receiver_broadcast_event_observer(Self) -> BroadcastsReceiver_BroadcastEventObserver
}

///|
pub impl IsBroadcastsReceiver_BroadcastEventObserver for BroadcastsReceiver_BroadcastEventObserver with fn as_broadcasts_receiver_broadcast_event_observer(
  self,
) {
  self
}

///|
pub extend BroadcastsReceiver_BroadcastEventObserver with IsBroadcastsReceiver_BroadcastEventObserver::{
  as_broadcasts_receiver_broadcast_event_observer,
}

///|
pub impl @JavaLang.IsObject for BroadcastsReceiver_BroadcastEventObserver with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BroadcastsReceiver_BroadcastEventObserver with @JavaLang.IsObject::{
  as_object,
}

///|
let m_broadcasts_receiver_broadcast_event_observer__on_action_ambient_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BroadcastsReceiver$BroadcastEventObserver", b"onActionAmbientStarted",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsReceiver.BroadcastEventObserver#onActionAmbientStarted()>
pub fn BroadcastsReceiver_BroadcastEventObserver::on_action_ambient_started(
  self : BroadcastsReceiver_BroadcastEventObserver,
) -> Unit {
  m_broadcasts_receiver_broadcast_event_observer__on_action_ambient_started.invoke_void_0(
    self.0,
  )
}

///|
let m_broadcasts_receiver_broadcast_event_observer__on_action_ambient_stopped : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BroadcastsReceiver$BroadcastEventObserver", b"onActionAmbientStopped",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsReceiver.BroadcastEventObserver#onActionAmbientStopped()>
pub fn BroadcastsReceiver_BroadcastEventObserver::on_action_ambient_stopped(
  self : BroadcastsReceiver_BroadcastEventObserver,
) -> Unit {
  m_broadcasts_receiver_broadcast_event_observer__on_action_ambient_stopped.invoke_void_0(
    self.0,
  )
}

///|
let m_broadcasts_receiver_broadcast_event_observer__on_action_battery_low : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BroadcastsReceiver$BroadcastEventObserver", b"onActionBatteryLow",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsReceiver.BroadcastEventObserver#onActionBatteryLow()>
pub fn BroadcastsReceiver_BroadcastEventObserver::on_action_battery_low(
  self : BroadcastsReceiver_BroadcastEventObserver,
) -> Unit {
  m_broadcasts_receiver_broadcast_event_observer__on_action_battery_low.invoke_void_0(
    self.0,
  )
}

///|
let m_broadcasts_receiver_broadcast_event_observer__on_action_battery_okay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BroadcastsReceiver$BroadcastEventObserver", b"onActionBatteryOkay",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsReceiver.BroadcastEventObserver#onActionBatteryOkay()>
pub fn BroadcastsReceiver_BroadcastEventObserver::on_action_battery_okay(
  self : BroadcastsReceiver_BroadcastEventObserver,
) -> Unit {
  m_broadcasts_receiver_broadcast_event_observer__on_action_battery_okay.invoke_void_0(
    self.0,
  )
}

///|
let m_broadcasts_receiver_broadcast_event_observer__on_action_power_connected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BroadcastsReceiver$BroadcastEventObserver", b"onActionPowerConnected",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsReceiver.BroadcastEventObserver#onActionPowerConnected()>
pub fn BroadcastsReceiver_BroadcastEventObserver::on_action_power_connected(
  self : BroadcastsReceiver_BroadcastEventObserver,
) -> Unit {
  m_broadcasts_receiver_broadcast_event_observer__on_action_power_connected.invoke_void_0(
    self.0,
  )
}

///|
let m_broadcasts_receiver_broadcast_event_observer__on_action_power_disconnected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BroadcastsReceiver$BroadcastEventObserver", b"onActionPowerDisconnected",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsReceiver.BroadcastEventObserver#onActionPowerDisconnected()>
pub fn BroadcastsReceiver_BroadcastEventObserver::on_action_power_disconnected(
  self : BroadcastsReceiver_BroadcastEventObserver,
) -> Unit {
  m_broadcasts_receiver_broadcast_event_observer__on_action_power_disconnected.invoke_void_0(
    self.0,
  )
}

///|
let m_broadcasts_receiver_broadcast_event_observer__on_action_screen_off : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BroadcastsReceiver$BroadcastEventObserver", b"onActionScreenOff",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsReceiver.BroadcastEventObserver#onActionScreenOff()>
pub fn BroadcastsReceiver_BroadcastEventObserver::on_action_screen_off(
  self : BroadcastsReceiver_BroadcastEventObserver,
) -> Unit {
  m_broadcasts_receiver_broadcast_event_observer__on_action_screen_off.invoke_void_0(
    self.0,
  )
}

///|
let m_broadcasts_receiver_broadcast_event_observer__on_action_time_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BroadcastsReceiver$BroadcastEventObserver", b"onActionTimeChanged",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsReceiver.BroadcastEventObserver#onActionTimeChanged()>
pub fn BroadcastsReceiver_BroadcastEventObserver::on_action_time_changed(
  self : BroadcastsReceiver_BroadcastEventObserver,
) -> Unit {
  m_broadcasts_receiver_broadcast_event_observer__on_action_time_changed.invoke_void_0(
    self.0,
  )
}

///|
let m_broadcasts_receiver_broadcast_event_observer__on_action_time_tick : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BroadcastsReceiver$BroadcastEventObserver", b"onActionTimeTick",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsReceiver.BroadcastEventObserver#onActionTimeTick()>
pub fn BroadcastsReceiver_BroadcastEventObserver::on_action_time_tick(
  self : BroadcastsReceiver_BroadcastEventObserver,
) -> Unit {
  m_broadcasts_receiver_broadcast_event_observer__on_action_time_tick.invoke_void_0(
    self.0,
  )
}

///|
let m_broadcasts_receiver_broadcast_event_observer__on_action_time_zone_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BroadcastsReceiver$BroadcastEventObserver", b"onActionTimeZoneChanged",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsReceiver.BroadcastEventObserver#onActionTimeZoneChanged()>
pub fn BroadcastsReceiver_BroadcastEventObserver::on_action_time_zone_changed(
  self : BroadcastsReceiver_BroadcastEventObserver,
) -> Unit {
  m_broadcasts_receiver_broadcast_event_observer__on_action_time_zone_changed.invoke_void_0(
    self.0,
  )
}

///|
let m_broadcasts_receiver_broadcast_event_observer__on_action_user_present : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BroadcastsReceiver$BroadcastEventObserver", b"onActionUserPresent",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsReceiver.BroadcastEventObserver#onActionUserPresent()>
pub fn BroadcastsReceiver_BroadcastEventObserver::on_action_user_present(
  self : BroadcastsReceiver_BroadcastEventObserver,
) -> Unit {
  m_broadcasts_receiver_broadcast_event_observer__on_action_user_present.invoke_void_0(
    self.0,
  )
}

///|
let m_broadcasts_receiver_broadcast_event_observer__on_mock_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BroadcastsReceiver$BroadcastEventObserver", b"onMockTime",
  b"(Landroid/content/Intent;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsReceiver.BroadcastEventObserver#onMockTime(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] BroadcastsReceiver_BroadcastEventObserver::on_mock_time(
  self : BroadcastsReceiver_BroadcastEventObserver,
  intent : T,
) -> Unit {
  m_broadcasts_receiver_broadcast_event_observer__on_mock_time.invoke_void_obj(
    self.0,
    intent.as_intent().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] BroadcastsReceiver_BroadcastEventObserver::cast(
  obj : T,
) -> BroadcastsReceiver_BroadcastEventObserver? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.watchface.BroadcastsReceiver$BroadcastEventObserver`.
pub fn BroadcastsReceiver_BroadcastEventObserver::implement(
  on_action_time_tick? : () -> Unit raise?,
  on_action_time_zone_changed? : () -> Unit raise?,
  on_action_time_changed? : () -> Unit raise?,
  on_action_battery_low? : () -> Unit raise?,
  on_action_battery_okay? : () -> Unit raise?,
  on_action_power_connected? : () -> Unit raise?,
  on_action_power_disconnected? : () -> Unit raise?,
  on_mock_time? : (@AndroidContent.Intent) -> Unit raise?,
) -> BroadcastsReceiver_BroadcastEventObserver raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/watchface/BroadcastsReceiver$BroadcastEventObserver"],
    (__sig, __args) => {
      if __sig == "onActionTimeTick()V" {
        match on_action_time_tick {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig == "onActionTimeZoneChanged()V" {
        match on_action_time_zone_changed {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig == "onActionTimeChanged()V" {
        match on_action_time_changed {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig == "onActionBatteryLow()V" {
        match on_action_battery_low {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig == "onActionBatteryOkay()V" {
        match on_action_battery_okay {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig == "onActionPowerConnected()V" {
        match on_action_power_connected {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig == "onActionPowerDisconnected()V" {
        match on_action_power_disconnected {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig == "onMockTime(Landroid/content/Intent;)V" &&
        __args.length() >= 1 {
        match on_mock_time {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidContent.Intent = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                @AndroidContent.Intent::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @AndroidContent.Intent::from_jobject(obj)
            }
            __cb(__a0)
            None
          }
        }
      } else {
        None
      }
    },
  )
  BroadcastsReceiver_BroadcastEventObserver::from_jobject(__proxy)
}
