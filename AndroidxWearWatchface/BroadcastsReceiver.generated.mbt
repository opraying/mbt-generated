///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsReceiver>
/// java: androidx.wear.watchface.BroadcastsReceiver
pub struct BroadcastsReceiver(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BroadcastsReceiver with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BroadcastsReceiver with fn from_jobject(obj) {
  BroadcastsReceiver(obj)
}

///|
pub impl @JniRuntime.JavaObject for BroadcastsReceiver with fn static_class_name() {
  Some(b"androidx/wear/watchface/BroadcastsReceiver")
}

///|
pub impl Eq for BroadcastsReceiver with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BroadcastsReceiver with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BroadcastsReceiver with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BroadcastsReceiver with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BroadcastsReceiver with Eq::{equal, not_equal}

///|
pub extend BroadcastsReceiver with Hash::{hash_combine, hash}

///|
pub extend BroadcastsReceiver with Show::{output, to_string}

///|
pub impl @debug.Debug for BroadcastsReceiver with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BroadcastsReceiver",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BroadcastsReceiver with @debug.Debug::{to_repr}

///|
pub(open) trait IsBroadcastsReceiver {
  fn as_broadcasts_receiver(Self) -> BroadcastsReceiver
}

///|
pub impl IsBroadcastsReceiver for BroadcastsReceiver with fn as_broadcasts_receiver(
  self,
) {
  self
}

///|
pub extend BroadcastsReceiver with IsBroadcastsReceiver::{
  as_broadcasts_receiver,
}

///|
pub impl @JavaLang.IsObject for BroadcastsReceiver with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BroadcastsReceiver with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsReceiver#ACTION_AMBIENT_STARTED>
pub const BroadcastsReceiver_ACTION_AMBIENT_STARTED : String = "com.google.android.wearable.action.AMBIENT_STARTED"

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsReceiver#ACTION_AMBIENT_STOPPED>
pub const BroadcastsReceiver_ACTION_AMBIENT_STOPPED : String = "com.google.android.wearable.action.AMBIENT_STOPPED"

///|
let f_broadcasts_receiver__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/BroadcastsReceiver", b"Companion", b"Landroidx/wear/watchface/BroadcastsReceiver$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsReceiver#Companion>
pub fn BroadcastsReceiver::get_companion() -> BroadcastsReceiver_Companion {
  match f_broadcasts_receiver__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BroadcastsReceiver_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BroadcastsReceiver_Companion::from_jobject(obj)
  }
}

///|
let f_broadcasts_receiver__initial_low_battery_threshold : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/BroadcastsReceiver", b"INITIAL_LOW_BATTERY_THRESHOLD",
  b"F", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsReceiver#INITIAL_LOW_BATTERY_THRESHOLD>
pub fn BroadcastsReceiver::get_initial_low_battery_threshold() -> Float {
  f_broadcasts_receiver__initial_low_battery_threshold.get_static_f32()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsReceiver#TAG>
pub const BroadcastsReceiver_TAG : String = "BroadcastsReceiver"

///|
let m_broadcasts_receiver__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BroadcastsReceiver", b"<init>", b"(Landroid/content/Context;Landroidx/wear/watchface/BroadcastsReceiver$BroadcastEventObserver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsReceiver#BroadcastsReceiver(android.content.Context,%20androidx.wear.watchface.BroadcastsReceiver.BroadcastEventObserver)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : IsBroadcastsReceiver_BroadcastEventObserver,
] BroadcastsReceiver::new(
  context : T0,
  observer : T1,
) -> BroadcastsReceiver {
  let args = m_broadcasts_receiver__new.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = observer
    .as_broadcasts_receiver_broadcast_event_observer()
    .as_jobject()
  args.set_obj(1, held1)
  let made = m_broadcasts_receiver__new.invoke_new(args)
  m_broadcasts_receiver__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => BroadcastsReceiver::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BroadcastsReceiver::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_broadcasts_receiver__on_destroy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BroadcastsReceiver", b"onDestroy", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsReceiver#onDestroy()>
pub fn BroadcastsReceiver::on_destroy(self : BroadcastsReceiver) -> Unit {
  m_broadcasts_receiver__on_destroy.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] BroadcastsReceiver::cast(
  obj : T,
) -> BroadcastsReceiver? {
  @JniRuntime.cast(obj.as_jobject())
}
