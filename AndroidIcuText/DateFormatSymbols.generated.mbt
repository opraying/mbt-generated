/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols>
/// java: android.icu.text.DateFormatSymbols
pub struct DateFormatSymbols(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for DateFormatSymbols with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for DateFormatSymbols with from_jobject(obj) {
  DateFormatSymbols(obj)
}

pub impl @JniRuntime.JavaObject for DateFormatSymbols with static_class_name() {
  Some(b"android/icu/text/DateFormatSymbols")
}

pub impl Eq for DateFormatSymbols with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for DateFormatSymbols with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for DateFormatSymbols with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend DateFormatSymbols with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend DateFormatSymbols with Eq::{equal, not_equal}

pub extend DateFormatSymbols with Hash::{hash_combine, hash}

pub extend DateFormatSymbols with Show::{output, to_string}

pub impl @debug.Debug for DateFormatSymbols with to_repr(self) {
  @debug.Repr::opaque_("DateFormatSymbols", @debug.Repr::literal(self.0.to_string()))
}

pub extend DateFormatSymbols with @debug.Debug::{to_repr}

pub(open) trait IsDateFormatSymbols {
  as_date_format_symbols(Self) -> DateFormatSymbols
}

pub impl IsDateFormatSymbols for DateFormatSymbols with as_date_format_symbols(self) {
  self
}

pub extend DateFormatSymbols with IsDateFormatSymbols::{as_date_format_symbols}

pub impl @JavaIo.IsSerializable for DateFormatSymbols with as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

pub extend DateFormatSymbols with @JavaIo.IsSerializable::{as_serializable}

pub impl @JavaLang.IsCloneable for DateFormatSymbols with as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

pub extend DateFormatSymbols with @JavaLang.IsCloneable::{as_cloneable}

pub impl @JavaLang.IsObject for DateFormatSymbols with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend DateFormatSymbols with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#ABBREVIATED>
pub const DateFormatSymbols_ABBREVIATED : Int = 0

/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#FORMAT>
pub const DateFormatSymbols_FORMAT : Int = 0

/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#NARROW>
pub const DateFormatSymbols_NARROW : Int = 2

/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#SHORT>
pub const DateFormatSymbols_SHORT : Int = 3

/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#STANDALONE>
pub const DateFormatSymbols_STANDALONE : Int = 1

/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#WIDE>
pub const DateFormatSymbols_WIDE : Int = 1

let m_date_format_symbols__am_pm_strings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"getAmPmStrings", b"()[Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#getAmPmStrings()>
pub fn DateFormatSymbols::am_pm_strings(self : DateFormatSymbols) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_date_format_symbols__am_pm_strings.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

let m_date_format_symbols__available_locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"getAvailableLocales", b"()[Ljava/util/Locale;", true)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#getAvailableLocales()>
pub fn DateFormatSymbols::available_locales() -> @JniRuntime.JObjectArray[@JavaUtil.Locale]? {
  let value = m_date_format_symbols__available_locales.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

let m_date_format_symbols__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"clone", b"()Ljava/lang/Object;", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#clone()>
pub fn DateFormatSymbols::clone(self : DateFormatSymbols) -> @JavaLang.Object? {
  let value = m_date_format_symbols__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

let m_date_format_symbols__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"equals", b"(Ljava/lang/Object;)Z", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DateFormatSymbols::equals(self : DateFormatSymbols, obj : T) -> Bool {
  let value = m_date_format_symbols__equals.invoke_bool_obj(self.0, obj.as_object().as_jobject())
  value
}

let m_date_format_symbols__era_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"getEraNames", b"()[Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#getEraNames()>
pub fn DateFormatSymbols::era_names(self : DateFormatSymbols) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_date_format_symbols__era_names.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

let m_date_format_symbols__eras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"getEras", b"()[Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#getEras()>
pub fn DateFormatSymbols::eras(self : DateFormatSymbols) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_date_format_symbols__eras.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

let m_date_format_symbols__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"getInstance", b"(Landroid/icu/util/ULocale;)Landroid/icu/text/DateFormatSymbols;", true)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#getInstance(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] DateFormatSymbols::get_instance(locale : T) -> DateFormatSymbols? {
  let value = m_date_format_symbols__get_instance.invoke_static_obj_obj(locale.as_u_locale().as_jobject())
  match value {
    None => None
    Some(obj) => Some(DateFormatSymbols::from_jobject(obj))
  }
}

let m_date_format_symbols__get_instance_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"getInstance", b"(Ljava/util/Locale;)Landroid/icu/text/DateFormatSymbols;", true)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#getInstance(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] DateFormatSymbols::get_instance_locale(locale : T) -> DateFormatSymbols? {
  let value = m_date_format_symbols__get_instance_locale.invoke_static_obj_obj(locale.as_locale().as_jobject())
  match value {
    None => None
    Some(obj) => Some(DateFormatSymbols::from_jobject(obj))
  }
}

let m_date_format_symbols__get_months : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"getMonths", b"(II)[Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#getMonths(int,%20int)>
pub fn DateFormatSymbols::get_months(self : DateFormatSymbols, context : Int, width : Int) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let args = m_date_format_symbols__get_months.borrow_args(2)
  args.set_i32(0, context)
  args.set_i32(1, width)
  let value = m_date_format_symbols__get_months.invoke_obj(self.0, args)
  m_date_format_symbols__get_months.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

let m_date_format_symbols__get_quarters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"getQuarters", b"(II)[Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#getQuarters(int,%20int)>
pub fn DateFormatSymbols::get_quarters(self : DateFormatSymbols, context : Int, width : Int) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let args = m_date_format_symbols__get_quarters.borrow_args(2)
  args.set_i32(0, context)
  args.set_i32(1, width)
  let value = m_date_format_symbols__get_quarters.invoke_obj(self.0, args)
  m_date_format_symbols__get_quarters.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

let m_date_format_symbols__get_weekdays : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"getWeekdays", b"(II)[Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#getWeekdays(int,%20int)>
pub fn DateFormatSymbols::get_weekdays(self : DateFormatSymbols, context : Int, width : Int) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let args = m_date_format_symbols__get_weekdays.borrow_args(2)
  args.set_i32(0, context)
  args.set_i32(1, width)
  let value = m_date_format_symbols__get_weekdays.invoke_obj(self.0, args)
  m_date_format_symbols__get_weekdays.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

let m_date_format_symbols__get_year_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"getYearNames", b"(II)[Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#getYearNames(int,%20int)>
pub fn DateFormatSymbols::get_year_names(self : DateFormatSymbols, context : Int, width : Int) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let args = m_date_format_symbols__get_year_names.borrow_args(2)
  args.set_i32(0, context)
  args.set_i32(1, width)
  let value = m_date_format_symbols__get_year_names.invoke_obj(self.0, args)
  m_date_format_symbols__get_year_names.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

let m_date_format_symbols__get_zodiac_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"getZodiacNames", b"(II)[Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#getZodiacNames(int,%20int)>
pub fn DateFormatSymbols::get_zodiac_names(self : DateFormatSymbols, context : Int, width : Int) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let args = m_date_format_symbols__get_zodiac_names.borrow_args(2)
  args.set_i32(0, context)
  args.set_i32(1, width)
  let value = m_date_format_symbols__get_zodiac_names.invoke_obj(self.0, args)
  m_date_format_symbols__get_zodiac_names.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

let m_date_format_symbols__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"hashCode", b"()I", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#hashCode()>
pub fn DateFormatSymbols::hash_code(self : DateFormatSymbols) -> Int {
  let value = m_date_format_symbols__hash_code.invoke_i32_0(self.0)
  value
}

let m_date_format_symbols__initialize_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"initializeData", b"(Landroid/icu/util/ULocale;Ljava/lang/String;)V", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#initializeData(android.icu.util.ULocale,%20java.lang.String)>
pub fn[T : @AndroidIcuUtil.IsULocale] DateFormatSymbols::initialize_data(self : DateFormatSymbols, desired_locale : T, type_ : String) -> Unit {
  let args = m_date_format_symbols__initialize_data.borrow_args(2)
  let held0 = desired_locale.as_u_locale().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, type_)
  m_date_format_symbols__initialize_data.invoke_void(self.0, args)
  args.drop_locals()
  m_date_format_symbols__initialize_data.release_args()
  @JniRuntime.keepalive(held0)
}

let m_date_format_symbols__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"getInstance", b"()Landroid/icu/text/DateFormatSymbols;", true)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#getInstance()>
pub fn DateFormatSymbols::instance() -> DateFormatSymbols? {
  let value = m_date_format_symbols__instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(DateFormatSymbols::from_jobject(obj))
  }
}

let m_date_format_symbols__local_pattern_chars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"getLocalPatternChars", b"()Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#getLocalPatternChars()>
pub fn DateFormatSymbols::local_pattern_chars(self : DateFormatSymbols) -> String? {
  let value = m_date_format_symbols__local_pattern_chars.invoke_string_0(self.0)
  value
}

let m_date_format_symbols__months : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"getMonths", b"()[Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#getMonths()>
pub fn DateFormatSymbols::months(self : DateFormatSymbols) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_date_format_symbols__months.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

let m_date_format_symbols__narrow_eras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"getNarrowEras", b"()[Ljava/lang/String;", false)
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#getNarrowEras()>
pub fn DateFormatSymbols::narrow_eras(self : DateFormatSymbols) -> @JniRuntime.JObjectArray[@JavaLang.JString]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_date_format_symbols__narrow_eras.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}
pub fn DateFormatSymbols::narrow_eras_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_date_format_symbols__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#DateFormatSymbols()>
pub fn DateFormatSymbols::new() -> DateFormatSymbols {
  let made = m_date_format_symbols__new.invoke_new_0()
  match made {
    Some(obj) => DateFormatSymbols::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DateFormatSymbols::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_date_format_symbols__new_calendar_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"<init>", b"(Landroid/icu/util/Calendar;Ljava/util/Locale;)V", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#DateFormatSymbols(android.icu.util.Calendar,%20java.util.Locale)>
pub fn[T0 : @AndroidIcuUtil.IsCalendar, T1 : @JavaUtil.IsLocale] DateFormatSymbols::new_calendar_locale(cal : T0, locale : T1) -> DateFormatSymbols {
  let args = m_date_format_symbols__new_calendar_locale.borrow_args(2)
  let held0 = cal.as_calendar().as_jobject()
  args.set_obj(0, held0)
  let held1 = locale.as_locale().as_jobject()
  args.set_obj(1, held1)
  let made = m_date_format_symbols__new_calendar_locale.invoke_new(args)
  m_date_format_symbols__new_calendar_locale.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => DateFormatSymbols::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DateFormatSymbols::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_date_format_symbols__new_calendar_u_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"<init>", b"(Landroid/icu/util/Calendar;Landroid/icu/util/ULocale;)V", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#DateFormatSymbols(android.icu.util.Calendar,%20android.icu.util.ULocale)>
pub fn[T0 : @AndroidIcuUtil.IsCalendar, T1 : @AndroidIcuUtil.IsULocale] DateFormatSymbols::new_calendar_u_locale(cal : T0, locale : T1) -> DateFormatSymbols {
  let args = m_date_format_symbols__new_calendar_u_locale.borrow_args(2)
  let held0 = cal.as_calendar().as_jobject()
  args.set_obj(0, held0)
  let held1 = locale.as_u_locale().as_jobject()
  args.set_obj(1, held1)
  let made = m_date_format_symbols__new_calendar_u_locale.invoke_new(args)
  m_date_format_symbols__new_calendar_u_locale.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => DateFormatSymbols::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DateFormatSymbols::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_date_format_symbols__new_class_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"<init>", b"(Ljava/lang/Class;Ljava/util/Locale;)V", false)
/// signature: (Ljava/lang/Class<+Landroid/icu/util/Calendar;>;Ljava/util/Locale;)V
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#DateFormatSymbols(java.lang.Class,%20java.util.Locale)>
pub fn[T0 : @JavaLang.IsClass, T1 : @JavaUtil.IsLocale] DateFormatSymbols::new_class_locale(calendar_class : T0, locale : T1) -> DateFormatSymbols {
  let args = m_date_format_symbols__new_class_locale.borrow_args(2)
  let held0 = calendar_class.as_class().as_jobject()
  args.set_obj(0, held0)
  let held1 = locale.as_locale().as_jobject()
  args.set_obj(1, held1)
  let made = m_date_format_symbols__new_class_locale.invoke_new(args)
  m_date_format_symbols__new_class_locale.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => DateFormatSymbols::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DateFormatSymbols::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_date_format_symbols__new_class_u_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"<init>", b"(Ljava/lang/Class;Landroid/icu/util/ULocale;)V", false)
/// signature: (Ljava/lang/Class<+Landroid/icu/util/Calendar;>;Landroid/icu/util/ULocale;)V
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#DateFormatSymbols(java.lang.Class,%20android.icu.util.ULocale)>
pub fn[T0 : @JavaLang.IsClass, T1 : @AndroidIcuUtil.IsULocale] DateFormatSymbols::new_class_u_locale(calendar_class : T0, locale : T1) -> DateFormatSymbols {
  let args = m_date_format_symbols__new_class_u_locale.borrow_args(2)
  let held0 = calendar_class.as_class().as_jobject()
  args.set_obj(0, held0)
  let held1 = locale.as_u_locale().as_jobject()
  args.set_obj(1, held1)
  let made = m_date_format_symbols__new_class_u_locale.invoke_new(args)
  m_date_format_symbols__new_class_u_locale.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => DateFormatSymbols::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DateFormatSymbols::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_date_format_symbols__new_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"<init>", b"(Ljava/util/Locale;)V", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#DateFormatSymbols(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] DateFormatSymbols::new_locale(locale : T) -> DateFormatSymbols {
  let made = m_date_format_symbols__new_locale.invoke_new_obj(locale.as_locale().as_jobject())
  match made {
    Some(obj) => DateFormatSymbols::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DateFormatSymbols::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_date_format_symbols__new_resource_bundle_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"<init>", b"(Ljava/util/ResourceBundle;Ljava/util/Locale;)V", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#DateFormatSymbols(java.util.ResourceBundle,%20java.util.Locale)>
pub fn[T0 : @JavaUtil.IsResourceBundle, T1 : @JavaUtil.IsLocale] DateFormatSymbols::new_resource_bundle_locale(bundle : T0, locale : T1) -> DateFormatSymbols {
  let args = m_date_format_symbols__new_resource_bundle_locale.borrow_args(2)
  let held0 = bundle.as_resource_bundle().as_jobject()
  args.set_obj(0, held0)
  let held1 = locale.as_locale().as_jobject()
  args.set_obj(1, held1)
  let made = m_date_format_symbols__new_resource_bundle_locale.invoke_new(args)
  m_date_format_symbols__new_resource_bundle_locale.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => DateFormatSymbols::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DateFormatSymbols::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_date_format_symbols__new_resource_bundle_u_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"<init>", b"(Ljava/util/ResourceBundle;Landroid/icu/util/ULocale;)V", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#DateFormatSymbols(java.util.ResourceBundle,%20android.icu.util.ULocale)>
pub fn[T0 : @JavaUtil.IsResourceBundle, T1 : @AndroidIcuUtil.IsULocale] DateFormatSymbols::new_resource_bundle_u_locale(bundle : T0, locale : T1) -> DateFormatSymbols {
  let args = m_date_format_symbols__new_resource_bundle_u_locale.borrow_args(2)
  let held0 = bundle.as_resource_bundle().as_jobject()
  args.set_obj(0, held0)
  let held1 = locale.as_u_locale().as_jobject()
  args.set_obj(1, held1)
  let made = m_date_format_symbols__new_resource_bundle_u_locale.invoke_new(args)
  m_date_format_symbols__new_resource_bundle_u_locale.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => DateFormatSymbols::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DateFormatSymbols::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_date_format_symbols__new_u_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"<init>", b"(Landroid/icu/util/ULocale;)V", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#DateFormatSymbols(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] DateFormatSymbols::new_u_locale(locale : T) -> DateFormatSymbols {
  let made = m_date_format_symbols__new_u_locale.invoke_new_obj(locale.as_u_locale().as_jobject())
  match made {
    Some(obj) => DateFormatSymbols::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DateFormatSymbols::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_date_format_symbols__set_am_pm_strings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"setAmPmStrings", b"([Ljava/lang/String;)V", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#setAmPmStrings(java.lang.String[])>
pub fn DateFormatSymbols::set_am_pm_strings(self : DateFormatSymbols, new_ampms : @JniRuntime.JObjectArray[@JavaLang.JString]) -> Unit {
  m_date_format_symbols__set_am_pm_strings.invoke_void_obj(self.0, new_ampms.as_jobject())
}

let m_date_format_symbols__set_era_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"setEraNames", b"([Ljava/lang/String;)V", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#setEraNames(java.lang.String[])>
pub fn DateFormatSymbols::set_era_names(self : DateFormatSymbols, new_era_names : @JniRuntime.JObjectArray[@JavaLang.JString]) -> Unit {
  m_date_format_symbols__set_era_names.invoke_void_obj(self.0, new_era_names.as_jobject())
}

let m_date_format_symbols__set_eras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"setEras", b"([Ljava/lang/String;)V", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#setEras(java.lang.String[])>
pub fn DateFormatSymbols::set_eras(self : DateFormatSymbols, new_eras : @JniRuntime.JObjectArray[@JavaLang.JString]) -> Unit {
  m_date_format_symbols__set_eras.invoke_void_obj(self.0, new_eras.as_jobject())
}

let m_date_format_symbols__set_local_pattern_chars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"setLocalPatternChars", b"(Ljava/lang/String;)V", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#setLocalPatternChars(java.lang.String)>
pub fn DateFormatSymbols::set_local_pattern_chars(self : DateFormatSymbols, new_local_pattern_chars : String) -> Unit {
  let args = m_date_format_symbols__set_local_pattern_chars.borrow_args(1)
  args.set_string(0, new_local_pattern_chars)
  m_date_format_symbols__set_local_pattern_chars.invoke_void(self.0, args)
  args.drop_locals()
  m_date_format_symbols__set_local_pattern_chars.release_args()
}

let m_date_format_symbols__set_months : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"setMonths", b"([Ljava/lang/String;)V", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#setMonths(java.lang.String[])>
pub fn DateFormatSymbols::set_months(self : DateFormatSymbols, new_months : @JniRuntime.JObjectArray[@JavaLang.JString]) -> Unit {
  m_date_format_symbols__set_months.invoke_void_obj(self.0, new_months.as_jobject())
}

let m_date_format_symbols__set_months_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"setMonths", b"([Ljava/lang/String;II)V", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#setMonths(java.lang.String[],%20int,%20int)>
pub fn DateFormatSymbols::set_months_int_int(self : DateFormatSymbols, new_months : @JniRuntime.JObjectArray[@JavaLang.JString], context : Int, width : Int) -> Unit {
  let args = m_date_format_symbols__set_months_int_int.borrow_args(3)
  let held0 = new_months.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, context)
  args.set_i32(2, width)
  m_date_format_symbols__set_months_int_int.invoke_void(self.0, args)
  m_date_format_symbols__set_months_int_int.release_args()
  @JniRuntime.keepalive(held0)
}

let m_date_format_symbols__set_narrow_eras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"setNarrowEras", b"([Ljava/lang/String;)V", false)
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#setNarrowEras(java.lang.String[])>
pub fn DateFormatSymbols::set_narrow_eras(self : DateFormatSymbols, new_narrow_eras : @JniRuntime.JObjectArray[@JavaLang.JString]) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_date_format_symbols__set_narrow_eras.invoke_void_obj(self.0, new_narrow_eras.as_jobject())
}
pub fn DateFormatSymbols::set_narrow_eras_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_date_format_symbols__set_quarters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"setQuarters", b"([Ljava/lang/String;II)V", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#setQuarters(java.lang.String[],%20int,%20int)>
pub fn DateFormatSymbols::set_quarters(self : DateFormatSymbols, new_quarters : @JniRuntime.JObjectArray[@JavaLang.JString], context : Int, width : Int) -> Unit {
  let args = m_date_format_symbols__set_quarters.borrow_args(3)
  let held0 = new_quarters.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, context)
  args.set_i32(2, width)
  m_date_format_symbols__set_quarters.invoke_void(self.0, args)
  m_date_format_symbols__set_quarters.release_args()
  @JniRuntime.keepalive(held0)
}

let m_date_format_symbols__set_short_months : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"setShortMonths", b"([Ljava/lang/String;)V", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#setShortMonths(java.lang.String[])>
pub fn DateFormatSymbols::set_short_months(self : DateFormatSymbols, new_short_months : @JniRuntime.JObjectArray[@JavaLang.JString]) -> Unit {
  m_date_format_symbols__set_short_months.invoke_void_obj(self.0, new_short_months.as_jobject())
}

let m_date_format_symbols__set_short_weekdays : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"setShortWeekdays", b"([Ljava/lang/String;)V", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#setShortWeekdays(java.lang.String[])>
pub fn DateFormatSymbols::set_short_weekdays(self : DateFormatSymbols, new_abbrev_weekdays : @JniRuntime.JObjectArray[@JavaLang.JString]) -> Unit {
  m_date_format_symbols__set_short_weekdays.invoke_void_obj(self.0, new_abbrev_weekdays.as_jobject())
}

let m_date_format_symbols__set_weekdays : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"setWeekdays", b"([Ljava/lang/String;)V", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#setWeekdays(java.lang.String[])>
pub fn DateFormatSymbols::set_weekdays(self : DateFormatSymbols, new_weekdays : @JniRuntime.JObjectArray[@JavaLang.JString]) -> Unit {
  m_date_format_symbols__set_weekdays.invoke_void_obj(self.0, new_weekdays.as_jobject())
}

let m_date_format_symbols__set_weekdays_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"setWeekdays", b"([Ljava/lang/String;II)V", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#setWeekdays(java.lang.String[],%20int,%20int)>
pub fn DateFormatSymbols::set_weekdays_int_int(self : DateFormatSymbols, new_weekdays : @JniRuntime.JObjectArray[@JavaLang.JString], context : Int, width : Int) -> Unit {
  let args = m_date_format_symbols__set_weekdays_int_int.borrow_args(3)
  let held0 = new_weekdays.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, context)
  args.set_i32(2, width)
  m_date_format_symbols__set_weekdays_int_int.invoke_void(self.0, args)
  m_date_format_symbols__set_weekdays_int_int.release_args()
  @JniRuntime.keepalive(held0)
}

let m_date_format_symbols__set_year_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"setYearNames", b"([Ljava/lang/String;II)V", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#setYearNames(java.lang.String[],%20int,%20int)>
pub fn DateFormatSymbols::set_year_names(self : DateFormatSymbols, year_names : @JniRuntime.JObjectArray[@JavaLang.JString], context : Int, width : Int) -> Unit {
  let args = m_date_format_symbols__set_year_names.borrow_args(3)
  let held0 = year_names.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, context)
  args.set_i32(2, width)
  m_date_format_symbols__set_year_names.invoke_void(self.0, args)
  m_date_format_symbols__set_year_names.release_args()
  @JniRuntime.keepalive(held0)
}

let m_date_format_symbols__set_zodiac_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"setZodiacNames", b"([Ljava/lang/String;II)V", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#setZodiacNames(java.lang.String[],%20int,%20int)>
pub fn DateFormatSymbols::set_zodiac_names(self : DateFormatSymbols, zodiac_names : @JniRuntime.JObjectArray[@JavaLang.JString], context : Int, width : Int) -> Unit {
  let args = m_date_format_symbols__set_zodiac_names.borrow_args(3)
  let held0 = zodiac_names.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, context)
  args.set_i32(2, width)
  m_date_format_symbols__set_zodiac_names.invoke_void(self.0, args)
  m_date_format_symbols__set_zodiac_names.release_args()
  @JniRuntime.keepalive(held0)
}

let m_date_format_symbols__set_zone_strings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"setZoneStrings", b"([[Ljava/lang/String;)V", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#setZoneStrings(java.lang.String[][])>
pub fn DateFormatSymbols::set_zone_strings(self : DateFormatSymbols, new_zone_strings : @JniRuntime.JObjectArray[@JniRuntime.JObjectArray[@JavaLang.JString]]) -> Unit {
  m_date_format_symbols__set_zone_strings.invoke_void_obj(self.0, new_zone_strings.as_jobject())
}

let m_date_format_symbols__short_months : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"getShortMonths", b"()[Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#getShortMonths()>
pub fn DateFormatSymbols::short_months(self : DateFormatSymbols) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_date_format_symbols__short_months.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

let m_date_format_symbols__short_weekdays : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"getShortWeekdays", b"()[Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#getShortWeekdays()>
pub fn DateFormatSymbols::short_weekdays(self : DateFormatSymbols) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_date_format_symbols__short_weekdays.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

let m_date_format_symbols__weekdays : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"getWeekdays", b"()[Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#getWeekdays()>
pub fn DateFormatSymbols::weekdays(self : DateFormatSymbols) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_date_format_symbols__weekdays.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

let m_date_format_symbols__zone_strings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/DateFormatSymbols", b"getZoneStrings", b"()[[Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormatSymbols#getZoneStrings()>
pub fn DateFormatSymbols::zone_strings(self : DateFormatSymbols) -> @JniRuntime.JObjectArray[@JniRuntime.JObjectArray[@JavaLang.JString]]? {
  let value = m_date_format_symbols__zone_strings.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

pub fn[T : @JniRuntime.JavaObject] DateFormatSymbols::cast(obj : T) -> DateFormatSymbols? {
  @JniRuntime.cast(obj.as_jobject())
}

