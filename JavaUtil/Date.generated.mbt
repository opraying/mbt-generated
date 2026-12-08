///|
/// The class `Date` represents a specific instant in time, with millisecond precision.
/// signature: Ljava/lang/Object;Ljava/io/Serializable;Ljava/lang/Cloneable;Ljava/lang/Comparable<Ljava/util/Date;>;
/// Docs: <https://developer.android.com/reference/java/util/Date>
/// java: java.util.Date
pub struct Date(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Date with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Date with fn from_jobject(obj) {
  Date(obj)
}

///|
pub impl @JniRuntime.JavaObject for Date with fn static_class_name() {
  Some(b"java/util/Date")
}

///|
pub impl Eq for Date with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Date with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Date with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Date with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Date with Eq::{equal, not_equal}

///|
pub extend Date with Hash::{hash_combine, hash}

///|
pub extend Date with Show::{output, to_string}

///|
pub impl @debug.Debug for Date with fn to_repr(self) {
  @debug.Repr::opaque_("Date", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Date with @debug.Debug::{to_repr}

///|
pub(open) trait IsDate {
  fn as_date(Self) -> Date
}

///|
pub impl IsDate for Date with fn as_date(self) {
  self
}

///|
pub extend Date with IsDate::{as_date}

///|
pub impl @JavaIo.IsSerializable for Date with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Date with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsCloneable for Date with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend Date with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsComparable for Date with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend Date with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsObject for Date with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Date with @JavaLang.IsObject::{as_object}

///|
let m_date__after : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Date", b"after", b"(Ljava/util/Date;)Z", false,
)

///|
/// Tests if this date is after the specified date.
/// Docs: <https://developer.android.com/reference/java/util/Date#after(java.util.Date)>
pub fn[T : IsDate] Date::after(self : Date, when : T) -> Bool {
  let value = m_date__after.invoke_bool_obj(self.0, when.as_date().as_jobject())
  value
}

///|
let m_date__before : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Date", b"before", b"(Ljava/util/Date;)Z", false,
)

///|
/// Tests if this date is before the specified date.
/// Docs: <https://developer.android.com/reference/java/util/Date#before(java.util.Date)>
pub fn[T : IsDate] Date::before(self : Date, when : T) -> Bool {
  let value = m_date__before.invoke_bool_obj(
    self.0,
    when.as_date().as_jobject(),
  )
  value
}

///|
let m_date__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Date", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Return a copy of this object.
/// Docs: <https://developer.android.com/reference/java/util/Date#clone()>
pub fn Date::clone(self : Date) -> @JavaLang.Object? {
  let value = m_date__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_date__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Date", b"compareTo", b"(Ljava/util/Date;)I", false,
)

///|
/// Compares two Dates for ordering.
/// Docs: <https://developer.android.com/reference/java/util/Date#compareTo(java.util.Date)>
pub fn[T : IsDate] Date::compare_to(self : Date, another_date : T) -> Int32 {
  let value = m_date__compare_to.invoke_i32_obj(
    self.0,
    another_date.as_date().as_jobject(),
  )
  value
}

///|
let m_date__date : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Date", b"getDate", b"()I", false,
)

///|
/// Returns the day of the month represented by this `Date` object.
/// Docs: <https://developer.android.com/reference/java/util/Date#getDate()>
pub fn Date::date(self : Date) -> Int32 {
  let value = m_date__date.invoke_i32_0(self.0)
  value
}

///|
let m_date__day : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Date", b"getDay", b"()I", false,
)

///|
/// Returns the day of the week represented by this date.
/// Docs: <https://developer.android.com/reference/java/util/Date#getDay()>
pub fn Date::day(self : Date) -> Int32 {
  let value = m_date__day.invoke_i32_0(self.0)
  value
}

///|
let m_date__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Date", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares two dates for equality.
/// Docs: <https://developer.android.com/reference/java/util/Date#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Date::equals(self : Date, obj : T) -> Bool {
  let value = m_date__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_date__from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Date", b"from", b"(Ljava/time/Instant;)Ljava/util/Date;", true,
)

///|
/// Obtains an instance of `Date` from an `Instant` object.
/// Docs: <https://developer.android.com/reference/java/util/Date#from(java.time.Instant)>
pub fn[T : @JavaTime.IsInstant] Date::from(instant : T) -> Date? {
  let value = m_date__from.invoke_static_obj_obj(
    instant.as_instant().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Date::from_jobject(obj))
  }
}

///|
let m_date__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Date", b"hashCode", b"()I", false,
)

///|
/// Returns a hash code value for this object.
/// Docs: <https://developer.android.com/reference/java/util/Date#hashCode()>
pub fn Date::hash_code(self : Date) -> Int32 {
  let value = m_date__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_date__hours : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Date", b"getHours", b"()I", false,
)

///|
/// Returns the hour represented by this `Date` object.
/// Docs: <https://developer.android.com/reference/java/util/Date#getHours()>
pub fn Date::hours(self : Date) -> Int32 {
  let value = m_date__hours.invoke_i32_0(self.0)
  value
}

///|
let m_date__minutes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Date", b"getMinutes", b"()I", false,
)

///|
/// Returns the number of minutes past the hour represented by this date, as interpreted in the local time zone.
/// Docs: <https://developer.android.com/reference/java/util/Date#getMinutes()>
pub fn Date::minutes(self : Date) -> Int32 {
  let value = m_date__minutes.invoke_i32_0(self.0)
  value
}

///|
let m_date__month : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Date", b"getMonth", b"()I", false,
)

///|
/// Returns a number representing the month that contains or begins with the instant in time represented by this `Date` object.
/// Docs: <https://developer.android.com/reference/java/util/Date#getMonth()>
pub fn Date::month(self : Date) -> Int32 {
  let value = m_date__month.invoke_i32_0(self.0)
  value
}

///|
let m_date__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Date", b"<init>", b"()V", false,
)

///|
/// Allocates a `Date` object and initializes it so that it represents the time at which it was allocated, measured to the nearest millisecond.
/// Docs: <https://developer.android.com/reference/java/util/Date#Date()>
pub fn Date::new() -> Date {
  let made = m_date__new.invoke_new_0()
  match made {
    Some(obj) => Date::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Date::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_date__new_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Date", b"<init>", b"(III)V", false,
)

///|
/// Allocates a `Date` object and initializes it so that it represents midnight, local time, at the beginning of the day specified by the `year`, `month`, and `date` arguments.
/// Docs: <https://developer.android.com/reference/java/util/Date#Date(int,%20int,%20int)>
pub fn Date::new_int_int_int(year : Int32, month : Int32, date : Int32) -> Date {
  let args = m_date__new_int_int_int.borrow_args(3)
  args.set_i32(0, year)
  args.set_i32(1, month)
  args.set_i32(2, date)
  let made = m_date__new_int_int_int.invoke_new(args)
  m_date__new_int_int_int.release_args()
  match made {
    Some(obj) => Date::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Date::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_date__new_int_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Date", b"<init>", b"(IIIII)V", false,
)

///|
/// Allocates a `Date` object and initializes it so that it represents the instant at the start of the minute specified by the `year`, `month`, `date`, `hrs`, and `min` arguments, in the
/// Docs: <https://developer.android.com/reference/java/util/Date#Date(int,%20int,%20int,%20int,%20int)>
pub fn Date::new_int_int_int_int_int(
  year : Int32,
  month : Int32,
  date : Int32,
  hrs : Int32,
  min : Int32,
) -> Date {
  let args = m_date__new_int_int_int_int_int.borrow_args(5)
  args.set_i32(0, year)
  args.set_i32(1, month)
  args.set_i32(2, date)
  args.set_i32(3, hrs)
  args.set_i32(4, min)
  let made = m_date__new_int_int_int_int_int.invoke_new(args)
  m_date__new_int_int_int_int_int.release_args()
  match made {
    Some(obj) => Date::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Date::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_date__new_int_int_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Date", b"<init>", b"(IIIIII)V", false,
)

///|
/// Allocates a `Date` object and initializes it so that it represents the instant at the start of the second specified by the `year`, `month`, `date`, `hrs`, `min`, and `sec` arguments, in
/// Docs: <https://developer.android.com/reference/java/util/Date#Date(int,%20int,%20int,%20int,%20int,%20int)>
pub fn Date::new_int_int_int_int_int_int(
  year : Int32,
  month : Int32,
  date : Int32,
  hrs : Int32,
  min : Int32,
  sec : Int32,
) -> Date {
  let args = m_date__new_int_int_int_int_int_int.borrow_args(6)
  args.set_i32(0, year)
  args.set_i32(1, month)
  args.set_i32(2, date)
  args.set_i32(3, hrs)
  args.set_i32(4, min)
  args.set_i32(5, sec)
  let made = m_date__new_int_int_int_int_int_int.invoke_new(args)
  m_date__new_int_int_int_int_int_int.release_args()
  match made {
    Some(obj) => Date::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Date::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_date__new_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Date", b"<init>", b"(J)V", false,
)

///|
/// Allocates a `Date` object and initializes it to represent the specified number of milliseconds since the standard base time known as "the epoch", namely January 1, 1970, 00:00:00 GMT.
/// Docs: <https://developer.android.com/reference/java/util/Date#Date(long)>
pub fn Date::new_long(date : Int64) -> Date {
  let args = m_date__new_long.borrow_args(1)
  args.set_i64(0, date)
  let made = m_date__new_long.invoke_new(args)
  m_date__new_long.release_args()
  match made {
    Some(obj) => Date::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Date::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_date__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Date", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Allocates a `Date` object and initializes it so that it represents the date and time indicated by the string `s`, which is interpreted as if by the `Date#parse` method.
/// Docs: <https://developer.android.com/reference/java/util/Date#Date(java.lang.String)>
pub fn Date::new_string(s : String) -> Date {
  let args = m_date__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_date__new_string.invoke_new(args)
  args.drop_locals()
  m_date__new_string.release_args()
  match made {
    Some(obj) => Date::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Date::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_date__parse : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Date", b"parse", b"(Ljava/lang/String;)J", true,
)

///|
/// Attempts to interpret the string `s` as a representation of a date and time.
/// Docs: <https://developer.android.com/reference/java/util/Date#parse(java.lang.String)>
pub fn Date::parse(s : String) -> Int64 {
  let args = m_date__parse.borrow_args(1)
  args.set_string(0, s)
  let value = m_date__parse.invoke_static_i64(args)
  args.drop_locals()
  m_date__parse.release_args()
  value
}

///|
let m_date__seconds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Date", b"getSeconds", b"()I", false,
)

///|
/// Returns the number of seconds past the minute represented by this date.
/// Docs: <https://developer.android.com/reference/java/util/Date#getSeconds()>
pub fn Date::seconds(self : Date) -> Int32 {
  let value = m_date__seconds.invoke_i32_0(self.0)
  value
}

///|
let m_date__set_date : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Date", b"setDate", b"(I)V", false,
)

///|
/// Sets the day of the month of this `Date` object to the specified value.
/// Docs: <https://developer.android.com/reference/java/util/Date#setDate(int)>
pub fn Date::set_date(self : Date, date : Int32) -> Unit {
  m_date__set_date.invoke_void_i32(self.0, date)
}

///|
let m_date__set_hours : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Date", b"setHours", b"(I)V", false,
)

///|
/// Sets the hour of this `Date` object to the specified value.
/// Docs: <https://developer.android.com/reference/java/util/Date#setHours(int)>
pub fn Date::set_hours(self : Date, hours : Int32) -> Unit {
  m_date__set_hours.invoke_void_i32(self.0, hours)
}

///|
let m_date__set_minutes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Date", b"setMinutes", b"(I)V", false,
)

///|
/// Sets the minutes of this `Date` object to the specified value.
/// Docs: <https://developer.android.com/reference/java/util/Date#setMinutes(int)>
pub fn Date::set_minutes(self : Date, minutes : Int32) -> Unit {
  m_date__set_minutes.invoke_void_i32(self.0, minutes)
}

///|
let m_date__set_month : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Date", b"setMonth", b"(I)V", false,
)

///|
/// Sets the month of this date to the specified value.
/// Docs: <https://developer.android.com/reference/java/util/Date#setMonth(int)>
pub fn Date::set_month(self : Date, month : Int32) -> Unit {
  m_date__set_month.invoke_void_i32(self.0, month)
}

///|
let m_date__set_seconds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Date", b"setSeconds", b"(I)V", false,
)

///|
/// Sets the seconds of this `Date` to the specified value.
/// Docs: <https://developer.android.com/reference/java/util/Date#setSeconds(int)>
pub fn Date::set_seconds(self : Date, seconds : Int32) -> Unit {
  m_date__set_seconds.invoke_void_i32(self.0, seconds)
}

///|
let m_date__set_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Date", b"setTime", b"(J)V", false,
)

///|
/// Sets this `Date` object to represent a point in time that is `time` milliseconds after January 1, 1970 00:00:00 GMT.
/// Docs: <https://developer.android.com/reference/java/util/Date#setTime(long)>
pub fn Date::set_time(self : Date, time : Int64) -> Unit {
  m_date__set_time.invoke_void_i64(self.0, time)
}

///|
let m_date__set_year : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Date", b"setYear", b"(I)V", false,
)

///|
/// Sets the year of this `Date` object to be the specified value plus 1900.
/// Docs: <https://developer.android.com/reference/java/util/Date#setYear(int)>
pub fn Date::set_year(self : Date, year : Int32) -> Unit {
  m_date__set_year.invoke_void_i32(self.0, year)
}

///|
let m_date__time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Date", b"getTime", b"()J", false,
)

///|
/// Returns the number of milliseconds since January 1, 1970, 00:00:00 GMT represented by this `Date` object.
/// Docs: <https://developer.android.com/reference/java/util/Date#getTime()>
pub fn Date::time(self : Date) -> Int64 {
  let value = m_date__time.invoke_i64_0(self.0)
  value
}

///|
let m_date__timezone_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Date", b"getTimezoneOffset", b"()I", false,
)

///|
/// Returns the offset, measured in minutes, for the local time zone relative to UTC that is appropriate for the time represented by this `Date` object.
/// Docs: <https://developer.android.com/reference/java/util/Date#getTimezoneOffset()>
pub fn Date::timezone_offset(self : Date) -> Int32 {
  let value = m_date__timezone_offset.invoke_i32_0(self.0)
  value
}

///|
let m_date__to_gmt_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Date", b"toGMTString", b"()Ljava/lang/String;", false,
)

///|
/// Creates a string representation of this `Date` object of the form: d mon yyyy hh:mm:ss GMT where: d is the day of the month (`1` through `31`), as one or two decimal digits.
/// Docs: <https://developer.android.com/reference/java/util/Date#toGMTString()>
pub fn Date::to_gmt_string(self : Date) -> String? {
  let value = m_date__to_gmt_string.invoke_string_0(self.0)
  value
}

///|
let m_date__to_instant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Date", b"toInstant", b"()Ljava/time/Instant;", false,
)

///|
/// Converts this `Date` object to an `Instant`.
/// Docs: <https://developer.android.com/reference/java/util/Date#toInstant()>
pub fn Date::to_instant(self : Date) -> @JavaTime.Instant? {
  let value = m_date__to_instant.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaTime.Instant::from_jobject(obj))
  }
}

///|
let m_date__to_locale_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Date", b"toLocaleString", b"()Ljava/lang/String;", false,
)

///|
/// Creates a string representation of this `Date` object in an implementation-dependent form.
/// Docs: <https://developer.android.com/reference/java/util/Date#toLocaleString()>
pub fn Date::to_locale_string(self : Date) -> String? {
  let value = m_date__to_locale_string.invoke_string_0(self.0)
  value
}

///|
let m_date__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Date", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Converts this `Date` object to a `String` of the form: dow mon dd hh:mm:ss zzz yyyy where: `dow` is the day of the week (`Sun, Mon, Tue, Wed,` Thu, Fri, Sat}).
/// Docs: <https://developer.android.com/reference/java/util/Date#toString()>
pub fn Date::to_string_(self : Date) -> String? {
  let value = m_date__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_date__utc : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Date", b"UTC", b"(IIIIII)J", true,
)

///|
/// Determines the date and time based on the arguments.
/// Docs: <https://developer.android.com/reference/java/util/Date#UTC(int,%20int,%20int,%20int,%20int,%20int)>
pub fn Date::utc(
  year : Int32,
  month : Int32,
  date : Int32,
  hrs : Int32,
  min : Int32,
  sec : Int32,
) -> Int64 {
  let args = m_date__utc.borrow_args(6)
  args.set_i32(0, year)
  args.set_i32(1, month)
  args.set_i32(2, date)
  args.set_i32(3, hrs)
  args.set_i32(4, min)
  args.set_i32(5, sec)
  let value = m_date__utc.invoke_static_i64(args)
  m_date__utc.release_args()
  value
}

///|
let m_date__year : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Date", b"getYear", b"()I", false,
)

///|
/// Returns a value that is the result of subtracting 1900 from the year that contains or begins with the instant in time represented by this `Date` object, as interpreted in the local time
/// Docs: <https://developer.android.com/reference/java/util/Date#getYear()>
pub fn Date::year(self : Date) -> Int32 {
  let value = m_date__year.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Date::cast(obj : T) -> Date? {
  @JniRuntime.cast(obj.as_jobject())
}
