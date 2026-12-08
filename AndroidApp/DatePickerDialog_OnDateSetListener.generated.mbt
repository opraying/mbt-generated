///|
/// The listener used to indicate the user has finished selecting a date.
/// Docs: <https://developer.android.com/reference/android/app/DatePickerDialog.OnDateSetListener>
/// java: android.app.DatePickerDialog$OnDateSetListener
pub struct DatePickerDialog_OnDateSetListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DatePickerDialog_OnDateSetListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DatePickerDialog_OnDateSetListener with fn from_jobject(
  obj,
) {
  DatePickerDialog_OnDateSetListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for DatePickerDialog_OnDateSetListener with fn static_class_name() {
  Some(b"android/app/DatePickerDialog$OnDateSetListener")
}

///|
pub impl Eq for DatePickerDialog_OnDateSetListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DatePickerDialog_OnDateSetListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DatePickerDialog_OnDateSetListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DatePickerDialog_OnDateSetListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DatePickerDialog_OnDateSetListener with Eq::{equal, not_equal}

///|
pub extend DatePickerDialog_OnDateSetListener with Hash::{hash_combine, hash}

///|
pub extend DatePickerDialog_OnDateSetListener with Show::{output, to_string}

///|
pub impl @debug.Debug for DatePickerDialog_OnDateSetListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DatePickerDialog_OnDateSetListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DatePickerDialog_OnDateSetListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsDatePickerDialog_OnDateSetListener {
  fn as_date_picker_dialog_on_date_set_listener(Self) -> DatePickerDialog_OnDateSetListener
}

///|
pub impl IsDatePickerDialog_OnDateSetListener for DatePickerDialog_OnDateSetListener with fn as_date_picker_dialog_on_date_set_listener(
  self,
) {
  self
}

///|
pub extend DatePickerDialog_OnDateSetListener with IsDatePickerDialog_OnDateSetListener::{
  as_date_picker_dialog_on_date_set_listener,
}

///|
pub impl @JavaLang.IsObject for DatePickerDialog_OnDateSetListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DatePickerDialog_OnDateSetListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_date_picker_dialog_on_date_set_listener__on_date_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DatePickerDialog$OnDateSetListener", b"onDateSet", b"(Landroid/widget/DatePicker;III)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/DatePickerDialog.OnDateSetListener#onDateSet(android.widget.DatePicker,%20int,%20int,%20int)>
pub fn[T : @AndroidWidget.IsDatePicker] DatePickerDialog_OnDateSetListener::on_date_set(
  self : DatePickerDialog_OnDateSetListener,
  view : T,
  year : Int32,
  month : Int32,
  day_of_month : Int32,
) -> Unit {
  let args = m_date_picker_dialog_on_date_set_listener__on_date_set.borrow_args(
    4,
  )
  let held0 = view.as_date_picker().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, year)
  args.set_i32(2, month)
  args.set_i32(3, day_of_month)
  m_date_picker_dialog_on_date_set_listener__on_date_set.invoke_void(
    self.0,
    args,
  )
  m_date_picker_dialog_on_date_set_listener__on_date_set.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] DatePickerDialog_OnDateSetListener::cast(
  obj : T,
) -> DatePickerDialog_OnDateSetListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.app.DatePickerDialog$OnDateSetListener.onDateSet`.
pub fn DatePickerDialog_OnDateSetListener::implement(
  on_date_set : (@AndroidWidget.DatePicker?, Int32, Int32, Int32) -> Unit raise?,
) -> DatePickerDialog_OnDateSetListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/app/DatePickerDialog$OnDateSetListener"],
    (__sig, __args) => {
      if __sig == "onDateSet(Landroid/widget/DatePicker;III)V" &&
        __args.length() >= 4 {
        let __a0 : @AndroidWidget.DatePicker? = match __args[0] {
          None => None
          Some(obj) => Some(@AndroidWidget.DatePicker::from_jobject(obj))
        }
        let __a1 = @JniRuntime.unbox_int(__args[1])
        let __a2 = @JniRuntime.unbox_int(__args[2])
        let __a3 = @JniRuntime.unbox_int(__args[3])
        on_date_set(__a0, __a1, __a2, __a3)
        None
      } else {
        None
      }
    },
  )
  DatePickerDialog_OnDateSetListener::from_jobject(__proxy)
}
