///|
/// `GregorianCalendar` is a concrete subclass of `Calendar` and provides the standard calendar system used by most of the world.
/// Docs: <https://developer.android.com/reference/java/util/GregorianCalendar>
/// java: java.util.GregorianCalendar
pub struct GregorianCalendar(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GregorianCalendar with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GregorianCalendar with fn from_jobject(obj) {
  GregorianCalendar(obj)
}

///|
pub impl @JniRuntime.JavaObject for GregorianCalendar with fn static_class_name() {
  Some(b"java/util/GregorianCalendar")
}

///|
pub impl Eq for GregorianCalendar with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GregorianCalendar with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GregorianCalendar with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GregorianCalendar with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GregorianCalendar with Eq::{equal, not_equal}

///|
pub extend GregorianCalendar with Hash::{hash_combine, hash}

///|
pub extend GregorianCalendar with Show::{output, to_string}

///|
pub impl @debug.Debug for GregorianCalendar with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GregorianCalendar",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GregorianCalendar with @debug.Debug::{to_repr}

///|
pub(open) trait IsGregorianCalendar {
  fn as_gregorian_calendar(Self) -> GregorianCalendar
}

///|
pub impl IsGregorianCalendar for GregorianCalendar with fn as_gregorian_calendar(
  self,
) {
  self
}

///|
pub extend GregorianCalendar with IsGregorianCalendar::{as_gregorian_calendar}

///|
pub impl @JavaIo.IsSerializable for GregorianCalendar with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend GregorianCalendar with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsCloneable for GregorianCalendar with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend GregorianCalendar with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsComparable for GregorianCalendar with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend GregorianCalendar with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsObject for GregorianCalendar with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GregorianCalendar with @JavaLang.IsObject::{as_object}

///|
pub impl IsCalendar for GregorianCalendar with fn as_calendar(self) {
  Calendar::from_jobject(self.0)
}

///|
pub extend GregorianCalendar with IsCalendar::{as_calendar}

///|
/// Docs: <https://developer.android.com/reference/java/util/GregorianCalendar#AD>
pub const GregorianCalendar_AD : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/java/util/GregorianCalendar#BC>
pub const GregorianCalendar_BC : Int32 = 0

///|
let m_gregorian_calendar__add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/GregorianCalendar", b"add", b"(II)V", false,
)

///|
/// Adds the specified (signed) amount of time to the given calendar field, based on the calendar's rules.
/// Docs: <https://developer.android.com/reference/java/util/GregorianCalendar#add(int,%20int)>
pub fn GregorianCalendar::add(
  self : GregorianCalendar,
  field : Int32,
  amount : Int32,
) -> Unit {
  m_gregorian_calendar__add.invoke_void_i32_i32(self.0, field, amount)
}

///|
let m_gregorian_calendar__calendar_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/GregorianCalendar", b"getCalendarType", b"()Ljava/lang/String;", false,
)

///|
/// Returns `"gregory"` as the calendar type.
/// Docs: <https://developer.android.com/reference/java/util/GregorianCalendar#getCalendarType()>
pub fn GregorianCalendar::calendar_type(self : GregorianCalendar) -> String? {
  let value = m_gregorian_calendar__calendar_type.invoke_string_0(self.0)
  value
}

///|
let m_gregorian_calendar__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/GregorianCalendar", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/GregorianCalendar#clone()>
pub fn GregorianCalendar::clone(self : GregorianCalendar) -> @JavaLang.Object? {
  let value = m_gregorian_calendar__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_gregorian_calendar__compute_fields : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/GregorianCalendar", b"computeFields", b"()V", false,
)

///|
/// Converts the time value (millisecond offset from the <a href="Calendar.html#Epoch">Epoch) to calendar field values.
/// Docs: <https://developer.android.com/reference/java/util/GregorianCalendar#computeFields()>
pub fn GregorianCalendar::compute_fields(self : GregorianCalendar) -> Unit {
  m_gregorian_calendar__compute_fields.invoke_void_0(self.0)
}

///|
let m_gregorian_calendar__compute_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/GregorianCalendar", b"computeTime", b"()V", false,
)

///|
/// Converts calendar field values to the time value (millisecond offset from the Epoch).
/// Docs: <https://developer.android.com/reference/java/util/GregorianCalendar#computeTime()>
pub fn GregorianCalendar::compute_time(self : GregorianCalendar) -> Unit {
  m_gregorian_calendar__compute_time.invoke_void_0(self.0)
}

///|
let m_gregorian_calendar__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/GregorianCalendar", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares this `GregorianCalendar` to the specified `Object`.
/// Docs: <https://developer.android.com/reference/java/util/GregorianCalendar#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] GregorianCalendar::equals(
  self : GregorianCalendar,
  obj : T,
) -> Bool {
  let value = m_gregorian_calendar__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_gregorian_calendar__from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/GregorianCalendar", b"from", b"(Ljava/time/ZonedDateTime;)Ljava/util/GregorianCalendar;",
  true,
)

///|
/// Obtains an instance of `GregorianCalendar` with the default locale from a `ZonedDateTime` object.
/// Docs: <https://developer.android.com/reference/java/util/GregorianCalendar#from(java.time.ZonedDateTime)>
pub fn[T : @JavaTime.IsZonedDateTime] GregorianCalendar::from(
  zdt : T,
) -> GregorianCalendar? {
  let value = m_gregorian_calendar__from.invoke_static_obj_obj(
    zdt.as_zoned_date_time().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(GregorianCalendar::from_jobject(obj))
  }
}

///|
let m_gregorian_calendar__get_actual_maximum : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/GregorianCalendar", b"getActualMaximum", b"(I)I", false,
)

///|
/// Returns the maximum value that this calendar field could have, taking into consideration the given time value and the current values of the `Calendar#getFirstDayOfWeek() getFirstDayOfWeek`, `Calendar#getMinimalDaysInFirs`, ``
/// Docs: <https://developer.android.com/reference/java/util/GregorianCalendar#getActualMaximum(int)>
pub fn GregorianCalendar::get_actual_maximum(
  self : GregorianCalendar,
  field : Int32,
) -> Int32 {
  let value = m_gregorian_calendar__get_actual_maximum.invoke_i32_i32(
    self.0,
    field,
  )
  value
}

///|
let m_gregorian_calendar__get_actual_minimum : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/GregorianCalendar", b"getActualMinimum", b"(I)I", false,
)

///|
/// Returns the minimum value that this calendar field could have, taking into consideration the given time value and the current values of the `Calendar#getFirstDayOfWeek() getFirstDayOfWeek`, `Calendar#getMinimalDaysInFirs`, ``
/// Docs: <https://developer.android.com/reference/java/util/GregorianCalendar#getActualMinimum(int)>
pub fn GregorianCalendar::get_actual_minimum(
  self : GregorianCalendar,
  field : Int32,
) -> Int32 {
  let value = m_gregorian_calendar__get_actual_minimum.invoke_i32_i32(
    self.0,
    field,
  )
  value
}

///|
let m_gregorian_calendar__get_greatest_minimum : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/GregorianCalendar", b"getGreatestMinimum", b"(I)I", false,
)

///|
/// Returns the highest minimum value for the given calendar field of this `GregorianCalendar` instance.
/// Docs: <https://developer.android.com/reference/java/util/GregorianCalendar#getGreatestMinimum(int)>
pub fn GregorianCalendar::get_greatest_minimum(
  self : GregorianCalendar,
  field : Int32,
) -> Int32 {
  let value = m_gregorian_calendar__get_greatest_minimum.invoke_i32_i32(
    self.0,
    field,
  )
  value
}

///|
let m_gregorian_calendar__get_least_maximum : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/GregorianCalendar", b"getLeastMaximum", b"(I)I", false,
)

///|
/// Returns the lowest maximum value for the given calendar field of this `GregorianCalendar` instance.
/// Docs: <https://developer.android.com/reference/java/util/GregorianCalendar#getLeastMaximum(int)>
pub fn GregorianCalendar::get_least_maximum(
  self : GregorianCalendar,
  field : Int32,
) -> Int32 {
  let value = m_gregorian_calendar__get_least_maximum.invoke_i32_i32(
    self.0,
    field,
  )
  value
}

///|
let m_gregorian_calendar__get_maximum : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/GregorianCalendar", b"getMaximum", b"(I)I", false,
)

///|
/// Returns the maximum value for the given calendar field of this `GregorianCalendar` instance.
/// Docs: <https://developer.android.com/reference/java/util/GregorianCalendar#getMaximum(int)>
pub fn GregorianCalendar::get_maximum(
  self : GregorianCalendar,
  field : Int32,
) -> Int32 {
  let value = m_gregorian_calendar__get_maximum.invoke_i32_i32(self.0, field)
  value
}

///|
let m_gregorian_calendar__get_minimum : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/GregorianCalendar", b"getMinimum", b"(I)I", false,
)

///|
/// Returns the minimum value for the given calendar field of this `GregorianCalendar` instance.
/// Docs: <https://developer.android.com/reference/java/util/GregorianCalendar#getMinimum(int)>
pub fn GregorianCalendar::get_minimum(
  self : GregorianCalendar,
  field : Int32,
) -> Int32 {
  let value = m_gregorian_calendar__get_minimum.invoke_i32_i32(self.0, field)
  value
}

///|
let m_gregorian_calendar__gregorian_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/GregorianCalendar", b"getGregorianChange", b"()Ljava/util/Date;", false,
)

///|
/// Gets the Gregorian Calendar change date.
/// Docs: <https://developer.android.com/reference/java/util/GregorianCalendar#getGregorianChange()>
pub fn GregorianCalendar::gregorian_change(self : GregorianCalendar) -> Date? {
  let value = m_gregorian_calendar__gregorian_change.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Date::from_jobject(obj))
  }
}

///|
let m_gregorian_calendar__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/GregorianCalendar", b"hashCode", b"()I", false,
)

///|
/// Generates the hash code for this `GregorianCalendar` object.
/// Docs: <https://developer.android.com/reference/java/util/GregorianCalendar#hashCode()>
pub fn GregorianCalendar::hash_code(self : GregorianCalendar) -> Int32 {
  let value = m_gregorian_calendar__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_gregorian_calendar__is_leap_year : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/GregorianCalendar", b"isLeapYear", b"(I)Z", false,
)

///|
/// Determines if the given year is a leap year.
/// Docs: <https://developer.android.com/reference/java/util/GregorianCalendar#isLeapYear(int)>
pub fn GregorianCalendar::is_leap_year(
  self : GregorianCalendar,
  year : Int32,
) -> Bool {
  let value = m_gregorian_calendar__is_leap_year.invoke_bool_i32(self.0, year)
  value
}

///|
let m_gregorian_calendar__is_week_date_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/GregorianCalendar", b"isWeekDateSupported", b"()Z", false,
)

///|
/// Returns `true` indicating this `GregorianCalendar` supports week dates.
/// Docs: <https://developer.android.com/reference/java/util/GregorianCalendar#isWeekDateSupported()>
pub fn GregorianCalendar::is_week_date_supported(
  self : GregorianCalendar,
) -> Bool {
  let value = m_gregorian_calendar__is_week_date_supported.invoke_bool_0(self.0)
  value
}

///|
let m_gregorian_calendar__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/GregorianCalendar", b"<init>", b"()V", false,
)

///|
/// Constructs a default `GregorianCalendar` using the current time in the default time zone with the default `Locale.Category#FORMAT FORMAT` locale.
/// Docs: <https://developer.android.com/reference/java/util/GregorianCalendar#GregorianCalendar()>
pub fn GregorianCalendar::new() -> GregorianCalendar {
  let made = m_gregorian_calendar__new.invoke_new_0()
  match made {
    Some(obj) => GregorianCalendar::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GregorianCalendar::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_gregorian_calendar__new_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/GregorianCalendar", b"<init>", b"(III)V", false,
)

///|
/// Constructs a `GregorianCalendar` with the given date set in the default time zone with the default locale.
/// Docs: <https://developer.android.com/reference/java/util/GregorianCalendar#GregorianCalendar(int,%20int,%20int)>
pub fn GregorianCalendar::new_int_int_int(
  year : Int32,
  month : Int32,
  day_of_month : Int32,
) -> GregorianCalendar {
  let args = m_gregorian_calendar__new_int_int_int.borrow_args(3)
  args.set_i32(0, year)
  args.set_i32(1, month)
  args.set_i32(2, day_of_month)
  let made = m_gregorian_calendar__new_int_int_int.invoke_new(args)
  m_gregorian_calendar__new_int_int_int.release_args()
  match made {
    Some(obj) => GregorianCalendar::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GregorianCalendar::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_gregorian_calendar__new_int_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/GregorianCalendar", b"<init>", b"(IIIII)V", false,
)

///|
/// Constructs a `GregorianCalendar` with the given date and time set for the default time zone with the default locale.
/// Docs: <https://developer.android.com/reference/java/util/GregorianCalendar#GregorianCalendar(int,%20int,%20int,%20int,%20int)>
pub fn GregorianCalendar::new_int_int_int_int_int(
  year : Int32,
  month : Int32,
  day_of_month : Int32,
  hour_of_day : Int32,
  minute : Int32,
) -> GregorianCalendar {
  let args = m_gregorian_calendar__new_int_int_int_int_int.borrow_args(5)
  args.set_i32(0, year)
  args.set_i32(1, month)
  args.set_i32(2, day_of_month)
  args.set_i32(3, hour_of_day)
  args.set_i32(4, minute)
  let made = m_gregorian_calendar__new_int_int_int_int_int.invoke_new(args)
  m_gregorian_calendar__new_int_int_int_int_int.release_args()
  match made {
    Some(obj) => GregorianCalendar::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GregorianCalendar::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_gregorian_calendar__new_int_int_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/GregorianCalendar", b"<init>", b"(IIIIII)V", false,
)

///|
/// Constructs a GregorianCalendar with the given date and time set for the default time zone with the default locale.
/// Docs: <https://developer.android.com/reference/java/util/GregorianCalendar#GregorianCalendar(int,%20int,%20int,%20int,%20int,%20int)>
pub fn GregorianCalendar::new_int_int_int_int_int_int(
  year : Int32,
  month : Int32,
  day_of_month : Int32,
  hour_of_day : Int32,
  minute : Int32,
  second : Int32,
) -> GregorianCalendar {
  let args = m_gregorian_calendar__new_int_int_int_int_int_int.borrow_args(6)
  args.set_i32(0, year)
  args.set_i32(1, month)
  args.set_i32(2, day_of_month)
  args.set_i32(3, hour_of_day)
  args.set_i32(4, minute)
  args.set_i32(5, second)
  let made = m_gregorian_calendar__new_int_int_int_int_int_int.invoke_new(args)
  m_gregorian_calendar__new_int_int_int_int_int_int.release_args()
  match made {
    Some(obj) => GregorianCalendar::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GregorianCalendar::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_gregorian_calendar__new_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/GregorianCalendar", b"<init>", b"(Ljava/util/Locale;)V", false,
)

///|
/// Constructs a `GregorianCalendar` based on the current time in the default time zone with the given locale.
/// Docs: <https://developer.android.com/reference/java/util/GregorianCalendar#GregorianCalendar(java.util.Locale)>
pub fn[T : IsLocale] GregorianCalendar::new_locale(
  a_locale : T,
) -> GregorianCalendar {
  let made = m_gregorian_calendar__new_locale.invoke_new_obj(
    a_locale.as_locale().as_jobject(),
  )
  match made {
    Some(obj) => GregorianCalendar::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GregorianCalendar::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_gregorian_calendar__new_time_zone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/GregorianCalendar", b"<init>", b"(Ljava/util/TimeZone;)V", false,
)

///|
/// Constructs a `GregorianCalendar` based on the current time in the given time zone with the default `Locale.Category#FORMAT FORMAT` locale.
/// Docs: <https://developer.android.com/reference/java/util/GregorianCalendar#GregorianCalendar(java.util.TimeZone)>
pub fn[T : IsTimeZone] GregorianCalendar::new_time_zone(
  zone : T,
) -> GregorianCalendar {
  let made = m_gregorian_calendar__new_time_zone.invoke_new_obj(
    zone.as_time_zone().as_jobject(),
  )
  match made {
    Some(obj) => GregorianCalendar::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GregorianCalendar::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_gregorian_calendar__new_time_zone_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/GregorianCalendar", b"<init>", b"(Ljava/util/TimeZone;Ljava/util/Locale;)V",
  false,
)

///|
/// Constructs a `GregorianCalendar` based on the current time in the given time zone with the given locale.
/// Docs: <https://developer.android.com/reference/java/util/GregorianCalendar#GregorianCalendar(java.util.TimeZone,%20java.util.Locale)>
pub fn[T0 : IsTimeZone, T1 : IsLocale] GregorianCalendar::new_time_zone_locale(
  zone : T0,
  a_locale : T1,
) -> GregorianCalendar {
  let args = m_gregorian_calendar__new_time_zone_locale.borrow_args(2)
  let held0 = zone.as_time_zone().as_jobject()
  args.set_obj(0, held0)
  let held1 = a_locale.as_locale().as_jobject()
  args.set_obj(1, held1)
  let made = m_gregorian_calendar__new_time_zone_locale.invoke_new(args)
  m_gregorian_calendar__new_time_zone_locale.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => GregorianCalendar::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GregorianCalendar::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_gregorian_calendar__roll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/GregorianCalendar", b"roll", b"(II)V", false,
)

///|
/// Adds a signed amount to the specified calendar field without changing larger fields.
/// Docs: <https://developer.android.com/reference/java/util/GregorianCalendar#roll(int,%20int)>
pub fn GregorianCalendar::roll(
  self : GregorianCalendar,
  field : Int32,
  amount : Int32,
) -> Unit {
  m_gregorian_calendar__roll.invoke_void_i32_i32(self.0, field, amount)
}

///|
let m_gregorian_calendar__roll_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/GregorianCalendar", b"roll", b"(IZ)V", false,
)

///|
/// Adds or subtracts (up/down) a single unit of time on the given time field without changing larger fields.
/// Docs: <https://developer.android.com/reference/java/util/GregorianCalendar#roll(int,%20boolean)>
pub fn GregorianCalendar::roll_bool(
  self : GregorianCalendar,
  field : Int32,
  up : Bool,
) -> Unit {
  let args = m_gregorian_calendar__roll_bool.borrow_args(2)
  args.set_i32(0, field)
  args.set_bool(1, up)
  m_gregorian_calendar__roll_bool.invoke_void(self.0, args)
  m_gregorian_calendar__roll_bool.release_args()
}

///|
let m_gregorian_calendar__set_gregorian_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/GregorianCalendar", b"setGregorianChange", b"(Ljava/util/Date;)V",
  false,
)

///|
/// Sets the `GregorianCalendar` change date.
/// Docs: <https://developer.android.com/reference/java/util/GregorianCalendar#setGregorianChange(java.util.Date)>
pub fn[T : IsDate] GregorianCalendar::set_gregorian_change(
  self : GregorianCalendar,
  date : T,
) -> Unit {
  m_gregorian_calendar__set_gregorian_change.invoke_void_obj(
    self.0,
    date.as_date().as_jobject(),
  )
}

///|
let m_gregorian_calendar__set_time_zone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/GregorianCalendar", b"setTimeZone", b"(Ljava/util/TimeZone;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/GregorianCalendar#setTimeZone(java.util.TimeZone)>
pub fn[T : IsTimeZone] GregorianCalendar::set_time_zone(
  self : GregorianCalendar,
  zone : T,
) -> Unit {
  m_gregorian_calendar__set_time_zone.invoke_void_obj(
    self.0,
    zone.as_time_zone().as_jobject(),
  )
}

///|
let m_gregorian_calendar__set_week_date : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/GregorianCalendar", b"setWeekDate", b"(III)V", false,
)

///|
/// Sets this `GregorianCalendar` to the date given by the date specifiers - `weekYear`, `weekOfYear`, and `dayOfWeek`.
/// Docs: <https://developer.android.com/reference/java/util/GregorianCalendar#setWeekDate(int,%20int,%20int)>
pub fn GregorianCalendar::set_week_date(
  self : GregorianCalendar,
  week_year : Int32,
  week_of_year : Int32,
  day_of_week : Int32,
) -> Unit {
  let args = m_gregorian_calendar__set_week_date.borrow_args(3)
  args.set_i32(0, week_year)
  args.set_i32(1, week_of_year)
  args.set_i32(2, day_of_week)
  m_gregorian_calendar__set_week_date.invoke_void(self.0, args)
  m_gregorian_calendar__set_week_date.release_args()
}

///|
let m_gregorian_calendar__time_zone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/GregorianCalendar", b"getTimeZone", b"()Ljava/util/TimeZone;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/GregorianCalendar#getTimeZone()>
pub fn GregorianCalendar::time_zone(self : GregorianCalendar) -> TimeZone? {
  let value = m_gregorian_calendar__time_zone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(TimeZone::from_jobject(obj))
  }
}

///|
let m_gregorian_calendar__to_zoned_date_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/GregorianCalendar", b"toZonedDateTime", b"()Ljava/time/ZonedDateTime;",
  false,
)

///|
/// Converts this object to a `ZonedDateTime` that represents the same point on the time-line as this `GregorianCalendar`.
/// Docs: <https://developer.android.com/reference/java/util/GregorianCalendar#toZonedDateTime()>
pub fn GregorianCalendar::to_zoned_date_time(
  self : GregorianCalendar,
) -> @JavaTime.ZonedDateTime? {
  let value = m_gregorian_calendar__to_zoned_date_time.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaTime.ZonedDateTime::from_jobject(obj))
  }
}

///|
let m_gregorian_calendar__week_year : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/GregorianCalendar", b"getWeekYear", b"()I", false,
)

///|
/// Returns the week year represented by this `GregorianCalendar`.
/// Docs: <https://developer.android.com/reference/java/util/GregorianCalendar#getWeekYear()>
pub fn GregorianCalendar::week_year(self : GregorianCalendar) -> Int32 {
  let value = m_gregorian_calendar__week_year.invoke_i32_0(self.0)
  value
}

///|
let m_gregorian_calendar__weeks_in_week_year : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/GregorianCalendar", b"getWeeksInWeekYear", b"()I", false,
)

///|
/// Returns the number of weeks in the week year represented by this `GregorianCalendar`.
/// Docs: <https://developer.android.com/reference/java/util/GregorianCalendar#getWeeksInWeekYear()>
pub fn GregorianCalendar::weeks_in_week_year(self : GregorianCalendar) -> Int32 {
  let value = m_gregorian_calendar__weeks_in_week_year.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] GregorianCalendar::cast(
  obj : T,
) -> GregorianCalendar? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns a `Date` object representing this `Calendar`'s time value (millisecond offset from the <a href="#Epoch">Epoch").
/// Docs: <https://developer.android.com/reference/java/util/Calendar#getTime()>
pub fn GregorianCalendar::time(self : GregorianCalendar) -> Date {
  self.as_calendar().time()
}

///|
/// Sets this Calendar's time with the given `Date`.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#setTime(java.util.Date)>
pub fn[T : IsDate] GregorianCalendar::set_time(
  self : GregorianCalendar,
  date : T,
) -> Unit {
  self.as_calendar().set_time(date)
}

///|
/// Returns this Calendar's time value in milliseconds.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#getTimeInMillis()>
pub fn GregorianCalendar::time_in_millis(self : GregorianCalendar) -> Int64 {
  self.as_calendar().time_in_millis()
}

///|
/// Sets this Calendar's current time from the given long value.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#setTimeInMillis(long)>
pub fn GregorianCalendar::set_time_in_millis(
  self : GregorianCalendar,
  millis : Int64,
) -> Unit {
  self.as_calendar().set_time_in_millis(millis)
}

///|
/// Returns the value of the given calendar field.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#get(int)>
pub fn GregorianCalendar::get(self : GregorianCalendar, field : Int32) -> Int32 {
  self.as_calendar().get(field)
}

///|
/// Returns the value of the given calendar field.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#internalGet(int)>
pub fn GregorianCalendar::internal_get(
  self : GregorianCalendar,
  field : Int32,
) -> Int32 {
  self.as_calendar().internal_get(field)
}

///|
/// Sets the given calendar field to the given value.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#set(int,%20int)>
pub fn GregorianCalendar::set(
  self : GregorianCalendar,
  field : Int32,
  value : Int32,
) -> Unit {
  self.as_calendar().set(field, value)
}

///|
/// Sets the values for the calendar fields `YEAR`, `MONTH`, and `DAY_OF_MONTH`.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#set(int,%20int,%20int)>
pub fn GregorianCalendar::set_int(
  self : GregorianCalendar,
  year : Int32,
  month : Int32,
  date : Int32,
) -> Unit {
  self.as_calendar().set_int(year, month, date)
}

///|
/// Sets the values for the calendar fields `YEAR`, `MONTH`, `DAY_OF_MONTH`, `HOUR_OF_DAY`, and `MINUTE`.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#set(int,%20int,%20int,%20int,%20int)>
pub fn GregorianCalendar::set_int_int_int(
  self : GregorianCalendar,
  year : Int32,
  month : Int32,
  date : Int32,
  hour_of_day : Int32,
  minute : Int32,
) -> Unit {
  self.as_calendar().set_int_int_int(year, month, date, hour_of_day, minute)
}

///|
/// Sets the values for the fields `YEAR`, `MONTH`, `DAY_OF_MONTH`, `HOUR_OF_DAY`, `MINUTE`, and `SECOND`.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#set(int,%20int,%20int,%20int,%20int,%20int)>
pub fn GregorianCalendar::set_int_int_int_int(
  self : GregorianCalendar,
  year : Int32,
  month : Int32,
  date : Int32,
  hour_of_day : Int32,
  minute : Int32,
  second : Int32,
) -> Unit {
  self
  .as_calendar()
  .set_int_int_int_int(year, month, date, hour_of_day, minute, second)
}

///|
/// Sets all the calendar field values and the time value (millisecond offset from the Epoch) of this `Calendar` undefined.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#clear()>
pub fn GregorianCalendar::clear(self : GregorianCalendar) -> Unit {
  self.as_calendar().clear()
}

///|
/// Sets the given calendar field value and the time value (millisecond offset from the Epoch) of this `Calendar` undefined.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#clear(int)>
pub fn GregorianCalendar::clear_int(
  self : GregorianCalendar,
  field : Int32,
) -> Unit {
  self.as_calendar().clear_int(field)
}

///|
/// Determines if the given calendar field has a value set, including cases that the value has been set by internal fields calculations triggered by a `get` method call.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#isSet(int)>
pub fn GregorianCalendar::is_set(
  self : GregorianCalendar,
  field : Int32,
) -> Bool {
  self.as_calendar().is_set(field)
}

///|
/// Returns the string representation of the calendar `field` value in the given `style` and `locale`.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#getDisplayName(int,%20int,%20java.util.Locale)>
pub fn[T : IsLocale] GregorianCalendar::get_display_name(
  self : GregorianCalendar,
  field : Int32,
  style : Int32,
  locale : T,
) -> String? {
  self.as_calendar().get_display_name(field, style, locale)
}

///|
/// Returns a `Map` containing all names of the calendar `field` in the given `style` and `locale` and their corresponding field values.
/// signature: (IILjava/util/Locale;)Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/java/util/Calendar#getDisplayNames(int,%20int,%20java.util.Locale)>
pub fn[T : IsLocale] GregorianCalendar::get_display_names(
  self : GregorianCalendar,
  field : Int32,
  style : Int32,
  locale : T,
) -> Map[@JavaLang.JString, @JavaLang.Integer]? {
  self.as_calendar().get_display_names(field, style, locale)
}

///|
/// Fills in any unset fields in the calendar fields.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#complete()>
pub fn GregorianCalendar::complete(self : GregorianCalendar) -> Unit {
  self.as_calendar().complete()
}

///|
/// Returns whether this `Calendar` represents a time before the time represented by the specified `Object`.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#before(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] GregorianCalendar::before(
  self : GregorianCalendar,
  when : T?,
) -> Bool {
  self.as_calendar().before(when)
}

///|
/// Returns whether this `Calendar` represents a time after the time represented by the specified `Object`.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#after(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] GregorianCalendar::after(
  self : GregorianCalendar,
  when : T?,
) -> Bool {
  self.as_calendar().after(when)
}

///|
/// Compares the time values (millisecond offsets from the <a href="#Epoch">Epoch) represented by two `Calendar` objects.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#compareTo(java.util.Calendar)>
pub fn[T : IsCalendar] GregorianCalendar::compare_to(
  self : GregorianCalendar,
  another_calendar : T,
) -> Int32 {
  self.as_calendar().compare_to(another_calendar)
}

///|
/// Specifies whether or not date/time interpretation is to be lenient.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#setLenient(boolean)>
pub fn GregorianCalendar::set_lenient(
  self : GregorianCalendar,
  lenient : Bool,
) -> Unit {
  self.as_calendar().set_lenient(lenient)
}

///|
/// Tells whether date/time interpretation is to be lenient.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#isLenient()>
pub fn GregorianCalendar::is_lenient(self : GregorianCalendar) -> Bool {
  self.as_calendar().is_lenient()
}

///|
/// Sets what the first day of the week is; e.g., `SUNDAY` in the U.S., `MONDAY` in France.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#setFirstDayOfWeek(int)>
pub fn GregorianCalendar::set_first_day_of_week(
  self : GregorianCalendar,
  value : Int32,
) -> Unit {
  self.as_calendar().set_first_day_of_week(value)
}

///|
/// Gets what the first day of the week is; e.g., `SUNDAY` in the U.S., `MONDAY` in France.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#getFirstDayOfWeek()>
pub fn GregorianCalendar::first_day_of_week(self : GregorianCalendar) -> Int32 {
  self.as_calendar().first_day_of_week()
}

///|
/// Sets what the minimal days required in the first week of the year are; For example, if the first week is defined as one that contains the first day of the first month of a year, call
/// Docs: <https://developer.android.com/reference/java/util/Calendar#setMinimalDaysInFirstWeek(int)>
pub fn GregorianCalendar::set_minimal_days_in_first_week(
  self : GregorianCalendar,
  value : Int32,
) -> Unit {
  self.as_calendar().set_minimal_days_in_first_week(value)
}

///|
/// Gets what the minimal days required in the first week of the year are; e.g., if the first week is defined as one that contains the first day of the first month of a year, this method
/// Docs: <https://developer.android.com/reference/java/util/Calendar#getMinimalDaysInFirstWeek()>
pub fn GregorianCalendar::minimal_days_in_first_week(
  self : GregorianCalendar,
) -> Int32 {
  self.as_calendar().minimal_days_in_first_week()
}

///|
/// Return a string representation of this calendar.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#toString()>
pub fn GregorianCalendar::to_string_(self : GregorianCalendar) -> String {
  self.as_calendar().to_string_()
}

///|
/// Converts this object to an `Instant`.
/// Docs: <https://developer.android.com/reference/java/util/Calendar#toInstant()>
pub fn GregorianCalendar::to_instant(
  self : GregorianCalendar,
) -> @JavaTime.Instant {
  self.as_calendar().to_instant()
}
