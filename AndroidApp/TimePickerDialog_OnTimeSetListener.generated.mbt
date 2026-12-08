///|
/// The callback interface used to indicate the user is done filling in the time (e.g.
/// Docs: <https://developer.android.com/reference/android/app/TimePickerDialog.OnTimeSetListener>
/// java: android.app.TimePickerDialog$OnTimeSetListener
pub struct TimePickerDialog_OnTimeSetListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimePickerDialog_OnTimeSetListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimePickerDialog_OnTimeSetListener with fn from_jobject(
  obj,
) {
  TimePickerDialog_OnTimeSetListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimePickerDialog_OnTimeSetListener with fn static_class_name() {
  Some(b"android/app/TimePickerDialog$OnTimeSetListener")
}

///|
pub impl Eq for TimePickerDialog_OnTimeSetListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimePickerDialog_OnTimeSetListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimePickerDialog_OnTimeSetListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimePickerDialog_OnTimeSetListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimePickerDialog_OnTimeSetListener with Eq::{equal, not_equal}

///|
pub extend TimePickerDialog_OnTimeSetListener with Hash::{hash_combine, hash}

///|
pub extend TimePickerDialog_OnTimeSetListener with Show::{output, to_string}

///|
pub impl @debug.Debug for TimePickerDialog_OnTimeSetListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TimePickerDialog_OnTimeSetListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TimePickerDialog_OnTimeSetListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimePickerDialog_OnTimeSetListener {
  fn as_time_picker_dialog_on_time_set_listener(Self) -> TimePickerDialog_OnTimeSetListener
}

///|
pub impl IsTimePickerDialog_OnTimeSetListener for TimePickerDialog_OnTimeSetListener with fn as_time_picker_dialog_on_time_set_listener(
  self,
) {
  self
}

///|
pub extend TimePickerDialog_OnTimeSetListener with IsTimePickerDialog_OnTimeSetListener::{
  as_time_picker_dialog_on_time_set_listener,
}

///|
pub impl @JavaLang.IsObject for TimePickerDialog_OnTimeSetListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TimePickerDialog_OnTimeSetListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_time_picker_dialog_on_time_set_listener__on_time_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/TimePickerDialog$OnTimeSetListener", b"onTimeSet", b"(Landroid/widget/TimePicker;II)V",
  false,
)

///|
/// Called when the user is done setting a new time and the dialog has closed.
/// Docs: <https://developer.android.com/reference/android/app/TimePickerDialog.OnTimeSetListener#onTimeSet(android.widget.TimePicker,%20int,%20int)>
pub fn[T : @AndroidWidget.IsTimePicker] TimePickerDialog_OnTimeSetListener::on_time_set(
  self : TimePickerDialog_OnTimeSetListener,
  view : T,
  hour_of_day : Int32,
  minute : Int32,
) -> Unit {
  m_time_picker_dialog_on_time_set_listener__on_time_set.invoke_void_obj_i32_i32(
    self.0,
    view.as_time_picker().as_jobject(),
    hour_of_day,
    minute,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] TimePickerDialog_OnTimeSetListener::cast(
  obj : T,
) -> TimePickerDialog_OnTimeSetListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.app.TimePickerDialog$OnTimeSetListener.onTimeSet`.
pub fn TimePickerDialog_OnTimeSetListener::implement(
  on_time_set : (@AndroidWidget.TimePicker?, Int32, Int32) -> Unit raise?,
) -> TimePickerDialog_OnTimeSetListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/app/TimePickerDialog$OnTimeSetListener"],
    (__sig, __args) => {
      if __sig == "onTimeSet(Landroid/widget/TimePicker;II)V" &&
        __args.length() >= 3 {
        let __a0 : @AndroidWidget.TimePicker? = match __args[0] {
          None => None
          Some(obj) => Some(@AndroidWidget.TimePicker::from_jobject(obj))
        }
        let __a1 = @JniRuntime.unbox_int(__args[1])
        let __a2 = @JniRuntime.unbox_int(__args[2])
        on_time_set(__a0, __a1, __a2)
        None
      } else {
        None
      }
    },
  )
  TimePickerDialog_OnTimeSetListener::from_jobject(__proxy)
}
