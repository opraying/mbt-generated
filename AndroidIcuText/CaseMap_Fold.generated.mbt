///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/CaseMap.Fold>
/// java: android.icu.text.CaseMap$Fold
pub struct CaseMap_Fold(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CaseMap_Fold with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CaseMap_Fold with fn from_jobject(obj) {
  CaseMap_Fold(obj)
}

///|
pub impl @JniRuntime.JavaObject for CaseMap_Fold with fn static_class_name() {
  Some(b"android/icu/text/CaseMap$Fold")
}

///|
pub impl Eq for CaseMap_Fold with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CaseMap_Fold with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CaseMap_Fold with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CaseMap_Fold with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CaseMap_Fold with Eq::{equal, not_equal}

///|
pub extend CaseMap_Fold with Hash::{hash_combine, hash}

///|
pub extend CaseMap_Fold with Show::{output, to_string}

///|
pub impl @debug.Debug for CaseMap_Fold with fn to_repr(self) {
  @debug.Repr::opaque_("CaseMap_Fold", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend CaseMap_Fold with @debug.Debug::{to_repr}

///|
pub(open) trait IsCaseMap_Fold {
  fn as_case_map_fold(Self) -> CaseMap_Fold
}

///|
pub impl IsCaseMap_Fold for CaseMap_Fold with fn as_case_map_fold(self) {
  self
}

///|
pub extend CaseMap_Fold with IsCaseMap_Fold::{as_case_map_fold}

///|
pub impl IsCaseMap for CaseMap_Fold with fn as_case_map(self) {
  CaseMap::from_jobject(self.0)
}

///|
pub extend CaseMap_Fold with IsCaseMap::{as_case_map}

///|
pub impl @JavaLang.IsObject for CaseMap_Fold with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CaseMap_Fold with @JavaLang.IsObject::{as_object}

///|
let m_case_map_fold__apply : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CaseMap$Fold", b"apply", b"(Ljava/lang/CharSequence;)Ljava/lang/String;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/CaseMap.Fold#apply(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] CaseMap_Fold::apply(
  self : CaseMap_Fold,
  src : T,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_case_map_fold__apply.invoke_string_obj(
    self.0,
    src.to_char_sequence(),
  )
  value
}

///|
pub fn CaseMap_Fold::apply_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_case_map_fold__apply_appendable_edits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CaseMap$Fold", b"apply", b"(Ljava/lang/CharSequence;Ljava/lang/Appendable;Landroid/icu/text/Edits;)Ljava/lang/Appendable;",
  false,
)

///|
/// signature: <A::Ljava/lang/Appendable;>(Ljava/lang/CharSequence;TA;Landroid/icu/text/Edits;)TA;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/CaseMap.Fold#apply(java.lang.CharSequence,%20java.lang.Appendable,%20android.icu.text.Edits)>
pub fn[A : @JniRuntime.JavaObject, T0 : @JavaLang.ToCharSequence, T2 : IsEdits] CaseMap_Fold::apply_appendable_edits(
  self : CaseMap_Fold,
  src : T0,
  dest : A,
  edits : T2,
) -> A? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_case_map_fold__apply_appendable_edits.borrow_args(3)
  let held0 = src.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = dest.as_jobject()
  args.set_obj(1, held1)
  let held2 = edits.as_edits().as_jobject()
  args.set_obj(2, held2)
  let value = m_case_map_fold__apply_appendable_edits.invoke_obj(self.0, args)
  m_case_map_fold__apply_appendable_edits.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(A::from_jobject(obj))
  }
}

///|
pub fn CaseMap_Fold::apply_appendable_edits_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_case_map_fold__omit_unchanged_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CaseMap$Fold", b"omitUnchangedText", b"()Landroid/icu/text/CaseMap$Fold;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/CaseMap.Fold#omitUnchangedText()>
pub fn CaseMap_Fold::omit_unchanged_text(
  self : CaseMap_Fold,
) -> CaseMap_Fold? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_case_map_fold__omit_unchanged_text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(CaseMap_Fold::from_jobject(obj))
  }
}

///|
pub fn CaseMap_Fold::omit_unchanged_text_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_case_map_fold__turkic : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CaseMap$Fold", b"turkic", b"()Landroid/icu/text/CaseMap$Fold;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/CaseMap.Fold#turkic()>
pub fn CaseMap_Fold::turkic(
  self : CaseMap_Fold,
) -> CaseMap_Fold? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_case_map_fold__turkic.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(CaseMap_Fold::from_jobject(obj))
  }
}

///|
pub fn CaseMap_Fold::turkic_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] CaseMap_Fold::cast(obj : T) -> CaseMap_Fold? {
  @JniRuntime.cast(obj.as_jobject())
}
