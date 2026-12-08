///|
/// Commonly used regular expression patterns.
/// Docs: <https://developer.android.com/reference/android/util/Patterns>
/// java: android.util.Patterns
pub struct Patterns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Patterns with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Patterns with fn from_jobject(obj) {
  Patterns(obj)
}

///|
pub impl @JniRuntime.JavaObject for Patterns with fn static_class_name() {
  Some(b"android/util/Patterns")
}

///|
pub impl Eq for Patterns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Patterns with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Patterns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Patterns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Patterns with Eq::{equal, not_equal}

///|
pub extend Patterns with Hash::{hash_combine, hash}

///|
pub extend Patterns with Show::{output, to_string}

///|
pub impl @debug.Debug for Patterns with fn to_repr(self) {
  @debug.Repr::opaque_("Patterns", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Patterns with @debug.Debug::{to_repr}

///|
pub(open) trait IsPatterns {
  fn as_patterns(Self) -> Patterns
}

///|
pub impl IsPatterns for Patterns with fn as_patterns(self) {
  self
}

///|
pub extend Patterns with IsPatterns::{as_patterns}

///|
pub impl @JavaLang.IsObject for Patterns with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Patterns with @JavaLang.IsObject::{as_object}

///|
let f_patterns__domain_name : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/Patterns", b"DOMAIN_NAME", b"Ljava/util/regex/Pattern;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Patterns#DOMAIN_NAME>
pub fn Patterns::get_domain_name() -> @JavaUtilRegex.Pattern? {
  match f_patterns__domain_name.get_static_obj() {
    None => None
    Some(obj) => Some(@JavaUtilRegex.Pattern::from_jobject(obj))
  }
}

///|
let f_patterns__email_address : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/Patterns", b"EMAIL_ADDRESS", b"Ljava/util/regex/Pattern;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Patterns#EMAIL_ADDRESS>
pub fn Patterns::get_email_address() -> @JavaUtilRegex.Pattern? {
  match f_patterns__email_address.get_static_obj() {
    None => None
    Some(obj) => Some(@JavaUtilRegex.Pattern::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/util/Patterns#GOOD_IRI_CHAR>
pub const Patterns_GOOD_IRI_CHAR : String = "a-zA-Z0-9 -퟿豈-﷏ﷰ-￯"

///|
let f_patterns__ip_address : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/Patterns", b"IP_ADDRESS", b"Ljava/util/regex/Pattern;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Patterns#IP_ADDRESS>
pub fn Patterns::get_ip_address() -> @JavaUtilRegex.Pattern? {
  match f_patterns__ip_address.get_static_obj() {
    None => None
    Some(obj) => Some(@JavaUtilRegex.Pattern::from_jobject(obj))
  }
}

///|
let f_patterns__phone : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/Patterns", b"PHONE", b"Ljava/util/regex/Pattern;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Patterns#PHONE>
pub fn Patterns::get_phone() -> @JavaUtilRegex.Pattern? {
  match f_patterns__phone.get_static_obj() {
    None => None
    Some(obj) => Some(@JavaUtilRegex.Pattern::from_jobject(obj))
  }
}

///|
let f_patterns__top_level_domain : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/Patterns", b"TOP_LEVEL_DOMAIN", b"Ljava/util/regex/Pattern;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Patterns#TOP_LEVEL_DOMAIN>
pub fn Patterns::get_top_level_domain() -> @JavaUtilRegex.Pattern? {
  match f_patterns__top_level_domain.get_static_obj() {
    None => None
    Some(obj) => Some(@JavaUtilRegex.Pattern::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/util/Patterns#TOP_LEVEL_DOMAIN_STR>
pub const Patterns_TOP_LEVEL_DOMAIN_STR : String = "((aero|arpa|asia|a[cdefgilmnoqrstuwxz])|(biz|b[abdefghijmnorstvwyz])|(cat|com|coop|c[acdfghiklmnoruvxyz])|d[ejkmoz]|(edu|e[cegrstu])|f[ijkmor]|(gov|g[abdefghilmnpqrstuwy])|h[kmnrtu]|(info|int|i[delmnoqrst])|(jobs|j[emop])|k[eghimnprwyz]|l[abcikrstuvy]|(mil|mobi|museum|m[acdeghklmnopqrstuvwxyz])|(name|net|n[acefgilopruz])|(org|om)|(pro|p[aefghklmnrstwy])|qa|r[eosuw]|s[abcdeghijklmnortuvyz]|(tel|travel|t[cdfghjklmnoprtvwz])|u[agksyz]|v[aceginu]|w[fs]|(δοκιμή|испытание|рф|срб|טעסט|آزمایشی|إختبار|الاردن|الجزائر|السعودية|المغرب|امارات|بھارت|تونس|سورية|فلسطين|قطر|مصر|परीक्षा|भारत|ভারত|ਭਾਰਤ|ભારત|இந்தியா|இலங்கை|சிங்கப்பூர்|பரிட்சை|భారత్|ලංකා|ไทย|テスト|中国|中國|台湾|台灣|新加坡|测试|測試|香港|테스트|한국|xn\\-\\-0zwm56d|xn\\-\\-11b5bs3a9aj6g|xn\\-\\-3e0b707e|xn\\-\\-45brj9c|xn\\-\\-80akhbyknj4f|xn\\-\\-90a3ac|xn\\-\\-9t4b11yi5a|xn\\-\\-clchc0ea0b2g2a9gcd|xn\\-\\-deba0ad|xn\\-\\-fiqs8s|xn\\-\\-fiqz9s|xn\\-\\-fpcrj9c3d|xn\\-\\-fzc2c9e2c|xn\\-\\-g6w251d|xn\\-\\-gecrj9c|xn\\-\\-h2brj9c|xn\\-\\-hgbk6aj7f53bba|xn\\-\\-hlcj6aya9esc7a|xn\\-\\-j6w193g|xn\\-\\-jxalpdlp|xn\\-\\-kgbechtv|xn\\-\\-kprw13d|xn\\-\\-kpry57d|xn\\-\\-lgbbat1ad8j|xn\\-\\-mgbaam7a8h|xn\\-\\-mgbayh7gpa|xn\\-\\-mgbbh1a71e|xn\\-\\-mgbc0a9azcg|xn\\-\\-mgberp4a5d4ar|xn\\-\\-o3cw4h|xn\\-\\-ogbpf8fl|xn\\-\\-p1ai|xn\\-\\-pgbs0dh|xn\\-\\-s9brj9c|xn\\-\\-wgbh1c|xn\\-\\-wgbl6a|xn\\-\\-xkc2al3hye2a|xn\\-\\-xkc2dl3a5ee0h|xn\\-\\-yfro4i67o|xn\\-\\-ygbi2ammx|xn\\-\\-zckzah|xxx)|y[et]|z[amw])"

///|
/// Docs: <https://developer.android.com/reference/android/util/Patterns#TOP_LEVEL_DOMAIN_STR_FOR_WEB_URL>
pub const Patterns_TOP_LEVEL_DOMAIN_STR_FOR_WEB_URL : String = "(?:(?:aero|arpa|asia|a[cdefgilmnoqrstuwxz])|(?:biz|b[abdefghijmnorstvwyz])|(?:cat|com|coop|c[acdfghiklmnoruvxyz])|d[ejkmoz]|(?:edu|e[cegrstu])|f[ijkmor]|(?:gov|g[abdefghilmnpqrstuwy])|h[kmnrtu]|(?:info|int|i[delmnoqrst])|(?:jobs|j[emop])|k[eghimnprwyz]|l[abcikrstuvy]|(?:mil|mobi|museum|m[acdeghklmnopqrstuvwxyz])|(?:name|net|n[acefgilopruz])|(?:org|om)|(?:pro|p[aefghklmnrstwy])|qa|r[eosuw]|s[abcdeghijklmnortuvyz]|(?:tel|travel|t[cdfghjklmnoprtvwz])|u[agksyz]|v[aceginu]|w[fs]|(?:δοκιμή|испытание|рф|срб|טעסט|آزمایشی|إختبار|الاردن|الجزائر|السعودية|المغرب|امارات|بھارت|تونس|سورية|فلسطين|قطر|مصر|परीक्षा|भारत|ভারত|ਭਾਰਤ|ભારત|இந்தியா|இலங்கை|சிங்கப்பூர்|பரிட்சை|భారత్|ලංකා|ไทย|テスト|中国|中國|台湾|台灣|新加坡|测试|測試|香港|테스트|한국|xn\\-\\-0zwm56d|xn\\-\\-11b5bs3a9aj6g|xn\\-\\-3e0b707e|xn\\-\\-45brj9c|xn\\-\\-80akhbyknj4f|xn\\-\\-90a3ac|xn\\-\\-9t4b11yi5a|xn\\-\\-clchc0ea0b2g2a9gcd|xn\\-\\-deba0ad|xn\\-\\-fiqs8s|xn\\-\\-fiqz9s|xn\\-\\-fpcrj9c3d|xn\\-\\-fzc2c9e2c|xn\\-\\-g6w251d|xn\\-\\-gecrj9c|xn\\-\\-h2brj9c|xn\\-\\-hgbk6aj7f53bba|xn\\-\\-hlcj6aya9esc7a|xn\\-\\-j6w193g|xn\\-\\-jxalpdlp|xn\\-\\-kgbechtv|xn\\-\\-kprw13d|xn\\-\\-kpry57d|xn\\-\\-lgbbat1ad8j|xn\\-\\-mgbaam7a8h|xn\\-\\-mgbayh7gpa|xn\\-\\-mgbbh1a71e|xn\\-\\-mgbc0a9azcg|xn\\-\\-mgberp4a5d4ar|xn\\-\\-o3cw4h|xn\\-\\-ogbpf8fl|xn\\-\\-p1ai|xn\\-\\-pgbs0dh|xn\\-\\-s9brj9c|xn\\-\\-wgbh1c|xn\\-\\-wgbl6a|xn\\-\\-xkc2al3hye2a|xn\\-\\-xkc2dl3a5ee0h|xn\\-\\-yfro4i67o|xn\\-\\-ygbi2ammx|xn\\-\\-zckzah|xxx)|y[et]|z[amw]))"

///|
let f_patterns__web_url : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/Patterns", b"WEB_URL", b"Ljava/util/regex/Pattern;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Patterns#WEB_URL>
pub fn Patterns::get_web_url() -> @JavaUtilRegex.Pattern? {
  match f_patterns__web_url.get_static_obj() {
    None => None
    Some(obj) => Some(@JavaUtilRegex.Pattern::from_jobject(obj))
  }
}

///|
let m_patterns__concat_groups : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Patterns", b"concatGroups", b"(Ljava/util/regex/Matcher;)Ljava/lang/String;",
  true,
)

///|
/// Convenience method to take all of the non-null matching groups in a regex Matcher and return them as a concatenated string.
/// Docs: <https://developer.android.com/reference/android/util/Patterns#concatGroups(java.util.regex.Matcher)>
pub fn[T : @JavaUtilRegex.IsMatcher] Patterns::concat_groups(
  matcher : T,
) -> String? {
  let value = m_patterns__concat_groups.invoke_static_string_obj(
    matcher.as_matcher().as_jobject(),
  )
  value
}

///|
let m_patterns__digits_and_plus_only : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Patterns", b"digitsAndPlusOnly", b"(Ljava/util/regex/Matcher;)Ljava/lang/String;",
  true,
)

///|
/// Convenience method to return only the digits and plus signs in the matching string.
/// Docs: <https://developer.android.com/reference/android/util/Patterns#digitsAndPlusOnly(java.util.regex.Matcher)>
pub fn[T : @JavaUtilRegex.IsMatcher] Patterns::digits_and_plus_only(
  matcher : T,
) -> String? {
  let value = m_patterns__digits_and_plus_only.invoke_static_string_obj(
    matcher.as_matcher().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Patterns::cast(obj : T) -> Patterns? {
  @JniRuntime.cast(obj.as_jobject())
}
