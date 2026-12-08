///|
/// `SimpleTimeZone` is a concrete subclass of `TimeZone` that represents a time zone for use with a Gregorian calendar.
/// Docs: <https://developer.android.com/reference/java/util/SimpleTimeZone>
/// java: java.util.SimpleTimeZone
pub struct SimpleTimeZone(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SimpleTimeZone with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SimpleTimeZone with fn from_jobject(obj) {
  SimpleTimeZone(obj)
}

///|
pub impl @JniRuntime.JavaObject for SimpleTimeZone with fn static_class_name() {
  Some(b"java/util/SimpleTimeZone")
}

///|
pub impl Eq for SimpleTimeZone with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SimpleTimeZone with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SimpleTimeZone with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SimpleTimeZone with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SimpleTimeZone with Eq::{equal, not_equal}

///|
pub extend SimpleTimeZone with Hash::{hash_combine, hash}

///|
pub extend SimpleTimeZone with Show::{output, to_string}

///|
pub impl @debug.Debug for SimpleTimeZone with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SimpleTimeZone",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SimpleTimeZone with @debug.Debug::{to_repr}

///|
pub(open) trait IsSimpleTimeZone {
  fn as_simple_time_zone(Self) -> SimpleTimeZone
}

///|
pub impl IsSimpleTimeZone for SimpleTimeZone with fn as_simple_time_zone(self) {
  self
}

///|
pub extend SimpleTimeZone with IsSimpleTimeZone::{as_simple_time_zone}

///|
pub impl @JavaIo.IsSerializable for SimpleTimeZone with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend SimpleTimeZone with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsCloneable for SimpleTimeZone with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend SimpleTimeZone with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for SimpleTimeZone with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SimpleTimeZone with @JavaLang.IsObject::{as_object}

///|
pub impl IsTimeZone for SimpleTimeZone with fn as_time_zone(self) {
  TimeZone::from_jobject(self.0)
}

///|
pub extend SimpleTimeZone with IsTimeZone::{as_time_zone}

///|
/// Docs: <https://developer.android.com/reference/java/util/SimpleTimeZone#STANDARD_TIME>
pub const SimpleTimeZone_STANDARD_TIME : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/java/util/SimpleTimeZone#UTC_TIME>
pub const SimpleTimeZone_UTC_TIME : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/java/util/SimpleTimeZone#WALL_TIME>
pub const SimpleTimeZone_WALL_TIME : Int32 = 0

///|
let m_simple_time_zone__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SimpleTimeZone", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Returns a clone of this `SimpleTimeZone` instance.
/// Docs: <https://developer.android.com/reference/java/util/SimpleTimeZone#clone()>
pub fn SimpleTimeZone::clone(self : SimpleTimeZone) -> @JavaLang.Object? {
  let value = m_simple_time_zone__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_simple_time_zone__dst_savings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SimpleTimeZone", b"getDSTSavings", b"()I", false,
)

///|
/// Returns the amount of time in milliseconds that the clock is advanced during daylight saving time.
/// Docs: <https://developer.android.com/reference/java/util/SimpleTimeZone#getDSTSavings()>
pub fn SimpleTimeZone::dst_savings(self : SimpleTimeZone) -> Int32 {
  let value = m_simple_time_zone__dst_savings.invoke_i32_0(self.0)
  value
}

///|
let m_simple_time_zone__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SimpleTimeZone", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares the equality of two `SimpleTimeZone` objects.
/// Docs: <https://developer.android.com/reference/java/util/SimpleTimeZone#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SimpleTimeZone::equals(
  self : SimpleTimeZone,
  obj : T,
) -> Bool {
  let value = m_simple_time_zone__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_simple_time_zone__get_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SimpleTimeZone", b"getOffset", b"(J)I", false,
)

///|
/// Returns the offset of this time zone from UTC at the given time.
/// Docs: <https://developer.android.com/reference/java/util/SimpleTimeZone#getOffset(long)>
pub fn SimpleTimeZone::get_offset(self : SimpleTimeZone, date : Int64) -> Int32 {
  let args = m_simple_time_zone__get_offset.borrow_args(1)
  args.set_i64(0, date)
  let value = m_simple_time_zone__get_offset.invoke_i32(self.0, args)
  m_simple_time_zone__get_offset.release_args()
  value
}

///|
let m_simple_time_zone__get_offset_int_int_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SimpleTimeZone", b"getOffset", b"(IIIIII)I", false,
)

///|
/// Returns the difference in milliseconds between local time and UTC, taking into account both the raw offset and the effect of daylight saving, for the specified date and time.
/// Docs: <https://developer.android.com/reference/java/util/SimpleTimeZone#getOffset(int,%20int,%20int,%20int,%20int,%20int)>
pub fn SimpleTimeZone::get_offset_int_int_int_int_int_int(
  self : SimpleTimeZone,
  era : Int32,
  year : Int32,
  month : Int32,
  day : Int32,
  day_of_week : Int32,
  millis : Int32,
) -> Int32 {
  let args = m_simple_time_zone__get_offset_int_int_int_int_int_int.borrow_args(
    6,
  )
  args.set_i32(0, era)
  args.set_i32(1, year)
  args.set_i32(2, month)
  args.set_i32(3, day)
  args.set_i32(4, day_of_week)
  args.set_i32(5, millis)
  let value = m_simple_time_zone__get_offset_int_int_int_int_int_int.invoke_i32(
    self.0,
    args,
  )
  m_simple_time_zone__get_offset_int_int_int_int_int_int.release_args()
  value
}

///|
let m_simple_time_zone__has_same_rules : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SimpleTimeZone", b"hasSameRules", b"(Ljava/util/TimeZone;)Z", false,
)

///|
/// Returns `true` if this zone has the same rules and offset as another zone.
/// Docs: <https://developer.android.com/reference/java/util/SimpleTimeZone#hasSameRules(java.util.TimeZone)>
pub fn[T : IsTimeZone] SimpleTimeZone::has_same_rules(
  self : SimpleTimeZone,
  other : T,
) -> Bool {
  let value = m_simple_time_zone__has_same_rules.invoke_bool_obj(
    self.0,
    other.as_time_zone().as_jobject(),
  )
  value
}

///|
let m_simple_time_zone__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SimpleTimeZone", b"hashCode", b"()I", false,
)

///|
/// Generates the hash code for the SimpleDateFormat object.
/// Docs: <https://developer.android.com/reference/java/util/SimpleTimeZone#hashCode()>
pub fn SimpleTimeZone::hash_code(self : SimpleTimeZone) -> Int32 {
  let value = m_simple_time_zone__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_simple_time_zone__in_daylight_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SimpleTimeZone", b"inDaylightTime", b"(Ljava/util/Date;)Z", false,
)

///|
/// Queries if the given date is in daylight saving time.
/// Docs: <https://developer.android.com/reference/java/util/SimpleTimeZone#inDaylightTime(java.util.Date)>
pub fn[T : IsDate] SimpleTimeZone::in_daylight_time(
  self : SimpleTimeZone,
  date : T,
) -> Bool {
  let value = m_simple_time_zone__in_daylight_time.invoke_bool_obj(
    self.0,
    date.as_date().as_jobject(),
  )
  value
}

///|
let m_simple_time_zone__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SimpleTimeZone", b"<init>", b"(ILjava/lang/String;)V", false,
)

///|
/// Constructs a SimpleTimeZone with the given base time zone offset from GMT and time zone ID with no daylight saving time schedule.
/// Docs: <https://developer.android.com/reference/java/util/SimpleTimeZone#SimpleTimeZone(int,%20java.lang.String)>
pub fn SimpleTimeZone::new(raw_offset : Int32, id : String) -> SimpleTimeZone {
  let args = m_simple_time_zone__new.borrow_args(2)
  args.set_i32(0, raw_offset)
  args.set_string(1, id)
  let made = m_simple_time_zone__new.invoke_new(args)
  args.drop_locals()
  m_simple_time_zone__new.release_args()
  match made {
    Some(obj) => SimpleTimeZone::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SimpleTimeZone::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_simple_time_zone__new_int_int_int_int_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SimpleTimeZone", b"<init>", b"(ILjava/lang/String;IIIIIIII)V", false,
)

///|
/// Constructs a SimpleTimeZone with the given base time zone offset from GMT, time zone ID, and rules for starting and ending the daylight time.
/// Docs: <https://developer.android.com/reference/java/util/SimpleTimeZone#SimpleTimeZone(int,%20java.lang.String,%20int,%20int,%20int,%20int,%20int,%20int,%20int,%20int)>
pub fn SimpleTimeZone::new_int_int_int_int_int_int_int_int(
  raw_offset : Int32,
  id : String,
  start_month : Int32,
  start_day : Int32,
  start_day_of_week : Int32,
  start_time : Int32,
  end_month : Int32,
  end_day : Int32,
  end_day_of_week : Int32,
  end_time : Int32,
) -> SimpleTimeZone {
  let args = m_simple_time_zone__new_int_int_int_int_int_int_int_int.borrow_args(
    10,
  )
  args.set_i32(0, raw_offset)
  args.set_string(1, id)
  args.set_i32(2, start_month)
  args.set_i32(3, start_day)
  args.set_i32(4, start_day_of_week)
  args.set_i32(5, start_time)
  args.set_i32(6, end_month)
  args.set_i32(7, end_day)
  args.set_i32(8, end_day_of_week)
  args.set_i32(9, end_time)
  let made = m_simple_time_zone__new_int_int_int_int_int_int_int_int.invoke_new(
    args,
  )
  args.drop_locals()
  m_simple_time_zone__new_int_int_int_int_int_int_int_int.release_args()
  match made {
    Some(obj) => SimpleTimeZone::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SimpleTimeZone::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_simple_time_zone__new_int_int_int_int_int_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SimpleTimeZone", b"<init>", b"(ILjava/lang/String;IIIIIIIII)V", false,
)

///|
/// Constructs a SimpleTimeZone with the given base time zone offset from GMT, time zone ID, and rules for starting and ending the daylight time.
/// Docs: <https://developer.android.com/reference/java/util/SimpleTimeZone#SimpleTimeZone(int,%20java.lang.String,%20int,%20int,%20int,%20int,%20int,%20int,%20int,%20int,%20int)>
pub fn SimpleTimeZone::new_int_int_int_int_int_int_int_int_int(
  raw_offset : Int32,
  id : String,
  start_month : Int32,
  start_day : Int32,
  start_day_of_week : Int32,
  start_time : Int32,
  end_month : Int32,
  end_day : Int32,
  end_day_of_week : Int32,
  end_time : Int32,
  dst_savings : Int32,
) -> SimpleTimeZone {
  let args = m_simple_time_zone__new_int_int_int_int_int_int_int_int_int.borrow_args(
    11,
  )
  args.set_i32(0, raw_offset)
  args.set_string(1, id)
  args.set_i32(2, start_month)
  args.set_i32(3, start_day)
  args.set_i32(4, start_day_of_week)
  args.set_i32(5, start_time)
  args.set_i32(6, end_month)
  args.set_i32(7, end_day)
  args.set_i32(8, end_day_of_week)
  args.set_i32(9, end_time)
  args.set_i32(10, dst_savings)
  let made = m_simple_time_zone__new_int_int_int_int_int_int_int_int_int.invoke_new(
    args,
  )
  args.drop_locals()
  m_simple_time_zone__new_int_int_int_int_int_int_int_int_int.release_args()
  match made {
    Some(obj) => SimpleTimeZone::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SimpleTimeZone::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_simple_time_zone__new_int_int_int_int_int_int_int_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SimpleTimeZone", b"<init>", b"(ILjava/lang/String;IIIIIIIIIII)V", false,
)

///|
/// Constructs a SimpleTimeZone with the given base time zone offset from GMT, time zone ID, and rules for starting and ending the daylight time.
/// Docs: <https://developer.android.com/reference/java/util/SimpleTimeZone#SimpleTimeZone(int,%20java.lang.String,%20int,%20int,%20int,%20int,%20int,%20int,%20int,%20int,%20int,%20int,%20int)>
pub fn SimpleTimeZone::new_int_int_int_int_int_int_int_int_int_int_int(
  raw_offset : Int32,
  id : String,
  start_month : Int32,
  start_day : Int32,
  start_day_of_week : Int32,
  start_time : Int32,
  start_time_mode : Int32,
  end_month : Int32,
  end_day : Int32,
  end_day_of_week : Int32,
  end_time : Int32,
  end_time_mode : Int32,
  dst_savings : Int32,
) -> SimpleTimeZone {
  let args = m_simple_time_zone__new_int_int_int_int_int_int_int_int_int_int_int.borrow_args(
    13,
  )
  args.set_i32(0, raw_offset)
  args.set_string(1, id)
  args.set_i32(2, start_month)
  args.set_i32(3, start_day)
  args.set_i32(4, start_day_of_week)
  args.set_i32(5, start_time)
  args.set_i32(6, start_time_mode)
  args.set_i32(7, end_month)
  args.set_i32(8, end_day)
  args.set_i32(9, end_day_of_week)
  args.set_i32(10, end_time)
  args.set_i32(11, end_time_mode)
  args.set_i32(12, dst_savings)
  let made = m_simple_time_zone__new_int_int_int_int_int_int_int_int_int_int_int.invoke_new(
    args,
  )
  args.drop_locals()
  m_simple_time_zone__new_int_int_int_int_int_int_int_int_int_int_int.release_args()
  match made {
    Some(obj) => SimpleTimeZone::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SimpleTimeZone::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_simple_time_zone__observes_daylight_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SimpleTimeZone", b"observesDaylightTime", b"()Z", false,
)

///|
/// Returns `true` if this `SimpleTimeZone` observes Daylight Saving Time.
/// Docs: <https://developer.android.com/reference/java/util/SimpleTimeZone#observesDaylightTime()>
pub fn SimpleTimeZone::observes_daylight_time(self : SimpleTimeZone) -> Bool {
  let value = m_simple_time_zone__observes_daylight_time.invoke_bool_0(self.0)
  value
}

///|
let m_simple_time_zone__raw_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SimpleTimeZone", b"getRawOffset", b"()I", false,
)

///|
/// Gets the GMT offset for this time zone.
/// Docs: <https://developer.android.com/reference/java/util/SimpleTimeZone#getRawOffset()>
pub fn SimpleTimeZone::raw_offset(self : SimpleTimeZone) -> Int32 {
  let value = m_simple_time_zone__raw_offset.invoke_i32_0(self.0)
  value
}

///|
let m_simple_time_zone__set_dst_savings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SimpleTimeZone", b"setDSTSavings", b"(I)V", false,
)

///|
/// Sets the amount of time in milliseconds that the clock is advanced during daylight saving time.
/// Docs: <https://developer.android.com/reference/java/util/SimpleTimeZone#setDSTSavings(int)>
pub fn SimpleTimeZone::set_dst_savings(
  self : SimpleTimeZone,
  millis_saved_during_dst : Int32,
) -> Unit {
  m_simple_time_zone__set_dst_savings.invoke_void_i32(
    self.0,
    millis_saved_during_dst,
  )
}

///|
let m_simple_time_zone__set_end_rule : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SimpleTimeZone", b"setEndRule", b"(III)V", false,
)

///|
/// Sets the daylight saving time end rule to a fixed date within a month.
/// Docs: <https://developer.android.com/reference/java/util/SimpleTimeZone#setEndRule(int,%20int,%20int)>
pub fn SimpleTimeZone::set_end_rule(
  self : SimpleTimeZone,
  end_month : Int32,
  end_day : Int32,
  end_time : Int32,
) -> Unit {
  let args = m_simple_time_zone__set_end_rule.borrow_args(3)
  args.set_i32(0, end_month)
  args.set_i32(1, end_day)
  args.set_i32(2, end_time)
  m_simple_time_zone__set_end_rule.invoke_void(self.0, args)
  m_simple_time_zone__set_end_rule.release_args()
}

///|
let m_simple_time_zone__set_end_rule_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SimpleTimeZone", b"setEndRule", b"(IIII)V", false,
)

///|
/// Sets the daylight saving time end rule.
/// Docs: <https://developer.android.com/reference/java/util/SimpleTimeZone#setEndRule(int,%20int,%20int,%20int)>
pub fn SimpleTimeZone::set_end_rule_int(
  self : SimpleTimeZone,
  end_month : Int32,
  end_day : Int32,
  end_day_of_week : Int32,
  end_time : Int32,
) -> Unit {
  m_simple_time_zone__set_end_rule_int.invoke_void_i32_i32_i32_i32(
    self.0,
    end_month,
    end_day,
    end_day_of_week,
    end_time,
  )
}

///|
let m_simple_time_zone__set_end_rule_int_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SimpleTimeZone", b"setEndRule", b"(IIIIZ)V", false,
)

///|
/// Sets the daylight saving time end rule to a weekday before or after the given date within a month, e.g., the first Monday on or after the 8th.
/// Docs: <https://developer.android.com/reference/java/util/SimpleTimeZone#setEndRule(int,%20int,%20int,%20int,%20boolean)>
pub fn SimpleTimeZone::set_end_rule_int_bool(
  self : SimpleTimeZone,
  end_month : Int32,
  end_day : Int32,
  end_day_of_week : Int32,
  end_time : Int32,
  after : Bool,
) -> Unit {
  let args = m_simple_time_zone__set_end_rule_int_bool.borrow_args(5)
  args.set_i32(0, end_month)
  args.set_i32(1, end_day)
  args.set_i32(2, end_day_of_week)
  args.set_i32(3, end_time)
  args.set_bool(4, after)
  m_simple_time_zone__set_end_rule_int_bool.invoke_void(self.0, args)
  m_simple_time_zone__set_end_rule_int_bool.release_args()
}

///|
let m_simple_time_zone__set_raw_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SimpleTimeZone", b"setRawOffset", b"(I)V", false,
)

///|
/// Sets the base time zone offset to GMT.
/// Docs: <https://developer.android.com/reference/java/util/SimpleTimeZone#setRawOffset(int)>
pub fn SimpleTimeZone::set_raw_offset(
  self : SimpleTimeZone,
  offset_millis : Int32,
) -> Unit {
  m_simple_time_zone__set_raw_offset.invoke_void_i32(self.0, offset_millis)
}

///|
let m_simple_time_zone__set_start_rule : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SimpleTimeZone", b"setStartRule", b"(III)V", false,
)

///|
/// Sets the daylight saving time start rule to a fixed date within a month.
/// Docs: <https://developer.android.com/reference/java/util/SimpleTimeZone#setStartRule(int,%20int,%20int)>
pub fn SimpleTimeZone::set_start_rule(
  self : SimpleTimeZone,
  start_month : Int32,
  start_day : Int32,
  start_time : Int32,
) -> Unit {
  let args = m_simple_time_zone__set_start_rule.borrow_args(3)
  args.set_i32(0, start_month)
  args.set_i32(1, start_day)
  args.set_i32(2, start_time)
  m_simple_time_zone__set_start_rule.invoke_void(self.0, args)
  m_simple_time_zone__set_start_rule.release_args()
}

///|
let m_simple_time_zone__set_start_rule_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SimpleTimeZone", b"setStartRule", b"(IIII)V", false,
)

///|
/// Sets the daylight saving time start rule.
/// Docs: <https://developer.android.com/reference/java/util/SimpleTimeZone#setStartRule(int,%20int,%20int,%20int)>
pub fn SimpleTimeZone::set_start_rule_int(
  self : SimpleTimeZone,
  start_month : Int32,
  start_day : Int32,
  start_day_of_week : Int32,
  start_time : Int32,
) -> Unit {
  m_simple_time_zone__set_start_rule_int.invoke_void_i32_i32_i32_i32(
    self.0,
    start_month,
    start_day,
    start_day_of_week,
    start_time,
  )
}

///|
let m_simple_time_zone__set_start_rule_int_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SimpleTimeZone", b"setStartRule", b"(IIIIZ)V", false,
)

///|
/// Sets the daylight saving time start rule to a weekday before or after the given date within a month, e.g., the first Monday on or after the 8th.
/// Docs: <https://developer.android.com/reference/java/util/SimpleTimeZone#setStartRule(int,%20int,%20int,%20int,%20boolean)>
pub fn SimpleTimeZone::set_start_rule_int_bool(
  self : SimpleTimeZone,
  start_month : Int32,
  start_day : Int32,
  start_day_of_week : Int32,
  start_time : Int32,
  after : Bool,
) -> Unit {
  let args = m_simple_time_zone__set_start_rule_int_bool.borrow_args(5)
  args.set_i32(0, start_month)
  args.set_i32(1, start_day)
  args.set_i32(2, start_day_of_week)
  args.set_i32(3, start_time)
  args.set_bool(4, after)
  m_simple_time_zone__set_start_rule_int_bool.invoke_void(self.0, args)
  m_simple_time_zone__set_start_rule_int_bool.release_args()
}

///|
let m_simple_time_zone__set_start_year : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SimpleTimeZone", b"setStartYear", b"(I)V", false,
)

///|
/// Sets the daylight saving time starting year.
/// Docs: <https://developer.android.com/reference/java/util/SimpleTimeZone#setStartYear(int)>
pub fn SimpleTimeZone::set_start_year(
  self : SimpleTimeZone,
  year : Int32,
) -> Unit {
  m_simple_time_zone__set_start_year.invoke_void_i32(self.0, year)
}

///|
let m_simple_time_zone__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SimpleTimeZone", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a string representation of this time zone.
/// Docs: <https://developer.android.com/reference/java/util/SimpleTimeZone#toString()>
pub fn SimpleTimeZone::to_string_(self : SimpleTimeZone) -> String? {
  let value = m_simple_time_zone__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_simple_time_zone__use_daylight_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SimpleTimeZone", b"useDaylightTime", b"()Z", false,
)

///|
/// Queries if this time zone uses daylight saving time.
/// Docs: <https://developer.android.com/reference/java/util/SimpleTimeZone#useDaylightTime()>
pub fn SimpleTimeZone::use_daylight_time(self : SimpleTimeZone) -> Bool {
  let value = m_simple_time_zone__use_daylight_time.invoke_bool_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SimpleTimeZone::cast(
  obj : T,
) -> SimpleTimeZone? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Gets the ID of this time zone.
/// Docs: <https://developer.android.com/reference/java/util/TimeZone#getID()>
pub fn SimpleTimeZone::id(self : SimpleTimeZone) -> String? {
  self.as_time_zone().id()
}

///|
/// Sets the time zone ID.
/// Docs: <https://developer.android.com/reference/java/util/TimeZone#setID(java.lang.String)>
pub fn SimpleTimeZone::set_id(self : SimpleTimeZone, id : String) -> Unit {
  self.as_time_zone().set_id(id)
}

///|
/// Returns a long standard time name of this `TimeZone` suitable for presentation to the user in the default locale.
/// Docs: <https://developer.android.com/reference/java/util/TimeZone#getDisplayName()>
pub fn SimpleTimeZone::display_name(self : SimpleTimeZone) -> String? {
  self.as_time_zone().display_name()
}

///|
/// Returns a long standard time name of this `TimeZone` suitable for presentation to the user in the specified `locale`.
/// Docs: <https://developer.android.com/reference/java/util/TimeZone#getDisplayName(java.util.Locale)>
pub fn[T : IsLocale] SimpleTimeZone::get_display_name(
  self : SimpleTimeZone,
  locale : T,
) -> String? {
  self.as_time_zone().get_display_name(locale)
}

///|
/// Returns a name in the specified `style` of this `TimeZone` suitable for presentation to the user in the default locale.
/// Docs: <https://developer.android.com/reference/java/util/TimeZone#getDisplayName(boolean,%20int)>
pub fn SimpleTimeZone::get_display_name_bool_int(
  self : SimpleTimeZone,
  daylight : Bool,
  style : Int32,
) -> String? {
  self.as_time_zone().get_display_name_bool_int(daylight, style)
}

///|
/// Returns the `#SHORT short` or `#LONG long` name of this time zone with either standard or daylight time, as written in `locale`.
/// Docs: <https://developer.android.com/reference/java/util/TimeZone#getDisplayName(boolean,%20int,%20java.util.Locale)>
pub fn[T : IsLocale] SimpleTimeZone::get_display_name_bool_int_locale(
  self : SimpleTimeZone,
  daylight_time : Bool,
  style : Int32,
  locale : T,
) -> String? {
  self
  .as_time_zone()
  .get_display_name_bool_int_locale(daylight_time, style, locale)
}

///|
/// Converts this `TimeZone` object to a `ZoneId`.
/// Docs: <https://developer.android.com/reference/java/util/TimeZone#toZoneId()>
pub fn SimpleTimeZone::to_zone_id(self : SimpleTimeZone) -> @JavaTime.ZoneId? {
  self.as_time_zone().to_zone_id()
}
