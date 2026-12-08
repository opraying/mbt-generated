///|
/// The callback used to indicate the user changes the date.
/// Docs: <https://developer.android.com/reference/android/widget/CalendarView.OnDateChangeListener>
/// java: android.widget.CalendarView$OnDateChangeListener
pub struct CalendarView_OnDateChangeListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CalendarView_OnDateChangeListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CalendarView_OnDateChangeListener with fn from_jobject(
  obj,
) {
  CalendarView_OnDateChangeListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for CalendarView_OnDateChangeListener with fn static_class_name() {
  Some(b"android/widget/CalendarView$OnDateChangeListener")
}

///|
pub impl Eq for CalendarView_OnDateChangeListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CalendarView_OnDateChangeListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CalendarView_OnDateChangeListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CalendarView_OnDateChangeListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CalendarView_OnDateChangeListener with Eq::{equal, not_equal}

///|
pub extend CalendarView_OnDateChangeListener with Hash::{hash_combine, hash}

///|
pub extend CalendarView_OnDateChangeListener with Show::{output, to_string}

///|
pub impl @debug.Debug for CalendarView_OnDateChangeListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CalendarView_OnDateChangeListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CalendarView_OnDateChangeListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsCalendarView_OnDateChangeListener {
  fn as_calendar_view_on_date_change_listener(Self) -> CalendarView_OnDateChangeListener
}

///|
pub impl IsCalendarView_OnDateChangeListener for CalendarView_OnDateChangeListener with fn as_calendar_view_on_date_change_listener(
  self,
) {
  self
}

///|
pub extend CalendarView_OnDateChangeListener with IsCalendarView_OnDateChangeListener::{
  as_calendar_view_on_date_change_listener,
}

///|
pub impl @JavaLang.IsObject for CalendarView_OnDateChangeListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CalendarView_OnDateChangeListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_calendar_view_on_date_change_listener__on_selected_day_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CalendarView$OnDateChangeListener", b"onSelectedDayChange", b"(Landroid/widget/CalendarView;III)V",
  false,
)

///|
/// Called upon change of the selected day.
/// Docs: <https://developer.android.com/reference/android/widget/CalendarView.OnDateChangeListener#onSelectedDayChange(android.widget.CalendarView,%20int,%20int,%20int)>
pub fn[T : IsCalendarView] CalendarView_OnDateChangeListener::on_selected_day_change(
  self : CalendarView_OnDateChangeListener,
  view : T,
  year : Int32,
  month : Int32,
  day_of_month : Int32,
) -> Unit {
  let args = m_calendar_view_on_date_change_listener__on_selected_day_change.borrow_args(
    4,
  )
  let held0 = view.as_calendar_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, year)
  args.set_i32(2, month)
  args.set_i32(3, day_of_month)
  m_calendar_view_on_date_change_listener__on_selected_day_change.invoke_void(
    self.0,
    args,
  )
  m_calendar_view_on_date_change_listener__on_selected_day_change.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] CalendarView_OnDateChangeListener::cast(
  obj : T,
) -> CalendarView_OnDateChangeListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.CalendarView$OnDateChangeListener.onSelectedDayChange`.
pub fn CalendarView_OnDateChangeListener::implement(
  on_selected_day_change : (CalendarView, Int32, Int32, Int32) -> Unit raise?,
) -> CalendarView_OnDateChangeListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/CalendarView$OnDateChangeListener"],
    (__sig, __args) => {
      if __sig == "onSelectedDayChange(Landroid/widget/CalendarView;III)V" &&
        __args.length() >= 4 {
        let __a0 : CalendarView = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            CalendarView::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => CalendarView::from_jobject(obj)
        }
        let __a1 = @JniRuntime.unbox_int(__args[1])
        let __a2 = @JniRuntime.unbox_int(__args[2])
        let __a3 = @JniRuntime.unbox_int(__args[3])
        on_selected_day_change(__a0, __a1, __a2, __a3)
        None
      } else {
        None
      }
    },
  )
  CalendarView_OnDateChangeListener::from_jobject(__proxy)
}
