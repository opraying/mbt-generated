///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/TapEvent>
/// java: androidx.wear.watchface.TapEvent
pub struct TapEvent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TapEvent with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TapEvent with fn from_jobject(obj) {
  TapEvent(obj)
}

///|
pub impl @JniRuntime.JavaObject for TapEvent with fn static_class_name() {
  Some(b"androidx/wear/watchface/TapEvent")
}

///|
pub impl Eq for TapEvent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TapEvent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TapEvent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TapEvent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TapEvent with Eq::{equal, not_equal}

///|
pub extend TapEvent with Hash::{hash_combine, hash}

///|
pub extend TapEvent with Show::{output, to_string}

///|
pub impl @debug.Debug for TapEvent with fn to_repr(self) {
  @debug.Repr::opaque_("TapEvent", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TapEvent with @debug.Debug::{to_repr}

///|
pub(open) trait IsTapEvent {
  fn as_tap_event(Self) -> TapEvent
}

///|
pub impl IsTapEvent for TapEvent with fn as_tap_event(self) {
  self
}

///|
pub extend TapEvent with IsTapEvent::{as_tap_event}

///|
pub impl @JavaLang.IsObject for TapEvent with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TapEvent with @JavaLang.IsObject::{as_object}

///|
let m_tap_event__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/TapEvent", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/TapEvent#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TapEvent::equals(
  self : TapEvent,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_tap_event__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_tap_event__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/TapEvent", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/TapEvent#hashCode()>
pub fn TapEvent::hash_code(self : TapEvent) -> Int32 {
  let value = m_tap_event__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_tap_event__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/TapEvent", b"<init>", b"(IILjava/time/Instant;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/TapEvent#TapEvent(int,%20int,%20java.time.Instant)>
pub fn[T : @JavaTime.IsInstant] TapEvent::new(
  x_pos : Int32,
  y_pos : Int32,
  tap_time : T,
) -> TapEvent {
  let args = m_tap_event__new.borrow_args(3)
  args.set_i32(0, x_pos)
  args.set_i32(1, y_pos)
  let held2 = tap_time.as_instant().as_jobject()
  args.set_obj(2, held2)
  let made = m_tap_event__new.invoke_new(args)
  m_tap_event__new.release_args()
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => TapEvent::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TapEvent::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tap_event__tap_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/TapEvent", b"getTapTime", b"()Ljava/time/Instant;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/TapEvent#getTapTime()>
pub fn TapEvent::tap_time(self : TapEvent) -> @JavaTime.Instant {
  let value = m_tap_event__tap_time.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaTime.Instant::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaTime.Instant::from_jobject(obj)
  }
}

///|
let m_tap_event__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/TapEvent", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/TapEvent#toString()>
pub fn TapEvent::to_string_(self : TapEvent) -> String {
  let value = m_tap_event__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_tap_event__x_pos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/TapEvent", b"getXPos", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/TapEvent#getXPos()>
pub fn TapEvent::x_pos(self : TapEvent) -> Int32 {
  let value = m_tap_event__x_pos.invoke_i32_0(self.0)
  value
}

///|
let m_tap_event__y_pos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/TapEvent", b"getYPos", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/TapEvent#getYPos()>
pub fn TapEvent::y_pos(self : TapEvent) -> Int32 {
  let value = m_tap_event__y_pos.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] TapEvent::cast(obj : T) -> TapEvent? {
  @JniRuntime.cast(obj.as_jobject())
}
