///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/CaseMap.Title>
/// java: android.icu.text.CaseMap$Title
pub struct CaseMap_Title(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CaseMap_Title with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CaseMap_Title with fn from_jobject(obj) {
  CaseMap_Title(obj)
}

///|
pub impl @JniRuntime.JavaObject for CaseMap_Title with fn static_class_name() {
  Some(b"android/icu/text/CaseMap$Title")
}

///|
pub impl Eq for CaseMap_Title with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CaseMap_Title with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CaseMap_Title with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CaseMap_Title with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CaseMap_Title with Eq::{equal, not_equal}

///|
pub extend CaseMap_Title with Hash::{hash_combine, hash}

///|
pub extend CaseMap_Title with Show::{output, to_string}

///|
pub impl @debug.Debug for CaseMap_Title with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CaseMap_Title",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CaseMap_Title with @debug.Debug::{to_repr}

///|
pub(open) trait IsCaseMap_Title {
  fn as_case_map_title(Self) -> CaseMap_Title
}

///|
pub impl IsCaseMap_Title for CaseMap_Title with fn as_case_map_title(self) {
  self
}

///|
pub extend CaseMap_Title with IsCaseMap_Title::{as_case_map_title}

///|
pub impl IsCaseMap for CaseMap_Title with fn as_case_map(self) {
  CaseMap::from_jobject(self.0)
}

///|
pub extend CaseMap_Title with IsCaseMap::{as_case_map}

///|
pub impl @JavaLang.IsObject for CaseMap_Title with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CaseMap_Title with @JavaLang.IsObject::{as_object}

///|
let m_case_map_title__adjust_to_cased : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CaseMap$Title", b"adjustToCased", b"()Landroid/icu/text/CaseMap$Title;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/CaseMap.Title#adjustToCased()>
pub fn CaseMap_Title::adjust_to_cased(
  self : CaseMap_Title,
) -> CaseMap_Title? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_case_map_title__adjust_to_cased.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(CaseMap_Title::from_jobject(obj))
  }
}

///|
pub fn CaseMap_Title::adjust_to_cased_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_case_map_title__apply : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CaseMap$Title", b"apply", b"(Ljava/util/Locale;Landroid/icu/text/BreakIterator;Ljava/lang/CharSequence;)Ljava/lang/String;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/CaseMap.Title#apply(java.util.Locale,%20android.icu.text.BreakIterator,%20java.lang.CharSequence)>
pub fn[
  T0 : @JavaUtil.IsLocale,
  T1 : IsBreakIterator,
  T2 : @JavaLang.ToCharSequence,
] CaseMap_Title::apply(
  self : CaseMap_Title,
  locale : T0,
  iter : T1,
  src : T2,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_case_map_title__apply.borrow_args(3)
  let held0 = locale.as_locale().as_jobject()
  args.set_obj(0, held0)
  let held1 = iter.as_break_iterator().as_jobject()
  args.set_obj(1, held1)
  let held2 = src.to_char_sequence()
  args.set_obj(2, held2)
  let value = m_case_map_title__apply.invoke_string(self.0, args)
  m_case_map_title__apply.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn CaseMap_Title::apply_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_case_map_title__apply_appendable_edits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CaseMap$Title", b"apply", b"(Ljava/util/Locale;Landroid/icu/text/BreakIterator;Ljava/lang/CharSequence;Ljava/lang/Appendable;Landroid/icu/text/Edits;)Ljava/lang/Appendable;",
  false,
)

///|
/// signature: <A::Ljava/lang/Appendable;>(Ljava/util/Locale;Landroid/icu/text/BreakIterator;Ljava/lang/CharSequence;TA;Landroid/icu/text/Edits;)TA;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/CaseMap.Title#apply(java.util.Locale,%20android.icu.text.BreakIterator,%20java.lang.CharSequence,%20java.lang.Appendable,%20android.icu.text.Edits)>
pub fn[
  A : @JniRuntime.JavaObject,
  T0 : @JavaUtil.IsLocale,
  T1 : IsBreakIterator,
  T2 : @JavaLang.ToCharSequence,
  T4 : IsEdits,
] CaseMap_Title::apply_appendable_edits(
  self : CaseMap_Title,
  locale : T0,
  iter : T1,
  src : T2,
  dest : A,
  edits : T4,
) -> A? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_case_map_title__apply_appendable_edits.borrow_args(5)
  let held0 = locale.as_locale().as_jobject()
  args.set_obj(0, held0)
  let held1 = iter.as_break_iterator().as_jobject()
  args.set_obj(1, held1)
  let held2 = src.to_char_sequence()
  args.set_obj(2, held2)
  let held3 = dest.as_jobject()
  args.set_obj(3, held3)
  let held4 = edits.as_edits().as_jobject()
  args.set_obj(4, held4)
  let value = m_case_map_title__apply_appendable_edits.invoke_obj(self.0, args)
  m_case_map_title__apply_appendable_edits.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  match value {
    None => None
    Some(obj) => Some(A::from_jobject(obj))
  }
}

///|
pub fn CaseMap_Title::apply_appendable_edits_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_case_map_title__no_break_adjustment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CaseMap$Title", b"noBreakAdjustment", b"()Landroid/icu/text/CaseMap$Title;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/CaseMap.Title#noBreakAdjustment()>
pub fn CaseMap_Title::no_break_adjustment(
  self : CaseMap_Title,
) -> CaseMap_Title? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_case_map_title__no_break_adjustment.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(CaseMap_Title::from_jobject(obj))
  }
}

///|
pub fn CaseMap_Title::no_break_adjustment_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_case_map_title__no_lowercase : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CaseMap$Title", b"noLowercase", b"()Landroid/icu/text/CaseMap$Title;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/CaseMap.Title#noLowercase()>
pub fn CaseMap_Title::no_lowercase(
  self : CaseMap_Title,
) -> CaseMap_Title? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_case_map_title__no_lowercase.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(CaseMap_Title::from_jobject(obj))
  }
}

///|
pub fn CaseMap_Title::no_lowercase_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_case_map_title__omit_unchanged_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CaseMap$Title", b"omitUnchangedText", b"()Landroid/icu/text/CaseMap$Title;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/CaseMap.Title#omitUnchangedText()>
pub fn CaseMap_Title::omit_unchanged_text(
  self : CaseMap_Title,
) -> CaseMap_Title? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_case_map_title__omit_unchanged_text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(CaseMap_Title::from_jobject(obj))
  }
}

///|
pub fn CaseMap_Title::omit_unchanged_text_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_case_map_title__sentences : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CaseMap$Title", b"sentences", b"()Landroid/icu/text/CaseMap$Title;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/CaseMap.Title#sentences()>
pub fn CaseMap_Title::sentences(
  self : CaseMap_Title,
) -> CaseMap_Title? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_case_map_title__sentences.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(CaseMap_Title::from_jobject(obj))
  }
}

///|
pub fn CaseMap_Title::sentences_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_case_map_title__whole_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CaseMap$Title", b"wholeString", b"()Landroid/icu/text/CaseMap$Title;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/CaseMap.Title#wholeString()>
pub fn CaseMap_Title::whole_string(
  self : CaseMap_Title,
) -> CaseMap_Title? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_case_map_title__whole_string.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(CaseMap_Title::from_jobject(obj))
  }
}

///|
pub fn CaseMap_Title::whole_string_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] CaseMap_Title::cast(
  obj : T,
) -> CaseMap_Title? {
  @JniRuntime.cast(obj.as_jobject())
}
