///|
/// Describes the keys provided by a keyboard device and their associated labels.
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap>
/// java: android.view.KeyCharacterMap
pub struct KeyCharacterMap(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyCharacterMap with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyCharacterMap with fn from_jobject(obj) {
  KeyCharacterMap(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyCharacterMap with fn static_class_name() {
  Some(b"android/view/KeyCharacterMap")
}

///|
pub impl Eq for KeyCharacterMap with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyCharacterMap with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyCharacterMap with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyCharacterMap with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyCharacterMap with Eq::{equal, not_equal}

///|
pub extend KeyCharacterMap with Hash::{hash_combine, hash}

///|
pub extend KeyCharacterMap with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyCharacterMap with fn to_repr(self) {
  @debug.Repr::opaque_(
    "KeyCharacterMap",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyCharacterMap with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyCharacterMap {
  fn as_key_character_map(Self) -> KeyCharacterMap
}

///|
pub impl IsKeyCharacterMap for KeyCharacterMap with fn as_key_character_map(
  self,
) {
  self
}

///|
pub extend KeyCharacterMap with IsKeyCharacterMap::{as_key_character_map}

///|
pub impl @AndroidOs.IsParcelable for KeyCharacterMap with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend KeyCharacterMap with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for KeyCharacterMap with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend KeyCharacterMap with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap#ALPHA>
pub const KeyCharacterMap_ALPHA : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap#BUILT_IN_KEYBOARD>
pub const KeyCharacterMap_BUILT_IN_KEYBOARD : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap#COMBINING_ACCENT>
pub const KeyCharacterMap_COMBINING_ACCENT : Int32 = -2147483648

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap#COMBINING_ACCENT_MASK>
pub const KeyCharacterMap_COMBINING_ACCENT_MASK : Int32 = 2147483647

///|
let f_key_character_map__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/KeyCharacterMap", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/KeyCharacterMap;>;
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap#CREATOR>
pub fn KeyCharacterMap::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_key_character_map__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap#FULL>
pub const KeyCharacterMap_FULL : Int32 = 4

///|
let f_key_character_map__hex_input : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/KeyCharacterMap", b"HEX_INPUT", b"C", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap#HEX_INPUT>
pub fn KeyCharacterMap::get_hex_input() -> UInt16 {
  f_key_character_map__hex_input.get_static_char()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap#MODIFIER_BEHAVIOR_CHORDED>
pub const KeyCharacterMap_MODIFIER_BEHAVIOR_CHORDED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap#MODIFIER_BEHAVIOR_CHORDED_OR_TOGGLED>
pub const KeyCharacterMap_MODIFIER_BEHAVIOR_CHORDED_OR_TOGGLED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap#NUMERIC>
pub const KeyCharacterMap_NUMERIC : Int32 = 1

///|
let f_key_character_map__picker_dialog_input : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/KeyCharacterMap", b"PICKER_DIALOG_INPUT", b"C", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap#PICKER_DIALOG_INPUT>
pub fn KeyCharacterMap::get_picker_dialog_input() -> UInt16 {
  f_key_character_map__picker_dialog_input.get_static_char()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap#PREDICTIVE>
pub const KeyCharacterMap_PREDICTIVE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap#SPECIAL_FUNCTION>
pub const KeyCharacterMap_SPECIAL_FUNCTION : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap#VIRTUAL_KEYBOARD>
pub const KeyCharacterMap_VIRTUAL_KEYBOARD : Int32 = -1

///|
let m_key_character_map__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyCharacterMap", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap#describeContents()>
pub fn KeyCharacterMap::describe_contents(self : KeyCharacterMap) -> Int32 {
  let value = m_key_character_map__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_key_character_map__device_has_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyCharacterMap", b"deviceHasKey", b"(I)Z", true,
)

///|
/// Queries the framework about whether any physical keys exist on any currently attached input devices that are capable of producing the given key code.
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap#deviceHasKey(int)>
pub fn KeyCharacterMap::device_has_key(key_code : Int32) -> Bool {
  let args = m_key_character_map__device_has_key.borrow_args(1)
  args.set_i32(0, key_code)
  let value = m_key_character_map__device_has_key.invoke_static_bool(args)
  m_key_character_map__device_has_key.release_args()
  value
}

///|
let m_key_character_map__device_has_keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyCharacterMap", b"deviceHasKeys", b"([I)[Z", true,
)

///|
/// Queries the framework about whether any physical keys exist on any currently attached input devices that are capable of producing the given array of key codes.
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap#deviceHasKeys(int[])>
pub fn KeyCharacterMap::device_has_keys(
  key_codes : @JniRuntime.JIntArray,
) -> @JniRuntime.JBooleanArray? {
  let value = m_key_character_map__device_has_keys.invoke_static_obj_obj(
    key_codes.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JBooleanArray::from_jobject(obj))
  }
}

///|
let m_key_character_map__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyCharacterMap", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] KeyCharacterMap::equals(
  self : KeyCharacterMap,
  obj : T,
) -> Bool {
  let value = m_key_character_map__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_key_character_map__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyCharacterMap", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap#finalize()>
pub fn KeyCharacterMap::finalize(
  self : KeyCharacterMap,
) -> Unit raise @JniRuntime.JniError {
  m_key_character_map__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_key_character_map__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyCharacterMap", b"get", b"(II)I", false,
)

///|
/// Gets the Unicode character generated by the specified key and meta key state combination.
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap#get(int,%20int)>
pub fn KeyCharacterMap::get(
  self : KeyCharacterMap,
  key_code : Int32,
  meta_state : Int32,
) -> Int32 {
  let value = m_key_character_map__get.invoke_i32_i32_i32(
    self.0,
    key_code,
    meta_state,
  )
  value
}

///|
let m_key_character_map__get_dead_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyCharacterMap", b"getDeadChar", b"(II)I", true,
)

///|
/// Get the character that is produced by combining the dead key producing accent with the key producing character c.
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap#getDeadChar(int,%20int)>
pub fn KeyCharacterMap::get_dead_char(accent : Int32, c : Int32) -> Int32 {
  let args = m_key_character_map__get_dead_char.borrow_args(2)
  args.set_i32(0, accent)
  args.set_i32(1, c)
  let value = m_key_character_map__get_dead_char.invoke_static_i32(args)
  m_key_character_map__get_dead_char.release_args()
  value
}

///|
let m_key_character_map__get_display_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyCharacterMap", b"getDisplayLabel", b"(I)C", false,
)

///|
/// Gets the primary character for this key.
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap#getDisplayLabel(int)>
pub fn KeyCharacterMap::get_display_label(
  self : KeyCharacterMap,
  key_code : Int32,
) -> UInt16 {
  let value = m_key_character_map__get_display_label.invoke_char_i32(
    self.0,
    key_code,
  )
  value
}

///|
let m_key_character_map__get_events : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyCharacterMap", b"getEvents", b"([C)[Landroid/view/KeyEvent;",
  false,
)

///|
/// Get an array of KeyEvent objects that if put into the input stream could plausibly generate the provided sequence of characters.
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap#getEvents(char[])>
pub fn KeyCharacterMap::get_events(
  self : KeyCharacterMap,
  chars : @JniRuntime.JCharArray,
) -> @JniRuntime.JObjectArray[KeyEvent]? {
  let value = m_key_character_map__get_events.invoke_obj_obj(
    self.0,
    chars.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_key_character_map__get_key_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyCharacterMap", b"getKeyData", b"(ILandroid/view/KeyCharacterMap$KeyData;)Z",
  false,
)

///|
/// Get the character conversion data for a given key code.
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap#getKeyData(int,%20android.view.KeyCharacterMap.KeyData)>
pub fn[T : IsKeyCharacterMap_KeyData] KeyCharacterMap::get_key_data(
  self : KeyCharacterMap,
  key_code : Int32,
  results : T,
) -> Bool {
  let args = m_key_character_map__get_key_data.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = results.as_key_character_map_key_data().as_jobject()
  args.set_obj(1, held1)
  let value = m_key_character_map__get_key_data.invoke_bool(self.0, args)
  m_key_character_map__get_key_data.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_key_character_map__get_match : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyCharacterMap", b"getMatch", b"(I[C)C", false,
)

///|
/// Gets the first character in the character array that can be generated by the specified key code.
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap#getMatch(int,%20char[])>
pub fn KeyCharacterMap::get_match(
  self : KeyCharacterMap,
  key_code : Int32,
  chars : @JniRuntime.JCharArray,
) -> UInt16 {
  let args = m_key_character_map__get_match.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = chars.as_jobject()
  args.set_obj(1, held1)
  let value = m_key_character_map__get_match.invoke_char(self.0, args)
  m_key_character_map__get_match.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_key_character_map__get_match_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyCharacterMap", b"getMatch", b"(I[CI)C", false,
)

///|
/// Gets the first character in the character array that can be generated by the specified key code.
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap#getMatch(int,%20char[],%20int)>
pub fn KeyCharacterMap::get_match_int(
  self : KeyCharacterMap,
  key_code : Int32,
  chars : @JniRuntime.JCharArray,
  meta_state : Int32,
) -> UInt16 {
  let args = m_key_character_map__get_match_int.borrow_args(3)
  args.set_i32(0, key_code)
  let held1 = chars.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, meta_state)
  let value = m_key_character_map__get_match_int.invoke_char(self.0, args)
  m_key_character_map__get_match_int.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_key_character_map__get_number : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyCharacterMap", b"getNumber", b"(I)C", false,
)

///|
/// Gets the number or symbol associated with the key.
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap#getNumber(int)>
pub fn KeyCharacterMap::get_number(
  self : KeyCharacterMap,
  key_code : Int32,
) -> UInt16 {
  let value = m_key_character_map__get_number.invoke_char_i32(self.0, key_code)
  value
}

///|
let m_key_character_map__is_printing_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyCharacterMap", b"isPrintingKey", b"(I)Z", false,
)

///|
/// Returns true if the specified key produces a glyph.
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap#isPrintingKey(int)>
pub fn KeyCharacterMap::is_printing_key(
  self : KeyCharacterMap,
  key_code : Int32,
) -> Bool {
  let value = m_key_character_map__is_printing_key.invoke_bool_i32(
    self.0,
    key_code,
  )
  value
}

///|
let m_key_character_map__keyboard_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyCharacterMap", b"getKeyboardType", b"()I", false,
)

///|
/// Gets the keyboard type.
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap#getKeyboardType()>
pub fn KeyCharacterMap::keyboard_type(self : KeyCharacterMap) -> Int32 {
  let value = m_key_character_map__keyboard_type.invoke_i32_0(self.0)
  value
}

///|
let m_key_character_map__load : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyCharacterMap", b"load", b"(I)Landroid/view/KeyCharacterMap;",
  true,
)

///|
/// Loads the key character maps for the keyboard with the specified device id.
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap#load(int)>
pub fn KeyCharacterMap::load(device_id : Int32) -> KeyCharacterMap? {
  let value = m_key_character_map__load.invoke_static_obj_i32(device_id)
  match value {
    None => None
    Some(obj) => Some(KeyCharacterMap::from_jobject(obj))
  }
}

///|
let m_key_character_map__modifier_behavior : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyCharacterMap", b"getModifierBehavior", b"()I", false,
)

///|
/// Gets a constant that describes the behavior of this keyboard's modifier keys such as `KeyEvent#KEYCODE_SHIFT_LEFT`.
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap#getModifierBehavior()>
pub fn KeyCharacterMap::modifier_behavior(self : KeyCharacterMap) -> Int32 {
  let value = m_key_character_map__modifier_behavior.invoke_i32_0(self.0)
  value
}

///|
let m_key_character_map__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyCharacterMap", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] KeyCharacterMap::write_to_parcel(
  self : KeyCharacterMap,
  out : T,
  flags : Int32,
) -> Unit {
  m_key_character_map__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyCharacterMap::cast(
  obj : T,
) -> KeyCharacterMap? {
  @JniRuntime.cast(obj.as_jobject())
}
