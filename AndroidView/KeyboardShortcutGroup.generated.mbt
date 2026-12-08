///|
/// A group of `KeyboardShortcutInfo`.
/// Docs: <https://developer.android.com/reference/android/view/KeyboardShortcutGroup>
/// java: android.view.KeyboardShortcutGroup
pub struct KeyboardShortcutGroup(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyboardShortcutGroup with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyboardShortcutGroup with fn from_jobject(
  obj,
) {
  KeyboardShortcutGroup(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyboardShortcutGroup with fn static_class_name() {
  Some(b"android/view/KeyboardShortcutGroup")
}

///|
pub impl Eq for KeyboardShortcutGroup with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyboardShortcutGroup with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyboardShortcutGroup with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyboardShortcutGroup with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyboardShortcutGroup with Eq::{equal, not_equal}

///|
pub extend KeyboardShortcutGroup with Hash::{hash_combine, hash}

///|
pub extend KeyboardShortcutGroup with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyboardShortcutGroup with fn to_repr(self) {
  @debug.Repr::opaque_(
    "KeyboardShortcutGroup",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyboardShortcutGroup with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyboardShortcutGroup {
  fn as_keyboard_shortcut_group(Self) -> KeyboardShortcutGroup
}

///|
pub impl IsKeyboardShortcutGroup for KeyboardShortcutGroup with fn as_keyboard_shortcut_group(
  self,
) {
  self
}

///|
pub extend KeyboardShortcutGroup with IsKeyboardShortcutGroup::{
  as_keyboard_shortcut_group,
}

///|
pub impl @AndroidOs.IsParcelable for KeyboardShortcutGroup with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend KeyboardShortcutGroup with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for KeyboardShortcutGroup with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend KeyboardShortcutGroup with @JavaLang.IsObject::{as_object}

///|
let f_keyboard_shortcut_group__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/KeyboardShortcutGroup", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/KeyboardShortcutGroup;>;
/// Docs: <https://developer.android.com/reference/android/view/KeyboardShortcutGroup#CREATOR>
pub fn KeyboardShortcutGroup::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_keyboard_shortcut_group__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_keyboard_shortcut_group__add_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyboardShortcutGroup", b"addItem", b"(Landroid/view/KeyboardShortcutInfo;)V",
  false,
)

///|
/// Adds an item to the existing list.
/// Docs: <https://developer.android.com/reference/android/view/KeyboardShortcutGroup#addItem(android.view.KeyboardShortcutInfo)>
pub fn[T : IsKeyboardShortcutInfo] KeyboardShortcutGroup::add_item(
  self : KeyboardShortcutGroup,
  item : T,
) -> Unit {
  m_keyboard_shortcut_group__add_item.invoke_void_obj(
    self.0,
    item.as_keyboard_shortcut_info().as_jobject(),
  )
}

///|
let m_keyboard_shortcut_group__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyboardShortcutGroup", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyboardShortcutGroup#describeContents()>
pub fn KeyboardShortcutGroup::describe_contents(
  self : KeyboardShortcutGroup,
) -> Int32 {
  let value = m_keyboard_shortcut_group__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_keyboard_shortcut_group__items : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyboardShortcutGroup", b"getItems", b"()Ljava/util/List;", false,
)

///|
/// Returns the list of items included in this group.
/// signature: ()Ljava/util/List<Landroid/view/KeyboardShortcutInfo;>;
/// Docs: <https://developer.android.com/reference/android/view/KeyboardShortcutGroup#getItems()>
pub fn KeyboardShortcutGroup::items(
  self : KeyboardShortcutGroup,
) -> @JavaUtil.List[KeyboardShortcutInfo]? {
  let value = m_keyboard_shortcut_group__items.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_keyboard_shortcut_group__label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyboardShortcutGroup", b"getLabel", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns the label to be used to describe this group.
/// Docs: <https://developer.android.com/reference/android/view/KeyboardShortcutGroup#getLabel()>
pub fn KeyboardShortcutGroup::label(
  self : KeyboardShortcutGroup,
) -> @JavaLang.CharSequence? {
  let value = m_keyboard_shortcut_group__label.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_keyboard_shortcut_group__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyboardShortcutGroup", b"<init>", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyboardShortcutGroup#KeyboardShortcutGroup(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] KeyboardShortcutGroup::new(
  label : T,
) -> KeyboardShortcutGroup {
  let made = m_keyboard_shortcut_group__new.invoke_new_obj(
    label.to_char_sequence(),
  )
  match made {
    Some(obj) => KeyboardShortcutGroup::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyboardShortcutGroup::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_keyboard_shortcut_group__new_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyboardShortcutGroup", b"<init>", b"(Ljava/lang/CharSequence;Ljava/util/List;)V",
  false,
)

///|
/// signature: (Ljava/lang/CharSequence;Ljava/util/List<Landroid/view/KeyboardShortcutInfo;>;)V
/// Docs: <https://developer.android.com/reference/android/view/KeyboardShortcutGroup#KeyboardShortcutGroup(java.lang.CharSequence,%20java.util.List)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @JavaUtil.IsList] KeyboardShortcutGroup::new_list(
  label : T0,
  items : T1,
) -> KeyboardShortcutGroup {
  let args = m_keyboard_shortcut_group__new_list.borrow_args(2)
  let held0 = label.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = items.as_list().as_jobject()
  args.set_obj(1, held1)
  let made = m_keyboard_shortcut_group__new_list.invoke_new(args)
  m_keyboard_shortcut_group__new_list.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => KeyboardShortcutGroup::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyboardShortcutGroup::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_keyboard_shortcut_group__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyboardShortcutGroup", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyboardShortcutGroup#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] KeyboardShortcutGroup::write_to_parcel(
  self : KeyboardShortcutGroup,
  dest : T,
  flags : Int32,
) -> Unit {
  m_keyboard_shortcut_group__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyboardShortcutGroup::cast(
  obj : T,
) -> KeyboardShortcutGroup? {
  @JniRuntime.cast(obj.as_jobject())
}
