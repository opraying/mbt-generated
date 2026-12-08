///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator>
/// java: android.icu.text.Transliterator
pub struct Transliterator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Transliterator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Transliterator with fn from_jobject(obj) {
  Transliterator(obj)
}

///|
pub impl @JniRuntime.JavaObject for Transliterator with fn static_class_name() {
  Some(b"android/icu/text/Transliterator")
}

///|
pub impl Eq for Transliterator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Transliterator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Transliterator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Transliterator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Transliterator with Eq::{equal, not_equal}

///|
pub extend Transliterator with Hash::{hash_combine, hash}

///|
pub extend Transliterator with Show::{output, to_string}

///|
pub impl @debug.Debug for Transliterator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Transliterator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Transliterator with @debug.Debug::{to_repr}

///|
pub(open) trait IsTransliterator {
  fn as_transliterator(Self) -> Transliterator
}

///|
pub impl IsTransliterator for Transliterator with fn as_transliterator(self) {
  self
}

///|
pub extend Transliterator with IsTransliterator::{as_transliterator}

///|
pub impl @JavaLang.IsObject for Transliterator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Transliterator with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator#FORWARD>
pub const Transliterator_FORWARD : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator#REVERSE>
pub const Transliterator_REVERSE : Int32 = 1

///|
let m_transliterator__available_i_ds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Transliterator", b"getAvailableIDs", b"()Ljava/util/Enumeration;",
  true,
)

///|
/// signature: ()Ljava/util/Enumeration<Ljava/lang/String;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator#getAvailableIDs()>
pub fn Transliterator::available_i_ds() -> @JavaUtil.Enumeration[
  @JavaLang.JString,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_transliterator__available_i_ds.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Enumeration::from_jobject(obj))
  }
}

///|
pub fn Transliterator::available_i_ds_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_transliterator__available_sources : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Transliterator", b"getAvailableSources", b"()Ljava/util/Enumeration;",
  true,
)

///|
/// signature: ()Ljava/util/Enumeration<Ljava/lang/String;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator#getAvailableSources()>
pub fn Transliterator::available_sources() -> @JavaUtil.Enumeration[
  @JavaLang.JString,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_transliterator__available_sources.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Enumeration::from_jobject(obj))
  }
}

///|
pub fn Transliterator::available_sources_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_transliterator__create_from_rules : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Transliterator", b"createFromRules", b"(Ljava/lang/String;Ljava/lang/String;I)Landroid/icu/text/Transliterator;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator#createFromRules(java.lang.String,%20java.lang.String,%20int)>
pub fn Transliterator::create_from_rules(
  id : String,
  rules : String,
  dir : Int32,
) -> Transliterator? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_transliterator__create_from_rules.borrow_args(3)
  args.set_string(0, id)
  args.set_string(1, rules)
  args.set_i32(2, dir)
  let value = m_transliterator__create_from_rules.invoke_static_obj(args)
  args.drop_locals()
  m_transliterator__create_from_rules.release_args()
  match value {
    None => None
    Some(obj) => Some(Transliterator::from_jobject(obj))
  }
}

///|
pub fn Transliterator::create_from_rules_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_transliterator__elements : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Transliterator", b"getElements", b"()[Landroid/icu/text/Transliterator;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator#getElements()>
pub fn Transliterator::elements(
  self : Transliterator,
) -> @JniRuntime.JObjectArray[Transliterator]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_transliterator__elements.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn Transliterator::elements_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_transliterator__filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Transliterator", b"getFilter", b"()Landroid/icu/text/UnicodeFilter;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator#getFilter()>
pub fn Transliterator::filter(
  self : Transliterator,
) -> UnicodeFilter? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_transliterator__filter.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(UnicodeFilter::from_jobject(obj))
  }
}

///|
pub fn Transliterator::filter_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_transliterator__filtered_transliterate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Transliterator", b"filteredTransliterate", b"(Landroid/icu/text/Replaceable;Landroid/icu/text/Transliterator$Position;Z)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator#filteredTransliterate(android.icu.text.Replaceable,%20android.icu.text.Transliterator.Position,%20boolean)>
pub fn[T0 : IsReplaceable, T1 : IsTransliterator_Position] Transliterator::filtered_transliterate(
  self : Transliterator,
  text : T0,
  index : T1,
  incremental : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_transliterator__filtered_transliterate.borrow_args(3)
  let held0 = text.as_replaceable().as_jobject()
  args.set_obj(0, held0)
  let held1 = index.as_transliterator_position().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, incremental)
  m_transliterator__filtered_transliterate.invoke_void(self.0, args)
  m_transliterator__filtered_transliterate.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn Transliterator::filtered_transliterate_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_transliterator__finish_transliteration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Transliterator", b"finishTransliteration", b"(Landroid/icu/text/Replaceable;Landroid/icu/text/Transliterator$Position;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator#finishTransliteration(android.icu.text.Replaceable,%20android.icu.text.Transliterator.Position)>
pub fn[T0 : IsReplaceable, T1 : IsTransliterator_Position] Transliterator::finish_transliteration(
  self : Transliterator,
  text : T0,
  index : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_transliterator__finish_transliteration.invoke_void_obj_obj(
    self.0,
    text.as_replaceable().as_jobject(),
    index.as_transliterator_position().as_jobject(),
  )
}

///|
pub fn Transliterator::finish_transliteration_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_transliterator__get_available_targets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Transliterator", b"getAvailableTargets", b"(Ljava/lang/String;)Ljava/util/Enumeration;",
  true,
)

///|
/// signature: (Ljava/lang/String;)Ljava/util/Enumeration<Ljava/lang/String;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator#getAvailableTargets(java.lang.String)>
pub fn Transliterator::get_available_targets(
  source : String,
) -> @JavaUtil.Enumeration[@JavaLang.JString]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_transliterator__get_available_targets.borrow_args(1)
  args.set_string(0, source)
  let value = m_transliterator__get_available_targets.invoke_static_obj(args)
  args.drop_locals()
  m_transliterator__get_available_targets.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Enumeration::from_jobject(obj))
  }
}

///|
pub fn Transliterator::get_available_targets_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_transliterator__get_available_variants : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Transliterator", b"getAvailableVariants", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Enumeration;",
  true,
)

///|
/// signature: (Ljava/lang/String;Ljava/lang/String;)Ljava/util/Enumeration<Ljava/lang/String;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator#getAvailableVariants(java.lang.String,%20java.lang.String)>
pub fn Transliterator::get_available_variants(
  source : String,
  target : String,
) -> @JavaUtil.Enumeration[@JavaLang.JString]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_transliterator__get_available_variants.borrow_args(2)
  args.set_string(0, source)
  args.set_string(1, target)
  let value = m_transliterator__get_available_variants.invoke_static_obj(args)
  args.drop_locals()
  m_transliterator__get_available_variants.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Enumeration::from_jobject(obj))
  }
}

///|
pub fn Transliterator::get_available_variants_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_transliterator__get_display_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Transliterator", b"getDisplayName", b"(Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator#getDisplayName(java.lang.String)>
pub fn Transliterator::get_display_name(
  id : String,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_transliterator__get_display_name.borrow_args(1)
  args.set_string(0, id)
  let value = m_transliterator__get_display_name.invoke_static_string(args)
  args.drop_locals()
  m_transliterator__get_display_name.release_args()
  value
}

///|
pub fn Transliterator::get_display_name_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_transliterator__get_display_name_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Transliterator", b"getDisplayName", b"(Ljava/lang/String;Ljava/util/Locale;)Ljava/lang/String;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator#getDisplayName(java.lang.String,%20java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] Transliterator::get_display_name_locale(
  id : String,
  in_locale : T,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_transliterator__get_display_name_locale.borrow_args(2)
  args.set_string(0, id)
  let held1 = in_locale.as_locale().as_jobject()
  args.set_obj(1, held1)
  let value = m_transliterator__get_display_name_locale.invoke_static_string(
    args,
  )
  args.drop_locals()
  m_transliterator__get_display_name_locale.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn Transliterator::get_display_name_locale_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_transliterator__get_display_name_u_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Transliterator", b"getDisplayName", b"(Ljava/lang/String;Landroid/icu/util/ULocale;)Ljava/lang/String;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator#getDisplayName(java.lang.String,%20android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] Transliterator::get_display_name_u_locale(
  id : String,
  in_locale : T,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_transliterator__get_display_name_u_locale.borrow_args(2)
  args.set_string(0, id)
  let held1 = in_locale.as_u_locale().as_jobject()
  args.set_obj(1, held1)
  let value = m_transliterator__get_display_name_u_locale.invoke_static_string(
    args,
  )
  args.drop_locals()
  m_transliterator__get_display_name_u_locale.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn Transliterator::get_display_name_u_locale_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_transliterator__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Transliterator", b"getInstance", b"(Ljava/lang/String;)Landroid/icu/text/Transliterator;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator#getInstance(java.lang.String)>
pub fn Transliterator::get_instance(
  id : String,
) -> Transliterator? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_transliterator__get_instance.borrow_args(1)
  args.set_string(0, id)
  let value = m_transliterator__get_instance.invoke_static_obj(args)
  args.drop_locals()
  m_transliterator__get_instance.release_args()
  match value {
    None => None
    Some(obj) => Some(Transliterator::from_jobject(obj))
  }
}

///|
pub fn Transliterator::get_instance_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_transliterator__get_instance_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Transliterator", b"getInstance", b"(Ljava/lang/String;I)Landroid/icu/text/Transliterator;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator#getInstance(java.lang.String,%20int)>
pub fn Transliterator::get_instance_int(
  id : String,
  dir : Int32,
) -> Transliterator? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_transliterator__get_instance_int.borrow_args(2)
  args.set_string(0, id)
  args.set_i32(1, dir)
  let value = m_transliterator__get_instance_int.invoke_static_obj(args)
  args.drop_locals()
  m_transliterator__get_instance_int.release_args()
  match value {
    None => None
    Some(obj) => Some(Transliterator::from_jobject(obj))
  }
}

///|
pub fn Transliterator::get_instance_int_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_transliterator__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Transliterator", b"getID", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator#getID()>
pub fn Transliterator::id(
  self : Transliterator,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_transliterator__id.invoke_string_0(self.0)
  value
}

///|
pub fn Transliterator::id_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_transliterator__inverse : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Transliterator", b"getInverse", b"()Landroid/icu/text/Transliterator;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator#getInverse()>
pub fn Transliterator::inverse(
  self : Transliterator,
) -> Transliterator? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_transliterator__inverse.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Transliterator::from_jobject(obj))
  }
}

///|
pub fn Transliterator::inverse_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_transliterator__maximum_context_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Transliterator", b"getMaximumContextLength", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator#getMaximumContextLength()>
pub fn Transliterator::maximum_context_length(
  self : Transliterator,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_transliterator__maximum_context_length.invoke_i32_0(self.0)
  value
}

///|
pub fn Transliterator::maximum_context_length_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_transliterator__set_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Transliterator", b"setFilter", b"(Landroid/icu/text/UnicodeFilter;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator#setFilter(android.icu.text.UnicodeFilter)>
pub fn[T : IsUnicodeFilter] Transliterator::set_filter(
  self : Transliterator,
  filter : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_transliterator__set_filter.invoke_void_obj(
    self.0,
    filter.as_unicode_filter().as_jobject(),
  )
}

///|
pub fn Transliterator::set_filter_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_transliterator__source_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Transliterator", b"getSourceSet", b"()Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator#getSourceSet()>
pub fn Transliterator::source_set(
  self : Transliterator,
) -> UnicodeSet? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_transliterator__source_set.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
pub fn Transliterator::source_set_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_transliterator__target_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Transliterator", b"getTargetSet", b"()Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator#getTargetSet()>
pub fn Transliterator::target_set(
  self : Transliterator,
) -> UnicodeSet? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_transliterator__target_set.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
pub fn Transliterator::target_set_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_transliterator__to_rules : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Transliterator", b"toRules", b"(Z)Ljava/lang/String;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator#toRules(boolean)>
pub fn Transliterator::to_rules(
  self : Transliterator,
  escape_unprintable : Bool,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_transliterator__to_rules.borrow_args(1)
  args.set_bool(0, escape_unprintable)
  let value = m_transliterator__to_rules.invoke_string(self.0, args)
  m_transliterator__to_rules.release_args()
  value
}

///|
pub fn Transliterator::to_rules_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_transliterator__transliterate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Transliterator", b"transliterate", b"(Landroid/icu/text/Replaceable;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator#transliterate(android.icu.text.Replaceable)>
pub fn[T : IsReplaceable] Transliterator::transliterate(
  self : Transliterator,
  text : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_transliterator__transliterate.invoke_void_obj(
    self.0,
    text.as_replaceable().as_jobject(),
  )
}

///|
pub fn Transliterator::transliterate_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_transliterator__transliterate_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Transliterator", b"transliterate", b"(Landroid/icu/text/Replaceable;II)I",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator#transliterate(android.icu.text.Replaceable,%20int,%20int)>
pub fn[T : IsReplaceable] Transliterator::transliterate_int_int(
  self : Transliterator,
  text : T,
  start : Int32,
  limit : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_transliterator__transliterate_int_int.borrow_args(3)
  let held0 = text.as_replaceable().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, limit)
  let value = m_transliterator__transliterate_int_int.invoke_i32(self.0, args)
  m_transliterator__transliterate_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn Transliterator::transliterate_int_int_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_transliterator__transliterate_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Transliterator", b"transliterate", b"(Landroid/icu/text/Replaceable;Landroid/icu/text/Transliterator$Position;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator#transliterate(android.icu.text.Replaceable,%20android.icu.text.Transliterator.Position)>
pub fn[T0 : IsReplaceable, T1 : IsTransliterator_Position] Transliterator::transliterate_position(
  self : Transliterator,
  text : T0,
  index : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_transliterator__transliterate_position.invoke_void_obj_obj(
    self.0,
    text.as_replaceable().as_jobject(),
    index.as_transliterator_position().as_jobject(),
  )
}

///|
pub fn Transliterator::transliterate_position_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_transliterator__transliterate_position_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Transliterator", b"transliterate", b"(Landroid/icu/text/Replaceable;Landroid/icu/text/Transliterator$Position;I)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator#transliterate(android.icu.text.Replaceable,%20android.icu.text.Transliterator.Position,%20int)>
pub fn[T0 : IsReplaceable, T1 : IsTransliterator_Position] Transliterator::transliterate_position_int(
  self : Transliterator,
  text : T0,
  index : T1,
  insertion : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_transliterator__transliterate_position_int.borrow_args(3)
  let held0 = text.as_replaceable().as_jobject()
  args.set_obj(0, held0)
  let held1 = index.as_transliterator_position().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, insertion)
  m_transliterator__transliterate_position_int.invoke_void(self.0, args)
  m_transliterator__transliterate_position_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn Transliterator::transliterate_position_int_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_transliterator__transliterate_position_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Transliterator", b"transliterate", b"(Landroid/icu/text/Replaceable;Landroid/icu/text/Transliterator$Position;Ljava/lang/String;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator#transliterate(android.icu.text.Replaceable,%20android.icu.text.Transliterator.Position,%20java.lang.String)>
pub fn[T0 : IsReplaceable, T1 : IsTransliterator_Position] Transliterator::transliterate_position_string(
  self : Transliterator,
  text : T0,
  index : T1,
  insertion : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_transliterator__transliterate_position_string.borrow_args(3)
  let held0 = text.as_replaceable().as_jobject()
  args.set_obj(0, held0)
  let held1 = index.as_transliterator_position().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, insertion)
  m_transliterator__transliterate_position_string.invoke_void(self.0, args)
  args.drop_locals()
  m_transliterator__transliterate_position_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn Transliterator::transliterate_position_string_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_transliterator__transliterate_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Transliterator", b"transliterate", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator#transliterate(java.lang.String)>
pub fn Transliterator::transliterate_string(
  self : Transliterator,
  text : String,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_transliterator__transliterate_string.borrow_args(1)
  args.set_string(0, text)
  let value = m_transliterator__transliterate_string.invoke_string(self.0, args)
  args.drop_locals()
  m_transliterator__transliterate_string.release_args()
  value
}

///|
pub fn Transliterator::transliterate_string_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] Transliterator::cast(
  obj : T,
) -> Transliterator? {
  @JniRuntime.cast(obj.as_jobject())
}
