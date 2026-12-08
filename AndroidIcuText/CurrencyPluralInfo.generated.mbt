///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CurrencyPluralInfo>
/// java: android.icu.text.CurrencyPluralInfo
pub struct CurrencyPluralInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CurrencyPluralInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CurrencyPluralInfo with fn from_jobject(obj) {
  CurrencyPluralInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for CurrencyPluralInfo with fn static_class_name() {
  Some(b"android/icu/text/CurrencyPluralInfo")
}

///|
pub impl Eq for CurrencyPluralInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CurrencyPluralInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CurrencyPluralInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CurrencyPluralInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CurrencyPluralInfo with Eq::{equal, not_equal}

///|
pub extend CurrencyPluralInfo with Hash::{hash_combine, hash}

///|
pub extend CurrencyPluralInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for CurrencyPluralInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CurrencyPluralInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CurrencyPluralInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsCurrencyPluralInfo {
  fn as_currency_plural_info(Self) -> CurrencyPluralInfo
}

///|
pub impl IsCurrencyPluralInfo for CurrencyPluralInfo with fn as_currency_plural_info(
  self,
) {
  self
}

///|
pub extend CurrencyPluralInfo with IsCurrencyPluralInfo::{
  as_currency_plural_info,
}

///|
pub impl @JavaIo.IsSerializable for CurrencyPluralInfo with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend CurrencyPluralInfo with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsCloneable for CurrencyPluralInfo with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend CurrencyPluralInfo with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for CurrencyPluralInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CurrencyPluralInfo with @JavaLang.IsObject::{as_object}

///|
let m_currency_plural_info__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CurrencyPluralInfo", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CurrencyPluralInfo#clone()>
pub fn CurrencyPluralInfo::clone(
  self : CurrencyPluralInfo,
) -> @JavaLang.Object? {
  let value = m_currency_plural_info__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_currency_plural_info__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CurrencyPluralInfo", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CurrencyPluralInfo#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] CurrencyPluralInfo::equals(
  self : CurrencyPluralInfo,
  a : T,
) -> Bool {
  let value = m_currency_plural_info__equals.invoke_bool_obj(
    self.0,
    a.as_object().as_jobject(),
  )
  value
}

///|
let m_currency_plural_info__get_currency_plural_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CurrencyPluralInfo", b"getCurrencyPluralPattern", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CurrencyPluralInfo#getCurrencyPluralPattern(java.lang.String)>
pub fn CurrencyPluralInfo::get_currency_plural_pattern(
  self : CurrencyPluralInfo,
  plural_count : String,
) -> String? {
  let args = m_currency_plural_info__get_currency_plural_pattern.borrow_args(1)
  args.set_string(0, plural_count)
  let value = m_currency_plural_info__get_currency_plural_pattern.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_currency_plural_info__get_currency_plural_pattern.release_args()
  value
}

///|
let m_currency_plural_info__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CurrencyPluralInfo", b"getInstance", b"(Landroid/icu/util/ULocale;)Landroid/icu/text/CurrencyPluralInfo;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CurrencyPluralInfo#getInstance(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] CurrencyPluralInfo::get_instance(
  locale : T,
) -> CurrencyPluralInfo? {
  let value = m_currency_plural_info__get_instance.invoke_static_obj_obj(
    locale.as_u_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(CurrencyPluralInfo::from_jobject(obj))
  }
}

///|
let m_currency_plural_info__get_instance_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CurrencyPluralInfo", b"getInstance", b"(Ljava/util/Locale;)Landroid/icu/text/CurrencyPluralInfo;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CurrencyPluralInfo#getInstance(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] CurrencyPluralInfo::get_instance_locale(
  locale : T,
) -> CurrencyPluralInfo? {
  let value = m_currency_plural_info__get_instance_locale.invoke_static_obj_obj(
    locale.as_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(CurrencyPluralInfo::from_jobject(obj))
  }
}

///|
let m_currency_plural_info__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CurrencyPluralInfo", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CurrencyPluralInfo#hashCode()>
pub fn CurrencyPluralInfo::hash_code(self : CurrencyPluralInfo) -> Int32 {
  let value = m_currency_plural_info__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_currency_plural_info__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CurrencyPluralInfo", b"getInstance", b"()Landroid/icu/text/CurrencyPluralInfo;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CurrencyPluralInfo#getInstance()>
pub fn CurrencyPluralInfo::instance() -> CurrencyPluralInfo? {
  let value = m_currency_plural_info__instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(CurrencyPluralInfo::from_jobject(obj))
  }
}

///|
let m_currency_plural_info__locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CurrencyPluralInfo", b"getLocale", b"()Landroid/icu/util/ULocale;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CurrencyPluralInfo#getLocale()>
pub fn CurrencyPluralInfo::locale(
  self : CurrencyPluralInfo,
) -> @AndroidIcuUtil.ULocale? {
  let value = m_currency_plural_info__locale.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidIcuUtil.ULocale::from_jobject(obj))
  }
}

///|
let m_currency_plural_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CurrencyPluralInfo", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CurrencyPluralInfo#CurrencyPluralInfo()>
pub fn CurrencyPluralInfo::new() -> CurrencyPluralInfo {
  let made = m_currency_plural_info__new.invoke_new_0()
  match made {
    Some(obj) => CurrencyPluralInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CurrencyPluralInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_currency_plural_info__new_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CurrencyPluralInfo", b"<init>", b"(Ljava/util/Locale;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CurrencyPluralInfo#CurrencyPluralInfo(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] CurrencyPluralInfo::new_locale(
  locale : T,
) -> CurrencyPluralInfo {
  let made = m_currency_plural_info__new_locale.invoke_new_obj(
    locale.as_locale().as_jobject(),
  )
  match made {
    Some(obj) => CurrencyPluralInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CurrencyPluralInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_currency_plural_info__new_u_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CurrencyPluralInfo", b"<init>", b"(Landroid/icu/util/ULocale;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CurrencyPluralInfo#CurrencyPluralInfo(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] CurrencyPluralInfo::new_u_locale(
  locale : T,
) -> CurrencyPluralInfo {
  let made = m_currency_plural_info__new_u_locale.invoke_new_obj(
    locale.as_u_locale().as_jobject(),
  )
  match made {
    Some(obj) => CurrencyPluralInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CurrencyPluralInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_currency_plural_info__plural_rules : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CurrencyPluralInfo", b"getPluralRules", b"()Landroid/icu/text/PluralRules;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CurrencyPluralInfo#getPluralRules()>
pub fn CurrencyPluralInfo::plural_rules(
  self : CurrencyPluralInfo,
) -> PluralRules? {
  let value = m_currency_plural_info__plural_rules.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(PluralRules::from_jobject(obj))
  }
}

///|
let m_currency_plural_info__set_currency_plural_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CurrencyPluralInfo", b"setCurrencyPluralPattern", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CurrencyPluralInfo#setCurrencyPluralPattern(java.lang.String,%20java.lang.String)>
pub fn CurrencyPluralInfo::set_currency_plural_pattern(
  self : CurrencyPluralInfo,
  plural_count : String,
  pattern : String,
) -> Unit {
  let args = m_currency_plural_info__set_currency_plural_pattern.borrow_args(2)
  args.set_string(0, plural_count)
  args.set_string(1, pattern)
  m_currency_plural_info__set_currency_plural_pattern.invoke_void(self.0, args)
  args.drop_locals()
  m_currency_plural_info__set_currency_plural_pattern.release_args()
}

///|
let m_currency_plural_info__set_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CurrencyPluralInfo", b"setLocale", b"(Landroid/icu/util/ULocale;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CurrencyPluralInfo#setLocale(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] CurrencyPluralInfo::set_locale(
  self : CurrencyPluralInfo,
  loc : T,
) -> Unit {
  m_currency_plural_info__set_locale.invoke_void_obj(
    self.0,
    loc.as_u_locale().as_jobject(),
  )
}

///|
let m_currency_plural_info__set_plural_rules : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CurrencyPluralInfo", b"setPluralRules", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CurrencyPluralInfo#setPluralRules(java.lang.String)>
pub fn CurrencyPluralInfo::set_plural_rules(
  self : CurrencyPluralInfo,
  rule_description : String,
) -> Unit {
  let args = m_currency_plural_info__set_plural_rules.borrow_args(1)
  args.set_string(0, rule_description)
  m_currency_plural_info__set_plural_rules.invoke_void(self.0, args)
  args.drop_locals()
  m_currency_plural_info__set_plural_rules.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] CurrencyPluralInfo::cast(
  obj : T,
) -> CurrencyPluralInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
