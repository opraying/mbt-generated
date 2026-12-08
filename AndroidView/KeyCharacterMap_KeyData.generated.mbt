///|
/// Describes the character mappings associated with a key.
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap.KeyData>
/// java: android.view.KeyCharacterMap$KeyData
pub struct KeyCharacterMap_KeyData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyCharacterMap_KeyData with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyCharacterMap_KeyData with fn from_jobject(
  obj,
) {
  KeyCharacterMap_KeyData(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyCharacterMap_KeyData with fn static_class_name() {
  Some(b"android/view/KeyCharacterMap$KeyData")
}

///|
pub impl Eq for KeyCharacterMap_KeyData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyCharacterMap_KeyData with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyCharacterMap_KeyData with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyCharacterMap_KeyData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyCharacterMap_KeyData with Eq::{equal, not_equal}

///|
pub extend KeyCharacterMap_KeyData with Hash::{hash_combine, hash}

///|
pub extend KeyCharacterMap_KeyData with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyCharacterMap_KeyData with fn to_repr(self) {
  @debug.Repr::opaque_(
    "KeyCharacterMap_KeyData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyCharacterMap_KeyData with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyCharacterMap_KeyData {
  fn as_key_character_map_key_data(Self) -> KeyCharacterMap_KeyData
}

///|
pub impl IsKeyCharacterMap_KeyData for KeyCharacterMap_KeyData with fn as_key_character_map_key_data(
  self,
) {
  self
}

///|
pub extend KeyCharacterMap_KeyData with IsKeyCharacterMap_KeyData::{
  as_key_character_map_key_data,
}

///|
pub impl @JavaLang.IsObject for KeyCharacterMap_KeyData with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend KeyCharacterMap_KeyData with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap.KeyData#META_LENGTH>
pub const KeyCharacterMap_KeyData_META_LENGTH : Int32 = 4

///|
let f_key_character_map_key_data__display_label : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/KeyCharacterMap$KeyData", b"displayLabel", b"C", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap.KeyData#displayLabel>
pub fn KeyCharacterMap_KeyData::get_display_label(
  self : KeyCharacterMap_KeyData,
) -> UInt16 {
  f_key_character_map_key_data__display_label.get_char(self.0)
}

///|
pub fn KeyCharacterMap_KeyData::set_display_label(
  self : KeyCharacterMap_KeyData,
  value : UInt16,
) -> Unit {
  f_key_character_map_key_data__display_label.set_char(self.0, value)
}

///|
let f_key_character_map_key_data__meta : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/KeyCharacterMap$KeyData", b"meta", b"[C", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap.KeyData#meta>
pub fn KeyCharacterMap_KeyData::get_meta(
  self : KeyCharacterMap_KeyData,
) -> @JniRuntime.JCharArray? {
  match f_key_character_map_key_data__meta.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JCharArray::from_jobject(obj))
  }
}

///|
pub fn KeyCharacterMap_KeyData::set_meta(
  self : KeyCharacterMap_KeyData,
  value : @JniRuntime.JCharArray,
) -> Unit {
  f_key_character_map_key_data__meta.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_key_character_map_key_data__number : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/KeyCharacterMap$KeyData", b"number", b"C", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap.KeyData#number>
pub fn KeyCharacterMap_KeyData::get_number(
  self : KeyCharacterMap_KeyData,
) -> UInt16 {
  f_key_character_map_key_data__number.get_char(self.0)
}

///|
pub fn KeyCharacterMap_KeyData::set_number(
  self : KeyCharacterMap_KeyData,
  value : UInt16,
) -> Unit {
  f_key_character_map_key_data__number.set_char(self.0, value)
}

///|
let m_key_character_map_key_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyCharacterMap$KeyData", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap.KeyData#KeyData()>
pub fn KeyCharacterMap_KeyData::new() -> KeyCharacterMap_KeyData {
  let made = m_key_character_map_key_data__new.invoke_new_0()
  match made {
    Some(obj) => KeyCharacterMap_KeyData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyCharacterMap_KeyData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyCharacterMap_KeyData::cast(
  obj : T,
) -> KeyCharacterMap_KeyData? {
  @JniRuntime.cast(obj.as_jobject())
}
