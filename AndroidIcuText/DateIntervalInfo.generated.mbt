///|
/// signature: Ljava/lang/Object;Ljava/lang/Cloneable;Landroid/icu/util/Freezable<Landroid/icu/text/DateIntervalInfo;>;Ljava/io/Serializable;
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalInfo>
/// java: android.icu.text.DateIntervalInfo
pub struct DateIntervalInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DateIntervalInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DateIntervalInfo with fn from_jobject(obj) {
  DateIntervalInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for DateIntervalInfo with fn static_class_name() {
  Some(b"android/icu/text/DateIntervalInfo")
}

///|
pub impl Eq for DateIntervalInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DateIntervalInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DateIntervalInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DateIntervalInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DateIntervalInfo with Eq::{equal, not_equal}

///|
pub extend DateIntervalInfo with Hash::{hash_combine, hash}

///|
pub extend DateIntervalInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for DateIntervalInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DateIntervalInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DateIntervalInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsDateIntervalInfo {
  fn as_date_interval_info(Self) -> DateIntervalInfo
}

///|
pub impl IsDateIntervalInfo for DateIntervalInfo with fn as_date_interval_info(
  self,
) {
  self
}

///|
pub extend DateIntervalInfo with IsDateIntervalInfo::{as_date_interval_info}

///|
pub impl @AndroidIcuUtil.IsFreezable for DateIntervalInfo with fn as_freezable(
  self,
) {
  @AndroidIcuUtil.Freezable::from_jobject(self.0)
}

///|
pub extend DateIntervalInfo with @AndroidIcuUtil.IsFreezable::{as_freezable}

///|
pub impl @JavaIo.IsSerializable for DateIntervalInfo with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend DateIntervalInfo with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsCloneable for DateIntervalInfo with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend DateIntervalInfo with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for DateIntervalInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DateIntervalInfo with @JavaLang.IsObject::{as_object}

///|
let m_date_interval_info__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalInfo", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalInfo#clone()>
pub fn DateIntervalInfo::clone(self : DateIntervalInfo) -> @JavaLang.Object? {
  let value = m_date_interval_info__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_date_interval_info__clone_as_thawed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalInfo", b"cloneAsThawed", b"()Landroid/icu/text/DateIntervalInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalInfo#cloneAsThawed()>
pub fn DateIntervalInfo::clone_as_thawed(
  self : DateIntervalInfo,
) -> DateIntervalInfo? {
  let value = m_date_interval_info__clone_as_thawed.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DateIntervalInfo::from_jobject(obj))
  }
}

///|
let m_date_interval_info__default_order : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalInfo", b"getDefaultOrder", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalInfo#getDefaultOrder()>
pub fn DateIntervalInfo::default_order(self : DateIntervalInfo) -> Bool {
  let value = m_date_interval_info__default_order.invoke_bool_0(self.0)
  value
}

///|
let m_date_interval_info__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalInfo", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalInfo#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DateIntervalInfo::equals(
  self : DateIntervalInfo,
  a : T,
) -> Bool {
  let value = m_date_interval_info__equals.invoke_bool_obj(
    self.0,
    a.as_object().as_jobject(),
  )
  value
}

///|
let m_date_interval_info__fallback_interval_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalInfo", b"getFallbackIntervalPattern", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalInfo#getFallbackIntervalPattern()>
pub fn DateIntervalInfo::fallback_interval_pattern(
  self : DateIntervalInfo,
) -> String? {
  let value = m_date_interval_info__fallback_interval_pattern.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_date_interval_info__freeze : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalInfo", b"freeze", b"()Landroid/icu/text/DateIntervalInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalInfo#freeze()>
pub fn DateIntervalInfo::freeze(self : DateIntervalInfo) -> DateIntervalInfo? {
  let value = m_date_interval_info__freeze.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DateIntervalInfo::from_jobject(obj))
  }
}

///|
let m_date_interval_info__get_interval_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalInfo", b"getIntervalPattern", b"(Ljava/lang/String;I)Landroid/icu/text/DateIntervalInfo$PatternInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalInfo#getIntervalPattern(java.lang.String,%20int)>
pub fn DateIntervalInfo::get_interval_pattern(
  self : DateIntervalInfo,
  skeleton : String,
  field : Int32,
) -> DateIntervalInfo_PatternInfo? {
  let args = m_date_interval_info__get_interval_pattern.borrow_args(2)
  args.set_string(0, skeleton)
  args.set_i32(1, field)
  let value = m_date_interval_info__get_interval_pattern.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_date_interval_info__get_interval_pattern.release_args()
  match value {
    None => None
    Some(obj) => Some(DateIntervalInfo_PatternInfo::from_jobject(obj))
  }
}

///|
let m_date_interval_info__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalInfo", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalInfo#hashCode()>
pub fn DateIntervalInfo::hash_code(self : DateIntervalInfo) -> Int32 {
  let value = m_date_interval_info__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_date_interval_info__is_frozen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalInfo", b"isFrozen", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalInfo#isFrozen()>
pub fn DateIntervalInfo::is_frozen(self : DateIntervalInfo) -> Bool {
  let value = m_date_interval_info__is_frozen.invoke_bool_0(self.0)
  value
}

///|
let m_date_interval_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalInfo", b"<init>", b"(Landroid/icu/util/ULocale;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalInfo#DateIntervalInfo(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] DateIntervalInfo::new(
  locale : T,
) -> DateIntervalInfo {
  let made = m_date_interval_info__new.invoke_new_obj(
    locale.as_u_locale().as_jobject(),
  )
  match made {
    Some(obj) => DateIntervalInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DateIntervalInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_date_interval_info__new_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalInfo", b"<init>", b"(Ljava/util/Locale;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalInfo#DateIntervalInfo(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] DateIntervalInfo::new_locale(
  locale : T,
) -> DateIntervalInfo {
  let made = m_date_interval_info__new_locale.invoke_new_obj(
    locale.as_locale().as_jobject(),
  )
  match made {
    Some(obj) => DateIntervalInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DateIntervalInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_date_interval_info__set_fallback_interval_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalInfo", b"setFallbackIntervalPattern", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalInfo#setFallbackIntervalPattern(java.lang.String)>
pub fn DateIntervalInfo::set_fallback_interval_pattern(
  self : DateIntervalInfo,
  fallback_pattern : String,
) -> Unit {
  let args = m_date_interval_info__set_fallback_interval_pattern.borrow_args(1)
  args.set_string(0, fallback_pattern)
  m_date_interval_info__set_fallback_interval_pattern.invoke_void(self.0, args)
  args.drop_locals()
  m_date_interval_info__set_fallback_interval_pattern.release_args()
}

///|
let m_date_interval_info__set_interval_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalInfo", b"setIntervalPattern", b"(Ljava/lang/String;ILjava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalInfo#setIntervalPattern(java.lang.String,%20int,%20java.lang.String)>
pub fn DateIntervalInfo::set_interval_pattern(
  self : DateIntervalInfo,
  skeleton : String,
  lrg_diff_cal_unit : Int32,
  interval_pattern : String,
) -> Unit {
  let args = m_date_interval_info__set_interval_pattern.borrow_args(3)
  args.set_string(0, skeleton)
  args.set_i32(1, lrg_diff_cal_unit)
  args.set_string(2, interval_pattern)
  m_date_interval_info__set_interval_pattern.invoke_void(self.0, args)
  args.drop_locals()
  m_date_interval_info__set_interval_pattern.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] DateIntervalInfo::cast(
  obj : T,
) -> DateIntervalInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
