///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/CaseMap.Lower>
/// java: android.icu.text.CaseMap$Lower
pub struct CaseMap_Lower(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CaseMap_Lower with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CaseMap_Lower with fn from_jobject(obj) {
  CaseMap_Lower(obj)
}

///|
pub impl @JniRuntime.JavaObject for CaseMap_Lower with fn static_class_name() {
  Some(b"android/icu/text/CaseMap$Lower")
}

///|
pub impl Eq for CaseMap_Lower with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CaseMap_Lower with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CaseMap_Lower with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CaseMap_Lower with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CaseMap_Lower with Eq::{equal, not_equal}

///|
pub extend CaseMap_Lower with Hash::{hash_combine, hash}

///|
pub extend CaseMap_Lower with Show::{output, to_string}

///|
pub impl @debug.Debug for CaseMap_Lower with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CaseMap_Lower",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CaseMap_Lower with @debug.Debug::{to_repr}

///|
pub(open) trait IsCaseMap_Lower {
  fn as_case_map_lower(Self) -> CaseMap_Lower
}

///|
pub impl IsCaseMap_Lower for CaseMap_Lower with fn as_case_map_lower(self) {
  self
}

///|
pub extend CaseMap_Lower with IsCaseMap_Lower::{as_case_map_lower}

///|
pub impl IsCaseMap for CaseMap_Lower with fn as_case_map(self) {
  CaseMap::from_jobject(self.0)
}

///|
pub extend CaseMap_Lower with IsCaseMap::{as_case_map}

///|
pub impl @JavaLang.IsObject for CaseMap_Lower with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CaseMap_Lower with @JavaLang.IsObject::{as_object}

///|
let m_case_map_lower__apply : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CaseMap$Lower", b"apply", b"(Ljava/util/Locale;Ljava/lang/CharSequence;)Ljava/lang/String;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/CaseMap.Lower#apply(java.util.Locale,%20java.lang.CharSequence)>
pub fn[T0 : @JavaUtil.IsLocale, T1 : @JavaLang.ToCharSequence] CaseMap_Lower::apply(
  self : CaseMap_Lower,
  locale : T0,
  src : T1,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_case_map_lower__apply.invoke_string_obj_obj(
    self.0,
    locale.as_locale().as_jobject(),
    src.to_char_sequence(),
  )
  value
}

///|
pub fn CaseMap_Lower::apply_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_case_map_lower__apply_appendable_edits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CaseMap$Lower", b"apply", b"(Ljava/util/Locale;Ljava/lang/CharSequence;Ljava/lang/Appendable;Landroid/icu/text/Edits;)Ljava/lang/Appendable;",
  false,
)

///|
/// signature: <A::Ljava/lang/Appendable;>(Ljava/util/Locale;Ljava/lang/CharSequence;TA;Landroid/icu/text/Edits;)TA;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/CaseMap.Lower#apply(java.util.Locale,%20java.lang.CharSequence,%20java.lang.Appendable,%20android.icu.text.Edits)>
pub fn[
  A : @JniRuntime.JavaObject,
  T0 : @JavaUtil.IsLocale,
  T1 : @JavaLang.ToCharSequence,
  T3 : IsEdits,
] CaseMap_Lower::apply_appendable_edits(
  self : CaseMap_Lower,
  locale : T0,
  src : T1,
  dest : A,
  edits : T3,
) -> A? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_case_map_lower__apply_appendable_edits.borrow_args(4)
  let held0 = locale.as_locale().as_jobject()
  args.set_obj(0, held0)
  let held1 = src.to_char_sequence()
  args.set_obj(1, held1)
  let held2 = dest.as_jobject()
  args.set_obj(2, held2)
  let held3 = edits.as_edits().as_jobject()
  args.set_obj(3, held3)
  let value = m_case_map_lower__apply_appendable_edits.invoke_obj(self.0, args)
  m_case_map_lower__apply_appendable_edits.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(A::from_jobject(obj))
  }
}

///|
pub fn CaseMap_Lower::apply_appendable_edits_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_case_map_lower__omit_unchanged_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CaseMap$Lower", b"omitUnchangedText", b"()Landroid/icu/text/CaseMap$Lower;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/CaseMap.Lower#omitUnchangedText()>
pub fn CaseMap_Lower::omit_unchanged_text(
  self : CaseMap_Lower,
) -> CaseMap_Lower? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_case_map_lower__omit_unchanged_text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(CaseMap_Lower::from_jobject(obj))
  }
}

///|
pub fn CaseMap_Lower::omit_unchanged_text_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] CaseMap_Lower::cast(
  obj : T,
) -> CaseMap_Lower? {
  @JniRuntime.cast(obj.as_jobject())
}
