///|
/// Interface for managing the items in a menu.
/// Docs: <https://developer.android.com/reference/android/view/Menu>
/// java: android.view.Menu
pub struct Menu(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Menu with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Menu with fn from_jobject(obj) {
  Menu(obj)
}

///|
pub impl @JniRuntime.JavaObject for Menu with fn static_class_name() {
  Some(b"android/view/Menu")
}

///|
pub impl Eq for Menu with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Menu with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Menu with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Menu with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Menu with Eq::{equal, not_equal}

///|
pub extend Menu with Hash::{hash_combine, hash}

///|
pub extend Menu with Show::{output, to_string}

///|
pub impl @debug.Debug for Menu with fn to_repr(self) {
  @debug.Repr::opaque_("Menu", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Menu with @debug.Debug::{to_repr}

///|
pub(open) trait IsMenu {
  fn as_menu(Self) -> Menu
}

///|
pub impl IsMenu for Menu with fn as_menu(self) {
  self
}

///|
pub extend Menu with IsMenu::{as_menu}

///|
pub impl @JavaLang.IsObject for Menu with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Menu with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/Menu#CATEGORY_ALTERNATIVE>
pub const Menu_CATEGORY_ALTERNATIVE : Int32 = 262144

///|
/// Docs: <https://developer.android.com/reference/android/view/Menu#CATEGORY_CONTAINER>
pub const Menu_CATEGORY_CONTAINER : Int32 = 65536

///|
/// Docs: <https://developer.android.com/reference/android/view/Menu#CATEGORY_SECONDARY>
pub const Menu_CATEGORY_SECONDARY : Int32 = 196608

///|
/// Docs: <https://developer.android.com/reference/android/view/Menu#CATEGORY_SYSTEM>
pub const Menu_CATEGORY_SYSTEM : Int32 = 131072

///|
/// Docs: <https://developer.android.com/reference/android/view/Menu#FIRST>
pub const Menu_FIRST : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/Menu#FLAG_ALWAYS_PERFORM_CLOSE>
pub const Menu_FLAG_ALWAYS_PERFORM_CLOSE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/Menu#FLAG_APPEND_TO_GROUP>
pub const Menu_FLAG_APPEND_TO_GROUP : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/Menu#FLAG_PERFORM_NO_CLOSE>
pub const Menu_FLAG_PERFORM_NO_CLOSE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/Menu#NONE>
pub const Menu_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/Menu#SUPPORTED_MODIFIERS_MASK>
pub const Menu_SUPPORTED_MODIFIERS_MASK : Int32 = 69647

///|
let m_menu__add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Menu", b"add", b"(Ljava/lang/CharSequence;)Landroid/view/MenuItem;",
  false,
)

///|
/// Add a new item to the menu.
/// Docs: <https://developer.android.com/reference/android/view/Menu#add(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Menu::add(
  self : Menu,
  title : T,
) -> MenuItem? {
  let value = m_menu__add.invoke_obj_obj(self.0, title.to_char_sequence())
  match value {
    None => None
    Some(obj) => Some(MenuItem::from_jobject(obj))
  }
}

///|
let m_menu__add_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Menu", b"add", b"(I)Landroid/view/MenuItem;", false,
)

///|
/// Add a new item to the menu.
/// Docs: <https://developer.android.com/reference/android/view/Menu#add(int)>
pub fn Menu::add_int(self : Menu, title_res : Int32) -> MenuItem? {
  let value = m_menu__add_int.invoke_obj_i32(self.0, title_res)
  match value {
    None => None
    Some(obj) => Some(MenuItem::from_jobject(obj))
  }
}

///|
let m_menu__add_int_int_int_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Menu", b"add", b"(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;",
  false,
)

///|
/// Add a new item to the menu.
/// Docs: <https://developer.android.com/reference/android/view/Menu#add(int,%20int,%20int,%20java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Menu::add_int_int_int_char_sequence(
  self : Menu,
  group_id : Int32,
  item_id : Int32,
  order : Int32,
  title : T,
) -> MenuItem? {
  let args = m_menu__add_int_int_int_char_sequence.borrow_args(4)
  args.set_i32(0, group_id)
  args.set_i32(1, item_id)
  args.set_i32(2, order)
  let held3 = title.to_char_sequence()
  args.set_obj(3, held3)
  let value = m_menu__add_int_int_int_char_sequence.invoke_obj(self.0, args)
  m_menu__add_int_int_int_char_sequence.release_args()
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(MenuItem::from_jobject(obj))
  }
}

///|
let m_menu__add_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Menu", b"add", b"(IIII)Landroid/view/MenuItem;", false,
)

///|
/// Variation on `#add(int, int, int, CharSequence)` that takes a string resource identifier instead of the string itself.
/// Docs: <https://developer.android.com/reference/android/view/Menu#add(int,%20int,%20int,%20int)>
pub fn Menu::add_int_int_int_int(
  self : Menu,
  group_id : Int32,
  item_id : Int32,
  order : Int32,
  title_res : Int32,
) -> MenuItem? {
  let args = m_menu__add_int_int_int_int.borrow_args(4)
  args.set_i32(0, group_id)
  args.set_i32(1, item_id)
  args.set_i32(2, order)
  args.set_i32(3, title_res)
  let value = m_menu__add_int_int_int_int.invoke_obj(self.0, args)
  m_menu__add_int_int_int_int.release_args()
  match value {
    None => None
    Some(obj) => Some(MenuItem::from_jobject(obj))
  }
}

///|
let m_menu__add_intent_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Menu", b"addIntentOptions", b"(IIILandroid/content/ComponentName;[Landroid/content/Intent;Landroid/content/Intent;I[Landroid/view/MenuItem;)I",
  false,
)

///|
/// Add a group of menu items corresponding to actions that can be performed for a particular Intent.
/// Docs: <https://developer.android.com/reference/android/view/Menu#addIntentOptions(int,%20int,%20int,%20android.content.ComponentName,%20android.content.Intent[],%20android.content.Intent,%20int,%20android.view.MenuItem[])>
pub fn[T3 : @AndroidContent.IsComponentName, T5 : @AndroidContent.IsIntent] Menu::add_intent_options(
  self : Menu,
  group_id : Int32,
  item_id : Int32,
  order : Int32,
  caller : T3,
  specifics : @JniRuntime.JObjectArray[@AndroidContent.Intent],
  intent : T5,
  flags : Int32,
  out_specific_items : @JniRuntime.JObjectArray[MenuItem],
) -> Int32 {
  let args = m_menu__add_intent_options.borrow_args(8)
  args.set_i32(0, group_id)
  args.set_i32(1, item_id)
  args.set_i32(2, order)
  let held3 = caller.as_component_name().as_jobject()
  args.set_obj(3, held3)
  let held4 = specifics.as_jobject()
  args.set_obj(4, held4)
  let held5 = intent.as_intent().as_jobject()
  args.set_obj(5, held5)
  args.set_i32(6, flags)
  let held7 = out_specific_items.as_jobject()
  args.set_obj(7, held7)
  let value = m_menu__add_intent_options.invoke_i32(self.0, args)
  m_menu__add_intent_options.release_args()
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held7)
  value
}

///|
let m_menu__add_sub_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Menu", b"addSubMenu", b"(Ljava/lang/CharSequence;)Landroid/view/SubMenu;",
  false,
)

///|
/// Add a new sub-menu to the menu.
/// Docs: <https://developer.android.com/reference/android/view/Menu#addSubMenu(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Menu::add_sub_menu(
  self : Menu,
  title : T,
) -> SubMenu? {
  let value = m_menu__add_sub_menu.invoke_obj_obj(
    self.0,
    title.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(SubMenu::from_jobject(obj))
  }
}

///|
let m_menu__add_sub_menu_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Menu", b"addSubMenu", b"(I)Landroid/view/SubMenu;", false,
)

///|
/// Add a new sub-menu to the menu.
/// Docs: <https://developer.android.com/reference/android/view/Menu#addSubMenu(int)>
pub fn Menu::add_sub_menu_int(self : Menu, title_res : Int32) -> SubMenu? {
  let value = m_menu__add_sub_menu_int.invoke_obj_i32(self.0, title_res)
  match value {
    None => None
    Some(obj) => Some(SubMenu::from_jobject(obj))
  }
}

///|
let m_menu__add_sub_menu_int_int_int_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Menu", b"addSubMenu", b"(IIILjava/lang/CharSequence;)Landroid/view/SubMenu;",
  false,
)

///|
/// Add a new sub-menu to the menu.
/// Docs: <https://developer.android.com/reference/android/view/Menu#addSubMenu(int,%20int,%20int,%20java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Menu::add_sub_menu_int_int_int_char_sequence(
  self : Menu,
  group_id : Int32,
  item_id : Int32,
  order : Int32,
  title : T,
) -> SubMenu? {
  let args = m_menu__add_sub_menu_int_int_int_char_sequence.borrow_args(4)
  args.set_i32(0, group_id)
  args.set_i32(1, item_id)
  args.set_i32(2, order)
  let held3 = title.to_char_sequence()
  args.set_obj(3, held3)
  let value = m_menu__add_sub_menu_int_int_int_char_sequence.invoke_obj(
    self.0,
    args,
  )
  m_menu__add_sub_menu_int_int_int_char_sequence.release_args()
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(SubMenu::from_jobject(obj))
  }
}

///|
let m_menu__add_sub_menu_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Menu", b"addSubMenu", b"(IIII)Landroid/view/SubMenu;", false,
)

///|
/// Variation on `#addSubMenu(int, int, int, CharSequence)` that takes a string resource identifier for the title instead of the string itself.
/// Docs: <https://developer.android.com/reference/android/view/Menu#addSubMenu(int,%20int,%20int,%20int)>
pub fn Menu::add_sub_menu_int_int_int_int(
  self : Menu,
  group_id : Int32,
  item_id : Int32,
  order : Int32,
  title_res : Int32,
) -> SubMenu? {
  let args = m_menu__add_sub_menu_int_int_int_int.borrow_args(4)
  args.set_i32(0, group_id)
  args.set_i32(1, item_id)
  args.set_i32(2, order)
  args.set_i32(3, title_res)
  let value = m_menu__add_sub_menu_int_int_int_int.invoke_obj(self.0, args)
  m_menu__add_sub_menu_int_int_int_int.release_args()
  match value {
    None => None
    Some(obj) => Some(SubMenu::from_jobject(obj))
  }
}

///|
let m_menu__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Menu", b"clear", b"()V", false,
)

///|
/// Remove all existing items from the menu, leaving it empty as if it had just been created.
/// Docs: <https://developer.android.com/reference/android/view/Menu#clear()>
pub fn Menu::clear(self : Menu) -> Unit {
  m_menu__clear.invoke_void_0(self.0)
}

///|
let m_menu__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Menu", b"close", b"()V", false,
)

///|
/// Closes the menu, if open.
/// Docs: <https://developer.android.com/reference/android/view/Menu#close()>
pub fn Menu::close(self : Menu) -> Unit {
  m_menu__close.invoke_void_0(self.0)
}

///|
let m_menu__find_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Menu", b"findItem", b"(I)Landroid/view/MenuItem;", false,
)

///|
/// Return the menu item with a particular identifier.
/// Docs: <https://developer.android.com/reference/android/view/Menu#findItem(int)>
pub fn Menu::find_item(self : Menu, id : Int32) -> MenuItem? {
  let value = m_menu__find_item.invoke_obj_i32(self.0, id)
  match value {
    None => None
    Some(obj) => Some(MenuItem::from_jobject(obj))
  }
}

///|
let m_menu__get_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Menu", b"getItem", b"(I)Landroid/view/MenuItem;", false,
)

///|
/// Gets the menu item at the given index.
/// Docs: <https://developer.android.com/reference/android/view/Menu#getItem(int)>
pub fn Menu::get_item(self : Menu, index : Int32) -> MenuItem? {
  let value = m_menu__get_item.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(MenuItem::from_jobject(obj))
  }
}

///|
let m_menu__has_visible_items : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Menu", b"hasVisibleItems", b"()Z", false,
)

///|
/// Return whether the menu currently has item items that are visible.
/// Docs: <https://developer.android.com/reference/android/view/Menu#hasVisibleItems()>
pub fn Menu::has_visible_items(self : Menu) -> Bool {
  let value = m_menu__has_visible_items.invoke_bool_0(self.0)
  value
}

///|
let m_menu__is_shortcut_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Menu", b"isShortcutKey", b"(ILandroid/view/KeyEvent;)Z", false,
)

///|
/// Is a keypress one of the defined shortcut keys for this window.
/// Docs: <https://developer.android.com/reference/android/view/Menu#isShortcutKey(int,%20android.view.KeyEvent)>
pub fn[T : IsKeyEvent] Menu::is_shortcut_key(
  self : Menu,
  key_code : Int32,
  event : T,
) -> Bool {
  let args = m_menu__is_shortcut_key.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_menu__is_shortcut_key.invoke_bool(self.0, args)
  m_menu__is_shortcut_key.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_menu__perform_identifier_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Menu", b"performIdentifierAction", b"(II)Z", false,
)

///|
/// Execute the menu item action associated with the given menu identifier.
/// Docs: <https://developer.android.com/reference/android/view/Menu#performIdentifierAction(int,%20int)>
pub fn Menu::perform_identifier_action(
  self : Menu,
  id : Int32,
  flags : Int32,
) -> Bool {
  let args = m_menu__perform_identifier_action.borrow_args(2)
  args.set_i32(0, id)
  args.set_i32(1, flags)
  let value = m_menu__perform_identifier_action.invoke_bool(self.0, args)
  m_menu__perform_identifier_action.release_args()
  value
}

///|
let m_menu__perform_shortcut : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Menu", b"performShortcut", b"(ILandroid/view/KeyEvent;I)Z", false,
)

///|
/// Execute the menu item action associated with the given shortcut character.
/// Docs: <https://developer.android.com/reference/android/view/Menu#performShortcut(int,%20android.view.KeyEvent,%20int)>
pub fn[T : IsKeyEvent] Menu::perform_shortcut(
  self : Menu,
  key_code : Int32,
  event : T,
  flags : Int32,
) -> Bool {
  let args = m_menu__perform_shortcut.borrow_args(3)
  args.set_i32(0, key_code)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, flags)
  let value = m_menu__perform_shortcut.invoke_bool(self.0, args)
  m_menu__perform_shortcut.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_menu__remove_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Menu", b"removeGroup", b"(I)V", false,
)

///|
/// Remove all items in the given group.
/// Docs: <https://developer.android.com/reference/android/view/Menu#removeGroup(int)>
pub fn Menu::remove_group(self : Menu, group_id : Int32) -> Unit {
  m_menu__remove_group.invoke_void_i32(self.0, group_id)
}

///|
let m_menu__remove_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Menu", b"removeItem", b"(I)V", false,
)

///|
/// Remove the item with the given identifier.
/// Docs: <https://developer.android.com/reference/android/view/Menu#removeItem(int)>
pub fn Menu::remove_item(self : Menu, id : Int32) -> Unit {
  m_menu__remove_item.invoke_void_i32(self.0, id)
}

///|
let m_menu__set_group_checkable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Menu", b"setGroupCheckable", b"(IZZ)V", false,
)

///|
/// Control whether a particular group of items can show a check mark.
/// Docs: <https://developer.android.com/reference/android/view/Menu#setGroupCheckable(int,%20boolean,%20boolean)>
pub fn Menu::set_group_checkable(
  self : Menu,
  group : Int32,
  checkable : Bool,
  exclusive : Bool,
) -> Unit {
  let args = m_menu__set_group_checkable.borrow_args(3)
  args.set_i32(0, group)
  args.set_bool(1, checkable)
  args.set_bool(2, exclusive)
  m_menu__set_group_checkable.invoke_void(self.0, args)
  m_menu__set_group_checkable.release_args()
}

///|
let m_menu__set_group_divider_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Menu", b"setGroupDividerEnabled", b"(Z)V", false,
)

///|
/// Enable or disable the group dividers.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Menu#setGroupDividerEnabled(boolean)>
pub fn Menu::set_group_divider_enabled(
  self : Menu,
  group_divider_enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_menu__set_group_divider_enabled.invoke_void_bool(
    self.0,
    group_divider_enabled,
  )
}

///|
pub fn Menu::set_group_divider_enabled_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_menu__set_group_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Menu", b"setGroupEnabled", b"(IZ)V", false,
)

///|
/// Enable or disable all menu items that are in the given group.
/// Docs: <https://developer.android.com/reference/android/view/Menu#setGroupEnabled(int,%20boolean)>
pub fn Menu::set_group_enabled(
  self : Menu,
  group : Int32,
  enabled : Bool,
) -> Unit {
  let args = m_menu__set_group_enabled.borrow_args(2)
  args.set_i32(0, group)
  args.set_bool(1, enabled)
  m_menu__set_group_enabled.invoke_void(self.0, args)
  m_menu__set_group_enabled.release_args()
}

///|
let m_menu__set_group_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Menu", b"setGroupVisible", b"(IZ)V", false,
)

///|
/// Show or hide all menu items that are in the given group.
/// Docs: <https://developer.android.com/reference/android/view/Menu#setGroupVisible(int,%20boolean)>
pub fn Menu::set_group_visible(
  self : Menu,
  group : Int32,
  visible : Bool,
) -> Unit {
  let args = m_menu__set_group_visible.borrow_args(2)
  args.set_i32(0, group)
  args.set_bool(1, visible)
  m_menu__set_group_visible.invoke_void(self.0, args)
  m_menu__set_group_visible.release_args()
}

///|
let m_menu__set_qwerty_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Menu", b"setQwertyMode", b"(Z)V", false,
)

///|
/// Control whether the menu should be running in qwerty mode (alphabetic shortcuts) or 12-key mode (numeric shortcuts).
/// Docs: <https://developer.android.com/reference/android/view/Menu#setQwertyMode(boolean)>
pub fn Menu::set_qwerty_mode(self : Menu, is_qwerty : Bool) -> Unit {
  m_menu__set_qwerty_mode.invoke_void_bool(self.0, is_qwerty)
}

///|
let m_menu__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Menu", b"size", b"()I", false,
)

///|
/// Get the number of items in the menu.
/// Docs: <https://developer.android.com/reference/android/view/Menu#size()>
pub fn Menu::size(self : Menu) -> Int32 {
  let value = m_menu__size.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Menu::cast(obj : T) -> Menu? {
  @JniRuntime.cast(obj.as_jobject())
}
