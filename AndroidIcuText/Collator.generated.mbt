///|
/// signature: Ljava/lang/Object;Ljava/util/Comparator<Ljava/lang/Object;>;Landroid/icu/util/Freezable<Landroid/icu/text/Collator;>;Ljava/lang/Cloneable;
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator>
/// java: android.icu.text.Collator
pub struct Collator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Collator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Collator with fn from_jobject(obj) {
  Collator(obj)
}

///|
pub impl @JniRuntime.JavaObject for Collator with fn static_class_name() {
  Some(b"android/icu/text/Collator")
}

///|
pub impl Eq for Collator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Collator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Collator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Collator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Collator with Eq::{equal, not_equal}

///|
pub extend Collator with Hash::{hash_combine, hash}

///|
pub extend Collator with Show::{output, to_string}

///|
pub impl @debug.Debug for Collator with fn to_repr(self) {
  @debug.Repr::opaque_("Collator", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Collator with @debug.Debug::{to_repr}

///|
pub(open) trait IsCollator {
  fn as_collator(Self) -> Collator
}

///|
pub impl IsCollator for Collator with fn as_collator(self) {
  self
}

///|
pub extend Collator with IsCollator::{as_collator}

///|
pub impl @AndroidIcuUtil.IsFreezable for Collator with fn as_freezable(self) {
  @AndroidIcuUtil.Freezable::from_jobject(self.0)
}

///|
pub extend Collator with @AndroidIcuUtil.IsFreezable::{as_freezable}

///|
pub impl @JavaLang.IsCloneable for Collator with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend Collator with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for Collator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Collator with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaUtil.IsComparator for Collator with fn as_comparator(self) {
  @JavaUtil.Comparator::from_jobject(self.0)
}

///|
pub extend Collator with @JavaUtil.IsComparator::{as_comparator}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#CANONICAL_DECOMPOSITION>
pub const Collator_CANONICAL_DECOMPOSITION : Int32 = 17

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#FULL_DECOMPOSITION>
pub const Collator_FULL_DECOMPOSITION : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#IDENTICAL>
pub const Collator_IDENTICAL : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#NO_DECOMPOSITION>
pub const Collator_NO_DECOMPOSITION : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#PRIMARY>
pub const Collator_PRIMARY : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#QUATERNARY>
pub const Collator_QUATERNARY : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#SECONDARY>
pub const Collator_SECONDARY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#TERTIARY>
pub const Collator_TERTIARY : Int32 = 2

///|
let m_collator__available_locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"getAvailableLocales", b"()[Ljava/util/Locale;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#getAvailableLocales()>
pub fn Collator::available_locales() -> @JniRuntime.JObjectArray[
  @JavaUtil.Locale,
]? {
  let value = m_collator__available_locales.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_collator__available_u_locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"getAvailableULocales", b"()[Landroid/icu/util/ULocale;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#getAvailableULocales()>
pub fn Collator::available_u_locales() -> @JniRuntime.JObjectArray[
  @AndroidIcuUtil.ULocale,
]? {
  let value = m_collator__available_u_locales.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_collator__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#clone()>
pub fn Collator::clone(
  self : Collator,
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  let value = m_collator__clone.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_collator__clone_as_thawed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"cloneAsThawed", b"()Landroid/icu/text/Collator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#cloneAsThawed()>
pub fn Collator::clone_as_thawed(self : Collator) -> Collator? {
  let value = m_collator__clone_as_thawed.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Collator::from_jobject(obj))
  }
}

///|
let m_collator__compare : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"compare", b"(Ljava/lang/Object;Ljava/lang/Object;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#compare(java.lang.Object,%20java.lang.Object)>
pub fn[T0 : @JavaLang.IsObject, T1 : @JavaLang.IsObject] Collator::compare(
  self : Collator,
  source : T0,
  target : T1,
) -> Int32 {
  let args = m_collator__compare.borrow_args(2)
  let held0 = source.as_object().as_jobject()
  args.set_obj(0, held0)
  let held1 = target.as_object().as_jobject()
  args.set_obj(1, held1)
  let value = m_collator__compare.invoke_i32(self.0, args)
  m_collator__compare.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_collator__compare_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"compare", b"(Ljava/lang/String;Ljava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#compare(java.lang.String,%20java.lang.String)>
pub fn Collator::compare_string_string(
  self : Collator,
  word : String,
  letter : String,
) -> Int32 {
  let args = m_collator__compare_string_string.borrow_args(2)
  args.set_string(0, word)
  args.set_string(1, letter)
  let value = m_collator__compare_string_string.invoke_i32(self.0, args)
  args.drop_locals()
  m_collator__compare_string_string.release_args()
  value
}

///|
let m_collator__decomposition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"getDecomposition", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#getDecomposition()>
pub fn Collator::decomposition(self : Collator) -> Int32 {
  let value = m_collator__decomposition.invoke_i32_0(self.0)
  value
}

///|
let m_collator__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Collator::equals(
  self : Collator,
  obj : T,
) -> Bool {
  let value = m_collator__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_collator__equals_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"equals", b"(Ljava/lang/String;Ljava/lang/String;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#equals(java.lang.String,%20java.lang.String)>
pub fn Collator::equals_string_string(
  self : Collator,
  source : String,
  target : String,
) -> Bool {
  let args = m_collator__equals_string_string.borrow_args(2)
  args.set_string(0, source)
  args.set_string(1, target)
  let value = m_collator__equals_string_string.invoke_bool(self.0, args)
  args.drop_locals()
  m_collator__equals_string_string.release_args()
  value
}

///|
let m_collator__freeze : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"freeze", b"()Landroid/icu/text/Collator;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#freeze()>
pub fn Collator::freeze(self : Collator) -> Collator? {
  let value = m_collator__freeze.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Collator::from_jobject(obj))
  }
}

///|
let m_collator__get_collation_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"getCollationKey", b"(Ljava/lang/String;)Landroid/icu/text/CollationKey;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#getCollationKey(java.lang.String)>
pub fn Collator::get_collation_key(
  self : Collator,
  arg0 : String,
) -> CollationKey? {
  let args = m_collator__get_collation_key.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_collator__get_collation_key.invoke_obj(self.0, args)
  args.drop_locals()
  m_collator__get_collation_key.release_args()
  match value {
    None => None
    Some(obj) => Some(CollationKey::from_jobject(obj))
  }
}

///|
let m_collator__get_display_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"getDisplayName", b"(Landroid/icu/util/ULocale;)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#getDisplayName(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] Collator::get_display_name(
  object_locale : T,
) -> String? {
  let value = m_collator__get_display_name.invoke_static_string_obj(
    object_locale.as_u_locale().as_jobject(),
  )
  value
}

///|
let m_collator__get_display_name_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"getDisplayName", b"(Ljava/util/Locale;)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#getDisplayName(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] Collator::get_display_name_locale(
  object_locale : T,
) -> String? {
  let value = m_collator__get_display_name_locale.invoke_static_string_obj(
    object_locale.as_locale().as_jobject(),
  )
  value
}

///|
let m_collator__get_display_name_locale_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"getDisplayName", b"(Ljava/util/Locale;Ljava/util/Locale;)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#getDisplayName(java.util.Locale,%20java.util.Locale)>
pub fn[T0 : @JavaUtil.IsLocale, T1 : @JavaUtil.IsLocale] Collator::get_display_name_locale_locale(
  object_locale : T0,
  display_locale : T1,
) -> String? {
  let args = m_collator__get_display_name_locale_locale.borrow_args(2)
  let held0 = object_locale.as_locale().as_jobject()
  args.set_obj(0, held0)
  let held1 = display_locale.as_locale().as_jobject()
  args.set_obj(1, held1)
  let value = m_collator__get_display_name_locale_locale.invoke_static_string(
    args,
  )
  m_collator__get_display_name_locale_locale.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_collator__get_display_name_u_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"getDisplayName", b"(Landroid/icu/util/ULocale;Landroid/icu/util/ULocale;)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#getDisplayName(android.icu.util.ULocale,%20android.icu.util.ULocale)>
pub fn[T0 : @AndroidIcuUtil.IsULocale, T1 : @AndroidIcuUtil.IsULocale] Collator::get_display_name_u_locale(
  object_locale : T0,
  display_locale : T1,
) -> String? {
  let args = m_collator__get_display_name_u_locale.borrow_args(2)
  let held0 = object_locale.as_u_locale().as_jobject()
  args.set_obj(0, held0)
  let held1 = display_locale.as_u_locale().as_jobject()
  args.set_obj(1, held1)
  let value = m_collator__get_display_name_u_locale.invoke_static_string(args)
  m_collator__get_display_name_u_locale.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_collator__get_equivalent_reorder_codes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"getEquivalentReorderCodes", b"(I)[I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#getEquivalentReorderCodes(int)>
pub fn Collator::get_equivalent_reorder_codes(
  reorder_code : Int32,
) -> @JniRuntime.JIntArray? {
  let value = m_collator__get_equivalent_reorder_codes.invoke_static_obj_i32(
    reorder_code,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let m_collator__get_functional_equivalent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"getFunctionalEquivalent", b"(Ljava/lang/String;Landroid/icu/util/ULocale;)Landroid/icu/util/ULocale;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#getFunctionalEquivalent(java.lang.String,%20android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] Collator::get_functional_equivalent(
  keyword : String,
  loc_id : T,
) -> @AndroidIcuUtil.ULocale? {
  let args = m_collator__get_functional_equivalent.borrow_args(2)
  args.set_string(0, keyword)
  let held1 = loc_id.as_u_locale().as_jobject()
  args.set_obj(1, held1)
  let value = m_collator__get_functional_equivalent.invoke_static_obj(args)
  args.drop_locals()
  m_collator__get_functional_equivalent.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidIcuUtil.ULocale::from_jobject(obj))
  }
}

///|
let m_collator__get_functional_equivalent_array_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"getFunctionalEquivalent", b"(Ljava/lang/String;Landroid/icu/util/ULocale;[Z)Landroid/icu/util/ULocale;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#getFunctionalEquivalent(java.lang.String,%20android.icu.util.ULocale,%20boolean[])>
pub fn[T : @AndroidIcuUtil.IsULocale] Collator::get_functional_equivalent_array_bool(
  keyword : String,
  loc_id : T,
  is_available : @JniRuntime.JBooleanArray,
) -> @AndroidIcuUtil.ULocale? {
  let args = m_collator__get_functional_equivalent_array_bool.borrow_args(3)
  args.set_string(0, keyword)
  let held1 = loc_id.as_u_locale().as_jobject()
  args.set_obj(1, held1)
  let held2 = is_available.as_jobject()
  args.set_obj(2, held2)
  let value = m_collator__get_functional_equivalent_array_bool.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_collator__get_functional_equivalent_array_bool.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidIcuUtil.ULocale::from_jobject(obj))
  }
}

///|
let m_collator__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"getInstance", b"(Landroid/icu/util/ULocale;)Landroid/icu/text/Collator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#getInstance(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] Collator::get_instance(
  locale : T,
) -> Collator? {
  let value = m_collator__get_instance.invoke_static_obj_obj(
    locale.as_u_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Collator::from_jobject(obj))
  }
}

///|
let m_collator__get_instance_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"getInstance", b"(Ljava/util/Locale;)Landroid/icu/text/Collator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#getInstance(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] Collator::get_instance_locale(
  locale : T,
) -> Collator? {
  let value = m_collator__get_instance_locale.invoke_static_obj_obj(
    locale.as_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Collator::from_jobject(obj))
  }
}

///|
let m_collator__get_keyword_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"getKeywordValues", b"(Ljava/lang/String;)[Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#getKeywordValues(java.lang.String)>
pub fn Collator::get_keyword_values(
  keyword : String,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let args = m_collator__get_keyword_values.borrow_args(1)
  args.set_string(0, keyword)
  let value = m_collator__get_keyword_values.invoke_static_obj(args)
  args.drop_locals()
  m_collator__get_keyword_values.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_collator__get_keyword_values_for_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"getKeywordValuesForLocale", b"(Ljava/lang/String;Landroid/icu/util/ULocale;Z)[Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#getKeywordValuesForLocale(java.lang.String,%20android.icu.util.ULocale,%20boolean)>
pub fn[T : @AndroidIcuUtil.IsULocale] Collator::get_keyword_values_for_locale(
  key : String,
  locale : T,
  commonly_used : Bool,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let args = m_collator__get_keyword_values_for_locale.borrow_args(3)
  args.set_string(0, key)
  let held1 = locale.as_u_locale().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, commonly_used)
  let value = m_collator__get_keyword_values_for_locale.invoke_static_obj(args)
  args.drop_locals()
  m_collator__get_keyword_values_for_locale.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_collator__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#hashCode()>
pub fn Collator::hash_code(self : Collator) -> Int32 {
  let value = m_collator__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_collator__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"getInstance", b"()Landroid/icu/text/Collator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#getInstance()>
pub fn Collator::instance() -> Collator? {
  let value = m_collator__instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(Collator::from_jobject(obj))
  }
}

///|
let m_collator__is_frozen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"isFrozen", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#isFrozen()>
pub fn Collator::is_frozen(self : Collator) -> Bool {
  let value = m_collator__is_frozen.invoke_bool_0(self.0)
  value
}

///|
let m_collator__keywords : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"getKeywords", b"()[Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#getKeywords()>
pub fn Collator::keywords() -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_collator__keywords.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_collator__max_variable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"getMaxVariable", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#getMaxVariable()>
pub fn Collator::max_variable(self : Collator) -> Int32 {
  let value = m_collator__max_variable.invoke_i32_0(self.0)
  value
}

///|
let m_collator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#Collator()>
pub fn Collator::new() -> Collator {
  let made = m_collator__new.invoke_new_0()
  match made {
    Some(obj) => Collator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Collator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_collator__reorder_codes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"getReorderCodes", b"()[I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#getReorderCodes()>
pub fn Collator::reorder_codes(self : Collator) -> @JniRuntime.JIntArray? {
  let value = m_collator__reorder_codes.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let m_collator__set_decomposition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"setDecomposition", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#setDecomposition(int)>
pub fn Collator::set_decomposition(
  self : Collator,
  decomposition : Int32,
) -> Unit {
  m_collator__set_decomposition.invoke_void_i32(self.0, decomposition)
}

///|
let m_collator__set_max_variable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"setMaxVariable", b"(I)Landroid/icu/text/Collator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#setMaxVariable(int)>
pub fn Collator::set_max_variable(self : Collator, group : Int32) -> Collator? {
  let value = m_collator__set_max_variable.invoke_obj_i32(self.0, group)
  match value {
    None => None
    Some(obj) => Some(Collator::from_jobject(obj))
  }
}

///|
let m_collator__set_reorder_codes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"setReorderCodes", b"([I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#setReorderCodes(int[])>
pub fn Collator::set_reorder_codes(
  self : Collator,
  order : @JniRuntime.JIntArray,
) -> Unit {
  m_collator__set_reorder_codes.invoke_void_obj(self.0, order.as_jobject())
}

///|
let m_collator__set_strength : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"setStrength", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#setStrength(int)>
pub fn Collator::set_strength(self : Collator, new_strength : Int32) -> Unit {
  m_collator__set_strength.invoke_void_i32(self.0, new_strength)
}

///|
let m_collator__strength : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"getStrength", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#getStrength()>
pub fn Collator::strength(self : Collator) -> Int32 {
  let value = m_collator__strength.invoke_i32_0(self.0)
  value
}

///|
let m_collator__tailored_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"getTailoredSet", b"()Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#getTailoredSet()>
pub fn Collator::tailored_set(self : Collator) -> UnicodeSet? {
  let value = m_collator__tailored_set.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_collator__uca_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"getUCAVersion", b"()Landroid/icu/util/VersionInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#getUCAVersion()>
pub fn Collator::uca_version(self : Collator) -> @AndroidIcuUtil.VersionInfo? {
  let value = m_collator__uca_version.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidIcuUtil.VersionInfo::from_jobject(obj))
  }
}

///|
let m_collator__variable_top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"getVariableTop", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#getVariableTop()>
pub fn Collator::variable_top(self : Collator) -> Int32 {
  let value = m_collator__variable_top.invoke_i32_0(self.0)
  value
}

///|
let m_collator__version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Collator", b"getVersion", b"()Landroid/icu/util/VersionInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#getVersion()>
pub fn Collator::version(self : Collator) -> @AndroidIcuUtil.VersionInfo? {
  let value = m_collator__version.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidIcuUtil.VersionInfo::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Collator::cast(obj : T) -> Collator? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns a comparator that imposes the reverse ordering of this comparator.
/// signature: ()Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#reversed()>
pub fn Collator::reversed(
  self : Collator,
) -> @JavaUtil.Comparator[@JavaLang.Object]? {
  let super_ : @JavaUtil.Comparator[@JavaLang.Object] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.reversed()
}

///|
/// Returns a lexicographic-order comparator with another comparator.
/// signature: (Ljava/util/Comparator<-TT;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparing(java.util.Comparator)>
pub fn[T : @JavaUtil.IsComparator] Collator::then_comparing(
  self : Collator,
  other : T,
) -> @JavaUtil.Comparator[@JavaLang.Object]? {
  let super_ : @JavaUtil.Comparator[@JavaLang.Object] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.then_comparing(other)
}

///|
/// Returns a lexicographic-order comparator with a function that extracts a key to be compared with the given `Comparator`.
/// signature: <U:Ljava/lang/Object;>(Ljava/util/function/Function<-TT;+TU;>;Ljava/util/Comparator<-TU;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparing(java.util.function.Function,%20java.util.Comparator)>
pub fn[T0 : @JavaUtilFunction.IsFunction, T1 : @JavaUtil.IsComparator] Collator::then_comparing_function_comparator(
  self : Collator,
  key_extractor : T0,
  key_comparator : T1,
) -> @JavaUtil.Comparator[@JavaLang.Object]? {
  let super_ : @JavaUtil.Comparator[@JavaLang.Object] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.then_comparing_function_comparator(key_extractor, key_comparator)
}

///|
/// Returns a lexicographic-order comparator with a function that extracts a `Comparable` sort key.
/// signature: <U::Ljava/lang/Comparable<-TU;>;>(Ljava/util/function/Function<-TT;+TU;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparing(java.util.function.Function)>
pub fn[T : @JavaUtilFunction.IsFunction] Collator::then_comparing_function(
  self : Collator,
  key_extractor : T,
) -> @JavaUtil.Comparator[@JavaLang.Object]? {
  let super_ : @JavaUtil.Comparator[@JavaLang.Object] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.then_comparing_function(key_extractor)
}

///|
/// Returns a lexicographic-order comparator with a function that extracts an `int` sort key.
/// signature: (Ljava/util/function/ToIntFunction<-TT;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparingInt(java.util.function.ToIntFunction)>
pub fn[T : @JavaUtilFunction.IsToIntFunction] Collator::then_comparing_int(
  self : Collator,
  key_extractor : T,
) -> @JavaUtil.Comparator[@JavaLang.Object]? {
  let super_ : @JavaUtil.Comparator[@JavaLang.Object] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.then_comparing_int(key_extractor)
}

///|
/// Returns a lexicographic-order comparator with a function that extracts a `long` sort key.
/// signature: (Ljava/util/function/ToLongFunction<-TT;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparingLong(java.util.function.ToLongFunction)>
pub fn[T : @JavaUtilFunction.IsToLongFunction] Collator::then_comparing_long(
  self : Collator,
  key_extractor : T,
) -> @JavaUtil.Comparator[@JavaLang.Object]? {
  let super_ : @JavaUtil.Comparator[@JavaLang.Object] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.then_comparing_long(key_extractor)
}

///|
/// Returns a lexicographic-order comparator with a function that extracts a `double` sort key.
/// signature: (Ljava/util/function/ToDoubleFunction<-TT;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparingDouble(java.util.function.ToDoubleFunction)>
pub fn[T : @JavaUtilFunction.IsToDoubleFunction] Collator::then_comparing_double(
  self : Collator,
  key_extractor : T,
) -> @JavaUtil.Comparator[@JavaLang.Object]? {
  let super_ : @JavaUtil.Comparator[@JavaLang.Object] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.then_comparing_double(key_extractor)
}
