///|
/// Docs: <https://developer.android.com/reference/androidx/core/content/SharedPreferencesCompat.EditorCompat>
/// java: androidx.core.content.SharedPreferencesCompat$EditorCompat
pub struct SharedPreferencesCompat_EditorCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SharedPreferencesCompat_EditorCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SharedPreferencesCompat_EditorCompat with fn from_jobject(
  obj,
) {
  SharedPreferencesCompat_EditorCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for SharedPreferencesCompat_EditorCompat with fn static_class_name() {
  Some(b"androidx/core/content/SharedPreferencesCompat$EditorCompat")
}

///|
pub impl Eq for SharedPreferencesCompat_EditorCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SharedPreferencesCompat_EditorCompat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SharedPreferencesCompat_EditorCompat with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SharedPreferencesCompat_EditorCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SharedPreferencesCompat_EditorCompat with Eq::{equal, not_equal}

///|
pub extend SharedPreferencesCompat_EditorCompat with Hash::{hash_combine, hash}

///|
pub extend SharedPreferencesCompat_EditorCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for SharedPreferencesCompat_EditorCompat with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "SharedPreferencesCompat_EditorCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SharedPreferencesCompat_EditorCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsSharedPreferencesCompat_EditorCompat {
  fn as_shared_preferences_compat_editor_compat(Self) -> SharedPreferencesCompat_EditorCompat
}

///|
pub impl IsSharedPreferencesCompat_EditorCompat for SharedPreferencesCompat_EditorCompat with fn as_shared_preferences_compat_editor_compat(
  self,
) {
  self
}

///|
pub extend SharedPreferencesCompat_EditorCompat with IsSharedPreferencesCompat_EditorCompat::{
  as_shared_preferences_compat_editor_compat,
}

///|
pub impl @JavaLang.IsObject for SharedPreferencesCompat_EditorCompat with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SharedPreferencesCompat_EditorCompat with @JavaLang.IsObject::{
  as_object,
}

///|
let m_shared_preferences_compat_editor_compat__apply : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/SharedPreferencesCompat$EditorCompat", b"apply", b"(Landroid/content/SharedPreferences$Editor;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/content/SharedPreferencesCompat.EditorCompat#apply(android.content.SharedPreferences.Editor)>
pub fn[T : @AndroidContent.IsSharedPreferences_Editor] SharedPreferencesCompat_EditorCompat::apply(
  self : SharedPreferencesCompat_EditorCompat,
  editor : T,
) -> Unit {
  m_shared_preferences_compat_editor_compat__apply.invoke_void_obj(
    self.0,
    editor.as_shared_preferences_editor().as_jobject(),
  )
}

///|
let m_shared_preferences_compat_editor_compat__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/SharedPreferencesCompat$EditorCompat", b"getInstance",
  b"()Landroidx/core/content/SharedPreferencesCompat$EditorCompat;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/content/SharedPreferencesCompat.EditorCompat#getInstance()>
pub fn SharedPreferencesCompat_EditorCompat::instance() -> SharedPreferencesCompat_EditorCompat? {
  let value = m_shared_preferences_compat_editor_compat__instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(SharedPreferencesCompat_EditorCompat::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SharedPreferencesCompat_EditorCompat::cast(
  obj : T,
) -> SharedPreferencesCompat_EditorCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
