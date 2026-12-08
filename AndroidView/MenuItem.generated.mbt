///|
/// Interface for direct access to a previously created menu item.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem>
/// java: android.view.MenuItem
pub struct MenuItem(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MenuItem with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MenuItem with fn from_jobject(obj) {
  MenuItem(obj)
}

///|
pub impl @JniRuntime.JavaObject for MenuItem with fn static_class_name() {
  Some(b"android/view/MenuItem")
}

///|
pub impl Eq for MenuItem with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MenuItem with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MenuItem with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MenuItem with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MenuItem with Eq::{equal, not_equal}

///|
pub extend MenuItem with Hash::{hash_combine, hash}

///|
pub extend MenuItem with Show::{output, to_string}

///|
pub impl @debug.Debug for MenuItem with fn to_repr(self) {
  @debug.Repr::opaque_("MenuItem", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MenuItem with @debug.Debug::{to_repr}

///|
pub(open) trait IsMenuItem {
  fn as_menu_item(Self) -> MenuItem
}

///|
pub impl IsMenuItem for MenuItem with fn as_menu_item(self) {
  self
}

///|
pub extend MenuItem with IsMenuItem::{as_menu_item}

///|
pub impl @JavaLang.IsObject for MenuItem with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MenuItem with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#SHOW_AS_ACTION_ALWAYS>
pub const MenuItem_SHOW_AS_ACTION_ALWAYS : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#SHOW_AS_ACTION_COLLAPSE_ACTION_VIEW>
pub const MenuItem_SHOW_AS_ACTION_COLLAPSE_ACTION_VIEW : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#SHOW_AS_ACTION_IF_ROOM>
pub const MenuItem_SHOW_AS_ACTION_IF_ROOM : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#SHOW_AS_ACTION_NEVER>
pub const MenuItem_SHOW_AS_ACTION_NEVER : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#SHOW_AS_ACTION_WITH_TEXT>
pub const MenuItem_SHOW_AS_ACTION_WITH_TEXT : Int32 = 4

///|
let m_menu_item__action_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"getActionProvider", b"()Landroid/view/ActionProvider;",
  false,
)

///|
/// Gets the `ActionProvider`.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#getActionProvider()>
pub fn MenuItem::action_provider(self : MenuItem) -> ActionProvider? {
  let value = m_menu_item__action_provider.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ActionProvider::from_jobject(obj))
  }
}

///|
let m_menu_item__action_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"getActionView", b"()Landroid/view/View;", false,
)

///|
/// Returns the currently set action view for this menu item.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#getActionView()>
pub fn MenuItem::action_view(self : MenuItem) -> View? {
  let value = m_menu_item__action_view.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(View::from_jobject(obj))
  }
}

///|
let m_menu_item__alphabetic_modifiers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"getAlphabeticModifiers", b"()I", false,
)

///|
/// Return the modifier for this menu item's alphabetic shortcut.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#getAlphabeticModifiers()>
pub fn MenuItem::alphabetic_modifiers(self : MenuItem) -> Int32 {
  let value = m_menu_item__alphabetic_modifiers.invoke_i32_0(self.0)
  value
}

///|
let m_menu_item__alphabetic_shortcut : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"getAlphabeticShortcut", b"()C", false,
)

///|
/// Return the char for this menu item's alphabetic shortcut.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#getAlphabeticShortcut()>
pub fn MenuItem::alphabetic_shortcut(self : MenuItem) -> UInt16 {
  let value = m_menu_item__alphabetic_shortcut.invoke_char_0(self.0)
  value
}

///|
let m_menu_item__collapse_action_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"collapseActionView", b"()Z", false,
)

///|
/// Collapse the action view associated with this menu item.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#collapseActionView()>
pub fn MenuItem::collapse_action_view(self : MenuItem) -> Bool {
  let value = m_menu_item__collapse_action_view.invoke_bool_0(self.0)
  value
}

///|
let m_menu_item__content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"getContentDescription", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Retrieve the content description associated with this menu item.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#getContentDescription()>
pub fn MenuItem::content_description(
  self : MenuItem,
) -> @JavaLang.CharSequence? {
  let value = m_menu_item__content_description.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_menu_item__expand_action_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"expandActionView", b"()Z", false,
)

///|
/// Expand the action view associated with this menu item.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#expandActionView()>
pub fn MenuItem::expand_action_view(self : MenuItem) -> Bool {
  let value = m_menu_item__expand_action_view.invoke_bool_0(self.0)
  value
}

///|
let m_menu_item__group_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"getGroupId", b"()I", false,
)

///|
/// Return the group identifier that this menu item is part of.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#getGroupId()>
pub fn MenuItem::group_id(self : MenuItem) -> Int32 {
  let value = m_menu_item__group_id.invoke_i32_0(self.0)
  value
}

///|
let m_menu_item__has_sub_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"hasSubMenu", b"()Z", false,
)

///|
/// Check whether this item has an associated sub-menu.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#hasSubMenu()>
pub fn MenuItem::has_sub_menu(self : MenuItem) -> Bool {
  let value = m_menu_item__has_sub_menu.invoke_bool_0(self.0)
  value
}

///|
let m_menu_item__icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"getIcon", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Returns the icon for this item as a Drawable (getting it from resources if it hasn't been loaded before).
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#getIcon()>
pub fn MenuItem::icon(self : MenuItem) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_menu_item__icon.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_menu_item__icon_tint_blend_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"getIconTintBlendMode", b"()Landroid/graphics/BlendMode;",
  false,
)

///|
/// Returns the blending mode used to apply the tint to this item's icon, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#getIconTintBlendMode()>
pub fn MenuItem::icon_tint_blend_mode(
  self : MenuItem,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_menu_item__icon_tint_blend_mode.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.BlendMode::from_jobject(obj))
  }
}

///|
pub fn MenuItem::icon_tint_blend_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_menu_item__icon_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"getIconTintList", b"()Landroid/content/res/ColorStateList;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#getIconTintList()>
pub fn MenuItem::icon_tint_list(
  self : MenuItem,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_menu_item__icon_tint_list.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_menu_item__icon_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"getIconTintMode", b"()Landroid/graphics/PorterDuff$Mode;",
  false,
)

///|
/// Returns the blending mode used to apply the tint to this item's icon, if specified.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#getIconTintMode()>
pub fn MenuItem::icon_tint_mode(
  self : MenuItem,
) -> @AndroidGraphics.PorterDuff_Mode? {
  let value = m_menu_item__icon_tint_mode.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.PorterDuff_Mode::from_jobject(obj))
  }
}

///|
let m_menu_item__intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"getIntent", b"()Landroid/content/Intent;", false,
)

///|
/// Return the Intent associated with this item.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#getIntent()>
pub fn MenuItem::intent(self : MenuItem) -> @AndroidContent.Intent? {
  let value = m_menu_item__intent.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

///|
let m_menu_item__is_action_view_expanded : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"isActionViewExpanded", b"()Z", false,
)

///|
/// Returns true if this menu item's action view has been expanded.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#isActionViewExpanded()>
pub fn MenuItem::is_action_view_expanded(self : MenuItem) -> Bool {
  let value = m_menu_item__is_action_view_expanded.invoke_bool_0(self.0)
  value
}

///|
let m_menu_item__is_checkable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"isCheckable", b"()Z", false,
)

///|
/// Return whether the item can currently display a check mark.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#isCheckable()>
pub fn MenuItem::is_checkable(self : MenuItem) -> Bool {
  let value = m_menu_item__is_checkable.invoke_bool_0(self.0)
  value
}

///|
let m_menu_item__is_checked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"isChecked", b"()Z", false,
)

///|
/// Return whether the item is currently displaying a check mark.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#isChecked()>
pub fn MenuItem::is_checked(self : MenuItem) -> Bool {
  let value = m_menu_item__is_checked.invoke_bool_0(self.0)
  value
}

///|
let m_menu_item__is_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"isEnabled", b"()Z", false,
)

///|
/// Return the enabled state of the menu item.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#isEnabled()>
pub fn MenuItem::is_enabled(self : MenuItem) -> Bool {
  let value = m_menu_item__is_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_menu_item__is_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"isVisible", b"()Z", false,
)

///|
/// Return the visibility of the menu item.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#isVisible()>
pub fn MenuItem::is_visible(self : MenuItem) -> Bool {
  let value = m_menu_item__is_visible.invoke_bool_0(self.0)
  value
}

///|
let m_menu_item__item_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"getItemId", b"()I", false,
)

///|
/// Return the identifier for this menu item.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#getItemId()>
pub fn MenuItem::item_id(self : MenuItem) -> Int32 {
  let value = m_menu_item__item_id.invoke_i32_0(self.0)
  value
}

///|
let m_menu_item__menu_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"getMenuInfo", b"()Landroid/view/ContextMenu$ContextMenuInfo;",
  false,
)

///|
/// Gets the extra information linked to this menu item.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#getMenuInfo()>
pub fn MenuItem::menu_info(self : MenuItem) -> ContextMenu_ContextMenuInfo? {
  let value = m_menu_item__menu_info.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ContextMenu_ContextMenuInfo::from_jobject(obj))
  }
}

///|
let m_menu_item__numeric_modifiers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"getNumericModifiers", b"()I", false,
)

///|
/// Return the modifiers for this menu item's numeric (12-key) shortcut.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#getNumericModifiers()>
pub fn MenuItem::numeric_modifiers(self : MenuItem) -> Int32 {
  let value = m_menu_item__numeric_modifiers.invoke_i32_0(self.0)
  value
}

///|
let m_menu_item__numeric_shortcut : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"getNumericShortcut", b"()C", false,
)

///|
/// Return the char for this menu item's numeric (12-key) shortcut.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#getNumericShortcut()>
pub fn MenuItem::numeric_shortcut(self : MenuItem) -> UInt16 {
  let value = m_menu_item__numeric_shortcut.invoke_char_0(self.0)
  value
}

///|
let m_menu_item__order : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"getOrder", b"()I", false,
)

///|
/// Return the category and order within the category of this item.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#getOrder()>
pub fn MenuItem::order(self : MenuItem) -> Int32 {
  let value = m_menu_item__order.invoke_i32_0(self.0)
  value
}

///|
let m_menu_item__set_action_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"setActionProvider", b"(Landroid/view/ActionProvider;)Landroid/view/MenuItem;",
  false,
)

///|
/// Sets the `ActionProvider` responsible for creating an action view if the item is placed on the action bar.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#setActionProvider(android.view.ActionProvider)>
pub fn[T : IsActionProvider] MenuItem::set_action_provider(
  self : MenuItem,
  action_provider : T?,
) -> MenuItem {
  let held0 = match action_provider {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_action_provider().as_jobject()
  }
  let value = m_menu_item__set_action_provider.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      MenuItem::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MenuItem::from_jobject(obj)
  }
}

///|
let m_menu_item__set_action_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"setActionView", b"(Landroid/view/View;)Landroid/view/MenuItem;",
  false,
)

///|
/// Set an action view for this menu item.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#setActionView(android.view.View)>
pub fn[T : IsView] MenuItem::set_action_view(
  self : MenuItem,
  view : T?,
) -> MenuItem {
  let held0 = match view {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view().as_jobject()
  }
  let value = m_menu_item__set_action_view.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      MenuItem::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MenuItem::from_jobject(obj)
  }
}

///|
let m_menu_item__set_action_view_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"setActionView", b"(I)Landroid/view/MenuItem;", false,
)

///|
/// Set an action view for this menu item.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#setActionView(int)>
pub fn MenuItem::set_action_view_int(
  self : MenuItem,
  res_id : Int32,
) -> MenuItem {
  let value = m_menu_item__set_action_view_int.invoke_obj_i32(self.0, res_id)
  match value {
    None => {
      @JniRuntime.abort_null()
      MenuItem::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MenuItem::from_jobject(obj)
  }
}

///|
let m_menu_item__set_alphabetic_shortcut : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"setAlphabeticShortcut", b"(C)Landroid/view/MenuItem;",
  false,
)

///|
/// Change the alphabetic shortcut associated with this item.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#setAlphabeticShortcut(char)>
pub fn MenuItem::set_alphabetic_shortcut(
  self : MenuItem,
  alpha_char : UInt16,
) -> MenuItem {
  let args = m_menu_item__set_alphabetic_shortcut.borrow_args(1)
  args.set_u16(0, alpha_char)
  let value = m_menu_item__set_alphabetic_shortcut.invoke_obj(self.0, args)
  m_menu_item__set_alphabetic_shortcut.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      MenuItem::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MenuItem::from_jobject(obj)
  }
}

///|
let m_menu_item__set_alphabetic_shortcut_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"setAlphabeticShortcut", b"(CI)Landroid/view/MenuItem;",
  false,
)

///|
/// Change the alphabetic shortcut associated with this item.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#setAlphabeticShortcut(char,%20int)>
pub fn MenuItem::set_alphabetic_shortcut_int(
  self : MenuItem,
  alpha_char : UInt16,
  alpha_modifiers : Int32,
) -> MenuItem {
  let args = m_menu_item__set_alphabetic_shortcut_int.borrow_args(2)
  args.set_u16(0, alpha_char)
  args.set_i32(1, alpha_modifiers)
  let value = m_menu_item__set_alphabetic_shortcut_int.invoke_obj(self.0, args)
  m_menu_item__set_alphabetic_shortcut_int.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      MenuItem::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MenuItem::from_jobject(obj)
  }
}

///|
let m_menu_item__set_checkable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"setCheckable", b"(Z)Landroid/view/MenuItem;", false,
)

///|
/// Control whether this item can display a check mark.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#setCheckable(boolean)>
pub fn MenuItem::set_checkable(self : MenuItem, checkable : Bool) -> MenuItem {
  let args = m_menu_item__set_checkable.borrow_args(1)
  args.set_bool(0, checkable)
  let value = m_menu_item__set_checkable.invoke_obj(self.0, args)
  m_menu_item__set_checkable.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      MenuItem::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MenuItem::from_jobject(obj)
  }
}

///|
let m_menu_item__set_checked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"setChecked", b"(Z)Landroid/view/MenuItem;", false,
)

///|
/// Control whether this item is shown with a check mark.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#setChecked(boolean)>
pub fn MenuItem::set_checked(self : MenuItem, checked : Bool) -> MenuItem {
  let args = m_menu_item__set_checked.borrow_args(1)
  args.set_bool(0, checked)
  let value = m_menu_item__set_checked.invoke_obj(self.0, args)
  m_menu_item__set_checked.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      MenuItem::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MenuItem::from_jobject(obj)
  }
}

///|
let m_menu_item__set_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"setContentDescription", b"(Ljava/lang/CharSequence;)Landroid/view/MenuItem;",
  false,
)

///|
/// Change the content description associated with this menu item.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#setContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] MenuItem::set_content_description(
  self : MenuItem,
  content_description : T,
) -> MenuItem {
  let value = m_menu_item__set_content_description.invoke_obj_obj(
    self.0,
    content_description.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MenuItem::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MenuItem::from_jobject(obj)
  }
}

///|
let m_menu_item__set_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"setEnabled", b"(Z)Landroid/view/MenuItem;", false,
)

///|
/// Sets whether the menu item is enabled.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#setEnabled(boolean)>
pub fn MenuItem::set_enabled(self : MenuItem, enabled : Bool) -> MenuItem {
  let args = m_menu_item__set_enabled.borrow_args(1)
  args.set_bool(0, enabled)
  let value = m_menu_item__set_enabled.invoke_obj(self.0, args)
  m_menu_item__set_enabled.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      MenuItem::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MenuItem::from_jobject(obj)
  }
}

///|
let m_menu_item__set_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"setIcon", b"(Landroid/graphics/drawable/Drawable;)Landroid/view/MenuItem;",
  false,
)

///|
/// Change the icon associated with this item.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#setIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] MenuItem::set_icon(
  self : MenuItem,
  icon : T?,
) -> MenuItem {
  let held0 = match icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  let value = m_menu_item__set_icon.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      MenuItem::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MenuItem::from_jobject(obj)
  }
}

///|
let m_menu_item__set_icon_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"setIcon", b"(I)Landroid/view/MenuItem;", false,
)

///|
/// Change the icon associated with this item.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#setIcon(int)>
pub fn MenuItem::set_icon_int(self : MenuItem, icon_res : Int32) -> MenuItem {
  let value = m_menu_item__set_icon_int.invoke_obj_i32(self.0, icon_res)
  match value {
    None => {
      @JniRuntime.abort_null()
      MenuItem::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MenuItem::from_jobject(obj)
  }
}

///|
let m_menu_item__set_icon_tint_blend_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"setIconTintBlendMode", b"(Landroid/graphics/BlendMode;)Landroid/view/MenuItem;",
  false,
)

///|
/// Specifies the blending mode used to apply the tint specified by `#setIconTintList(ColorStateList)` to this item's icon.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#setIconTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] MenuItem::set_icon_tint_blend_mode(
  self : MenuItem,
  blend_mode : T?,
) -> MenuItem raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match blend_mode {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_blend_mode().as_jobject()
  }
  let value = m_menu_item__set_icon_tint_blend_mode.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MenuItem::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MenuItem::from_jobject(obj)
  }
}

///|
pub fn MenuItem::set_icon_tint_blend_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_menu_item__set_icon_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"setIconTintList", b"(Landroid/content/res/ColorStateList;)Landroid/view/MenuItem;",
  false,
)

///|
/// Applies a tint to this item's icon.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#setIconTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] MenuItem::set_icon_tint_list(
  self : MenuItem,
  tint : T?,
) -> MenuItem {
  let held0 = match tint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  let value = m_menu_item__set_icon_tint_list.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      MenuItem::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MenuItem::from_jobject(obj)
  }
}

///|
let m_menu_item__set_icon_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"setIconTintMode", b"(Landroid/graphics/PorterDuff$Mode;)Landroid/view/MenuItem;",
  false,
)

///|
/// Specifies the blending mode used to apply the tint specified by `#setIconTintList(ColorStateList)` to this item's icon.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#setIconTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] MenuItem::set_icon_tint_mode(
  self : MenuItem,
  tint_mode : T?,
) -> MenuItem {
  let held0 = match tint_mode {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_porter_duff_mode().as_jobject()
  }
  let value = m_menu_item__set_icon_tint_mode.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      MenuItem::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MenuItem::from_jobject(obj)
  }
}

///|
let m_menu_item__set_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"setIntent", b"(Landroid/content/Intent;)Landroid/view/MenuItem;",
  false,
)

///|
/// Change the Intent associated with this item.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#setIntent(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] MenuItem::set_intent(
  self : MenuItem,
  intent : T?,
) -> MenuItem {
  let held0 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  let value = m_menu_item__set_intent.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      MenuItem::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MenuItem::from_jobject(obj)
  }
}

///|
let m_menu_item__set_numeric_shortcut : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"setNumericShortcut", b"(C)Landroid/view/MenuItem;",
  false,
)

///|
/// Change the numeric shortcut associated with this item.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#setNumericShortcut(char)>
pub fn MenuItem::set_numeric_shortcut(
  self : MenuItem,
  numeric_char : UInt16,
) -> MenuItem {
  let args = m_menu_item__set_numeric_shortcut.borrow_args(1)
  args.set_u16(0, numeric_char)
  let value = m_menu_item__set_numeric_shortcut.invoke_obj(self.0, args)
  m_menu_item__set_numeric_shortcut.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      MenuItem::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MenuItem::from_jobject(obj)
  }
}

///|
let m_menu_item__set_numeric_shortcut_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"setNumericShortcut", b"(CI)Landroid/view/MenuItem;",
  false,
)

///|
/// Change the numeric shortcut and modifiers associated with this item.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#setNumericShortcut(char,%20int)>
pub fn MenuItem::set_numeric_shortcut_int(
  self : MenuItem,
  numeric_char : UInt16,
  numeric_modifiers : Int32,
) -> MenuItem {
  let args = m_menu_item__set_numeric_shortcut_int.borrow_args(2)
  args.set_u16(0, numeric_char)
  args.set_i32(1, numeric_modifiers)
  let value = m_menu_item__set_numeric_shortcut_int.invoke_obj(self.0, args)
  m_menu_item__set_numeric_shortcut_int.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      MenuItem::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MenuItem::from_jobject(obj)
  }
}

///|
let m_menu_item__set_on_action_expand_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"setOnActionExpandListener", b"(Landroid/view/MenuItem$OnActionExpandListener;)Landroid/view/MenuItem;",
  false,
)

///|
/// Set an `OnActionExpandListener` on this menu item to be notified when the associated action view is expanded or collapsed.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#setOnActionExpandListener(android.view.MenuItem.OnActionExpandListener)>
pub fn[T : IsMenuItem_OnActionExpandListener] MenuItem::set_on_action_expand_listener(
  self : MenuItem,
  listener : T?,
) -> MenuItem {
  let held0 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_menu_item_on_action_expand_listener().as_jobject()
  }
  let value = m_menu_item__set_on_action_expand_listener.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MenuItem::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MenuItem::from_jobject(obj)
  }
}

///|
let m_menu_item__set_on_menu_item_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"setOnMenuItemClickListener", b"(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;",
  false,
)

///|
/// Set a custom listener for invocation of this menu item.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#setOnMenuItemClickListener(android.view.MenuItem.OnMenuItemClickListener)>
pub fn[T : IsMenuItem_OnMenuItemClickListener] MenuItem::set_on_menu_item_click_listener(
  self : MenuItem,
  menu_item_click_listener : T?,
) -> MenuItem {
  let held0 = match menu_item_click_listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_menu_item_on_menu_item_click_listener().as_jobject()
  }
  let value = m_menu_item__set_on_menu_item_click_listener.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MenuItem::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MenuItem::from_jobject(obj)
  }
}

///|
let m_menu_item__set_shortcut : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"setShortcut", b"(CC)Landroid/view/MenuItem;", false,
)

///|
/// Change both the numeric and alphabetic shortcut associated with this item.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#setShortcut(char,%20char)>
pub fn MenuItem::set_shortcut(
  self : MenuItem,
  numeric_char : UInt16,
  alpha_char : UInt16,
) -> MenuItem {
  let args = m_menu_item__set_shortcut.borrow_args(2)
  args.set_u16(0, numeric_char)
  args.set_u16(1, alpha_char)
  let value = m_menu_item__set_shortcut.invoke_obj(self.0, args)
  m_menu_item__set_shortcut.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      MenuItem::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MenuItem::from_jobject(obj)
  }
}

///|
let m_menu_item__set_shortcut_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"setShortcut", b"(CCII)Landroid/view/MenuItem;", false,
)

///|
/// Change both the numeric and alphabetic shortcut associated with this item.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#setShortcut(char,%20char,%20int,%20int)>
pub fn MenuItem::set_shortcut_int_int(
  self : MenuItem,
  numeric_char : UInt16,
  alpha_char : UInt16,
  numeric_modifiers : Int32,
  alpha_modifiers : Int32,
) -> MenuItem {
  let args = m_menu_item__set_shortcut_int_int.borrow_args(4)
  args.set_u16(0, numeric_char)
  args.set_u16(1, alpha_char)
  args.set_i32(2, numeric_modifiers)
  args.set_i32(3, alpha_modifiers)
  let value = m_menu_item__set_shortcut_int_int.invoke_obj(self.0, args)
  m_menu_item__set_shortcut_int_int.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      MenuItem::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MenuItem::from_jobject(obj)
  }
}

///|
let m_menu_item__set_show_as_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"setShowAsAction", b"(I)V", false,
)

///|
/// Sets how this item should display in the presence of an Action Bar.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#setShowAsAction(int)>
pub fn MenuItem::set_show_as_action(
  self : MenuItem,
  action_enum : Int32,
) -> Unit {
  m_menu_item__set_show_as_action.invoke_void_i32(self.0, action_enum)
}

///|
let m_menu_item__set_show_as_action_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"setShowAsActionFlags", b"(I)Landroid/view/MenuItem;",
  false,
)

///|
/// Sets how this item should display in the presence of an Action Bar.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#setShowAsActionFlags(int)>
pub fn MenuItem::set_show_as_action_flags(
  self : MenuItem,
  action_enum : Int32,
) -> MenuItem {
  let value = m_menu_item__set_show_as_action_flags.invoke_obj_i32(
    self.0,
    action_enum,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MenuItem::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MenuItem::from_jobject(obj)
  }
}

///|
let m_menu_item__set_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"setTitle", b"(Ljava/lang/CharSequence;)Landroid/view/MenuItem;",
  false,
)

///|
/// Change the title associated with this item.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] MenuItem::set_title(
  self : MenuItem,
  title : T,
) -> MenuItem {
  let value = m_menu_item__set_title.invoke_obj_obj(
    self.0,
    title.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MenuItem::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MenuItem::from_jobject(obj)
  }
}

///|
let m_menu_item__set_title_condensed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"setTitleCondensed", b"(Ljava/lang/CharSequence;)Landroid/view/MenuItem;",
  false,
)

///|
/// Change the condensed title associated with this item.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#setTitleCondensed(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] MenuItem::set_title_condensed(
  self : MenuItem,
  title : T,
) -> MenuItem {
  let value = m_menu_item__set_title_condensed.invoke_obj_obj(
    self.0,
    title.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MenuItem::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MenuItem::from_jobject(obj)
  }
}

///|
let m_menu_item__set_title_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"setTitle", b"(I)Landroid/view/MenuItem;", false,
)

///|
/// Change the title associated with this item.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#setTitle(int)>
pub fn MenuItem::set_title_int(self : MenuItem, title : Int32) -> MenuItem {
  let value = m_menu_item__set_title_int.invoke_obj_i32(self.0, title)
  match value {
    None => {
      @JniRuntime.abort_null()
      MenuItem::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MenuItem::from_jobject(obj)
  }
}

///|
let m_menu_item__set_tooltip_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"setTooltipText", b"(Ljava/lang/CharSequence;)Landroid/view/MenuItem;",
  false,
)

///|
/// Change the tooltip text associated with this menu item.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#setTooltipText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] MenuItem::set_tooltip_text(
  self : MenuItem,
  tooltip_text : T,
) -> MenuItem {
  let value = m_menu_item__set_tooltip_text.invoke_obj_obj(
    self.0,
    tooltip_text.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MenuItem::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MenuItem::from_jobject(obj)
  }
}

///|
let m_menu_item__set_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"setVisible", b"(Z)Landroid/view/MenuItem;", false,
)

///|
/// Sets the visibility of the menu item.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#setVisible(boolean)>
pub fn MenuItem::set_visible(self : MenuItem, visible : Bool) -> MenuItem {
  let args = m_menu_item__set_visible.borrow_args(1)
  args.set_bool(0, visible)
  let value = m_menu_item__set_visible.invoke_obj(self.0, args)
  m_menu_item__set_visible.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      MenuItem::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MenuItem::from_jobject(obj)
  }
}

///|
let m_menu_item__sub_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"getSubMenu", b"()Landroid/view/SubMenu;", false,
)

///|
/// Get the sub-menu to be invoked when this item is selected, if it has one.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#getSubMenu()>
pub fn MenuItem::sub_menu(self : MenuItem) -> SubMenu? {
  let value = m_menu_item__sub_menu.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SubMenu::from_jobject(obj))
  }
}

///|
let m_menu_item__title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"getTitle", b"()Ljava/lang/CharSequence;", false,
)

///|
/// Retrieve the current title of the item.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#getTitle()>
pub fn MenuItem::title(self : MenuItem) -> @JavaLang.CharSequence? {
  let value = m_menu_item__title.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_menu_item__title_condensed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"getTitleCondensed", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Retrieve the current condensed title of the item.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#getTitleCondensed()>
pub fn MenuItem::title_condensed(self : MenuItem) -> @JavaLang.CharSequence? {
  let value = m_menu_item__title_condensed.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_menu_item__tooltip_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem", b"getTooltipText", b"()Ljava/lang/CharSequence;", false,
)

///|
/// Retrieve the tooltip text associated with this menu item.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem#getTooltipText()>
pub fn MenuItem::tooltip_text(self : MenuItem) -> @JavaLang.CharSequence? {
  let value = m_menu_item__tooltip_text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MenuItem::cast(obj : T) -> MenuItem? {
  @JniRuntime.cast(obj.as_jobject())
}
