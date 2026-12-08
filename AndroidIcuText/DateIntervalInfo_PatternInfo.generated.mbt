///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalInfo.PatternInfo>
/// java: android.icu.text.DateIntervalInfo$PatternInfo
pub struct DateIntervalInfo_PatternInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DateIntervalInfo_PatternInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DateIntervalInfo_PatternInfo with fn from_jobject(
  obj,
) {
  DateIntervalInfo_PatternInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for DateIntervalInfo_PatternInfo with fn static_class_name() {
  Some(b"android/icu/text/DateIntervalInfo$PatternInfo")
}

///|
pub impl Eq for DateIntervalInfo_PatternInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DateIntervalInfo_PatternInfo with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DateIntervalInfo_PatternInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DateIntervalInfo_PatternInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DateIntervalInfo_PatternInfo with Eq::{equal, not_equal}

///|
pub extend DateIntervalInfo_PatternInfo with Hash::{hash_combine, hash}

///|
pub extend DateIntervalInfo_PatternInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for DateIntervalInfo_PatternInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DateIntervalInfo_PatternInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DateIntervalInfo_PatternInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsDateIntervalInfo_PatternInfo {
  fn as_date_interval_info_pattern_info(Self) -> DateIntervalInfo_PatternInfo
}

///|
pub impl IsDateIntervalInfo_PatternInfo for DateIntervalInfo_PatternInfo with fn as_date_interval_info_pattern_info(
  self,
) {
  self
}

///|
pub extend DateIntervalInfo_PatternInfo with IsDateIntervalInfo_PatternInfo::{
  as_date_interval_info_pattern_info,
}

///|
pub impl @JavaIo.IsSerializable for DateIntervalInfo_PatternInfo with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend DateIntervalInfo_PatternInfo with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsCloneable for DateIntervalInfo_PatternInfo with fn as_cloneable(
  self,
) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend DateIntervalInfo_PatternInfo with @JavaLang.IsCloneable::{
  as_cloneable,
}

///|
pub impl @JavaLang.IsObject for DateIntervalInfo_PatternInfo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DateIntervalInfo_PatternInfo with @JavaLang.IsObject::{as_object}

///|
let m_date_interval_info_pattern_info__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalInfo$PatternInfo", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalInfo.PatternInfo#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DateIntervalInfo_PatternInfo::equals(
  self : DateIntervalInfo_PatternInfo,
  a : T,
) -> Bool {
  let value = m_date_interval_info_pattern_info__equals.invoke_bool_obj(
    self.0,
    a.as_object().as_jobject(),
  )
  value
}

///|
let m_date_interval_info_pattern_info__first_date_in_ptn_is_later_date : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalInfo$PatternInfo", b"firstDateInPtnIsLaterDate",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalInfo.PatternInfo#firstDateInPtnIsLaterDate()>
pub fn DateIntervalInfo_PatternInfo::first_date_in_ptn_is_later_date(
  self : DateIntervalInfo_PatternInfo,
) -> Bool {
  let value = m_date_interval_info_pattern_info__first_date_in_ptn_is_later_date.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_date_interval_info_pattern_info__first_part : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalInfo$PatternInfo", b"getFirstPart", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalInfo.PatternInfo#getFirstPart()>
pub fn DateIntervalInfo_PatternInfo::first_part(
  self : DateIntervalInfo_PatternInfo,
) -> String? {
  let value = m_date_interval_info_pattern_info__first_part.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_date_interval_info_pattern_info__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalInfo$PatternInfo", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalInfo.PatternInfo#hashCode()>
pub fn DateIntervalInfo_PatternInfo::hash_code(
  self : DateIntervalInfo_PatternInfo,
) -> Int32 {
  let value = m_date_interval_info_pattern_info__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_date_interval_info_pattern_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalInfo$PatternInfo", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalInfo.PatternInfo#PatternInfo(java.lang.String,%20java.lang.String,%20boolean)>
pub fn DateIntervalInfo_PatternInfo::new(
  first_part : String,
  second_part : String,
  first_date_in_ptn_is_later_date : Bool,
) -> DateIntervalInfo_PatternInfo {
  let args = m_date_interval_info_pattern_info__new.borrow_args(3)
  args.set_string(0, first_part)
  args.set_string(1, second_part)
  args.set_bool(2, first_date_in_ptn_is_later_date)
  let made = m_date_interval_info_pattern_info__new.invoke_new(args)
  args.drop_locals()
  m_date_interval_info_pattern_info__new.release_args()
  match made {
    Some(obj) => DateIntervalInfo_PatternInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DateIntervalInfo_PatternInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_date_interval_info_pattern_info__second_part : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalInfo$PatternInfo", b"getSecondPart", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalInfo.PatternInfo#getSecondPart()>
pub fn DateIntervalInfo_PatternInfo::second_part(
  self : DateIntervalInfo_PatternInfo,
) -> String? {
  let value = m_date_interval_info_pattern_info__second_part.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_date_interval_info_pattern_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalInfo$PatternInfo", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalInfo.PatternInfo#toString()>
pub fn DateIntervalInfo_PatternInfo::to_string_(
  self : DateIntervalInfo_PatternInfo,
) -> String? {
  let value = m_date_interval_info_pattern_info__to_string_.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] DateIntervalInfo_PatternInfo::cast(
  obj : T,
) -> DateIntervalInfo_PatternInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
