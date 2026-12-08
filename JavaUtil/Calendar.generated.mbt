///|
/// The `Calendar` class is an abstract class that provides methods for converting between a specific instant in time and a set of #fields calendar fields} such as `YEAR`, `MONTH`, `DAY_OF_MONTH`,
/// signature: Ljava/lang/Object;Ljava/io/Serializable;Ljava/lang/Cloneable;Ljava/lang/Comparable<Ljava/util/Calendar;>;
/// Docs: <https://developer.android.com/reference/java/util/Calendar>
/// java: java.util.Calendar
pub struct Calendar(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Calendar with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Calendar with fn from_jobject(obj) {
  Calendar(obj)
}

///|
pub impl @JniRuntime.JavaObject for Calendar with fn static_class_name() {
  Some(b"java/util/Calendar")
}

///|
pub impl Eq for Calendar with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Calendar with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Calendar with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Calendar with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Calendar with Eq::{equal, not_equal}

///|
pub extend Calendar with Hash::{hash_combine, hash}

///|
pub extend Calendar with Show::{output, to_string}

///|
pub impl @debug.Debug for Calendar with fn to_repr(self) {
  @debug.Repr::opaque_("Calendar", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Calendar with @debug.Debug::{to_repr}

///|
pub(open) trait IsCalendar {
  fn as_calendar(Self) -> Calendar
}

///|
pub impl IsCalendar for Calendar with fn as_calendar(self) {
  self
}

///|
pub extend Calendar with IsCalendar::{as_calendar}

///|
pub impl @JavaIo.IsSerializable for Calendar with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Calendar with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsCloneable for Calendar with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend Calendar with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsComparable for Calendar with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend Calendar with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsObject for Calendar with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Calendar with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#ALL_STYLES>
pub const Calendar_ALL_STYLES : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#AM>
pub const Calendar_AM : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#AM_PM>
pub const Calendar_AM_PM : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#APRIL>
pub const Calendar_APRIL : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#AUGUST>
pub const Calendar_AUGUST : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#DATE>
pub const Calendar_DATE : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#DAY_OF_MONTH>
pub const Calendar_DAY_OF_MONTH : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#DAY_OF_WEEK>
pub const Calendar_DAY_OF_WEEK : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#DAY_OF_WEEK_IN_MONTH>
pub const Calendar_DAY_OF_WEEK_IN_MONTH : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#DAY_OF_YEAR>
pub const Calendar_DAY_OF_YEAR : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#DECEMBER>
pub const Calendar_DECEMBER : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#DST_OFFSET>
pub const Calendar_DST_OFFSET : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#ERA>
pub const Calendar_ERA : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#FEBRUARY>
pub const Calendar_FEBRUARY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#FIELD_COUNT>
pub const Calendar_FIELD_COUNT : Int32 = 17

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#FRIDAY>
pub const Calendar_FRIDAY : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#HOUR>
pub const Calendar_HOUR : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#HOUR_OF_DAY>
pub const Calendar_HOUR_OF_DAY : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#JANUARY>
pub const Calendar_JANUARY : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#JULY>
pub const Calendar_JULY : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#JUNE>
pub const Calendar_JUNE : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#LONG>
pub const Calendar_LONG : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#LONG_FORMAT>
pub const Calendar_LONG_FORMAT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#LONG_STANDALONE>
pub const Calendar_LONG_STANDALONE : Int32 = 32770

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#MARCH>
pub const Calendar_MARCH : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#MAY>
pub const Calendar_MAY : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#MILLISECOND>
pub const Calendar_MILLISECOND : Int32 = 14

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#MINUTE>
pub const Calendar_MINUTE : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#MONDAY>
pub const Calendar_MONDAY : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#MONTH>
pub const Calendar_MONTH : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#NARROW_FORMAT>
pub const Calendar_NARROW_FORMAT : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#NARROW_STANDALONE>
pub const Calendar_NARROW_STANDALONE : Int32 = 32772

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#NOVEMBER>
pub const Calendar_NOVEMBER : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#OCTOBER>
pub const Calendar_OCTOBER : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#PM>
pub const Calendar_PM : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#SATURDAY>
pub const Calendar_SATURDAY : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#SECOND>
pub const Calendar_SECOND : Int32 = 13

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#SEPTEMBER>
pub const Calendar_SEPTEMBER : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#SHORT>
pub const Calendar_SHORT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#SHORT_FORMAT>
pub const Calendar_SHORT_FORMAT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#SHORT_STANDALONE>
pub const Calendar_SHORT_STANDALONE : Int32 = 32769

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#SUNDAY>
pub const Calendar_SUNDAY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#THURSDAY>
pub const Calendar_THURSDAY : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#TUESDAY>
pub const Calendar_TUESDAY : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#UNDECIMBER>
pub const Calendar_UNDECIMBER : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#WEDNESDAY>
pub const Calendar_WEDNESDAY : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#WEEK_OF_MONTH>
pub const Calendar_WEEK_OF_MONTH : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#WEEK_OF_YEAR>
pub const Calendar_WEEK_OF_YEAR : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#YEAR>
pub const Calendar_YEAR : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#ZONE_OFFSET>
pub const Calendar_ZONE_OFFSET : Int32 = 15

///|
let f_calendar__are_fields_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Calendar", b"areFieldsSet", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#areFieldsSet>
pub fn Calendar::get_are_fields_set(self : Calendar) -> Bool {
  f_calendar__are_fields_set.get_bool(self.0)
}

///|
pub fn Calendar::set_are_fields_set(self : Calendar, value : Bool) -> Unit {
  f_calendar__are_fields_set.set_bool(self.0, value)
}

///|
let f_calendar__fields : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Calendar", b"fields", b"[I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#fields>
pub fn Calendar::get_fields(self : Calendar) -> @JniRuntime.JIntArray {
  match f_calendar__fields.get_obj(self.0) {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
pub fn Calendar::set_fields(
  self : Calendar,
  value : @JniRuntime.JIntArray,
) -> Unit {
  f_calendar__fields.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_calendar__is_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Calendar", b"isSet", b"[Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#isSet>
pub fn Calendar::get_is_set(self : Calendar) -> @JniRuntime.JBooleanArray {
  match f_calendar__is_set.get_obj(self.0) {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JBooleanArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JBooleanArray::from_jobject(obj)
  }
}

///|
pub fn Calendar::set_is_set(
  self : Calendar,
  value : @JniRuntime.JBooleanArray,
) -> Unit {
  f_calendar__is_set.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_calendar__is_time_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Calendar", b"isTimeSet", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#isTimeSet>
pub fn Calendar::get_is_time_set(self : Calendar) -> Bool {
  f_calendar__is_time_set.get_bool(self.0)
}

///|
pub fn Calendar::set_is_time_set(self : Calendar, value : Bool) -> Unit {
  f_calendar__is_time_set.set_bool(self.0, value)
}

///|
let f_calendar__time : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Calendar", b"time", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Calendar#time>
pub fn Calendar::get_time(self : Calendar) -> Int64 {
  f_calendar__time.get_i64(self.0)
}

///|
pub fn Calendar::set_time_field(self : Calendar, value : Int64) -> Unit {
  f_calendar__time.set_i64(self.0, value)
}

///|
let m_calendar__add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"add", b"(II)V", false,
)

///|
/// Adds or subtracts the specified amount of time to the given calendar field, based on the calendar's rules.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#add(int,%20int)>
pub fn Calendar::add(self : Calendar, field : Int32, amount : Int32) -> Unit {
  m_calendar__add.invoke_void_i32_i32(self.0, field, amount)
}

///|
let m_calendar__after : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"after", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Returns whether this `Calendar` represents a time after the time represented by the specified `Object`.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#after(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Calendar::after(
  self : Calendar,
  when : T?,
) -> Bool {
  let held0 = match when {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_calendar__after.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_calendar__available_calendar_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"getAvailableCalendarTypes", b"()Ljava/util/Set;", true,
)

///|
/// Returns an unmodifiable `Set` containing all calendar types supported by `Calendar` in the runtime environment.
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/java/util/Calendar#getAvailableCalendarTypes()>
pub fn Calendar::available_calendar_types() -> Set[@JavaLang.JString] {
  let value = m_calendar__available_calendar_types.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Set::from_jobject(obj)
  }
}

///|
let m_calendar__available_locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"getAvailableLocales", b"()[Ljava/util/Locale;", true,
)

///|
/// Returns an array of all locales for which the `getInstance` methods of this class can return localized instances.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#getAvailableLocales()>
pub fn Calendar::available_locales() -> @JniRuntime.JObjectArray[Locale] {
  let value = m_calendar__available_locales.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_calendar__before : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"before", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Returns whether this `Calendar` represents a time before the time represented by the specified `Object`.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#before(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Calendar::before(
  self : Calendar,
  when : T?,
) -> Bool {
  let held0 = match when {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_calendar__before.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_calendar__calendar_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"getCalendarType", b"()Ljava/lang/String;", false,
)

///|
/// Returns the calendar type of this `Calendar`.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#getCalendarType()>
pub fn Calendar::calendar_type(self : Calendar) -> String {
  let value = m_calendar__calendar_type.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_calendar__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"clear", b"()V", false,
)

///|
/// Sets all the calendar field values and the time value (millisecond offset from the Epoch) of this `Calendar` undefined.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#clear()>
pub fn Calendar::clear(self : Calendar) -> Unit {
  m_calendar__clear.invoke_void_0(self.0)
}

///|
let m_calendar__clear_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"clear", b"(I)V", false,
)

///|
/// Sets the given calendar field value and the time value (millisecond offset from the Epoch) of this `Calendar` undefined.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#clear(int)>
pub fn Calendar::clear_int(self : Calendar, field : Int32) -> Unit {
  m_calendar__clear_int.invoke_void_i32(self.0, field)
}

///|
let m_calendar__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Creates and returns a copy of this object.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#clone()>
pub fn Calendar::clone(self : Calendar) -> @JavaLang.Object {
  let value = m_calendar__clone.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.Object::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.Object::from_jobject(obj)
  }
}

///|
let m_calendar__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"compareTo", b"(Ljava/util/Calendar;)I", false,
)

///|
/// Compares the time values (millisecond offsets from the <a href="#Epoch">Epoch) represented by two `Calendar` objects.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#compareTo(java.util.Calendar)>
pub fn[T : IsCalendar] Calendar::compare_to(
  self : Calendar,
  another_calendar : T,
) -> Int32 {
  let value = m_calendar__compare_to.invoke_i32_obj(
    self.0,
    another_calendar.as_calendar().as_jobject(),
  )
  value
}

///|
let m_calendar__complete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"complete", b"()V", false,
)

///|
/// Fills in any unset fields in the calendar fields.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#complete()>
pub fn Calendar::complete(self : Calendar) -> Unit {
  m_calendar__complete.invoke_void_0(self.0)
}

///|
let m_calendar__compute_fields : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"computeFields", b"()V", false,
)

///|
/// Converts the current millisecond time value `#time` to calendar field values in `#fields fields[]`.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#computeFields()>
pub fn Calendar::compute_fields(self : Calendar) -> Unit {
  m_calendar__compute_fields.invoke_void_0(self.0)
}

///|
let m_calendar__compute_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"computeTime", b"()V", false,
)

///|
/// Converts the current calendar field values in `#fields fields[]` to the millisecond time value `#time`.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#computeTime()>
pub fn Calendar::compute_time(self : Calendar) -> Unit {
  m_calendar__compute_time.invoke_void_0(self.0)
}

///|
let m_calendar__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares this `Calendar` to the specified `Object`.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Calendar::equals(
  self : Calendar,
  obj : T?,
) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_calendar__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_calendar__first_day_of_week : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"getFirstDayOfWeek", b"()I", false,
)

///|
/// Gets what the first day of the week is; e.g., `SUNDAY` in the U.S., `MONDAY` in France.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#getFirstDayOfWeek()>
pub fn Calendar::first_day_of_week(self : Calendar) -> Int32 {
  let value = m_calendar__first_day_of_week.invoke_i32_0(self.0)
  value
}

///|
let m_calendar__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"get", b"(I)I", false,
)

///|
/// Returns the value of the given calendar field.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#get(int)>
pub fn Calendar::get(self : Calendar, field : Int32) -> Int32 {
  let value = m_calendar__get.invoke_i32_i32(self.0, field)
  value
}

///|
let m_calendar__get_actual_maximum : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"getActualMaximum", b"(I)I", false,
)

///|
/// Returns the maximum value that the specified calendar field could have, given the time value of this `Calendar`.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#getActualMaximum(int)>
pub fn Calendar::get_actual_maximum(self : Calendar, field : Int32) -> Int32 {
  let value = m_calendar__get_actual_maximum.invoke_i32_i32(self.0, field)
  value
}

///|
let m_calendar__get_actual_minimum : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"getActualMinimum", b"(I)I", false,
)

///|
/// Returns the minimum value that the specified calendar field could have, given the time value of this `Calendar`.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#getActualMinimum(int)>
pub fn Calendar::get_actual_minimum(self : Calendar, field : Int32) -> Int32 {
  let value = m_calendar__get_actual_minimum.invoke_i32_i32(self.0, field)
  value
}

///|
let m_calendar__get_display_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"getDisplayName", b"(IILjava/util/Locale;)Ljava/lang/String;",
  false,
)

///|
/// Returns the string representation of the calendar `field` value in the given `style` and `locale`.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#getDisplayName(int,%20int,%20java.util.Locale)>
pub fn[T : IsLocale] Calendar::get_display_name(
  self : Calendar,
  field : Int32,
  style : Int32,
  locale : T,
) -> String? {
  let args = m_calendar__get_display_name.borrow_args(3)
  args.set_i32(0, field)
  args.set_i32(1, style)
  let held2 = locale.as_locale().as_jobject()
  args.set_obj(2, held2)
  let value = m_calendar__get_display_name.invoke_string(self.0, args)
  m_calendar__get_display_name.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_calendar__get_display_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"getDisplayNames", b"(IILjava/util/Locale;)Ljava/util/Map;",
  false,
)

///|
/// Returns a `Map` containing all names of the calendar `field` in the given `style` and `locale` and their corresponding field values.
/// signature: (IILjava/util/Locale;)Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/java/util/Calendar#getDisplayNames(int,%20int,%20java.util.Locale)>
pub fn[T : IsLocale] Calendar::get_display_names(
  self : Calendar,
  field : Int32,
  style : Int32,
  locale : T,
) -> Map[@JavaLang.JString, @JavaLang.Integer]? {
  let args = m_calendar__get_display_names.borrow_args(3)
  args.set_i32(0, field)
  args.set_i32(1, style)
  let held2 = locale.as_locale().as_jobject()
  args.set_obj(2, held2)
  let value = m_calendar__get_display_names.invoke_obj(self.0, args)
  m_calendar__get_display_names.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(Map::from_jobject(obj))
  }
}

///|
let m_calendar__get_greatest_minimum : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"getGreatestMinimum", b"(I)I", false,
)

///|
/// Returns the highest minimum value for the given calendar field of this `Calendar` instance.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#getGreatestMinimum(int)>
pub fn Calendar::get_greatest_minimum(self : Calendar, field : Int32) -> Int32 {
  let value = m_calendar__get_greatest_minimum.invoke_i32_i32(self.0, field)
  value
}

///|
let m_calendar__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"getInstance", b"(Ljava/util/Locale;)Ljava/util/Calendar;",
  true,
)

///|
/// Gets a calendar using the default time zone and specified locale.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#getInstance(java.util.Locale)>
pub fn[T : IsLocale] Calendar::get_instance(a_locale : T) -> Calendar {
  let value = m_calendar__get_instance.invoke_static_obj_obj(
    a_locale.as_locale().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Calendar::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Calendar::from_jobject(obj)
  }
}

///|
let m_calendar__get_instance_time_zone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"getInstance", b"(Ljava/util/TimeZone;)Ljava/util/Calendar;",
  true,
)

///|
/// Gets a calendar using the specified time zone and default locale.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#getInstance(java.util.TimeZone)>
pub fn[T : IsTimeZone] Calendar::get_instance_time_zone(zone : T) -> Calendar {
  let value = m_calendar__get_instance_time_zone.invoke_static_obj_obj(
    zone.as_time_zone().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Calendar::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Calendar::from_jobject(obj)
  }
}

///|
let m_calendar__get_instance_time_zone_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"getInstance", b"(Ljava/util/TimeZone;Ljava/util/Locale;)Ljava/util/Calendar;",
  true,
)

///|
/// Gets a calendar with the specified time zone and locale.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#getInstance(java.util.TimeZone,%20java.util.Locale)>
pub fn[T0 : IsTimeZone, T1 : IsLocale] Calendar::get_instance_time_zone_locale(
  zone : T0,
  a_locale : T1,
) -> Calendar {
  let args = m_calendar__get_instance_time_zone_locale.borrow_args(2)
  let held0 = zone.as_time_zone().as_jobject()
  args.set_obj(0, held0)
  let held1 = a_locale.as_locale().as_jobject()
  args.set_obj(1, held1)
  let value = m_calendar__get_instance_time_zone_locale.invoke_static_obj(args)
  m_calendar__get_instance_time_zone_locale.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Calendar::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Calendar::from_jobject(obj)
  }
}

///|
let m_calendar__get_least_maximum : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"getLeastMaximum", b"(I)I", false,
)

///|
/// Returns the lowest maximum value for the given calendar field of this `Calendar` instance.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#getLeastMaximum(int)>
pub fn Calendar::get_least_maximum(self : Calendar, field : Int32) -> Int32 {
  let value = m_calendar__get_least_maximum.invoke_i32_i32(self.0, field)
  value
}

///|
let m_calendar__get_maximum : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"getMaximum", b"(I)I", false,
)

///|
/// Returns the maximum value for the given calendar field of this `Calendar` instance.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#getMaximum(int)>
pub fn Calendar::get_maximum(self : Calendar, field : Int32) -> Int32 {
  let value = m_calendar__get_maximum.invoke_i32_i32(self.0, field)
  value
}

///|
let m_calendar__get_minimum : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"getMinimum", b"(I)I", false,
)

///|
/// Returns the minimum value for the given calendar field of this `Calendar` instance.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#getMinimum(int)>
pub fn Calendar::get_minimum(self : Calendar, field : Int32) -> Int32 {
  let value = m_calendar__get_minimum.invoke_i32_i32(self.0, field)
  value
}

///|
let m_calendar__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"hashCode", b"()I", false,
)

///|
/// Returns a hash code for this calendar.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#hashCode()>
pub fn Calendar::hash_code(self : Calendar) -> Int32 {
  let value = m_calendar__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_calendar__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"getInstance", b"()Ljava/util/Calendar;", true,
)

///|
/// Gets a calendar using the default time zone and locale.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#getInstance()>
pub fn Calendar::instance() -> Calendar {
  let value = m_calendar__instance.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      Calendar::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Calendar::from_jobject(obj)
  }
}

///|
let m_calendar__internal_get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"internalGet", b"(I)I", false,
)

///|
/// Returns the value of the given calendar field.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#internalGet(int)>
pub fn Calendar::internal_get(self : Calendar, field : Int32) -> Int32 {
  let value = m_calendar__internal_get.invoke_i32_i32(self.0, field)
  value
}

///|
let m_calendar__is_lenient : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"isLenient", b"()Z", false,
)

///|
/// Tells whether date/time interpretation is to be lenient.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#isLenient()>
pub fn Calendar::is_lenient(self : Calendar) -> Bool {
  let value = m_calendar__is_lenient.invoke_bool_0(self.0)
  value
}

///|
let m_calendar__is_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"isSet", b"(I)Z", false,
)

///|
/// Determines if the given calendar field has a value set, including cases that the value has been set by internal fields calculations triggered by a `get` method call.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#isSet(int)>
pub fn Calendar::is_set(self : Calendar, field : Int32) -> Bool {
  let value = m_calendar__is_set.invoke_bool_i32(self.0, field)
  value
}

///|
let m_calendar__is_week_date_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"isWeekDateSupported", b"()Z", false,
)

///|
/// Returns whether this `Calendar` supports week dates.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#isWeekDateSupported()>
pub fn Calendar::is_week_date_supported(self : Calendar) -> Bool {
  let value = m_calendar__is_week_date_supported.invoke_bool_0(self.0)
  value
}

///|
let m_calendar__minimal_days_in_first_week : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"getMinimalDaysInFirstWeek", b"()I", false,
)

///|
/// Gets what the minimal days required in the first week of the year are; e.g., if the first week is defined as one that contains the first day of the first month of a year, this method
/// Docs: <https://developer.android.com/reference/java/util/Calendar#getMinimalDaysInFirstWeek()>
pub fn Calendar::minimal_days_in_first_week(self : Calendar) -> Int32 {
  let value = m_calendar__minimal_days_in_first_week.invoke_i32_0(self.0)
  value
}

///|
let m_calendar__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"<init>", b"()V", false,
)

///|
/// Constructs a Calendar with the default time zone and the default `java.util.Locale.Category#FORMAT FORMAT` locale.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#Calendar()>
pub fn Calendar::new() -> Calendar {
  let made = m_calendar__new.invoke_new_0()
  match made {
    Some(obj) => Calendar::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Calendar::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_calendar__new_time_zone_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"<init>", b"(Ljava/util/TimeZone;Ljava/util/Locale;)V",
  false,
)

///|
/// Constructs a calendar with the specified time zone and locale.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#Calendar(java.util.TimeZone,%20java.util.Locale)>
pub fn[T0 : IsTimeZone, T1 : IsLocale] Calendar::new_time_zone_locale(
  zone : T0,
  a_locale : T1,
) -> Calendar {
  let args = m_calendar__new_time_zone_locale.borrow_args(2)
  let held0 = zone.as_time_zone().as_jobject()
  args.set_obj(0, held0)
  let held1 = a_locale.as_locale().as_jobject()
  args.set_obj(1, held1)
  let made = m_calendar__new_time_zone_locale.invoke_new(args)
  m_calendar__new_time_zone_locale.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Calendar::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Calendar::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_calendar__roll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"roll", b"(II)V", false,
)

///|
/// Adds the specified (signed) amount to the specified calendar field without changing larger fields.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#roll(int,%20int)>
pub fn Calendar::roll(self : Calendar, field : Int32, amount : Int32) -> Unit {
  m_calendar__roll.invoke_void_i32_i32(self.0, field, amount)
}

///|
let m_calendar__roll_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"roll", b"(IZ)V", false,
)

///|
/// Adds or subtracts (up/down) a single unit of time on the given time field without changing larger fields.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#roll(int,%20boolean)>
pub fn Calendar::roll_bool(self : Calendar, field : Int32, up : Bool) -> Unit {
  let args = m_calendar__roll_bool.borrow_args(2)
  args.set_i32(0, field)
  args.set_bool(1, up)
  m_calendar__roll_bool.invoke_void(self.0, args)
  m_calendar__roll_bool.release_args()
}

///|
let m_calendar__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"set", b"(II)V", false,
)

///|
/// Sets the given calendar field to the given value.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#set(int,%20int)>
pub fn Calendar::set(self : Calendar, field : Int32, value : Int32) -> Unit {
  m_calendar__set.invoke_void_i32_i32(self.0, field, value)
}

///|
let m_calendar__set_first_day_of_week : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"setFirstDayOfWeek", b"(I)V", false,
)

///|
/// Sets what the first day of the week is; e.g., `SUNDAY` in the U.S., `MONDAY` in France.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#setFirstDayOfWeek(int)>
pub fn Calendar::set_first_day_of_week(self : Calendar, value : Int32) -> Unit {
  m_calendar__set_first_day_of_week.invoke_void_i32(self.0, value)
}

///|
let m_calendar__set_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"set", b"(III)V", false,
)

///|
/// Sets the values for the calendar fields `YEAR`, `MONTH`, and `DAY_OF_MONTH`.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#set(int,%20int,%20int)>
pub fn Calendar::set_int(
  self : Calendar,
  year : Int32,
  month : Int32,
  date : Int32,
) -> Unit {
  let args = m_calendar__set_int.borrow_args(3)
  args.set_i32(0, year)
  args.set_i32(1, month)
  args.set_i32(2, date)
  m_calendar__set_int.invoke_void(self.0, args)
  m_calendar__set_int.release_args()
}

///|
let m_calendar__set_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"set", b"(IIIII)V", false,
)

///|
/// Sets the values for the calendar fields `YEAR`, `MONTH`, `DAY_OF_MONTH`, `HOUR_OF_DAY`, and `MINUTE`.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#set(int,%20int,%20int,%20int,%20int)>
pub fn Calendar::set_int_int_int(
  self : Calendar,
  year : Int32,
  month : Int32,
  date : Int32,
  hour_of_day : Int32,
  minute : Int32,
) -> Unit {
  let args = m_calendar__set_int_int_int.borrow_args(5)
  args.set_i32(0, year)
  args.set_i32(1, month)
  args.set_i32(2, date)
  args.set_i32(3, hour_of_day)
  args.set_i32(4, minute)
  m_calendar__set_int_int_int.invoke_void(self.0, args)
  m_calendar__set_int_int_int.release_args()
}

///|
let m_calendar__set_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"set", b"(IIIIII)V", false,
)

///|
/// Sets the values for the fields `YEAR`, `MONTH`, `DAY_OF_MONTH`, `HOUR_OF_DAY`, `MINUTE`, and `SECOND`.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#set(int,%20int,%20int,%20int,%20int,%20int)>
pub fn Calendar::set_int_int_int_int(
  self : Calendar,
  year : Int32,
  month : Int32,
  date : Int32,
  hour_of_day : Int32,
  minute : Int32,
  second : Int32,
) -> Unit {
  let args = m_calendar__set_int_int_int_int.borrow_args(6)
  args.set_i32(0, year)
  args.set_i32(1, month)
  args.set_i32(2, date)
  args.set_i32(3, hour_of_day)
  args.set_i32(4, minute)
  args.set_i32(5, second)
  m_calendar__set_int_int_int_int.invoke_void(self.0, args)
  m_calendar__set_int_int_int_int.release_args()
}

///|
let m_calendar__set_lenient : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"setLenient", b"(Z)V", false,
)

///|
/// Specifies whether or not date/time interpretation is to be lenient.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#setLenient(boolean)>
pub fn Calendar::set_lenient(self : Calendar, lenient : Bool) -> Unit {
  m_calendar__set_lenient.invoke_void_bool(self.0, lenient)
}

///|
let m_calendar__set_minimal_days_in_first_week : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"setMinimalDaysInFirstWeek", b"(I)V", false,
)

///|
/// Sets what the minimal days required in the first week of the year are; For example, if the first week is defined as one that contains the first day of the first month of a year, call
/// Docs: <https://developer.android.com/reference/java/util/Calendar#setMinimalDaysInFirstWeek(int)>
pub fn Calendar::set_minimal_days_in_first_week(
  self : Calendar,
  value : Int32,
) -> Unit {
  m_calendar__set_minimal_days_in_first_week.invoke_void_i32(self.0, value)
}

///|
let m_calendar__set_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"setTime", b"(Ljava/util/Date;)V", false,
)

///|
/// Sets this Calendar's time with the given `Date`.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#setTime(java.util.Date)>
pub fn[T : IsDate] Calendar::set_time(self : Calendar, date : T) -> Unit {
  m_calendar__set_time.invoke_void_obj(self.0, date.as_date().as_jobject())
}

///|
let m_calendar__set_time_in_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"setTimeInMillis", b"(J)V", false,
)

///|
/// Sets this Calendar's current time from the given long value.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#setTimeInMillis(long)>
pub fn Calendar::set_time_in_millis(self : Calendar, millis : Int64) -> Unit {
  m_calendar__set_time_in_millis.invoke_void_i64(self.0, millis)
}

///|
let m_calendar__set_time_zone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"setTimeZone", b"(Ljava/util/TimeZone;)V", false,
)

///|
/// Sets the time zone with the given time zone value.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#setTimeZone(java.util.TimeZone)>
pub fn[T : IsTimeZone] Calendar::set_time_zone(
  self : Calendar,
  value : T,
) -> Unit {
  m_calendar__set_time_zone.invoke_void_obj(
    self.0,
    value.as_time_zone().as_jobject(),
  )
}

///|
let m_calendar__set_week_date : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"setWeekDate", b"(III)V", false,
)

///|
/// Sets the date of this `Calendar` with the given date specifiers - week year, week of year, and day of week.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#setWeekDate(int,%20int,%20int)>
pub fn Calendar::set_week_date(
  self : Calendar,
  week_year : Int32,
  week_of_year : Int32,
  day_of_week : Int32,
) -> Unit {
  let args = m_calendar__set_week_date.borrow_args(3)
  args.set_i32(0, week_year)
  args.set_i32(1, week_of_year)
  args.set_i32(2, day_of_week)
  m_calendar__set_week_date.invoke_void(self.0, args)
  m_calendar__set_week_date.release_args()
}

///|
let m_calendar__time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"getTime", b"()Ljava/util/Date;", false,
)

///|
/// Returns a `Date` object representing this `Calendar`'s time value (millisecond offset from the <a href="#Epoch">Epoch").
/// Docs: <https://developer.android.com/reference/java/util/Calendar#getTime()>
pub fn Calendar::time(self : Calendar) -> Date {
  let value = m_calendar__time.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Date::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Date::from_jobject(obj)
  }
}

///|
let m_calendar__time_in_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"getTimeInMillis", b"()J", false,
)

///|
/// Returns this Calendar's time value in milliseconds.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#getTimeInMillis()>
pub fn Calendar::time_in_millis(self : Calendar) -> Int64 {
  let value = m_calendar__time_in_millis.invoke_i64_0(self.0)
  value
}

///|
let m_calendar__time_zone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"getTimeZone", b"()Ljava/util/TimeZone;", false,
)

///|
/// Gets the time zone.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#getTimeZone()>
pub fn Calendar::time_zone(self : Calendar) -> TimeZone {
  let value = m_calendar__time_zone.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      TimeZone::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeZone::from_jobject(obj)
  }
}

///|
let m_calendar__to_instant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"toInstant", b"()Ljava/time/Instant;", false,
)

///|
/// Converts this object to an `Instant`.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#toInstant()>
pub fn Calendar::to_instant(self : Calendar) -> @JavaTime.Instant {
  let value = m_calendar__to_instant.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaTime.Instant::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaTime.Instant::from_jobject(obj)
  }
}

///|
let m_calendar__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Return a string representation of this calendar.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#toString()>
pub fn Calendar::to_string_(self : Calendar) -> String {
  let value = m_calendar__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_calendar__week_year : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"getWeekYear", b"()I", false,
)

///|
/// Returns the week year represented by this `Calendar`.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#getWeekYear()>
pub fn Calendar::week_year(self : Calendar) -> Int32 {
  let value = m_calendar__week_year.invoke_i32_0(self.0)
  value
}

///|
let m_calendar__weeks_in_week_year : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar", b"getWeeksInWeekYear", b"()I", false,
)

///|
/// Returns the number of weeks in the week year represented by this `Calendar`.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#getWeeksInWeekYear()>
pub fn Calendar::weeks_in_week_year(self : Calendar) -> Int32 {
  let value = m_calendar__weeks_in_week_year.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Calendar::cast(obj : T) -> Calendar? {
  @JniRuntime.cast(obj.as_jobject())
}
