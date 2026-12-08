///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/CaseMap>
/// java: android.icu.text.CaseMap
pub struct CaseMap(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CaseMap with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CaseMap with fn from_jobject(obj) {
  CaseMap(obj)
}

///|
pub impl @JniRuntime.JavaObject for CaseMap with fn static_class_name() {
  Some(b"android/icu/text/CaseMap")
}

///|
pub impl Eq for CaseMap with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CaseMap with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CaseMap with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CaseMap with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CaseMap with Eq::{equal, not_equal}

///|
pub extend CaseMap with Hash::{hash_combine, hash}

///|
pub extend CaseMap with Show::{output, to_string}

///|
pub impl @debug.Debug for CaseMap with fn to_repr(self) {
  @debug.Repr::opaque_("CaseMap", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend CaseMap with @debug.Debug::{to_repr}

///|
pub(open) trait IsCaseMap {
  fn as_case_map(Self) -> CaseMap
}

///|
pub impl IsCaseMap for CaseMap with fn as_case_map(self) {
  self
}

///|
pub extend CaseMap with IsCaseMap::{as_case_map}

///|
pub impl @JavaLang.IsObject for CaseMap with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CaseMap with @JavaLang.IsObject::{as_object}

///|
let m_case_map__fold : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CaseMap", b"fold", b"()Landroid/icu/text/CaseMap$Fold;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/CaseMap#fold()>
pub fn CaseMap::fold() -> CaseMap_Fold? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_case_map__fold.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(CaseMap_Fold::from_jobject(obj))
  }
}

///|
pub fn CaseMap::fold_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_case_map__omit_unchanged_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CaseMap", b"omitUnchangedText", b"()Landroid/icu/text/CaseMap;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/CaseMap#omitUnchangedText()>
pub fn CaseMap::omit_unchanged_text(
  self : CaseMap,
) -> CaseMap? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_case_map__omit_unchanged_text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(CaseMap::from_jobject(obj))
  }
}

///|
pub fn CaseMap::omit_unchanged_text_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_case_map__to_lower : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CaseMap", b"toLower", b"()Landroid/icu/text/CaseMap$Lower;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/CaseMap#toLower()>
pub fn CaseMap::to_lower() -> CaseMap_Lower? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_case_map__to_lower.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(CaseMap_Lower::from_jobject(obj))
  }
}

///|
pub fn CaseMap::to_lower_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_case_map__to_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CaseMap", b"toTitle", b"()Landroid/icu/text/CaseMap$Title;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/CaseMap#toTitle()>
pub fn CaseMap::to_title() -> CaseMap_Title? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_case_map__to_title.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(CaseMap_Title::from_jobject(obj))
  }
}

///|
pub fn CaseMap::to_title_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_case_map__to_upper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CaseMap", b"toUpper", b"()Landroid/icu/text/CaseMap$Upper;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/CaseMap#toUpper()>
pub fn CaseMap::to_upper() -> CaseMap_Upper? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_case_map__to_upper.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(CaseMap_Upper::from_jobject(obj))
  }
}

///|
pub fn CaseMap::to_upper_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] CaseMap::cast(obj : T) -> CaseMap? {
  @JniRuntime.cast(obj.as_jobject())
}
