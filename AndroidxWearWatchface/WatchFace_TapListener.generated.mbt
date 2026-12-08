///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.TapListener>
/// java: androidx.wear.watchface.WatchFace$TapListener
pub struct WatchFace_TapListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WatchFace_TapListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WatchFace_TapListener with fn from_jobject(
  obj,
) {
  WatchFace_TapListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for WatchFace_TapListener with fn static_class_name() {
  Some(b"androidx/wear/watchface/WatchFace$TapListener")
}

///|
pub impl Eq for WatchFace_TapListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WatchFace_TapListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WatchFace_TapListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchFace_TapListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchFace_TapListener with Eq::{equal, not_equal}

///|
pub extend WatchFace_TapListener with Hash::{hash_combine, hash}

///|
pub extend WatchFace_TapListener with Show::{output, to_string}

///|
pub impl @debug.Debug for WatchFace_TapListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WatchFace_TapListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WatchFace_TapListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsWatchFace_TapListener {
  fn as_watch_face_tap_listener(Self) -> WatchFace_TapListener
}

///|
pub impl IsWatchFace_TapListener for WatchFace_TapListener with fn as_watch_face_tap_listener(
  self,
) {
  self
}

///|
pub extend WatchFace_TapListener with IsWatchFace_TapListener::{
  as_watch_face_tap_listener,
}

///|
pub impl @JavaLang.IsObject for WatchFace_TapListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WatchFace_TapListener with @JavaLang.IsObject::{as_object}

///|
let m_watch_face_tap_listener__on_tap_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace$TapListener", b"onTapEvent", b"(ILandroidx/wear/watchface/TapEvent;Landroidx/wear/watchface/ComplicationSlot;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.TapListener#onTapEvent(int,%20androidx.wear.watchface.TapEvent,%20androidx.wear.watchface.ComplicationSlot)>
pub fn[T1 : IsTapEvent, T2 : IsComplicationSlot] WatchFace_TapListener::on_tap_event(
  self : WatchFace_TapListener,
  arg0 : Int32,
  arg1 : T1,
  arg2 : T2?,
) -> Unit {
  let args = m_watch_face_tap_listener__on_tap_event.borrow_args(3)
  args.set_i32(0, arg0)
  let held1 = arg1.as_tap_event().as_jobject()
  args.set_obj(1, held1)
  let held2 = match arg2 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_complication_slot().as_jobject()
  }
  args.set_obj(2, held2)
  m_watch_face_tap_listener__on_tap_event.invoke_void(self.0, args)
  m_watch_face_tap_listener__on_tap_event.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn[T : @JniRuntime.JavaObject] WatchFace_TapListener::cast(
  obj : T,
) -> WatchFace_TapListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.watchface.WatchFace$TapListener.onTapEvent`.
pub fn WatchFace_TapListener::implement(
  on_tap_event : (Int32, TapEvent, ComplicationSlot?) -> Unit raise?,
) -> WatchFace_TapListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/watchface/WatchFace$TapListener"],
    (__sig, __args) => {
      if __sig ==
        "onTapEvent(ILandroidx/wear/watchface/TapEvent;Landroidx/wear/watchface/ComplicationSlot;)V" &&
        __args.length() >= 3 {
        let __a0 = @JniRuntime.unbox_int(__args[0])
        let __a1 : TapEvent = match __args[1] {
          None => {
            @JniRuntime.abort_null()
            TapEvent::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => TapEvent::from_jobject(obj)
        }
        let __a2 : ComplicationSlot? = match __args[2] {
          None => None
          Some(obj) => Some(ComplicationSlot::from_jobject(obj))
        }
        on_tap_event(__a0, __a1, __a2)
        None
      } else {
        None
      }
    },
  )
  WatchFace_TapListener::from_jobject(__proxy)
}
