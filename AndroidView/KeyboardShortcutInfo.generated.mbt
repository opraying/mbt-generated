///|
/// Information about a Keyboard Shortcut.
/// Docs: <https://developer.android.com/reference/android/view/KeyboardShortcutInfo>
/// java: android.view.KeyboardShortcutInfo
pub struct KeyboardShortcutInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyboardShortcutInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyboardShortcutInfo with fn from_jobject(
  obj,
) {
  KeyboardShortcutInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyboardShortcutInfo with fn static_class_name() {
  Some(b"android/view/KeyboardShortcutInfo")
}

///|
pub impl Eq for KeyboardShortcutInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyboardShortcutInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyboardShortcutInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyboardShortcutInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyboardShortcutInfo with Eq::{equal, not_equal}

///|
pub extend KeyboardShortcutInfo with Hash::{hash_combine, hash}

///|
pub extend KeyboardShortcutInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyboardShortcutInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "KeyboardShortcutInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyboardShortcutInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyboardShortcutInfo {
  fn as_keyboard_shortcut_info(Self) -> KeyboardShortcutInfo
}

///|
pub impl IsKeyboardShortcutInfo for KeyboardShortcutInfo with fn as_keyboard_shortcut_info(
  self,
) {
  self
}

///|
pub extend KeyboardShortcutInfo with IsKeyboardShortcutInfo::{
  as_keyboard_shortcut_info,
}

///|
pub impl @AndroidOs.IsParcelable for KeyboardShortcutInfo with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend KeyboardShortcutInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for KeyboardShortcutInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend KeyboardShortcutInfo with @JavaLang.IsObject::{as_object}

///|
let f_keyboard_shortcut_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/KeyboardShortcutInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/KeyboardShortcutInfo;>;
/// Docs: <https://developer.android.com/reference/android/view/KeyboardShortcutInfo#CREATOR>
pub fn KeyboardShortcutInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_keyboard_shortcut_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_keyboard_shortcut_info__base_character : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyboardShortcutInfo", b"getBaseCharacter", b"()C", false,
)

///|
/// Returns the base character that, combined with the modifiers, triggers this shortcut.
/// Docs: <https://developer.android.com/reference/android/view/KeyboardShortcutInfo#getBaseCharacter()>
pub fn KeyboardShortcutInfo::base_character(
  self : KeyboardShortcutInfo,
) -> UInt16 {
  let value = m_keyboard_shortcut_info__base_character.invoke_char_0(self.0)
  value
}

///|
let m_keyboard_shortcut_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyboardShortcutInfo", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyboardShortcutInfo#describeContents()>
pub fn KeyboardShortcutInfo::describe_contents(
  self : KeyboardShortcutInfo,
) -> Int32 {
  let value = m_keyboard_shortcut_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_keyboard_shortcut_info__keycode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyboardShortcutInfo", b"getKeycode", b"()I", false,
)

///|
/// Returns the base keycode that, combined with the modifiers, triggers this shortcut.
/// Docs: <https://developer.android.com/reference/android/view/KeyboardShortcutInfo#getKeycode()>
pub fn KeyboardShortcutInfo::keycode(self : KeyboardShortcutInfo) -> Int32 {
  let value = m_keyboard_shortcut_info__keycode.invoke_i32_0(self.0)
  value
}

///|
let m_keyboard_shortcut_info__label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyboardShortcutInfo", b"getLabel", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns the label to be used to describe this shortcut.
/// Docs: <https://developer.android.com/reference/android/view/KeyboardShortcutInfo#getLabel()>
pub fn KeyboardShortcutInfo::label(
  self : KeyboardShortcutInfo,
) -> @JavaLang.CharSequence? {
  let value = m_keyboard_shortcut_info__label.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_keyboard_shortcut_info__modifiers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyboardShortcutInfo", b"getModifiers", b"()I", false,
)

///|
/// Returns the set of modifiers that, combined with the key, trigger this shortcut.
/// Docs: <https://developer.android.com/reference/android/view/KeyboardShortcutInfo#getModifiers()>
pub fn KeyboardShortcutInfo::modifiers(self : KeyboardShortcutInfo) -> Int32 {
  let value = m_keyboard_shortcut_info__modifiers.invoke_i32_0(self.0)
  value
}

///|
let m_keyboard_shortcut_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyboardShortcutInfo", b"<init>", b"(Ljava/lang/CharSequence;CI)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyboardShortcutInfo#KeyboardShortcutInfo(java.lang.CharSequence,%20char,%20int)>
pub fn[T : @JavaLang.ToCharSequence] KeyboardShortcutInfo::new(
  label : T,
  base_character : UInt16,
  modifiers : Int32,
) -> KeyboardShortcutInfo {
  let args = m_keyboard_shortcut_info__new.borrow_args(3)
  let held0 = label.to_char_sequence()
  args.set_obj(0, held0)
  args.set_u16(1, base_character)
  args.set_i32(2, modifiers)
  let made = m_keyboard_shortcut_info__new.invoke_new(args)
  m_keyboard_shortcut_info__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => KeyboardShortcutInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyboardShortcutInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_keyboard_shortcut_info__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyboardShortcutInfo", b"<init>", b"(Ljava/lang/CharSequence;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyboardShortcutInfo#KeyboardShortcutInfo(java.lang.CharSequence,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] KeyboardShortcutInfo::new_int_int(
  label : T,
  keycode : Int32,
  modifiers : Int32,
) -> KeyboardShortcutInfo {
  let args = m_keyboard_shortcut_info__new_int_int.borrow_args(3)
  let held0 = label.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, keycode)
  args.set_i32(2, modifiers)
  let made = m_keyboard_shortcut_info__new_int_int.invoke_new(args)
  m_keyboard_shortcut_info__new_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => KeyboardShortcutInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyboardShortcutInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_keyboard_shortcut_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyboardShortcutInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyboardShortcutInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] KeyboardShortcutInfo::write_to_parcel(
  self : KeyboardShortcutInfo,
  dest : T,
  flags : Int32,
) -> Unit {
  m_keyboard_shortcut_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyboardShortcutInfo::cast(
  obj : T,
) -> KeyboardShortcutInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
