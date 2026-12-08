///|
/// Helps answer common questions that come up when displaying a month in a 6 row calendar grid format.
/// Docs: <https://developer.android.com/reference/android/util/MonthDisplayHelper>
/// java: android.util.MonthDisplayHelper
pub struct MonthDisplayHelper(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MonthDisplayHelper with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MonthDisplayHelper with fn from_jobject(obj) {
  MonthDisplayHelper(obj)
}

///|
pub impl @JniRuntime.JavaObject for MonthDisplayHelper with fn static_class_name() {
  Some(b"android/util/MonthDisplayHelper")
}

///|
pub impl Eq for MonthDisplayHelper with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MonthDisplayHelper with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MonthDisplayHelper with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MonthDisplayHelper with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MonthDisplayHelper with Eq::{equal, not_equal}

///|
pub extend MonthDisplayHelper with Hash::{hash_combine, hash}

///|
pub extend MonthDisplayHelper with Show::{output, to_string}

///|
pub impl @debug.Debug for MonthDisplayHelper with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MonthDisplayHelper",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MonthDisplayHelper with @debug.Debug::{to_repr}

///|
pub(open) trait IsMonthDisplayHelper {
  fn as_month_display_helper(Self) -> MonthDisplayHelper
}

///|
pub impl IsMonthDisplayHelper for MonthDisplayHelper with fn as_month_display_helper(
  self,
) {
  self
}

///|
pub extend MonthDisplayHelper with IsMonthDisplayHelper::{
  as_month_display_helper,
}

///|
pub impl @JavaLang.IsObject for MonthDisplayHelper with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MonthDisplayHelper with @JavaLang.IsObject::{as_object}

///|
let m_month_display_helper__first_day_of_month : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/MonthDisplayHelper", b"getFirstDayOfMonth", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/MonthDisplayHelper#getFirstDayOfMonth()>
pub fn MonthDisplayHelper::first_day_of_month(
  self : MonthDisplayHelper,
) -> Int32 {
  let value = m_month_display_helper__first_day_of_month.invoke_i32_0(self.0)
  value
}

///|
let m_month_display_helper__get_column_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/MonthDisplayHelper", b"getColumnOf", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/MonthDisplayHelper#getColumnOf(int)>
pub fn MonthDisplayHelper::get_column_of(
  self : MonthDisplayHelper,
  day : Int32,
) -> Int32 {
  let value = m_month_display_helper__get_column_of.invoke_i32_i32(self.0, day)
  value
}

///|
let m_month_display_helper__get_day_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/MonthDisplayHelper", b"getDayAt", b"(II)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/MonthDisplayHelper#getDayAt(int,%20int)>
pub fn MonthDisplayHelper::get_day_at(
  self : MonthDisplayHelper,
  row : Int32,
  column : Int32,
) -> Int32 {
  let value = m_month_display_helper__get_day_at.invoke_i32_i32_i32(
    self.0,
    row,
    column,
  )
  value
}

///|
let m_month_display_helper__get_digits_for_row : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/MonthDisplayHelper", b"getDigitsForRow", b"(I)[I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/MonthDisplayHelper#getDigitsForRow(int)>
pub fn MonthDisplayHelper::get_digits_for_row(
  self : MonthDisplayHelper,
  row : Int32,
) -> @JniRuntime.JIntArray? {
  let value = m_month_display_helper__get_digits_for_row.invoke_obj_i32(
    self.0,
    row,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let m_month_display_helper__get_row_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/MonthDisplayHelper", b"getRowOf", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/MonthDisplayHelper#getRowOf(int)>
pub fn MonthDisplayHelper::get_row_of(
  self : MonthDisplayHelper,
  day : Int32,
) -> Int32 {
  let value = m_month_display_helper__get_row_of.invoke_i32_i32(self.0, day)
  value
}

///|
let m_month_display_helper__is_within_current_month : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/MonthDisplayHelper", b"isWithinCurrentMonth", b"(II)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/MonthDisplayHelper#isWithinCurrentMonth(int,%20int)>
pub fn MonthDisplayHelper::is_within_current_month(
  self : MonthDisplayHelper,
  row : Int32,
  column : Int32,
) -> Bool {
  let args = m_month_display_helper__is_within_current_month.borrow_args(2)
  args.set_i32(0, row)
  args.set_i32(1, column)
  let value = m_month_display_helper__is_within_current_month.invoke_bool(
    self.0,
    args,
  )
  m_month_display_helper__is_within_current_month.release_args()
  value
}

///|
let m_month_display_helper__month : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/MonthDisplayHelper", b"getMonth", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/MonthDisplayHelper#getMonth()>
pub fn MonthDisplayHelper::month(self : MonthDisplayHelper) -> Int32 {
  let value = m_month_display_helper__month.invoke_i32_0(self.0)
  value
}

///|
let m_month_display_helper__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/MonthDisplayHelper", b"<init>", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/MonthDisplayHelper#MonthDisplayHelper(int,%20int)>
pub fn MonthDisplayHelper::new(
  year : Int32,
  month : Int32,
) -> MonthDisplayHelper {
  let args = m_month_display_helper__new.borrow_args(2)
  args.set_i32(0, year)
  args.set_i32(1, month)
  let made = m_month_display_helper__new.invoke_new(args)
  m_month_display_helper__new.release_args()
  match made {
    Some(obj) => MonthDisplayHelper::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MonthDisplayHelper::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_month_display_helper__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/MonthDisplayHelper", b"<init>", b"(III)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/MonthDisplayHelper#MonthDisplayHelper(int,%20int,%20int)>
pub fn MonthDisplayHelper::new_int(
  year : Int32,
  month : Int32,
  week_start_day : Int32,
) -> MonthDisplayHelper {
  let args = m_month_display_helper__new_int.borrow_args(3)
  args.set_i32(0, year)
  args.set_i32(1, month)
  args.set_i32(2, week_start_day)
  let made = m_month_display_helper__new_int.invoke_new(args)
  m_month_display_helper__new_int.release_args()
  match made {
    Some(obj) => MonthDisplayHelper::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MonthDisplayHelper::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_month_display_helper__next_month : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/MonthDisplayHelper", b"nextMonth", b"()V", false,
)

///|
/// Increment the month.
/// Docs: <https://developer.android.com/reference/android/util/MonthDisplayHelper#nextMonth()>
pub fn MonthDisplayHelper::next_month(self : MonthDisplayHelper) -> Unit {
  m_month_display_helper__next_month.invoke_void_0(self.0)
}

///|
let m_month_display_helper__number_of_days_in_month : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/MonthDisplayHelper", b"getNumberOfDaysInMonth", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/MonthDisplayHelper#getNumberOfDaysInMonth()>
pub fn MonthDisplayHelper::number_of_days_in_month(
  self : MonthDisplayHelper,
) -> Int32 {
  let value = m_month_display_helper__number_of_days_in_month.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_month_display_helper__offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/MonthDisplayHelper", b"getOffset", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/MonthDisplayHelper#getOffset()>
pub fn MonthDisplayHelper::offset(self : MonthDisplayHelper) -> Int32 {
  let value = m_month_display_helper__offset.invoke_i32_0(self.0)
  value
}

///|
let m_month_display_helper__previous_month : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/MonthDisplayHelper", b"previousMonth", b"()V", false,
)

///|
/// Decrement the month.
/// Docs: <https://developer.android.com/reference/android/util/MonthDisplayHelper#previousMonth()>
pub fn MonthDisplayHelper::previous_month(self : MonthDisplayHelper) -> Unit {
  m_month_display_helper__previous_month.invoke_void_0(self.0)
}

///|
let m_month_display_helper__week_start_day : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/MonthDisplayHelper", b"getWeekStartDay", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/MonthDisplayHelper#getWeekStartDay()>
pub fn MonthDisplayHelper::week_start_day(self : MonthDisplayHelper) -> Int32 {
  let value = m_month_display_helper__week_start_day.invoke_i32_0(self.0)
  value
}

///|
let m_month_display_helper__year : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/MonthDisplayHelper", b"getYear", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/MonthDisplayHelper#getYear()>
pub fn MonthDisplayHelper::year(self : MonthDisplayHelper) -> Int32 {
  let value = m_month_display_helper__year.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] MonthDisplayHelper::cast(
  obj : T,
) -> MonthDisplayHelper? {
  @JniRuntime.cast(obj.as_jobject())
}
