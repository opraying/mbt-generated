///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Edits>
/// java: android.icu.text.Edits
pub struct Edits(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Edits with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Edits with fn from_jobject(obj) {
  Edits(obj)
}

///|
pub impl @JniRuntime.JavaObject for Edits with fn static_class_name() {
  Some(b"android/icu/text/Edits")
}

///|
pub impl Eq for Edits with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Edits with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Edits with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Edits with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Edits with Eq::{equal, not_equal}

///|
pub extend Edits with Hash::{hash_combine, hash}

///|
pub extend Edits with Show::{output, to_string}

///|
pub impl @debug.Debug for Edits with fn to_repr(self) {
  @debug.Repr::opaque_("Edits", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Edits with @debug.Debug::{to_repr}

///|
pub(open) trait IsEdits {
  fn as_edits(Self) -> Edits
}

///|
pub impl IsEdits for Edits with fn as_edits(self) {
  self
}

///|
pub extend Edits with IsEdits::{as_edits}

///|
pub impl @JavaLang.IsObject for Edits with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Edits with @JavaLang.IsObject::{as_object}

///|
let m_edits__add_replace : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Edits", b"addReplace", b"(II)V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Edits#addReplace(int,%20int)>
pub fn Edits::add_replace(
  self : Edits,
  old_length : Int32,
  new_length : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_edits__add_replace.invoke_void_i32_i32(self.0, old_length, new_length)
}

///|
pub fn Edits::add_replace_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_edits__add_unchanged : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Edits", b"addUnchanged", b"(I)V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Edits#addUnchanged(int)>
pub fn Edits::add_unchanged(
  self : Edits,
  unchanged_length : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_edits__add_unchanged.invoke_void_i32(self.0, unchanged_length)
}

///|
pub fn Edits::add_unchanged_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_edits__coarse_changes_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Edits", b"getCoarseChangesIterator", b"()Landroid/icu/text/Edits$Iterator;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Edits#getCoarseChangesIterator()>
pub fn Edits::coarse_changes_iterator(
  self : Edits,
) -> Edits_Iterator? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_edits__coarse_changes_iterator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Edits_Iterator::from_jobject(obj))
  }
}

///|
pub fn Edits::coarse_changes_iterator_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_edits__coarse_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Edits", b"getCoarseIterator", b"()Landroid/icu/text/Edits$Iterator;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Edits#getCoarseIterator()>
pub fn Edits::coarse_iterator(
  self : Edits,
) -> Edits_Iterator? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_edits__coarse_iterator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Edits_Iterator::from_jobject(obj))
  }
}

///|
pub fn Edits::coarse_iterator_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_edits__fine_changes_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Edits", b"getFineChangesIterator", b"()Landroid/icu/text/Edits$Iterator;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Edits#getFineChangesIterator()>
pub fn Edits::fine_changes_iterator(
  self : Edits,
) -> Edits_Iterator? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_edits__fine_changes_iterator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Edits_Iterator::from_jobject(obj))
  }
}

///|
pub fn Edits::fine_changes_iterator_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_edits__fine_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Edits", b"getFineIterator", b"()Landroid/icu/text/Edits$Iterator;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Edits#getFineIterator()>
pub fn Edits::fine_iterator(
  self : Edits,
) -> Edits_Iterator? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_edits__fine_iterator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Edits_Iterator::from_jobject(obj))
  }
}

///|
pub fn Edits::fine_iterator_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_edits__has_changes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Edits", b"hasChanges", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Edits#hasChanges()>
pub fn Edits::has_changes(self : Edits) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_edits__has_changes.invoke_bool_0(self.0)
  value
}

///|
pub fn Edits::has_changes_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_edits__length_delta : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Edits", b"lengthDelta", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Edits#lengthDelta()>
pub fn Edits::length_delta(self : Edits) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_edits__length_delta.invoke_i32_0(self.0)
  value
}

///|
pub fn Edits::length_delta_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_edits__merge_and_append : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Edits", b"mergeAndAppend", b"(Landroid/icu/text/Edits;Landroid/icu/text/Edits;)Landroid/icu/text/Edits;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Edits#mergeAndAppend(android.icu.text.Edits,%20android.icu.text.Edits)>
pub fn[T0 : IsEdits, T1 : IsEdits] Edits::merge_and_append(
  self : Edits,
  ab : T0,
  bc : T1,
) -> Edits? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_edits__merge_and_append.invoke_obj_obj_obj(
    self.0,
    ab.as_edits().as_jobject(),
    bc.as_edits().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Edits::from_jobject(obj))
  }
}

///|
pub fn Edits::merge_and_append_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_edits__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Edits", b"<init>", b"()V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Edits#Edits()>
pub fn Edits::new() -> Edits raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_edits__new.invoke_new_0()
  match made {
    Some(obj) => Edits::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Edits::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Edits::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_edits__number_of_changes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Edits", b"numberOfChanges", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Edits#numberOfChanges()>
pub fn Edits::number_of_changes(
  self : Edits,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_edits__number_of_changes.invoke_i32_0(self.0)
  value
}

///|
pub fn Edits::number_of_changes_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_edits__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Edits", b"reset", b"()V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Edits#reset()>
pub fn Edits::reset(self : Edits) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_edits__reset.invoke_void_0(self.0)
}

///|
pub fn Edits::reset_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] Edits::cast(obj : T) -> Edits? {
  @JniRuntime.cast(obj.as_jobject())
}
