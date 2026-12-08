///|
/// Docs: <https://developer.android.com/reference/android/icu/text/ListFormatter>
/// java: android.icu.text.ListFormatter
pub struct ListFormatter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ListFormatter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ListFormatter with fn from_jobject(obj) {
  ListFormatter(obj)
}

///|
pub impl @JniRuntime.JavaObject for ListFormatter with fn static_class_name() {
  Some(b"android/icu/text/ListFormatter")
}

///|
pub impl Eq for ListFormatter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ListFormatter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ListFormatter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ListFormatter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ListFormatter with Eq::{equal, not_equal}

///|
pub extend ListFormatter with Hash::{hash_combine, hash}

///|
pub extend ListFormatter with Show::{output, to_string}

///|
pub impl @debug.Debug for ListFormatter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ListFormatter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ListFormatter with @debug.Debug::{to_repr}

///|
pub(open) trait IsListFormatter {
  fn as_list_formatter(Self) -> ListFormatter
}

///|
pub impl IsListFormatter for ListFormatter with fn as_list_formatter(self) {
  self
}

///|
pub extend ListFormatter with IsListFormatter::{as_list_formatter}

///|
pub impl @JavaLang.IsObject for ListFormatter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ListFormatter with @JavaLang.IsObject::{as_object}

///|
let m_list_formatter__format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ListFormatter", b"format", b"(Ljava/util/Collection;)Ljava/lang/String;",
  false,
)

///|
/// signature: (Ljava/util/Collection<*>;)Ljava/lang/String;
/// Docs: <https://developer.android.com/reference/android/icu/text/ListFormatter#format(java.util.Collection)>
pub fn[T : @JavaUtil.IsCollection] ListFormatter::format(
  self : ListFormatter,
  items : T,
) -> String? {
  let value = m_list_formatter__format.invoke_string_obj(
    self.0,
    items.as_collection().as_jobject(),
  )
  value
}

///|
let m_list_formatter__format_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ListFormatter", b"format", b"([Ljava/lang/Object;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/ListFormatter#format(java.lang.Object[])>
pub fn ListFormatter::format_array_object(
  self : ListFormatter,
  items : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> String? {
  let value = m_list_formatter__format_array_object.invoke_string_obj(
    self.0,
    items.as_jobject(),
  )
  value
}

///|
let m_list_formatter__format_to_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ListFormatter", b"formatToValue", b"(Ljava/util/Collection;)Landroid/icu/text/ListFormatter$FormattedList;",
  false,
)

///|
/// signature: (Ljava/util/Collection<*>;)Landroid/icu/text/ListFormatter$FormattedList;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ListFormatter#formatToValue(java.util.Collection)>
pub fn[T : @JavaUtil.IsCollection] ListFormatter::format_to_value(
  self : ListFormatter,
  items : T,
) -> ListFormatter_FormattedList? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_list_formatter__format_to_value.invoke_obj_obj(
    self.0,
    items.as_collection().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ListFormatter_FormattedList::from_jobject(obj))
  }
}

///|
pub fn ListFormatter::format_to_value_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_list_formatter__format_to_value_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ListFormatter", b"formatToValue", b"([Ljava/lang/Object;)Landroid/icu/text/ListFormatter$FormattedList;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ListFormatter#formatToValue(java.lang.Object[])>
pub fn ListFormatter::format_to_value_array_object(
  self : ListFormatter,
  items : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> ListFormatter_FormattedList? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_list_formatter__format_to_value_array_object.invoke_obj_obj(
    self.0,
    items.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ListFormatter_FormattedList::from_jobject(obj))
  }
}

///|
pub fn ListFormatter::format_to_value_array_object_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_list_formatter__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ListFormatter", b"getInstance", b"(Landroid/icu/util/ULocale;)Landroid/icu/text/ListFormatter;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/ListFormatter#getInstance(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] ListFormatter::get_instance(
  locale : T,
) -> ListFormatter? {
  let value = m_list_formatter__get_instance.invoke_static_obj_obj(
    locale.as_u_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ListFormatter::from_jobject(obj))
  }
}

///|
let m_list_formatter__get_instance_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ListFormatter", b"getInstance", b"(Ljava/util/Locale;)Landroid/icu/text/ListFormatter;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/ListFormatter#getInstance(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] ListFormatter::get_instance_locale(
  locale : T,
) -> ListFormatter? {
  let value = m_list_formatter__get_instance_locale.invoke_static_obj_obj(
    locale.as_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ListFormatter::from_jobject(obj))
  }
}

///|
let m_list_formatter__get_instance_locale_type_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ListFormatter", b"getInstance", b"(Ljava/util/Locale;Landroid/icu/text/ListFormatter$Type;Landroid/icu/text/ListFormatter$Width;)Landroid/icu/text/ListFormatter;",
  true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ListFormatter#getInstance(java.util.Locale,%20android.icu.text.ListFormatter.Type,%20android.icu.text.ListFormatter.Width)>
pub fn[
  T0 : @JavaUtil.IsLocale,
  T1 : IsListFormatter_Type,
  T2 : IsListFormatter_Width,
] ListFormatter::get_instance_locale_type_width(
  locale : T0,
  type_ : T1,
  width : T2,
) -> ListFormatter? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_list_formatter__get_instance_locale_type_width.borrow_args(3)
  let held0 = locale.as_locale().as_jobject()
  args.set_obj(0, held0)
  let held1 = type_.as_list_formatter_type().as_jobject()
  args.set_obj(1, held1)
  let held2 = width.as_list_formatter_width().as_jobject()
  args.set_obj(2, held2)
  let value = m_list_formatter__get_instance_locale_type_width.invoke_static_obj(
    args,
  )
  m_list_formatter__get_instance_locale_type_width.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(ListFormatter::from_jobject(obj))
  }
}

///|
pub fn ListFormatter::get_instance_locale_type_width_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_list_formatter__get_instance_type_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ListFormatter", b"getInstance", b"(Landroid/icu/util/ULocale;Landroid/icu/text/ListFormatter$Type;Landroid/icu/text/ListFormatter$Width;)Landroid/icu/text/ListFormatter;",
  true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ListFormatter#getInstance(android.icu.util.ULocale,%20android.icu.text.ListFormatter.Type,%20android.icu.text.ListFormatter.Width)>
pub fn[
  T0 : @AndroidIcuUtil.IsULocale,
  T1 : IsListFormatter_Type,
  T2 : IsListFormatter_Width,
] ListFormatter::get_instance_type_width(
  locale : T0,
  type_ : T1,
  width : T2,
) -> ListFormatter? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_list_formatter__get_instance_type_width.borrow_args(3)
  let held0 = locale.as_u_locale().as_jobject()
  args.set_obj(0, held0)
  let held1 = type_.as_list_formatter_type().as_jobject()
  args.set_obj(1, held1)
  let held2 = width.as_list_formatter_width().as_jobject()
  args.set_obj(2, held2)
  let value = m_list_formatter__get_instance_type_width.invoke_static_obj(args)
  m_list_formatter__get_instance_type_width.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(ListFormatter::from_jobject(obj))
  }
}

///|
pub fn ListFormatter::get_instance_type_width_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_list_formatter__get_pattern_for_num_items : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ListFormatter", b"getPatternForNumItems", b"(I)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/ListFormatter#getPatternForNumItems(int)>
pub fn ListFormatter::get_pattern_for_num_items(
  self : ListFormatter,
  count : Int32,
) -> String? {
  let value = m_list_formatter__get_pattern_for_num_items.invoke_string_i32(
    self.0,
    count,
  )
  value
}

///|
let m_list_formatter__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ListFormatter", b"getInstance", b"()Landroid/icu/text/ListFormatter;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/ListFormatter#getInstance()>
pub fn ListFormatter::instance() -> ListFormatter? {
  let value = m_list_formatter__instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(ListFormatter::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ListFormatter::cast(
  obj : T,
) -> ListFormatter? {
  @JniRuntime.cast(obj.as_jobject())
}
