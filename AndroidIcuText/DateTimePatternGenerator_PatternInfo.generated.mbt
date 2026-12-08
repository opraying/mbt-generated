///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator.PatternInfo>
/// java: android.icu.text.DateTimePatternGenerator$PatternInfo
pub struct DateTimePatternGenerator_PatternInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DateTimePatternGenerator_PatternInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DateTimePatternGenerator_PatternInfo with fn from_jobject(
  obj,
) {
  DateTimePatternGenerator_PatternInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for DateTimePatternGenerator_PatternInfo with fn static_class_name() {
  Some(b"android/icu/text/DateTimePatternGenerator$PatternInfo")
}

///|
pub impl Eq for DateTimePatternGenerator_PatternInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DateTimePatternGenerator_PatternInfo with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DateTimePatternGenerator_PatternInfo with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DateTimePatternGenerator_PatternInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DateTimePatternGenerator_PatternInfo with Eq::{equal, not_equal}

///|
pub extend DateTimePatternGenerator_PatternInfo with Hash::{hash_combine, hash}

///|
pub extend DateTimePatternGenerator_PatternInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for DateTimePatternGenerator_PatternInfo with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DateTimePatternGenerator_PatternInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DateTimePatternGenerator_PatternInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsDateTimePatternGenerator_PatternInfo {
  fn as_date_time_pattern_generator_pattern_info(Self) -> DateTimePatternGenerator_PatternInfo
}

///|
pub impl IsDateTimePatternGenerator_PatternInfo for DateTimePatternGenerator_PatternInfo with fn as_date_time_pattern_generator_pattern_info(
  self,
) {
  self
}

///|
pub extend DateTimePatternGenerator_PatternInfo with IsDateTimePatternGenerator_PatternInfo::{
  as_date_time_pattern_generator_pattern_info,
}

///|
pub impl @JavaLang.IsObject for DateTimePatternGenerator_PatternInfo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DateTimePatternGenerator_PatternInfo with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator.PatternInfo#BASE_CONFLICT>
pub const DateTimePatternGenerator_PatternInfo_BASE_CONFLICT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator.PatternInfo#CONFLICT>
pub const DateTimePatternGenerator_PatternInfo_CONFLICT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator.PatternInfo#OK>
pub const DateTimePatternGenerator_PatternInfo_OK : Int32 = 0

///|
let f_date_time_pattern_generator_pattern_info__conflicting_pattern : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateTimePatternGenerator$PatternInfo", b"conflictingPattern",
  b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator.PatternInfo#conflictingPattern>
pub fn DateTimePatternGenerator_PatternInfo::get_conflicting_pattern(
  self : DateTimePatternGenerator_PatternInfo,
) -> String? {
  match
    f_date_time_pattern_generator_pattern_info__conflicting_pattern.get_obj(
      self.0,
    ) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn DateTimePatternGenerator_PatternInfo::set_conflicting_pattern(
  self : DateTimePatternGenerator_PatternInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_date_time_pattern_generator_pattern_info__conflicting_pattern.set_obj(
    self.0,
    Some(held),
  )
  @JniRuntime.keepalive(held)
}

///|
let f_date_time_pattern_generator_pattern_info__status : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateTimePatternGenerator$PatternInfo", b"status", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator.PatternInfo#status>
pub fn DateTimePatternGenerator_PatternInfo::get_status(
  self : DateTimePatternGenerator_PatternInfo,
) -> Int32 {
  f_date_time_pattern_generator_pattern_info__status.get_i32(self.0)
}

///|
pub fn DateTimePatternGenerator_PatternInfo::set_status(
  self : DateTimePatternGenerator_PatternInfo,
  value : Int32,
) -> Unit {
  f_date_time_pattern_generator_pattern_info__status.set_i32(self.0, value)
}

///|
let m_date_time_pattern_generator_pattern_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateTimePatternGenerator$PatternInfo", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator.PatternInfo#PatternInfo()>
pub fn DateTimePatternGenerator_PatternInfo::new() -> DateTimePatternGenerator_PatternInfo {
  let made = m_date_time_pattern_generator_pattern_info__new.invoke_new_0()
  match made {
    Some(obj) => DateTimePatternGenerator_PatternInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DateTimePatternGenerator_PatternInfo::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DateTimePatternGenerator_PatternInfo::cast(
  obj : T,
) -> DateTimePatternGenerator_PatternInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
