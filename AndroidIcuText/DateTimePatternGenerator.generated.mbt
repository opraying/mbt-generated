///|
/// signature: Ljava/lang/Object;Landroid/icu/util/Freezable<Landroid/icu/text/DateTimePatternGenerator;>;Ljava/lang/Cloneable;
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator>
/// java: android.icu.text.DateTimePatternGenerator
pub struct DateTimePatternGenerator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DateTimePatternGenerator with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DateTimePatternGenerator with fn from_jobject(
  obj,
) {
  DateTimePatternGenerator(obj)
}

///|
pub impl @JniRuntime.JavaObject for DateTimePatternGenerator with fn static_class_name() {
  Some(b"android/icu/text/DateTimePatternGenerator")
}

///|
pub impl Eq for DateTimePatternGenerator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DateTimePatternGenerator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DateTimePatternGenerator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DateTimePatternGenerator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DateTimePatternGenerator with Eq::{equal, not_equal}

///|
pub extend DateTimePatternGenerator with Hash::{hash_combine, hash}

///|
pub extend DateTimePatternGenerator with Show::{output, to_string}

///|
pub impl @debug.Debug for DateTimePatternGenerator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DateTimePatternGenerator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DateTimePatternGenerator with @debug.Debug::{to_repr}

///|
pub(open) trait IsDateTimePatternGenerator {
  fn as_date_time_pattern_generator(Self) -> DateTimePatternGenerator
}

///|
pub impl IsDateTimePatternGenerator for DateTimePatternGenerator with fn as_date_time_pattern_generator(
  self,
) {
  self
}

///|
pub extend DateTimePatternGenerator with IsDateTimePatternGenerator::{
  as_date_time_pattern_generator,
}

///|
pub impl @AndroidIcuUtil.IsFreezable for DateTimePatternGenerator with fn as_freezable(
  self,
) {
  @AndroidIcuUtil.Freezable::from_jobject(self.0)
}

///|
pub extend DateTimePatternGenerator with @AndroidIcuUtil.IsFreezable::{
  as_freezable,
}

///|
pub impl @JavaLang.IsCloneable for DateTimePatternGenerator with fn as_cloneable(
  self,
) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend DateTimePatternGenerator with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for DateTimePatternGenerator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DateTimePatternGenerator with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#DAY>
pub const DateTimePatternGenerator_DAY : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#DAYPERIOD>
pub const DateTimePatternGenerator_DAYPERIOD : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#DAY_OF_WEEK_IN_MONTH>
pub const DateTimePatternGenerator_DAY_OF_WEEK_IN_MONTH : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#DAY_OF_YEAR>
pub const DateTimePatternGenerator_DAY_OF_YEAR : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#ERA>
pub const DateTimePatternGenerator_ERA : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#FRACTIONAL_SECOND>
pub const DateTimePatternGenerator_FRACTIONAL_SECOND : Int32 = 14

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#HOUR>
pub const DateTimePatternGenerator_HOUR : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#MATCH_ALL_FIELDS_LENGTH>
pub const DateTimePatternGenerator_MATCH_ALL_FIELDS_LENGTH : Int32 = 65535

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#MATCH_HOUR_FIELD_LENGTH>
pub const DateTimePatternGenerator_MATCH_HOUR_FIELD_LENGTH : Int32 = 2048

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#MATCH_NO_OPTIONS>
pub const DateTimePatternGenerator_MATCH_NO_OPTIONS : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#MINUTE>
pub const DateTimePatternGenerator_MINUTE : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#MONTH>
pub const DateTimePatternGenerator_MONTH : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#QUARTER>
pub const DateTimePatternGenerator_QUARTER : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#SECOND>
pub const DateTimePatternGenerator_SECOND : Int32 = 13

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#WEEKDAY>
pub const DateTimePatternGenerator_WEEKDAY : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#WEEK_OF_MONTH>
pub const DateTimePatternGenerator_WEEK_OF_MONTH : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#WEEK_OF_YEAR>
pub const DateTimePatternGenerator_WEEK_OF_YEAR : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#YEAR>
pub const DateTimePatternGenerator_YEAR : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#ZONE>
pub const DateTimePatternGenerator_ZONE : Int32 = 15

///|
let m_date_time_pattern_generator__add_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateTimePatternGenerator", b"addPattern", b"(Ljava/lang/String;ZLandroid/icu/text/DateTimePatternGenerator$PatternInfo;)Landroid/icu/text/DateTimePatternGenerator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#addPattern(java.lang.String,%20boolean,%20android.icu.text.DateTimePatternGenerator.PatternInfo)>
pub fn[T : IsDateTimePatternGenerator_PatternInfo] DateTimePatternGenerator::add_pattern(
  self : DateTimePatternGenerator,
  pattern : String,
  override_ : Bool,
  return_info : T,
) -> DateTimePatternGenerator? {
  let args = m_date_time_pattern_generator__add_pattern.borrow_args(3)
  args.set_string(0, pattern)
  args.set_bool(1, override_)
  let held2 = return_info
    .as_date_time_pattern_generator_pattern_info()
    .as_jobject()
  args.set_obj(2, held2)
  let value = m_date_time_pattern_generator__add_pattern.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_date_time_pattern_generator__add_pattern.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(DateTimePatternGenerator::from_jobject(obj))
  }
}

///|
let m_date_time_pattern_generator__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateTimePatternGenerator", b"clone", b"()Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#clone()>
pub fn DateTimePatternGenerator::clone(
  self : DateTimePatternGenerator,
) -> @JavaLang.Object? {
  let value = m_date_time_pattern_generator__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_date_time_pattern_generator__clone_as_thawed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateTimePatternGenerator", b"cloneAsThawed", b"()Landroid/icu/text/DateTimePatternGenerator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#cloneAsThawed()>
pub fn DateTimePatternGenerator::clone_as_thawed(
  self : DateTimePatternGenerator,
) -> DateTimePatternGenerator? {
  let value = m_date_time_pattern_generator__clone_as_thawed.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(DateTimePatternGenerator::from_jobject(obj))
  }
}

///|
let m_date_time_pattern_generator__date_time_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateTimePatternGenerator", b"getDateTimeFormat", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#getDateTimeFormat()>
pub fn DateTimePatternGenerator::date_time_format(
  self : DateTimePatternGenerator,
) -> String? {
  let value = m_date_time_pattern_generator__date_time_format.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_date_time_pattern_generator__decimal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateTimePatternGenerator", b"getDecimal", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#getDecimal()>
pub fn DateTimePatternGenerator::decimal(
  self : DateTimePatternGenerator,
) -> String? {
  let value = m_date_time_pattern_generator__decimal.invoke_string_0(self.0)
  value
}

///|
let m_date_time_pattern_generator__default_hour_cycle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateTimePatternGenerator", b"getDefaultHourCycle", b"()Landroid/icu/text/DateFormat$HourCycle;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#getDefaultHourCycle()>
pub fn DateTimePatternGenerator::default_hour_cycle(
  self : DateTimePatternGenerator,
) -> DateFormat_HourCycle? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_date_time_pattern_generator__default_hour_cycle.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(DateFormat_HourCycle::from_jobject(obj))
  }
}

///|
pub fn DateTimePatternGenerator::default_hour_cycle_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_date_time_pattern_generator__empty_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateTimePatternGenerator", b"getEmptyInstance", b"()Landroid/icu/text/DateTimePatternGenerator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#getEmptyInstance()>
pub fn DateTimePatternGenerator::empty_instance() -> DateTimePatternGenerator? {
  let value = m_date_time_pattern_generator__empty_instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(DateTimePatternGenerator::from_jobject(obj))
  }
}

///|
let m_date_time_pattern_generator__freeze : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateTimePatternGenerator", b"freeze", b"()Landroid/icu/text/DateTimePatternGenerator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#freeze()>
pub fn DateTimePatternGenerator::freeze(
  self : DateTimePatternGenerator,
) -> DateTimePatternGenerator? {
  let value = m_date_time_pattern_generator__freeze.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DateTimePatternGenerator::from_jobject(obj))
  }
}

///|
let m_date_time_pattern_generator__get_append_item_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateTimePatternGenerator", b"getAppendItemFormat", b"(I)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#getAppendItemFormat(int)>
pub fn DateTimePatternGenerator::get_append_item_format(
  self : DateTimePatternGenerator,
  field : Int32,
) -> String? {
  let value = m_date_time_pattern_generator__get_append_item_format.invoke_string_i32(
    self.0,
    field,
  )
  value
}

///|
let m_date_time_pattern_generator__get_append_item_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateTimePatternGenerator", b"getAppendItemName", b"(I)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#getAppendItemName(int)>
pub fn DateTimePatternGenerator::get_append_item_name(
  self : DateTimePatternGenerator,
  field : Int32,
) -> String? {
  let value = m_date_time_pattern_generator__get_append_item_name.invoke_string_i32(
    self.0,
    field,
  )
  value
}

///|
let m_date_time_pattern_generator__get_base_skeleton : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateTimePatternGenerator", b"getBaseSkeleton", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#getBaseSkeleton(java.lang.String)>
pub fn DateTimePatternGenerator::get_base_skeleton(
  self : DateTimePatternGenerator,
  pattern : String,
) -> String? {
  let args = m_date_time_pattern_generator__get_base_skeleton.borrow_args(1)
  args.set_string(0, pattern)
  let value = m_date_time_pattern_generator__get_base_skeleton.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_date_time_pattern_generator__get_base_skeleton.release_args()
  value
}

///|
let m_date_time_pattern_generator__get_base_skeletons : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateTimePatternGenerator", b"getBaseSkeletons", b"(Ljava/util/Set;)Ljava/util/Set;",
  false,
)

///|
/// signature: (Ljava/util/Set<Ljava/lang/String;>;)Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#getBaseSkeletons(java.util.Set)>
pub fn[T : @JavaUtil.IsSet] DateTimePatternGenerator::get_base_skeletons(
  self : DateTimePatternGenerator,
  result : T,
) -> @JavaUtil.Set[@JavaLang.JString]? {
  let value = m_date_time_pattern_generator__get_base_skeletons.invoke_obj_obj(
    self.0,
    result.as_set().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
let m_date_time_pattern_generator__get_best_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateTimePatternGenerator", b"getBestPattern", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#getBestPattern(java.lang.String)>
pub fn DateTimePatternGenerator::get_best_pattern(
  self : DateTimePatternGenerator,
  skeleton : String,
) -> String? {
  let args = m_date_time_pattern_generator__get_best_pattern.borrow_args(1)
  args.set_string(0, skeleton)
  let value = m_date_time_pattern_generator__get_best_pattern.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_date_time_pattern_generator__get_best_pattern.release_args()
  value
}

///|
let m_date_time_pattern_generator__get_best_pattern_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateTimePatternGenerator", b"getBestPattern", b"(Ljava/lang/String;I)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#getBestPattern(java.lang.String,%20int)>
pub fn DateTimePatternGenerator::get_best_pattern_int(
  self : DateTimePatternGenerator,
  skeleton : String,
  options : Int32,
) -> String? {
  let args = m_date_time_pattern_generator__get_best_pattern_int.borrow_args(2)
  args.set_string(0, skeleton)
  args.set_i32(1, options)
  let value = m_date_time_pattern_generator__get_best_pattern_int.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_date_time_pattern_generator__get_best_pattern_int.release_args()
  value
}

///|
let m_date_time_pattern_generator__get_date_time_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateTimePatternGenerator", b"getDateTimeFormat", b"(I)Ljava/lang/String;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#getDateTimeFormat(int)>
pub fn DateTimePatternGenerator::get_date_time_format(
  self : DateTimePatternGenerator,
  style : Int32,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_date_time_pattern_generator__get_date_time_format.invoke_string_i32(
    self.0,
    style,
  )
  value
}

///|
pub fn DateTimePatternGenerator::get_date_time_format_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_date_time_pattern_generator__get_field_display_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateTimePatternGenerator", b"getFieldDisplayName", b"(ILandroid/icu/text/DateTimePatternGenerator$DisplayWidth;)Ljava/lang/String;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#getFieldDisplayName(int,%20android.icu.text.DateTimePatternGenerator.DisplayWidth)>
pub fn[T : IsDateTimePatternGenerator_DisplayWidth] DateTimePatternGenerator::get_field_display_name(
  self : DateTimePatternGenerator,
  field : Int32,
  width : T,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_date_time_pattern_generator__get_field_display_name.borrow_args(
    2,
  )
  args.set_i32(0, field)
  let held1 = width.as_date_time_pattern_generator_display_width().as_jobject()
  args.set_obj(1, held1)
  let value = m_date_time_pattern_generator__get_field_display_name.invoke_string(
    self.0,
    args,
  )
  m_date_time_pattern_generator__get_field_display_name.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn DateTimePatternGenerator::get_field_display_name_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_date_time_pattern_generator__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateTimePatternGenerator", b"getInstance", b"(Landroid/icu/util/ULocale;)Landroid/icu/text/DateTimePatternGenerator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#getInstance(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] DateTimePatternGenerator::get_instance(
  u_locale : T,
) -> DateTimePatternGenerator? {
  let value = m_date_time_pattern_generator__get_instance.invoke_static_obj_obj(
    u_locale.as_u_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(DateTimePatternGenerator::from_jobject(obj))
  }
}

///|
let m_date_time_pattern_generator__get_instance_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateTimePatternGenerator", b"getInstance", b"(Ljava/util/Locale;)Landroid/icu/text/DateTimePatternGenerator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#getInstance(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] DateTimePatternGenerator::get_instance_locale(
  locale : T,
) -> DateTimePatternGenerator? {
  let value = m_date_time_pattern_generator__get_instance_locale.invoke_static_obj_obj(
    locale.as_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(DateTimePatternGenerator::from_jobject(obj))
  }
}

///|
let m_date_time_pattern_generator__get_skeleton : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateTimePatternGenerator", b"getSkeleton", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#getSkeleton(java.lang.String)>
pub fn DateTimePatternGenerator::get_skeleton(
  self : DateTimePatternGenerator,
  pattern : String,
) -> String? {
  let args = m_date_time_pattern_generator__get_skeleton.borrow_args(1)
  args.set_string(0, pattern)
  let value = m_date_time_pattern_generator__get_skeleton.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_date_time_pattern_generator__get_skeleton.release_args()
  value
}

///|
let m_date_time_pattern_generator__get_skeletons : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateTimePatternGenerator", b"getSkeletons", b"(Ljava/util/Map;)Ljava/util/Map;",
  false,
)

///|
/// signature: (Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;)Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#getSkeletons(java.util.Map)>
pub fn[T : @JavaUtil.IsMap] DateTimePatternGenerator::get_skeletons(
  self : DateTimePatternGenerator,
  result : T,
) -> @JavaUtil.Map[@JavaLang.JString, @JavaLang.JString]? {
  let value = m_date_time_pattern_generator__get_skeletons.invoke_obj_obj(
    self.0,
    result.as_map().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Map::from_jobject(obj))
  }
}

///|
let m_date_time_pattern_generator__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateTimePatternGenerator", b"getInstance", b"()Landroid/icu/text/DateTimePatternGenerator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#getInstance()>
pub fn DateTimePatternGenerator::instance() -> DateTimePatternGenerator? {
  let value = m_date_time_pattern_generator__instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(DateTimePatternGenerator::from_jobject(obj))
  }
}

///|
let m_date_time_pattern_generator__is_frozen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateTimePatternGenerator", b"isFrozen", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#isFrozen()>
pub fn DateTimePatternGenerator::is_frozen(
  self : DateTimePatternGenerator,
) -> Bool {
  let value = m_date_time_pattern_generator__is_frozen.invoke_bool_0(self.0)
  value
}

///|
let m_date_time_pattern_generator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateTimePatternGenerator", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#DateTimePatternGenerator()>
pub fn DateTimePatternGenerator::new() -> DateTimePatternGenerator {
  let made = m_date_time_pattern_generator__new.invoke_new_0()
  match made {
    Some(obj) => DateTimePatternGenerator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DateTimePatternGenerator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_date_time_pattern_generator__replace_field_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateTimePatternGenerator", b"replaceFieldTypes", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#replaceFieldTypes(java.lang.String,%20java.lang.String)>
pub fn DateTimePatternGenerator::replace_field_types(
  self : DateTimePatternGenerator,
  pattern : String,
  skeleton : String,
) -> String? {
  let args = m_date_time_pattern_generator__replace_field_types.borrow_args(2)
  args.set_string(0, pattern)
  args.set_string(1, skeleton)
  let value = m_date_time_pattern_generator__replace_field_types.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_date_time_pattern_generator__replace_field_types.release_args()
  value
}

///|
let m_date_time_pattern_generator__replace_field_types_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateTimePatternGenerator", b"replaceFieldTypes", b"(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#replaceFieldTypes(java.lang.String,%20java.lang.String,%20int)>
pub fn DateTimePatternGenerator::replace_field_types_int(
  self : DateTimePatternGenerator,
  pattern : String,
  skeleton : String,
  options : Int32,
) -> String? {
  let args = m_date_time_pattern_generator__replace_field_types_int.borrow_args(
    3,
  )
  args.set_string(0, pattern)
  args.set_string(1, skeleton)
  args.set_i32(2, options)
  let value = m_date_time_pattern_generator__replace_field_types_int.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_date_time_pattern_generator__replace_field_types_int.release_args()
  value
}

///|
let m_date_time_pattern_generator__set_append_item_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateTimePatternGenerator", b"setAppendItemFormat", b"(ILjava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#setAppendItemFormat(int,%20java.lang.String)>
pub fn DateTimePatternGenerator::set_append_item_format(
  self : DateTimePatternGenerator,
  field : Int32,
  value : String,
) -> Unit {
  let args = m_date_time_pattern_generator__set_append_item_format.borrow_args(
    2,
  )
  args.set_i32(0, field)
  args.set_string(1, value)
  m_date_time_pattern_generator__set_append_item_format.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_date_time_pattern_generator__set_append_item_format.release_args()
}

///|
let m_date_time_pattern_generator__set_append_item_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateTimePatternGenerator", b"setAppendItemName", b"(ILjava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#setAppendItemName(int,%20java.lang.String)>
pub fn DateTimePatternGenerator::set_append_item_name(
  self : DateTimePatternGenerator,
  field : Int32,
  value : String,
) -> Unit {
  let args = m_date_time_pattern_generator__set_append_item_name.borrow_args(2)
  args.set_i32(0, field)
  args.set_string(1, value)
  m_date_time_pattern_generator__set_append_item_name.invoke_void(self.0, args)
  args.drop_locals()
  m_date_time_pattern_generator__set_append_item_name.release_args()
}

///|
let m_date_time_pattern_generator__set_date_time_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateTimePatternGenerator", b"setDateTimeFormat", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#setDateTimeFormat(java.lang.String)>
pub fn DateTimePatternGenerator::set_date_time_format(
  self : DateTimePatternGenerator,
  date_time_format : String,
) -> Unit {
  let args = m_date_time_pattern_generator__set_date_time_format.borrow_args(1)
  args.set_string(0, date_time_format)
  m_date_time_pattern_generator__set_date_time_format.invoke_void(self.0, args)
  args.drop_locals()
  m_date_time_pattern_generator__set_date_time_format.release_args()
}

///|
let m_date_time_pattern_generator__set_date_time_format_int_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateTimePatternGenerator", b"setDateTimeFormat", b"(ILjava/lang/String;)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#setDateTimeFormat(int,%20java.lang.String)>
pub fn DateTimePatternGenerator::set_date_time_format_int_string(
  self : DateTimePatternGenerator,
  style : Int32,
  date_time_format : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_date_time_pattern_generator__set_date_time_format_int_string.borrow_args(
    2,
  )
  args.set_i32(0, style)
  args.set_string(1, date_time_format)
  m_date_time_pattern_generator__set_date_time_format_int_string.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_date_time_pattern_generator__set_date_time_format_int_string.release_args()
}

///|
pub fn DateTimePatternGenerator::set_date_time_format_int_string_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_date_time_pattern_generator__set_decimal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateTimePatternGenerator", b"setDecimal", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator#setDecimal(java.lang.String)>
pub fn DateTimePatternGenerator::set_decimal(
  self : DateTimePatternGenerator,
  decimal : String,
) -> Unit {
  let args = m_date_time_pattern_generator__set_decimal.borrow_args(1)
  args.set_string(0, decimal)
  m_date_time_pattern_generator__set_decimal.invoke_void(self.0, args)
  args.drop_locals()
  m_date_time_pattern_generator__set_decimal.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] DateTimePatternGenerator::cast(
  obj : T,
) -> DateTimePatternGenerator? {
  @JniRuntime.cast(obj.as_jobject())
}
