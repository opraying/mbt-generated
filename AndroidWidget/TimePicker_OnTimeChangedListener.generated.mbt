///|
/// The callback interface used to indicate the time has been adjusted.
/// Docs: <https://developer.android.com/reference/android/widget/TimePicker.OnTimeChangedListener>
/// java: android.widget.TimePicker$OnTimeChangedListener
pub struct TimePicker_OnTimeChangedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimePicker_OnTimeChangedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimePicker_OnTimeChangedListener with fn from_jobject(
  obj,
) {
  TimePicker_OnTimeChangedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimePicker_OnTimeChangedListener with fn static_class_name() {
  Some(b"android/widget/TimePicker$OnTimeChangedListener")
}

///|
pub impl Eq for TimePicker_OnTimeChangedListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimePicker_OnTimeChangedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimePicker_OnTimeChangedListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimePicker_OnTimeChangedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimePicker_OnTimeChangedListener with Eq::{equal, not_equal}

///|
pub extend TimePicker_OnTimeChangedListener with Hash::{hash_combine, hash}

///|
pub extend TimePicker_OnTimeChangedListener with Show::{output, to_string}

///|
pub impl @debug.Debug for TimePicker_OnTimeChangedListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TimePicker_OnTimeChangedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TimePicker_OnTimeChangedListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimePicker_OnTimeChangedListener {
  fn as_time_picker_on_time_changed_listener(Self) -> TimePicker_OnTimeChangedListener
}

///|
pub impl IsTimePicker_OnTimeChangedListener for TimePicker_OnTimeChangedListener with fn as_time_picker_on_time_changed_listener(
  self,
) {
  self
}

///|
pub extend TimePicker_OnTimeChangedListener with IsTimePicker_OnTimeChangedListener::{
  as_time_picker_on_time_changed_listener,
}

///|
pub impl @JavaLang.IsObject for TimePicker_OnTimeChangedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TimePicker_OnTimeChangedListener with @JavaLang.IsObject::{as_object}

///|
let m_time_picker_on_time_changed_listener__on_time_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TimePicker$OnTimeChangedListener", b"onTimeChanged", b"(Landroid/widget/TimePicker;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TimePicker.OnTimeChangedListener#onTimeChanged(android.widget.TimePicker,%20int,%20int)>
pub fn[T : IsTimePicker] TimePicker_OnTimeChangedListener::on_time_changed(
  self : TimePicker_OnTimeChangedListener,
  view : T,
  hour_of_day : Int32,
  minute : Int32,
) -> Unit {
  m_time_picker_on_time_changed_listener__on_time_changed.invoke_void_obj_i32_i32(
    self.0,
    view.as_time_picker().as_jobject(),
    hour_of_day,
    minute,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] TimePicker_OnTimeChangedListener::cast(
  obj : T,
) -> TimePicker_OnTimeChangedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.TimePicker$OnTimeChangedListener.onTimeChanged`.
pub fn TimePicker_OnTimeChangedListener::implement(
  on_time_changed : (TimePicker?, Int32, Int32) -> Unit raise?,
) -> TimePicker_OnTimeChangedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/TimePicker$OnTimeChangedListener"],
    (__sig, __args) => {
      if __sig == "onTimeChanged(Landroid/widget/TimePicker;II)V" &&
        __args.length() >= 3 {
        let __a0 : TimePicker? = match __args[0] {
          None => None
          Some(obj) => Some(TimePicker::from_jobject(obj))
        }
        let __a1 = @JniRuntime.unbox_int(__args[1])
        let __a2 = @JniRuntime.unbox_int(__args[2])
        on_time_changed(__a0, __a1, __a2)
        None
      } else {
        None
      }
    },
  )
  TimePicker_OnTimeChangedListener::from_jobject(__proxy)
}
