///|
/// A `Locale` object represents a specific geographical, political, or cultural region.
/// Docs: <https://developer.android.com/reference/java/util/Locale>
/// java: java.util.Locale
pub struct Locale(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Locale with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Locale with fn from_jobject(obj) {
  Locale(obj)
}

///|
pub impl @JniRuntime.JavaObject for Locale with fn static_class_name() {
  Some(b"java/util/Locale")
}

///|
pub impl Eq for Locale with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Locale with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Locale with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Locale with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Locale with Eq::{equal, not_equal}

///|
pub extend Locale with Hash::{hash_combine, hash}

///|
pub extend Locale with Show::{output, to_string}

///|
pub impl @debug.Debug for Locale with fn to_repr(self) {
  @debug.Repr::opaque_("Locale", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Locale with @debug.Debug::{to_repr}

///|
pub(open) trait IsLocale {
  fn as_locale(Self) -> Locale
}

///|
pub impl IsLocale for Locale with fn as_locale(self) {
  self
}

///|
pub extend Locale with IsLocale::{as_locale}

///|
pub impl @JavaIo.IsSerializable for Locale with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Locale with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsCloneable for Locale with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend Locale with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for Locale with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Locale with @JavaLang.IsObject::{as_object}

///|
let f_locale__canada : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Locale", b"CANADA", b"Ljava/util/Locale;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Locale#CANADA>
pub fn Locale::get_canada() -> Locale {
  match f_locale__canada.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Locale::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale::from_jobject(obj)
  }
}

///|
let f_locale__canada_french : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Locale", b"CANADA_FRENCH", b"Ljava/util/Locale;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Locale#CANADA_FRENCH>
pub fn Locale::get_canada_french() -> Locale {
  match f_locale__canada_french.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Locale::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale::from_jobject(obj)
  }
}

///|
let f_locale__china : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Locale", b"CHINA", b"Ljava/util/Locale;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Locale#CHINA>
pub fn Locale::get_china() -> Locale {
  match f_locale__china.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Locale::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale::from_jobject(obj)
  }
}

///|
let f_locale__chinese : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Locale", b"CHINESE", b"Ljava/util/Locale;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Locale#CHINESE>
pub fn Locale::get_chinese() -> Locale {
  match f_locale__chinese.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Locale::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale::from_jobject(obj)
  }
}

///|
let f_locale__english : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Locale", b"ENGLISH", b"Ljava/util/Locale;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Locale#ENGLISH>
pub fn Locale::get_english() -> Locale {
  match f_locale__english.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Locale::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale::from_jobject(obj)
  }
}

///|
let f_locale__france : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Locale", b"FRANCE", b"Ljava/util/Locale;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Locale#FRANCE>
pub fn Locale::get_france() -> Locale {
  match f_locale__france.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Locale::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale::from_jobject(obj)
  }
}

///|
let f_locale__french : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Locale", b"FRENCH", b"Ljava/util/Locale;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Locale#FRENCH>
pub fn Locale::get_french() -> Locale {
  match f_locale__french.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Locale::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale::from_jobject(obj)
  }
}

///|
let f_locale__german : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Locale", b"GERMAN", b"Ljava/util/Locale;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Locale#GERMAN>
pub fn Locale::get_german() -> Locale {
  match f_locale__german.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Locale::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale::from_jobject(obj)
  }
}

///|
let f_locale__germany : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Locale", b"GERMANY", b"Ljava/util/Locale;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Locale#GERMANY>
pub fn Locale::get_germany() -> Locale {
  match f_locale__germany.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Locale::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale::from_jobject(obj)
  }
}

///|
let f_locale__italian : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Locale", b"ITALIAN", b"Ljava/util/Locale;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Locale#ITALIAN>
pub fn Locale::get_italian() -> Locale {
  match f_locale__italian.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Locale::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale::from_jobject(obj)
  }
}

///|
let f_locale__italy : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Locale", b"ITALY", b"Ljava/util/Locale;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Locale#ITALY>
pub fn Locale::get_italy() -> Locale {
  match f_locale__italy.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Locale::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale::from_jobject(obj)
  }
}

///|
let f_locale__japan : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Locale", b"JAPAN", b"Ljava/util/Locale;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Locale#JAPAN>
pub fn Locale::get_japan() -> Locale {
  match f_locale__japan.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Locale::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale::from_jobject(obj)
  }
}

///|
let f_locale__japanese : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Locale", b"JAPANESE", b"Ljava/util/Locale;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Locale#JAPANESE>
pub fn Locale::get_japanese() -> Locale {
  match f_locale__japanese.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Locale::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale::from_jobject(obj)
  }
}

///|
let f_locale__korea : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Locale", b"KOREA", b"Ljava/util/Locale;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Locale#KOREA>
pub fn Locale::get_korea() -> Locale {
  match f_locale__korea.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Locale::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale::from_jobject(obj)
  }
}

///|
let f_locale__korean : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Locale", b"KOREAN", b"Ljava/util/Locale;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Locale#KOREAN>
pub fn Locale::get_korean() -> Locale {
  match f_locale__korean.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Locale::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale::from_jobject(obj)
  }
}

///|
let f_locale__prc : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Locale", b"PRC", b"Ljava/util/Locale;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Locale#PRC>
pub fn Locale::get_prc() -> Locale {
  match f_locale__prc.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Locale::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale::from_jobject(obj)
  }
}

///|
let f_locale__private_use_extension : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Locale", b"PRIVATE_USE_EXTENSION", b"C", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Locale#PRIVATE_USE_EXTENSION>
pub fn Locale::get_private_use_extension() -> UInt16 {
  f_locale__private_use_extension.get_static_char()
}

///|
let f_locale__root : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Locale", b"ROOT", b"Ljava/util/Locale;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Locale#ROOT>
pub fn Locale::get_root() -> Locale {
  match f_locale__root.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Locale::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale::from_jobject(obj)
  }
}

///|
let f_locale__simplified_chinese : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Locale", b"SIMPLIFIED_CHINESE", b"Ljava/util/Locale;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Locale#SIMPLIFIED_CHINESE>
pub fn Locale::get_simplified_chinese() -> Locale {
  match f_locale__simplified_chinese.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Locale::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale::from_jobject(obj)
  }
}

///|
let f_locale__taiwan : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Locale", b"TAIWAN", b"Ljava/util/Locale;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Locale#TAIWAN>
pub fn Locale::get_taiwan() -> Locale {
  match f_locale__taiwan.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Locale::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale::from_jobject(obj)
  }
}

///|
let f_locale__traditional_chinese : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Locale", b"TRADITIONAL_CHINESE", b"Ljava/util/Locale;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Locale#TRADITIONAL_CHINESE>
pub fn Locale::get_traditional_chinese() -> Locale {
  match f_locale__traditional_chinese.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Locale::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale::from_jobject(obj)
  }
}

///|
let f_locale__uk : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Locale", b"UK", b"Ljava/util/Locale;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Locale#UK>
pub fn Locale::get_uk() -> Locale {
  match f_locale__uk.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Locale::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale::from_jobject(obj)
  }
}

///|
let f_locale__unicode_locale_extension : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Locale", b"UNICODE_LOCALE_EXTENSION", b"C", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Locale#UNICODE_LOCALE_EXTENSION>
pub fn Locale::get_unicode_locale_extension() -> UInt16 {
  f_locale__unicode_locale_extension.get_static_char()
}

///|
let f_locale__us : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Locale", b"US", b"Ljava/util/Locale;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Locale#US>
pub fn Locale::get_us() -> Locale {
  match f_locale__us.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Locale::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale::from_jobject(obj)
  }
}

///|
let m_locale__available_locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"getAvailableLocales", b"()[Ljava/util/Locale;", true,
)

///|
/// Returns an array of all installed locales.
/// Docs: <https://developer.android.com/reference/java/util/Locale#getAvailableLocales()>
pub fn Locale::available_locales() -> @JniRuntime.JObjectArray[Locale] {
  let value = m_locale__available_locales.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_locale__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Overrides Cloneable.
/// Docs: <https://developer.android.com/reference/java/util/Locale#clone()>
pub fn Locale::clone(self : Locale) -> @JavaLang.Object {
  let value = m_locale__clone.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.Object::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.Object::from_jobject(obj)
  }
}

///|
let m_locale__country : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"getCountry", b"()Ljava/lang/String;", false,
)

///|
/// Returns the country/region code for this locale, which should either be the empty string, an uppercase ISO 3166 2-letter code, or a UN M.49 3-digit code.
/// Docs: <https://developer.android.com/reference/java/util/Locale#getCountry()>
pub fn Locale::country(self : Locale) -> String {
  let value = m_locale__country.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_locale__display_country : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"getDisplayCountry", b"()Ljava/lang/String;", false,
)

///|
/// Returns a name for the locale's country that is appropriate for display to the user.
/// Docs: <https://developer.android.com/reference/java/util/Locale#getDisplayCountry()>
pub fn Locale::display_country(self : Locale) -> String {
  let value = m_locale__display_country.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_locale__display_language : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"getDisplayLanguage", b"()Ljava/lang/String;", false,
)

///|
/// Returns a name for the locale's language that is appropriate for display to the user.
/// Docs: <https://developer.android.com/reference/java/util/Locale#getDisplayLanguage()>
pub fn Locale::display_language(self : Locale) -> String {
  let value = m_locale__display_language.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_locale__display_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"getDisplayName", b"()Ljava/lang/String;", false,
)

///|
/// Returns a name for the locale that is appropriate for display to the user.
/// Docs: <https://developer.android.com/reference/java/util/Locale#getDisplayName()>
pub fn Locale::display_name(self : Locale) -> String {
  let value = m_locale__display_name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_locale__display_script : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"getDisplayScript", b"()Ljava/lang/String;", false,
)

///|
/// Returns a name for the locale's script that is appropriate for display to the user.
/// Docs: <https://developer.android.com/reference/java/util/Locale#getDisplayScript()>
pub fn Locale::display_script(self : Locale) -> String {
  let value = m_locale__display_script.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_locale__display_variant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"getDisplayVariant", b"()Ljava/lang/String;", false,
)

///|
/// Returns a name for the locale's variant code that is appropriate for display to the user.
/// Docs: <https://developer.android.com/reference/java/util/Locale#getDisplayVariant()>
pub fn Locale::display_variant(self : Locale) -> String {
  let value = m_locale__display_variant.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_locale__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Returns true if this Locale is equal to another object.
/// Docs: <https://developer.android.com/reference/java/util/Locale#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Locale::equals(self : Locale, obj : T?) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_locale__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_locale__extension_keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"getExtensionKeys", b"()Ljava/util/Set;", false,
)

///|
/// Returns the set of extension keys associated with this locale, or the empty set if it has no extensions.
/// signature: ()Ljava/util/Set<Ljava/lang/Character;>;
/// Docs: <https://developer.android.com/reference/java/util/Locale#getExtensionKeys()>
pub fn Locale::extension_keys(self : Locale) -> Set[@JavaLang.Character] {
  let value = m_locale__extension_keys.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Set::from_jobject(obj)
  }
}

///|
let m_locale__filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"filter", b"(Ljava/util/List;Ljava/util/Collection;)Ljava/util/List;",
  true,
)

///|
/// Returns a list of matching `Locale` instances using the filtering mechanism defined in RFC 4647.
/// signature: (Ljava/util/List<Ljava/util/Locale$LanguageRange;>;Ljava/util/Collection<Ljava/util/Locale;>;)Ljava/util/List<Ljava/util/Locale;>;
/// Docs: <https://developer.android.com/reference/java/util/Locale#filter(java.util.List,%20java.util.Collection)>
pub fn[T0 : IsList, T1 : IsCollection] Locale::filter(
  priority_list : T0,
  locales : T1,
) -> List[Locale] {
  let args = m_locale__filter.borrow_args(2)
  let held0 = priority_list.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = locales.as_collection().as_jobject()
  args.set_obj(1, held1)
  let value = m_locale__filter.invoke_static_obj(args)
  m_locale__filter.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => List::from_jobject(obj)
  }
}

///|
let m_locale__filter_filtering_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"filter", b"(Ljava/util/List;Ljava/util/Collection;Ljava/util/Locale$FilteringMode;)Ljava/util/List;",
  true,
)

///|
/// Returns a list of matching `Locale` instances using the filtering mechanism defined in RFC 4647.
/// signature: (Ljava/util/List<Ljava/util/Locale$LanguageRange;>;Ljava/util/Collection<Ljava/util/Locale;>;Ljava/util/Locale$FilteringMode;)Ljava/util/List<Ljava/util/Locale;>;
/// Docs: <https://developer.android.com/reference/java/util/Locale#filter(java.util.List,%20java.util.Collection,%20java.util.Locale.FilteringMode)>
pub fn[T0 : IsList, T1 : IsCollection, T2 : IsLocale_FilteringMode] Locale::filter_filtering_mode(
  priority_list : T0,
  locales : T1,
  mode : T2,
) -> List[Locale] {
  let args = m_locale__filter_filtering_mode.borrow_args(3)
  let held0 = priority_list.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = locales.as_collection().as_jobject()
  args.set_obj(1, held1)
  let held2 = mode.as_locale_filtering_mode().as_jobject()
  args.set_obj(2, held2)
  let value = m_locale__filter_filtering_mode.invoke_static_obj(args)
  m_locale__filter_filtering_mode.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => List::from_jobject(obj)
  }
}

///|
let m_locale__filter_tags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"filterTags", b"(Ljava/util/List;Ljava/util/Collection;)Ljava/util/List;",
  true,
)

///|
/// Returns a list of matching languages tags using the basic filtering mechanism defined in RFC 4647.
/// signature: (Ljava/util/List<Ljava/util/Locale$LanguageRange;>;Ljava/util/Collection<Ljava/lang/String;>;)Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/java/util/Locale#filterTags(java.util.List,%20java.util.Collection)>
pub fn[T0 : IsList, T1 : IsCollection] Locale::filter_tags(
  priority_list : T0,
  tags : T1,
) -> List[@JavaLang.JString] {
  let args = m_locale__filter_tags.borrow_args(2)
  let held0 = priority_list.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = tags.as_collection().as_jobject()
  args.set_obj(1, held1)
  let value = m_locale__filter_tags.invoke_static_obj(args)
  m_locale__filter_tags.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => List::from_jobject(obj)
  }
}

///|
let m_locale__filter_tags_filtering_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"filterTags", b"(Ljava/util/List;Ljava/util/Collection;Ljava/util/Locale$FilteringMode;)Ljava/util/List;",
  true,
)

///|
/// Returns a list of matching languages tags using the basic filtering mechanism defined in RFC 4647.
/// signature: (Ljava/util/List<Ljava/util/Locale$LanguageRange;>;Ljava/util/Collection<Ljava/lang/String;>;Ljava/util/Locale$FilteringMode;)Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/java/util/Locale#filterTags(java.util.List,%20java.util.Collection,%20java.util.Locale.FilteringMode)>
pub fn[T0 : IsList, T1 : IsCollection, T2 : IsLocale_FilteringMode] Locale::filter_tags_filtering_mode(
  priority_list : T0,
  tags : T1,
  mode : T2,
) -> List[@JavaLang.JString] {
  let args = m_locale__filter_tags_filtering_mode.borrow_args(3)
  let held0 = priority_list.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = tags.as_collection().as_jobject()
  args.set_obj(1, held1)
  let held2 = mode.as_locale_filtering_mode().as_jobject()
  args.set_obj(2, held2)
  let value = m_locale__filter_tags_filtering_mode.invoke_static_obj(args)
  m_locale__filter_tags_filtering_mode.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => List::from_jobject(obj)
  }
}

///|
let m_locale__for_language_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"forLanguageTag", b"(Ljava/lang/String;)Ljava/util/Locale;",
  true,
)

///|
/// Returns a locale for the specified IETF BCP 47 language tag string.
/// Docs: <https://developer.android.com/reference/java/util/Locale#forLanguageTag(java.lang.String)>
pub fn Locale::for_language_tag(language_tag : String) -> Locale {
  let args = m_locale__for_language_tag.borrow_args(1)
  args.set_string(0, language_tag)
  let value = m_locale__for_language_tag.invoke_static_obj(args)
  args.drop_locals()
  m_locale__for_language_tag.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Locale::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale::from_jobject(obj)
  }
}

///|
let m_locale__get_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"getDefault", b"()Ljava/util/Locale;", true,
)

///|
/// Gets the current value of the default locale for this instance of the Java Virtual Machine.
/// Docs: <https://developer.android.com/reference/java/util/Locale#getDefault()>
pub fn Locale::get_default() -> Locale {
  let value = m_locale__get_default.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      Locale::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale::from_jobject(obj)
  }
}

///|
let m_locale__get_default_category : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"getDefault", b"(Ljava/util/Locale$Category;)Ljava/util/Locale;",
  true,
)

///|
/// Gets the current value of the default locale for the specified Category for this instance of the Java Virtual Machine.
/// Docs: <https://developer.android.com/reference/java/util/Locale#getDefault(java.util.Locale.Category)>
pub fn[T : IsLocale_Category] Locale::get_default_category(
  category : T,
) -> Locale {
  let value = m_locale__get_default_category.invoke_static_obj_obj(
    category.as_locale_category().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Locale::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale::from_jobject(obj)
  }
}

///|
let m_locale__get_display_country : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"getDisplayCountry", b"(Ljava/util/Locale;)Ljava/lang/String;",
  false,
)

///|
/// Returns the name of this locale's country, localized to `locale`.
/// Docs: <https://developer.android.com/reference/java/util/Locale#getDisplayCountry(java.util.Locale)>
pub fn[T : IsLocale] Locale::get_display_country(
  self : Locale,
  locale : T,
) -> String {
  let value = m_locale__get_display_country.invoke_string_obj(
    self.0,
    locale.as_locale().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_locale__get_display_language : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"getDisplayLanguage", b"(Ljava/util/Locale;)Ljava/lang/String;",
  false,
)

///|
/// Returns the name of this locale's language, localized to `locale`.
/// Docs: <https://developer.android.com/reference/java/util/Locale#getDisplayLanguage(java.util.Locale)>
pub fn[T : IsLocale] Locale::get_display_language(
  self : Locale,
  locale : T,
) -> String {
  let value = m_locale__get_display_language.invoke_string_obj(
    self.0,
    locale.as_locale().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_locale__get_display_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"getDisplayName", b"(Ljava/util/Locale;)Ljava/lang/String;",
  false,
)

///|
/// Returns this locale's language name, country name, and variant, localized to `locale`.
/// Docs: <https://developer.android.com/reference/java/util/Locale#getDisplayName(java.util.Locale)>
pub fn[T : IsLocale] Locale::get_display_name(
  self : Locale,
  locale : T,
) -> String {
  let value = m_locale__get_display_name.invoke_string_obj(
    self.0,
    locale.as_locale().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_locale__get_display_script : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"getDisplayScript", b"(Ljava/util/Locale;)Ljava/lang/String;",
  false,
)

///|
/// Returns a name for the locale's script that is appropriate for display to the user.
/// Docs: <https://developer.android.com/reference/java/util/Locale#getDisplayScript(java.util.Locale)>
pub fn[T : IsLocale] Locale::get_display_script(
  self : Locale,
  in_locale : T,
) -> String {
  let value = m_locale__get_display_script.invoke_string_obj(
    self.0,
    in_locale.as_locale().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_locale__get_display_variant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"getDisplayVariant", b"(Ljava/util/Locale;)Ljava/lang/String;",
  false,
)

///|
/// Returns a name for the locale's variant code that is appropriate for display to the user.
/// Docs: <https://developer.android.com/reference/java/util/Locale#getDisplayVariant(java.util.Locale)>
pub fn[T : IsLocale] Locale::get_display_variant(
  self : Locale,
  in_locale : T,
) -> String {
  let value = m_locale__get_display_variant.invoke_string_obj(
    self.0,
    in_locale.as_locale().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_locale__get_extension : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"getExtension", b"(C)Ljava/lang/String;", false,
)

///|
/// Returns the extension (or private use) value associated with the specified key, or null if there is no extension associated with the key.
/// Docs: <https://developer.android.com/reference/java/util/Locale#getExtension(char)>
pub fn Locale::get_extension(self : Locale, key : UInt16) -> String? {
  let args = m_locale__get_extension.borrow_args(1)
  args.set_u16(0, key)
  let value = m_locale__get_extension.invoke_string(self.0, args)
  m_locale__get_extension.release_args()
  value
}

///|
let m_locale__get_iso_countries : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"getISOCountries", b"(Ljava/util/Locale$IsoCountryCode;)Ljava/util/Set;",
  true,
)

///|
/// Returns a `Set` of ISO3166 country codes for the specified type.
/// signature: (Ljava/util/Locale$IsoCountryCode;)Ljava/util/Set<Ljava/lang/String;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Locale#getISOCountries(java.util.Locale.IsoCountryCode)>
pub fn[T : IsLocale_IsoCountryCode] Locale::get_iso_countries(
  type_ : T,
) -> Set[@JavaLang.JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_locale__get_iso_countries.invoke_static_obj_obj(
    type_.as_locale_iso_country_code().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Set::from_jobject(obj)
  }
}

///|
pub fn Locale::get_iso_countries_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_locale__get_unicode_locale_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"getUnicodeLocaleType", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Returns the Unicode locale type associated with the specified Unicode locale key for this locale.
/// Docs: <https://developer.android.com/reference/java/util/Locale#getUnicodeLocaleType(java.lang.String)>
pub fn Locale::get_unicode_locale_type(self : Locale, key : String) -> String? {
  let args = m_locale__get_unicode_locale_type.borrow_args(1)
  args.set_string(0, key)
  let value = m_locale__get_unicode_locale_type.invoke_string(self.0, args)
  args.drop_locals()
  m_locale__get_unicode_locale_type.release_args()
  value
}

///|
let m_locale__has_extensions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"hasExtensions", b"()Z", false,
)

///|
/// Returns `true` if this `Locale` has any extensions.
/// Docs: <https://developer.android.com/reference/java/util/Locale#hasExtensions()>
pub fn Locale::has_extensions(self : Locale) -> Bool {
  let value = m_locale__has_extensions.invoke_bool_0(self.0)
  value
}

///|
let m_locale__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"hashCode", b"()I", false,
)

///|
/// Override hashCode. Since Locales are often used in hashtables, caches the value for speed.
/// Docs: <https://developer.android.com/reference/java/util/Locale#hashCode()>
pub fn Locale::hash_code(self : Locale) -> Int32 {
  let value = m_locale__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_locale__iso3country : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"getISO3Country", b"()Ljava/lang/String;", false,
)

///|
/// Returns a three-letter abbreviation for this locale's country.
/// Docs: <https://developer.android.com/reference/java/util/Locale#getISO3Country()>
pub fn Locale::iso3country(self : Locale) -> String {
  let value = m_locale__iso3country.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_locale__iso3language : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"getISO3Language", b"()Ljava/lang/String;", false,
)

///|
/// Returns a three-letter abbreviation of this locale's language.
/// Docs: <https://developer.android.com/reference/java/util/Locale#getISO3Language()>
pub fn Locale::iso3language(self : Locale) -> String {
  let value = m_locale__iso3language.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_locale__iso_countries : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"getISOCountries", b"()[Ljava/lang/String;", true,
)

///|
/// Returns a list of all 2-letter country codes defined in ISO 3166.
/// Docs: <https://developer.android.com/reference/java/util/Locale#getISOCountries()>
pub fn Locale::iso_countries() -> @JniRuntime.JObjectArray[@JavaLang.JString] {
  let value = m_locale__iso_countries.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_locale__iso_languages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"getISOLanguages", b"()[Ljava/lang/String;", true,
)

///|
/// Returns a list of all 2-letter language codes and some of 3-letter codes defined in ISO 639.
/// Docs: <https://developer.android.com/reference/java/util/Locale#getISOLanguages()>
pub fn Locale::iso_languages() -> @JniRuntime.JObjectArray[@JavaLang.JString] {
  let value = m_locale__iso_languages.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_locale__language : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"getLanguage", b"()Ljava/lang/String;", false,
)

///|
/// Returns the language code of this Locale.
/// Docs: <https://developer.android.com/reference/java/util/Locale#getLanguage()>
pub fn Locale::language(self : Locale) -> String {
  let value = m_locale__language.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_locale__lookup : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"lookup", b"(Ljava/util/List;Ljava/util/Collection;)Ljava/util/Locale;",
  true,
)

///|
/// Returns a `Locale` instance for the best-matching language tag using the lookup mechanism defined in RFC 4647.
/// signature: (Ljava/util/List<Ljava/util/Locale$LanguageRange;>;Ljava/util/Collection<Ljava/util/Locale;>;)Ljava/util/Locale;
/// Docs: <https://developer.android.com/reference/java/util/Locale#lookup(java.util.List,%20java.util.Collection)>
pub fn[T0 : IsList, T1 : IsCollection] Locale::lookup(
  priority_list : T0,
  locales : T1,
) -> Locale? {
  let args = m_locale__lookup.borrow_args(2)
  let held0 = priority_list.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = locales.as_collection().as_jobject()
  args.set_obj(1, held1)
  let value = m_locale__lookup.invoke_static_obj(args)
  m_locale__lookup.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(Locale::from_jobject(obj))
  }
}

///|
let m_locale__lookup_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"lookupTag", b"(Ljava/util/List;Ljava/util/Collection;)Ljava/lang/String;",
  true,
)

///|
/// Returns the best-matching language tag using the lookup mechanism defined in RFC 4647.
/// signature: (Ljava/util/List<Ljava/util/Locale$LanguageRange;>;Ljava/util/Collection<Ljava/lang/String;>;)Ljava/lang/String;
/// Docs: <https://developer.android.com/reference/java/util/Locale#lookupTag(java.util.List,%20java.util.Collection)>
pub fn[T0 : IsList, T1 : IsCollection] Locale::lookup_tag(
  priority_list : T0,
  tags : T1,
) -> String? {
  let args = m_locale__lookup_tag.borrow_args(2)
  let held0 = priority_list.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = tags.as_collection().as_jobject()
  args.set_obj(1, held1)
  let value = m_locale__lookup_tag.invoke_static_string(args)
  m_locale__lookup_tag.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_locale__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Construct a locale from a language code.
/// Docs: <https://developer.android.com/reference/java/util/Locale#Locale(java.lang.String)>
pub fn Locale::new(language : String) -> Locale {
  let args = m_locale__new.borrow_args(1)
  args.set_string(0, language)
  let made = m_locale__new.invoke_new(args)
  args.drop_locals()
  m_locale__new.release_args()
  match made {
    Some(obj) => Locale::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Locale::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_locale__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V", false,
)

///|
/// Construct a locale from language and country.
/// Docs: <https://developer.android.com/reference/java/util/Locale#Locale(java.lang.String,%20java.lang.String)>
pub fn Locale::new_string(language : String, country : String) -> Locale {
  let args = m_locale__new_string.borrow_args(2)
  args.set_string(0, language)
  args.set_string(1, country)
  let made = m_locale__new_string.invoke_new(args)
  args.drop_locals()
  m_locale__new_string.release_args()
  match made {
    Some(obj) => Locale::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Locale::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_locale__new_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Construct a locale from language, country and variant.
/// Docs: <https://developer.android.com/reference/java/util/Locale#Locale(java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn Locale::new_string_string(
  language : String,
  country : String,
  variant : String,
) -> Locale {
  let args = m_locale__new_string_string.borrow_args(3)
  args.set_string(0, language)
  args.set_string(1, country)
  args.set_string(2, variant)
  let made = m_locale__new_string_string.invoke_new(args)
  args.drop_locals()
  m_locale__new_string_string.release_args()
  match made {
    Some(obj) => Locale::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Locale::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_locale__script : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"getScript", b"()Ljava/lang/String;", false,
)

///|
/// Returns the script for this locale, which should either be the empty string or an ISO 15924 4-letter script code.
/// Docs: <https://developer.android.com/reference/java/util/Locale#getScript()>
pub fn Locale::script(self : Locale) -> String {
  let value = m_locale__script.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_locale__set_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"setDefault", b"(Ljava/util/Locale;)V", true,
)

///|
/// Sets the default locale for this instance of the Java Virtual Machine.
/// Docs: <https://developer.android.com/reference/java/util/Locale#setDefault(java.util.Locale)>
pub fn[T : IsLocale] Locale::set_default(new_locale : T) -> Unit {
  m_locale__set_default.invoke_static_void_obj(
    new_locale.as_locale().as_jobject(),
  )
}

///|
let m_locale__set_default_category_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"setDefault", b"(Ljava/util/Locale$Category;Ljava/util/Locale;)V",
  true,
)

///|
/// Sets the default locale for the specified Category for this instance of the Java Virtual Machine.
/// Docs: <https://developer.android.com/reference/java/util/Locale#setDefault(java.util.Locale.Category,%20java.util.Locale)>
pub fn[T0 : IsLocale_Category, T1 : IsLocale] Locale::set_default_category_locale(
  category : T0,
  new_locale : T1,
) -> Unit {
  let args = m_locale__set_default_category_locale.borrow_args(2)
  let held0 = category.as_locale_category().as_jobject()
  args.set_obj(0, held0)
  let held1 = new_locale.as_locale().as_jobject()
  args.set_obj(1, held1)
  m_locale__set_default_category_locale.invoke_static_void(args)
  m_locale__set_default_category_locale.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_locale__strip_extensions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"stripExtensions", b"()Ljava/util/Locale;", false,
)

///|
/// Returns a copy of this `Locale` with no extensions.
/// Docs: <https://developer.android.com/reference/java/util/Locale#stripExtensions()>
pub fn Locale::strip_extensions(self : Locale) -> Locale {
  let value = m_locale__strip_extensions.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Locale::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale::from_jobject(obj)
  }
}

///|
let m_locale__to_language_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"toLanguageTag", b"()Ljava/lang/String;", false,
)

///|
/// Returns a well-formed IETF BCP 47 language tag representing this locale.
/// Docs: <https://developer.android.com/reference/java/util/Locale#toLanguageTag()>
pub fn Locale::to_language_tag(self : Locale) -> String {
  let value = m_locale__to_language_tag.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_locale__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a string representation of this `Locale` object, consisting of language, country, variant, script, and extensions as below: language + "_" + country + "_" + (variant + "_#"
/// Docs: <https://developer.android.com/reference/java/util/Locale#toString()>
pub fn Locale::to_string_(self : Locale) -> String {
  let value = m_locale__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_locale__unicode_locale_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"getUnicodeLocaleAttributes", b"()Ljava/util/Set;", false,
)

///|
/// Returns the set of unicode locale attributes associated with this locale, or the empty set if it has no attributes.
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/java/util/Locale#getUnicodeLocaleAttributes()>
pub fn Locale::unicode_locale_attributes(
  self : Locale,
) -> Set[@JavaLang.JString] {
  let value = m_locale__unicode_locale_attributes.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Set::from_jobject(obj)
  }
}

///|
let m_locale__unicode_locale_keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"getUnicodeLocaleKeys", b"()Ljava/util/Set;", false,
)

///|
/// Returns the set of Unicode locale keys defined by this locale, or the empty set if this locale has none.
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/java/util/Locale#getUnicodeLocaleKeys()>
pub fn Locale::unicode_locale_keys(self : Locale) -> Set[@JavaLang.JString] {
  let value = m_locale__unicode_locale_keys.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Set::from_jobject(obj)
  }
}

///|
let m_locale__variant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale", b"getVariant", b"()Ljava/lang/String;", false,
)

///|
/// Returns the variant code for this locale.
/// Docs: <https://developer.android.com/reference/java/util/Locale#getVariant()>
pub fn Locale::variant(self : Locale) -> String {
  let value = m_locale__variant.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Locale::cast(obj : T) -> Locale? {
  @JniRuntime.cast(obj.as_jobject())
}
