///|
/// The callback used to indicate the user changed the date.
/// Docs: <https://developer.android.com/reference/android/widget/DatePicker.OnDateChangedListener>
/// java: android.widget.DatePicker$OnDateChangedListener
pub struct DatePicker_OnDateChangedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DatePicker_OnDateChangedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DatePicker_OnDateChangedListener with fn from_jobject(
  obj,
) {
  DatePicker_OnDateChangedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for DatePicker_OnDateChangedListener with fn static_class_name() {
  Some(b"android/widget/DatePicker$OnDateChangedListener")
}

///|
pub impl Eq for DatePicker_OnDateChangedListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DatePicker_OnDateChangedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DatePicker_OnDateChangedListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DatePicker_OnDateChangedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DatePicker_OnDateChangedListener with Eq::{equal, not_equal}

///|
pub extend DatePicker_OnDateChangedListener with Hash::{hash_combine, hash}

///|
pub extend DatePicker_OnDateChangedListener with Show::{output, to_string}

///|
pub impl @debug.Debug for DatePicker_OnDateChangedListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DatePicker_OnDateChangedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DatePicker_OnDateChangedListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsDatePicker_OnDateChangedListener {
  fn as_date_picker_on_date_changed_listener(Self) -> DatePicker_OnDateChangedListener
}

///|
pub impl IsDatePicker_OnDateChangedListener for DatePicker_OnDateChangedListener with fn as_date_picker_on_date_changed_listener(
  self,
) {
  self
}

///|
pub extend DatePicker_OnDateChangedListener with IsDatePicker_OnDateChangedListener::{
  as_date_picker_on_date_changed_listener,
}

///|
pub impl @JavaLang.IsObject for DatePicker_OnDateChangedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DatePicker_OnDateChangedListener with @JavaLang.IsObject::{as_object}

///|
let m_date_picker_on_date_changed_listener__on_date_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/DatePicker$OnDateChangedListener", b"onDateChanged", b"(Landroid/widget/DatePicker;III)V",
  false,
)

///|
/// Called upon a date change.
/// Docs: <https://developer.android.com/reference/android/widget/DatePicker.OnDateChangedListener#onDateChanged(android.widget.DatePicker,%20int,%20int,%20int)>
pub fn[T : IsDatePicker] DatePicker_OnDateChangedListener::on_date_changed(
  self : DatePicker_OnDateChangedListener,
  view : T,
  year : Int32,
  month_of_year : Int32,
  day_of_month : Int32,
) -> Unit {
  let args = m_date_picker_on_date_changed_listener__on_date_changed.borrow_args(
    4,
  )
  let held0 = view.as_date_picker().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, year)
  args.set_i32(2, month_of_year)
  args.set_i32(3, day_of_month)
  m_date_picker_on_date_changed_listener__on_date_changed.invoke_void(
    self.0,
    args,
  )
  m_date_picker_on_date_changed_listener__on_date_changed.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] DatePicker_OnDateChangedListener::cast(
  obj : T,
) -> DatePicker_OnDateChangedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.DatePicker$OnDateChangedListener.onDateChanged`.
pub fn DatePicker_OnDateChangedListener::implement(
  on_date_changed : (DatePicker?, Int32, Int32, Int32) -> Unit raise?,
) -> DatePicker_OnDateChangedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/DatePicker$OnDateChangedListener"],
    (__sig, __args) => {
      if __sig == "onDateChanged(Landroid/widget/DatePicker;III)V" &&
        __args.length() >= 4 {
        let __a0 : DatePicker? = match __args[0] {
          None => None
          Some(obj) => Some(DatePicker::from_jobject(obj))
        }
        let __a1 = @JniRuntime.unbox_int(__args[1])
        let __a2 = @JniRuntime.unbox_int(__args[2])
        let __a3 = @JniRuntime.unbox_int(__args[3])
        on_date_changed(__a0, __a1, __a2, __a3)
        None
      } else {
        None
      }
    },
  )
  DatePicker_OnDateChangedListener::from_jobject(__proxy)
}
