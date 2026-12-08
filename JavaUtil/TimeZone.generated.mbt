///|
/// `TimeZone` represents a time zone offset, and also figures out daylight savings.
/// Docs: <https://developer.android.com/reference/java/util/TimeZone>
/// java: java.util.TimeZone
pub struct TimeZone(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimeZone with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimeZone with fn from_jobject(obj) {
  TimeZone(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimeZone with fn static_class_name() {
  Some(b"java/util/TimeZone")
}

///|
pub impl Eq for TimeZone with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimeZone with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimeZone with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimeZone with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimeZone with Eq::{equal, not_equal}

///|
pub extend TimeZone with Hash::{hash_combine, hash}

///|
pub extend TimeZone with Show::{output, to_string}

///|
pub impl @debug.Debug for TimeZone with fn to_repr(self) {
  @debug.Repr::opaque_("TimeZone", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TimeZone with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimeZone {
  fn as_time_zone(Self) -> TimeZone
}

///|
pub impl IsTimeZone for TimeZone with fn as_time_zone(self) {
  self
}

///|
pub extend TimeZone with IsTimeZone::{as_time_zone}

///|
pub impl @JavaIo.IsSerializable for TimeZone with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend TimeZone with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsCloneable for TimeZone with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend TimeZone with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for TimeZone with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TimeZone with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/java/util/TimeZone#LONG>
pub const TimeZone_LONG : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/java/util/TimeZone#SHORT>
pub const TimeZone_SHORT : Int32 = 0

///|
let m_time_zone__available_i_ds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TimeZone", b"getAvailableIDs", b"()[Ljava/lang/String;", true,
)

///|
/// Gets all the available IDs supported.
/// Docs: <https://developer.android.com/reference/java/util/TimeZone#getAvailableIDs()>
pub fn TimeZone::available_i_ds() -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_time_zone__available_i_ds.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_time_zone__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TimeZone", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Creates a copy of this `TimeZone`.
/// Docs: <https://developer.android.com/reference/java/util/TimeZone#clone()>
pub fn TimeZone::clone(self : TimeZone) -> @JavaLang.Object? {
  let value = m_time_zone__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_time_zone__display_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TimeZone", b"getDisplayName", b"()Ljava/lang/String;", false,
)

///|
/// Returns a long standard time name of this `TimeZone` suitable for presentation to the user in the default locale.
/// Docs: <https://developer.android.com/reference/java/util/TimeZone#getDisplayName()>
pub fn TimeZone::display_name(self : TimeZone) -> String? {
  let value = m_time_zone__display_name.invoke_string_0(self.0)
  value
}

///|
let m_time_zone__dst_savings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TimeZone", b"getDSTSavings", b"()I", false,
)

///|
/// Returns the amount of time to be added to local standard time to get local wall clock time.
/// Docs: <https://developer.android.com/reference/java/util/TimeZone#getDSTSavings()>
pub fn TimeZone::dst_savings(self : TimeZone) -> Int32 {
  let value = m_time_zone__dst_savings.invoke_i32_0(self.0)
  value
}

///|
let m_time_zone__get_available_i_ds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TimeZone", b"getAvailableIDs", b"(I)[Ljava/lang/String;", true,
)

///|
/// Gets the available IDs according to the given time zone offset in milliseconds.
/// Docs: <https://developer.android.com/reference/java/util/TimeZone#getAvailableIDs(int)>
pub fn TimeZone::get_available_i_ds(
  raw_offset : Int32,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_time_zone__get_available_i_ds.invoke_static_obj_i32(raw_offset)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_time_zone__get_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TimeZone", b"getDefault", b"()Ljava/util/TimeZone;", true,
)

///|
/// Gets the default TimeZone for this host.
/// Docs: <https://developer.android.com/reference/java/util/TimeZone#getDefault()>
pub fn TimeZone::get_default() -> TimeZone? {
  let value = m_time_zone__get_default.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(TimeZone::from_jobject(obj))
  }
}

///|
let m_time_zone__get_display_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TimeZone", b"getDisplayName", b"(Ljava/util/Locale;)Ljava/lang/String;",
  false,
)

///|
/// Returns a long standard time name of this `TimeZone` suitable for presentation to the user in the specified `locale`.
/// Docs: <https://developer.android.com/reference/java/util/TimeZone#getDisplayName(java.util.Locale)>
pub fn[T : IsLocale] TimeZone::get_display_name(
  self : TimeZone,
  locale : T,
) -> String? {
  let value = m_time_zone__get_display_name.invoke_string_obj(
    self.0,
    locale.as_locale().as_jobject(),
  )
  value
}

///|
let m_time_zone__get_display_name_bool_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TimeZone", b"getDisplayName", b"(ZI)Ljava/lang/String;", false,
)

///|
/// Returns a name in the specified `style` of this `TimeZone` suitable for presentation to the user in the default locale.
/// Docs: <https://developer.android.com/reference/java/util/TimeZone#getDisplayName(boolean,%20int)>
pub fn TimeZone::get_display_name_bool_int(
  self : TimeZone,
  daylight : Bool,
  style : Int32,
) -> String? {
  let args = m_time_zone__get_display_name_bool_int.borrow_args(2)
  args.set_bool(0, daylight)
  args.set_i32(1, style)
  let value = m_time_zone__get_display_name_bool_int.invoke_string(self.0, args)
  m_time_zone__get_display_name_bool_int.release_args()
  value
}

///|
let m_time_zone__get_display_name_bool_int_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TimeZone", b"getDisplayName", b"(ZILjava/util/Locale;)Ljava/lang/String;",
  false,
)

///|
/// Returns the `#SHORT short` or `#LONG long` name of this time zone with either standard or daylight time, as written in `locale`.
/// Docs: <https://developer.android.com/reference/java/util/TimeZone#getDisplayName(boolean,%20int,%20java.util.Locale)>
pub fn[T : IsLocale] TimeZone::get_display_name_bool_int_locale(
  self : TimeZone,
  daylight_time : Bool,
  style : Int32,
  locale : T,
) -> String? {
  let args = m_time_zone__get_display_name_bool_int_locale.borrow_args(3)
  args.set_bool(0, daylight_time)
  args.set_i32(1, style)
  let held2 = locale.as_locale().as_jobject()
  args.set_obj(2, held2)
  let value = m_time_zone__get_display_name_bool_int_locale.invoke_string(
    self.0,
    args,
  )
  m_time_zone__get_display_name_bool_int_locale.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_time_zone__get_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TimeZone", b"getOffset", b"(J)I", false,
)

///|
/// Returns the offset of this time zone from UTC at the specified date.
/// Docs: <https://developer.android.com/reference/java/util/TimeZone#getOffset(long)>
pub fn TimeZone::get_offset(self : TimeZone, date : Int64) -> Int32 {
  let args = m_time_zone__get_offset.borrow_args(1)
  args.set_i64(0, date)
  let value = m_time_zone__get_offset.invoke_i32(self.0, args)
  m_time_zone__get_offset.release_args()
  value
}

///|
let m_time_zone__get_offset_int_int_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TimeZone", b"getOffset", b"(IIIIII)I", false,
)

///|
/// Gets the time zone offset, for current date, modified in case of daylight savings.
/// Docs: <https://developer.android.com/reference/java/util/TimeZone#getOffset(int,%20int,%20int,%20int,%20int,%20int)>
pub fn TimeZone::get_offset_int_int_int_int_int_int(
  self : TimeZone,
  era : Int32,
  year : Int32,
  month : Int32,
  day : Int32,
  day_of_week : Int32,
  milliseconds : Int32,
) -> Int32 {
  let args = m_time_zone__get_offset_int_int_int_int_int_int.borrow_args(6)
  args.set_i32(0, era)
  args.set_i32(1, year)
  args.set_i32(2, month)
  args.set_i32(3, day)
  args.set_i32(4, day_of_week)
  args.set_i32(5, milliseconds)
  let value = m_time_zone__get_offset_int_int_int_int_int_int.invoke_i32(
    self.0,
    args,
  )
  m_time_zone__get_offset_int_int_int_int_int_int.release_args()
  value
}

///|
let m_time_zone__get_time_zone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TimeZone", b"getTimeZone", b"(Ljava/lang/String;)Ljava/util/TimeZone;",
  true,
)

///|
/// Gets the `TimeZone` for the given ID.
/// Docs: <https://developer.android.com/reference/java/util/TimeZone#getTimeZone(java.lang.String)>
pub fn TimeZone::get_time_zone(id : String) -> TimeZone? {
  let args = m_time_zone__get_time_zone.borrow_args(1)
  args.set_string(0, id)
  let value = m_time_zone__get_time_zone.invoke_static_obj(args)
  args.drop_locals()
  m_time_zone__get_time_zone.release_args()
  match value {
    None => None
    Some(obj) => Some(TimeZone::from_jobject(obj))
  }
}

///|
let m_time_zone__get_time_zone_zone_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TimeZone", b"getTimeZone", b"(Ljava/time/ZoneId;)Ljava/util/TimeZone;",
  true,
)

///|
/// Gets the `TimeZone` for the given `zoneId`.
/// Docs: <https://developer.android.com/reference/java/util/TimeZone#getTimeZone(java.time.ZoneId)>
pub fn[T : @JavaTime.IsZoneId] TimeZone::get_time_zone_zone_id(
  zone_id : T,
) -> TimeZone? {
  let value = m_time_zone__get_time_zone_zone_id.invoke_static_obj_obj(
    zone_id.as_zone_id().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(TimeZone::from_jobject(obj))
  }
}

///|
let m_time_zone__has_same_rules : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TimeZone", b"hasSameRules", b"(Ljava/util/TimeZone;)Z", false,
)

///|
/// Returns true if this zone has the same rule and offset as another zone.
/// Docs: <https://developer.android.com/reference/java/util/TimeZone#hasSameRules(java.util.TimeZone)>
pub fn[T : IsTimeZone] TimeZone::has_same_rules(
  self : TimeZone,
  other : T,
) -> Bool {
  let value = m_time_zone__has_same_rules.invoke_bool_obj(
    self.0,
    other.as_time_zone().as_jobject(),
  )
  value
}

///|
let m_time_zone__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TimeZone", b"getID", b"()Ljava/lang/String;", false,
)

///|
/// Gets the ID of this time zone.
/// Docs: <https://developer.android.com/reference/java/util/TimeZone#getID()>
pub fn TimeZone::id(self : TimeZone) -> String? {
  let value = m_time_zone__id.invoke_string_0(self.0)
  value
}

///|
let m_time_zone__in_daylight_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TimeZone", b"inDaylightTime", b"(Ljava/util/Date;)Z", false,
)

///|
/// Queries if the given `date` is in Daylight Saving Time in this time zone.
/// Docs: <https://developer.android.com/reference/java/util/TimeZone#inDaylightTime(java.util.Date)>
pub fn[T : IsDate] TimeZone::in_daylight_time(
  self : TimeZone,
  date : T,
) -> Bool {
  let value = m_time_zone__in_daylight_time.invoke_bool_obj(
    self.0,
    date.as_date().as_jobject(),
  )
  value
}

///|
let m_time_zone__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TimeZone", b"<init>", b"()V", false,
)

///|
/// Sole constructor. (For invocation by subclass constructors, typically implicit.)
/// Docs: <https://developer.android.com/reference/java/util/TimeZone#TimeZone()>
pub fn TimeZone::new() -> TimeZone {
  let made = m_time_zone__new.invoke_new_0()
  match made {
    Some(obj) => TimeZone::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TimeZone::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_time_zone__observes_daylight_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TimeZone", b"observesDaylightTime", b"()Z", false,
)

///|
/// Returns `true` if this `TimeZone` is currently in Daylight Saving Time, or if a transition from Standard Time to Daylight Saving Time occurs at any future time.
/// Docs: <https://developer.android.com/reference/java/util/TimeZone#observesDaylightTime()>
pub fn TimeZone::observes_daylight_time(self : TimeZone) -> Bool {
  let value = m_time_zone__observes_daylight_time.invoke_bool_0(self.0)
  value
}

///|
let m_time_zone__raw_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TimeZone", b"getRawOffset", b"()I", false,
)

///|
/// Returns the amount of time in milliseconds to add to UTC to get standard time in this time zone.
/// Docs: <https://developer.android.com/reference/java/util/TimeZone#getRawOffset()>
pub fn TimeZone::raw_offset(self : TimeZone) -> Int32 {
  let value = m_time_zone__raw_offset.invoke_i32_0(self.0)
  value
}

///|
let m_time_zone__set_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TimeZone", b"setDefault", b"(Ljava/util/TimeZone;)V", true,
)

///|
/// Sets the `TimeZone` that is returned by the `getDefault` method.
/// Docs: <https://developer.android.com/reference/java/util/TimeZone#setDefault(java.util.TimeZone)>
pub fn[T : IsTimeZone] TimeZone::set_default(time_zone : T) -> Unit {
  m_time_zone__set_default.invoke_static_void_obj(
    time_zone.as_time_zone().as_jobject(),
  )
}

///|
let m_time_zone__set_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TimeZone", b"setID", b"(Ljava/lang/String;)V", false,
)

///|
/// Sets the time zone ID.
/// Docs: <https://developer.android.com/reference/java/util/TimeZone#setID(java.lang.String)>
pub fn TimeZone::set_id(self : TimeZone, id : String) -> Unit {
  let args = m_time_zone__set_id.borrow_args(1)
  args.set_string(0, id)
  m_time_zone__set_id.invoke_void(self.0, args)
  args.drop_locals()
  m_time_zone__set_id.release_args()
}

///|
let m_time_zone__set_raw_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TimeZone", b"setRawOffset", b"(I)V", false,
)

///|
/// Sets the base time zone offset to GMT.
/// Docs: <https://developer.android.com/reference/java/util/TimeZone#setRawOffset(int)>
pub fn TimeZone::set_raw_offset(self : TimeZone, offset_millis : Int32) -> Unit {
  m_time_zone__set_raw_offset.invoke_void_i32(self.0, offset_millis)
}

///|
let m_time_zone__to_zone_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TimeZone", b"toZoneId", b"()Ljava/time/ZoneId;", false,
)

///|
/// Converts this `TimeZone` object to a `ZoneId`.
/// Docs: <https://developer.android.com/reference/java/util/TimeZone#toZoneId()>
pub fn TimeZone::to_zone_id(self : TimeZone) -> @JavaTime.ZoneId? {
  let value = m_time_zone__to_zone_id.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaTime.ZoneId::from_jobject(obj))
  }
}

///|
let m_time_zone__use_daylight_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TimeZone", b"useDaylightTime", b"()Z", false,
)

///|
/// Queries if this `TimeZone` uses Daylight Saving Time.
/// Docs: <https://developer.android.com/reference/java/util/TimeZone#useDaylightTime()>
pub fn TimeZone::use_daylight_time(self : TimeZone) -> Bool {
  let value = m_time_zone__use_daylight_time.invoke_bool_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] TimeZone::cast(obj : T) -> TimeZone? {
  @JniRuntime.cast(obj.as_jobject())
}
