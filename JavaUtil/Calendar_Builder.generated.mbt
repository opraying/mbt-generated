///|
/// `Calendar.Builder` is used for creating a `Calendar` from various date-time parameters.
/// Docs: <https://developer.android.com/reference/java/util/Calendar.Builder>
/// java: java.util.Calendar$Builder
pub struct Calendar_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Calendar_Builder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Calendar_Builder with fn from_jobject(obj) {
  Calendar_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for Calendar_Builder with fn static_class_name() {
  Some(b"java/util/Calendar$Builder")
}

///|
pub impl Eq for Calendar_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Calendar_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Calendar_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Calendar_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Calendar_Builder with Eq::{equal, not_equal}

///|
pub extend Calendar_Builder with Hash::{hash_combine, hash}

///|
pub extend Calendar_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for Calendar_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Calendar_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Calendar_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsCalendar_Builder {
  fn as_calendar_builder(Self) -> Calendar_Builder
}

///|
pub impl IsCalendar_Builder for Calendar_Builder with fn as_calendar_builder(
  self,
) {
  self
}

///|
pub extend Calendar_Builder with IsCalendar_Builder::{as_calendar_builder}

///|
pub impl @JavaLang.IsObject for Calendar_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Calendar_Builder with @JavaLang.IsObject::{as_object}

///|
let m_calendar_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar$Builder", b"build", b"()Ljava/util/Calendar;", false,
)

///|
/// Returns a `Calendar` built from the parameters set by the setter methods.
/// Docs: <https://developer.android.com/reference/java/util/Calendar.Builder#build()>
pub fn Calendar_Builder::build(self : Calendar_Builder) -> Calendar {
  let value = m_calendar_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Calendar::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Calendar::from_jobject(obj)
  }
}

///|
let m_calendar_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar$Builder", b"<init>", b"()V", false,
)

///|
/// Constructs a `Calendar.Builder`.
/// Docs: <https://developer.android.com/reference/java/util/Calendar.Builder#Builder()>
pub fn Calendar_Builder::new() -> Calendar_Builder {
  let made = m_calendar_builder__new.invoke_new_0()
  match made {
    Some(obj) => Calendar_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Calendar_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_calendar_builder__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar$Builder", b"set", b"(II)Ljava/util/Calendar$Builder;", false,
)

///|
/// Sets the `field` parameter to the given `value`.
/// Docs: <https://developer.android.com/reference/java/util/Calendar.Builder#set(int,%20int)>
pub fn Calendar_Builder::set(
  self : Calendar_Builder,
  field : Int32,
  value : Int32,
) -> Calendar_Builder {
  let value = m_calendar_builder__set.invoke_obj_i32_i32(self.0, field, value)
  match value {
    None => {
      @JniRuntime.abort_null()
      Calendar_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Calendar_Builder::from_jobject(obj)
  }
}

///|
let m_calendar_builder__set_calendar_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar$Builder", b"setCalendarType", b"(Ljava/lang/String;)Ljava/util/Calendar$Builder;",
  false,
)

///|
/// Sets the calendar type parameter to the given `type`.
/// Docs: <https://developer.android.com/reference/java/util/Calendar.Builder#setCalendarType(java.lang.String)>
pub fn Calendar_Builder::set_calendar_type(
  self : Calendar_Builder,
  type_ : String,
) -> Calendar_Builder {
  let args = m_calendar_builder__set_calendar_type.borrow_args(1)
  args.set_string(0, type_)
  let value = m_calendar_builder__set_calendar_type.invoke_obj(self.0, args)
  args.drop_locals()
  m_calendar_builder__set_calendar_type.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Calendar_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Calendar_Builder::from_jobject(obj)
  }
}

///|
let m_calendar_builder__set_date : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar$Builder", b"setDate", b"(III)Ljava/util/Calendar$Builder;",
  false,
)

///|
/// Sets the date field parameters to the values given by `year`, `month`, and `dayOfMonth`.
/// Docs: <https://developer.android.com/reference/java/util/Calendar.Builder#setDate(int,%20int,%20int)>
pub fn Calendar_Builder::set_date(
  self : Calendar_Builder,
  year : Int32,
  month : Int32,
  day_of_month : Int32,
) -> Calendar_Builder {
  let args = m_calendar_builder__set_date.borrow_args(3)
  args.set_i32(0, year)
  args.set_i32(1, month)
  args.set_i32(2, day_of_month)
  let value = m_calendar_builder__set_date.invoke_obj(self.0, args)
  m_calendar_builder__set_date.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Calendar_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Calendar_Builder::from_jobject(obj)
  }
}

///|
let m_calendar_builder__set_fields : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar$Builder", b"setFields", b"([I)Ljava/util/Calendar$Builder;",
  false,
)

///|
/// Sets field parameters to their values given by `fieldValuePairs` that are pairs of a field and its value.
/// Docs: <https://developer.android.com/reference/java/util/Calendar.Builder#setFields(int[])>
pub fn Calendar_Builder::set_fields(
  self : Calendar_Builder,
  field_value_pairs : @JniRuntime.JIntArray,
) -> Calendar_Builder {
  let value = m_calendar_builder__set_fields.invoke_obj_obj(
    self.0,
    field_value_pairs.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Calendar_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Calendar_Builder::from_jobject(obj)
  }
}

///|
let m_calendar_builder__set_instant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar$Builder", b"setInstant", b"(Ljava/util/Date;)Ljava/util/Calendar$Builder;",
  false,
)

///|
/// Sets the instant parameter to the `instant` value given by a `Date`.
/// Docs: <https://developer.android.com/reference/java/util/Calendar.Builder#setInstant(java.util.Date)>
pub fn[T : IsDate] Calendar_Builder::set_instant(
  self : Calendar_Builder,
  instant : T,
) -> Calendar_Builder {
  let value = m_calendar_builder__set_instant.invoke_obj_obj(
    self.0,
    instant.as_date().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Calendar_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Calendar_Builder::from_jobject(obj)
  }
}

///|
let m_calendar_builder__set_instant_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar$Builder", b"setInstant", b"(J)Ljava/util/Calendar$Builder;",
  false,
)

///|
/// Sets the instant parameter to the given `instant` value that is a millisecond offset from the Epoch.
/// Docs: <https://developer.android.com/reference/java/util/Calendar.Builder#setInstant(long)>
pub fn Calendar_Builder::set_instant_long(
  self : Calendar_Builder,
  instant : Int64,
) -> Calendar_Builder {
  let value = m_calendar_builder__set_instant_long.invoke_obj_i64(
    self.0,
    instant,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Calendar_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Calendar_Builder::from_jobject(obj)
  }
}

///|
let m_calendar_builder__set_lenient : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar$Builder", b"setLenient", b"(Z)Ljava/util/Calendar$Builder;",
  false,
)

///|
/// Sets the lenient mode parameter to the value given by `lenient`.
/// Docs: <https://developer.android.com/reference/java/util/Calendar.Builder#setLenient(boolean)>
pub fn Calendar_Builder::set_lenient(
  self : Calendar_Builder,
  lenient : Bool,
) -> Calendar_Builder {
  let args = m_calendar_builder__set_lenient.borrow_args(1)
  args.set_bool(0, lenient)
  let value = m_calendar_builder__set_lenient.invoke_obj(self.0, args)
  m_calendar_builder__set_lenient.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Calendar_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Calendar_Builder::from_jobject(obj)
  }
}

///|
let m_calendar_builder__set_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar$Builder", b"setLocale", b"(Ljava/util/Locale;)Ljava/util/Calendar$Builder;",
  false,
)

///|
/// Sets the locale parameter to the given `locale`.
/// Docs: <https://developer.android.com/reference/java/util/Calendar.Builder#setLocale(java.util.Locale)>
pub fn[T : IsLocale] Calendar_Builder::set_locale(
  self : Calendar_Builder,
  locale : T,
) -> Calendar_Builder {
  let value = m_calendar_builder__set_locale.invoke_obj_obj(
    self.0,
    locale.as_locale().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Calendar_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Calendar_Builder::from_jobject(obj)
  }
}

///|
let m_calendar_builder__set_time_of_day : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar$Builder", b"setTimeOfDay", b"(III)Ljava/util/Calendar$Builder;",
  false,
)

///|
/// Sets the time of day field parameters to the values given by `hourOfDay`, `minute`, and `second`.
/// Docs: <https://developer.android.com/reference/java/util/Calendar.Builder#setTimeOfDay(int,%20int,%20int)>
pub fn Calendar_Builder::set_time_of_day(
  self : Calendar_Builder,
  hour_of_day : Int32,
  minute : Int32,
  second : Int32,
) -> Calendar_Builder {
  let args = m_calendar_builder__set_time_of_day.borrow_args(3)
  args.set_i32(0, hour_of_day)
  args.set_i32(1, minute)
  args.set_i32(2, second)
  let value = m_calendar_builder__set_time_of_day.invoke_obj(self.0, args)
  m_calendar_builder__set_time_of_day.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Calendar_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Calendar_Builder::from_jobject(obj)
  }
}

///|
let m_calendar_builder__set_time_of_day_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar$Builder", b"setTimeOfDay", b"(IIII)Ljava/util/Calendar$Builder;",
  false,
)

///|
/// Sets the time of day field parameters to the values given by `hourOfDay`, `minute`, `second`, and `millis`.
/// Docs: <https://developer.android.com/reference/java/util/Calendar.Builder#setTimeOfDay(int,%20int,%20int,%20int)>
pub fn Calendar_Builder::set_time_of_day_int(
  self : Calendar_Builder,
  hour_of_day : Int32,
  minute : Int32,
  second : Int32,
  millis : Int32,
) -> Calendar_Builder {
  let args = m_calendar_builder__set_time_of_day_int.borrow_args(4)
  args.set_i32(0, hour_of_day)
  args.set_i32(1, minute)
  args.set_i32(2, second)
  args.set_i32(3, millis)
  let value = m_calendar_builder__set_time_of_day_int.invoke_obj(self.0, args)
  m_calendar_builder__set_time_of_day_int.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Calendar_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Calendar_Builder::from_jobject(obj)
  }
}

///|
let m_calendar_builder__set_time_zone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar$Builder", b"setTimeZone", b"(Ljava/util/TimeZone;)Ljava/util/Calendar$Builder;",
  false,
)

///|
/// Sets the time zone parameter to the given `zone`.
/// Docs: <https://developer.android.com/reference/java/util/Calendar.Builder#setTimeZone(java.util.TimeZone)>
pub fn[T : IsTimeZone] Calendar_Builder::set_time_zone(
  self : Calendar_Builder,
  zone : T,
) -> Calendar_Builder {
  let value = m_calendar_builder__set_time_zone.invoke_obj_obj(
    self.0,
    zone.as_time_zone().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Calendar_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Calendar_Builder::from_jobject(obj)
  }
}

///|
let m_calendar_builder__set_week_date : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar$Builder", b"setWeekDate", b"(III)Ljava/util/Calendar$Builder;",
  false,
)

///|
/// Sets the week-based date parameters to the values with the given date specifiers - week year, week of year, and day of week.
/// Docs: <https://developer.android.com/reference/java/util/Calendar.Builder#setWeekDate(int,%20int,%20int)>
pub fn Calendar_Builder::set_week_date(
  self : Calendar_Builder,
  week_year : Int32,
  week_of_year : Int32,
  day_of_week : Int32,
) -> Calendar_Builder {
  let args = m_calendar_builder__set_week_date.borrow_args(3)
  args.set_i32(0, week_year)
  args.set_i32(1, week_of_year)
  args.set_i32(2, day_of_week)
  let value = m_calendar_builder__set_week_date.invoke_obj(self.0, args)
  m_calendar_builder__set_week_date.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Calendar_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Calendar_Builder::from_jobject(obj)
  }
}

///|
let m_calendar_builder__set_week_definition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Calendar$Builder", b"setWeekDefinition", b"(II)Ljava/util/Calendar$Builder;",
  false,
)

///|
/// Sets the week definition parameters to the values given by `firstDayOfWeek` and `minimalDaysInFirstWeek` that are used to determine the first week of a year.
/// Docs: <https://developer.android.com/reference/java/util/Calendar.Builder#setWeekDefinition(int,%20int)>
pub fn Calendar_Builder::set_week_definition(
  self : Calendar_Builder,
  first_day_of_week : Int32,
  minimal_days_in_first_week : Int32,
) -> Calendar_Builder {
  let value = m_calendar_builder__set_week_definition.invoke_obj_i32_i32(
    self.0,
    first_day_of_week,
    minimal_days_in_first_week,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Calendar_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Calendar_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Calendar_Builder::cast(
  obj : T,
) -> Calendar_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
