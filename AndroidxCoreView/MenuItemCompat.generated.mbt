///|
/// Helper for accessing features in `MenuItem`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuItemCompat>
/// java: androidx.core.view.MenuItemCompat
pub struct MenuItemCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MenuItemCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MenuItemCompat with fn from_jobject(obj) {
  MenuItemCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for MenuItemCompat with fn static_class_name() {
  Some(b"androidx/core/view/MenuItemCompat")
}

///|
pub impl Eq for MenuItemCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MenuItemCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MenuItemCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MenuItemCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MenuItemCompat with Eq::{equal, not_equal}

///|
pub extend MenuItemCompat with Hash::{hash_combine, hash}

///|
pub extend MenuItemCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for MenuItemCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MenuItemCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MenuItemCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsMenuItemCompat {
  fn as_menu_item_compat(Self) -> MenuItemCompat
}

///|
pub impl IsMenuItemCompat for MenuItemCompat with fn as_menu_item_compat(self) {
  self
}

///|
pub extend MenuItemCompat with IsMenuItemCompat::{as_menu_item_compat}

///|
pub impl @JavaLang.IsObject for MenuItemCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MenuItemCompat with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuItemCompat#SHOW_AS_ACTION_ALWAYS>
pub const MenuItemCompat_SHOW_AS_ACTION_ALWAYS : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuItemCompat#SHOW_AS_ACTION_COLLAPSE_ACTION_VIEW>
pub const MenuItemCompat_SHOW_AS_ACTION_COLLAPSE_ACTION_VIEW : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuItemCompat#SHOW_AS_ACTION_IF_ROOM>
pub const MenuItemCompat_SHOW_AS_ACTION_IF_ROOM : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuItemCompat#SHOW_AS_ACTION_NEVER>
pub const MenuItemCompat_SHOW_AS_ACTION_NEVER : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuItemCompat#SHOW_AS_ACTION_WITH_TEXT>
pub const MenuItemCompat_SHOW_AS_ACTION_WITH_TEXT : Int32 = 4

///|
let m_menu_item_compat__collapse_action_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuItemCompat", b"collapseActionView", b"(Landroid/view/MenuItem;)Z",
  true,
)

///|
/// Collapse the action view associated with this menu item.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuItemCompat#collapseActionView(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] MenuItemCompat::collapse_action_view(
  item : T,
) -> Bool {
  let value = m_menu_item_compat__collapse_action_view.invoke_static_bool_obj(
    item.as_menu_item().as_jobject(),
  )
  value
}

///|
let m_menu_item_compat__expand_action_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuItemCompat", b"expandActionView", b"(Landroid/view/MenuItem;)Z",
  true,
)

///|
/// Expand the action view associated with this menu item.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuItemCompat#expandActionView(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] MenuItemCompat::expand_action_view(
  item : T,
) -> Bool {
  let value = m_menu_item_compat__expand_action_view.invoke_static_bool_obj(
    item.as_menu_item().as_jobject(),
  )
  value
}

///|
let m_menu_item_compat__get_action_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuItemCompat", b"getActionProvider", b"(Landroid/view/MenuItem;)Landroidx/core/view/ActionProvider;",
  true,
)

///|
/// Gets the `ActionProvider`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuItemCompat#getActionProvider(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] MenuItemCompat::get_action_provider(
  item : T,
) -> ActionProvider? {
  let value = m_menu_item_compat__get_action_provider.invoke_static_obj_obj(
    item.as_menu_item().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ActionProvider::from_jobject(obj))
  }
}

///|
let m_menu_item_compat__get_action_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuItemCompat", b"getActionView", b"(Landroid/view/MenuItem;)Landroid/view/View;",
  true,
)

///|
/// Returns the currently set action view for this menu item.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuItemCompat#getActionView(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] MenuItemCompat::get_action_view(
  item : T,
) -> @AndroidView.View? {
  let value = m_menu_item_compat__get_action_view.invoke_static_obj_obj(
    item.as_menu_item().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_menu_item_compat__get_alphabetic_modifiers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuItemCompat", b"getAlphabeticModifiers", b"(Landroid/view/MenuItem;)I",
  true,
)

///|
/// Return the modifier for this menu item's alphabetic shortcut.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuItemCompat#getAlphabeticModifiers(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] MenuItemCompat::get_alphabetic_modifiers(
  item : T,
) -> Int32 {
  let value = m_menu_item_compat__get_alphabetic_modifiers.invoke_static_i32_obj(
    item.as_menu_item().as_jobject(),
  )
  value
}

///|
let m_menu_item_compat__get_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuItemCompat", b"getContentDescription", b"(Landroid/view/MenuItem;)Ljava/lang/CharSequence;",
  true,
)

///|
/// Retrieve the content description associated with this menu item.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuItemCompat#getContentDescription(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] MenuItemCompat::get_content_description(
  item : T,
) -> @JavaLang.CharSequence? {
  let value = m_menu_item_compat__get_content_description.invoke_static_obj_obj(
    item.as_menu_item().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_menu_item_compat__get_icon_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuItemCompat", b"getIconTintList", b"(Landroid/view/MenuItem;)Landroid/content/res/ColorStateList;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuItemCompat#getIconTintList(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] MenuItemCompat::get_icon_tint_list(
  item : T,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_menu_item_compat__get_icon_tint_list.invoke_static_obj_obj(
    item.as_menu_item().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_menu_item_compat__get_icon_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuItemCompat", b"getIconTintMode", b"(Landroid/view/MenuItem;)Landroid/graphics/PorterDuff$Mode;",
  true,
)

///|
/// Returns the blending mode used to apply the tint to the item's icon, if specified.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuItemCompat#getIconTintMode(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] MenuItemCompat::get_icon_tint_mode(
  item : T,
) -> @AndroidGraphics.PorterDuff_Mode? {
  let value = m_menu_item_compat__get_icon_tint_mode.invoke_static_obj_obj(
    item.as_menu_item().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.PorterDuff_Mode::from_jobject(obj))
  }
}

///|
let m_menu_item_compat__get_numeric_modifiers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuItemCompat", b"getNumericModifiers", b"(Landroid/view/MenuItem;)I",
  true,
)

///|
/// Return the modifiers for this menu item's numeric (12-key) shortcut.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuItemCompat#getNumericModifiers(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] MenuItemCompat::get_numeric_modifiers(
  item : T,
) -> Int32 {
  let value = m_menu_item_compat__get_numeric_modifiers.invoke_static_i32_obj(
    item.as_menu_item().as_jobject(),
  )
  value
}

///|
let m_menu_item_compat__get_tooltip_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuItemCompat", b"getTooltipText", b"(Landroid/view/MenuItem;)Ljava/lang/CharSequence;",
  true,
)

///|
/// Retrieve the tooltip text associated with this menu item.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuItemCompat#getTooltipText(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] MenuItemCompat::get_tooltip_text(
  item : T,
) -> @JavaLang.CharSequence? {
  let value = m_menu_item_compat__get_tooltip_text.invoke_static_obj_obj(
    item.as_menu_item().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_menu_item_compat__is_action_view_expanded : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuItemCompat", b"isActionViewExpanded", b"(Landroid/view/MenuItem;)Z",
  true,
)

///|
/// Returns true if this menu item's action view has been expanded.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuItemCompat#isActionViewExpanded(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] MenuItemCompat::is_action_view_expanded(
  item : T,
) -> Bool {
  let value = m_menu_item_compat__is_action_view_expanded.invoke_static_bool_obj(
    item.as_menu_item().as_jobject(),
  )
  value
}

///|
let m_menu_item_compat__set_action_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuItemCompat", b"setActionProvider", b"(Landroid/view/MenuItem;Landroidx/core/view/ActionProvider;)Landroid/view/MenuItem;",
  true,
)

///|
/// Sets the `ActionProvider` responsible for creating an action view if the item is placed on the action bar.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuItemCompat#setActionProvider(android.view.MenuItem,%20androidx.core.view.ActionProvider)>
pub fn[T0 : @AndroidView.IsMenuItem, T1 : IsActionProvider] MenuItemCompat::set_action_provider(
  item : T0,
  provider : T1?,
) -> @AndroidView.MenuItem? {
  let args = m_menu_item_compat__set_action_provider.borrow_args(2)
  let held0 = item.as_menu_item().as_jobject()
  args.set_obj(0, held0)
  let held1 = match provider {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_action_provider().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_menu_item_compat__set_action_provider.invoke_static_obj(args)
  m_menu_item_compat__set_action_provider.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.MenuItem::from_jobject(obj))
  }
}

///|
let m_menu_item_compat__set_action_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuItemCompat", b"setActionView", b"(Landroid/view/MenuItem;Landroid/view/View;)Landroid/view/MenuItem;",
  true,
)

///|
/// Set an action view for this menu item.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuItemCompat#setActionView(android.view.MenuItem,%20android.view.View)>
pub fn[T0 : @AndroidView.IsMenuItem, T1 : @AndroidView.IsView] MenuItemCompat::set_action_view(
  item : T0,
  view : T1,
) -> @AndroidView.MenuItem? {
  let args = m_menu_item_compat__set_action_view.borrow_args(2)
  let held0 = item.as_menu_item().as_jobject()
  args.set_obj(0, held0)
  let held1 = view.as_view().as_jobject()
  args.set_obj(1, held1)
  let value = m_menu_item_compat__set_action_view.invoke_static_obj(args)
  m_menu_item_compat__set_action_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.MenuItem::from_jobject(obj))
  }
}

///|
let m_menu_item_compat__set_action_view_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuItemCompat", b"setActionView", b"(Landroid/view/MenuItem;I)Landroid/view/MenuItem;",
  true,
)

///|
/// Set an action view for this menu item.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuItemCompat#setActionView(android.view.MenuItem,%20int)>
pub fn[T : @AndroidView.IsMenuItem] MenuItemCompat::set_action_view_int(
  item : T,
  res_id : Int32,
) -> @AndroidView.MenuItem? {
  let args = m_menu_item_compat__set_action_view_int.borrow_args(2)
  let held0 = item.as_menu_item().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, res_id)
  let value = m_menu_item_compat__set_action_view_int.invoke_static_obj(args)
  m_menu_item_compat__set_action_view_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.MenuItem::from_jobject(obj))
  }
}

///|
let m_menu_item_compat__set_alphabetic_shortcut : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuItemCompat", b"setAlphabeticShortcut", b"(Landroid/view/MenuItem;CI)V",
  true,
)

///|
/// Change the alphabetic shortcut associated with this item.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuItemCompat#setAlphabeticShortcut(android.view.MenuItem,%20char,%20int)>
pub fn[T : @AndroidView.IsMenuItem] MenuItemCompat::set_alphabetic_shortcut(
  item : T,
  alpha_char : UInt16,
  alpha_modifiers : Int32,
) -> Unit {
  let args = m_menu_item_compat__set_alphabetic_shortcut.borrow_args(3)
  let held0 = item.as_menu_item().as_jobject()
  args.set_obj(0, held0)
  args.set_u16(1, alpha_char)
  args.set_i32(2, alpha_modifiers)
  m_menu_item_compat__set_alphabetic_shortcut.invoke_static_void(args)
  m_menu_item_compat__set_alphabetic_shortcut.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_menu_item_compat__set_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuItemCompat", b"setContentDescription", b"(Landroid/view/MenuItem;Ljava/lang/CharSequence;)V",
  true,
)

///|
/// Change the content description associated with this menu item.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuItemCompat#setContentDescription(android.view.MenuItem,%20java.lang.CharSequence)>
pub fn[T0 : @AndroidView.IsMenuItem, T1 : @JavaLang.ToCharSequence] MenuItemCompat::set_content_description(
  item : T0,
  content_description : T1,
) -> Unit {
  let args = m_menu_item_compat__set_content_description.borrow_args(2)
  let held0 = item.as_menu_item().as_jobject()
  args.set_obj(0, held0)
  let held1 = content_description.to_char_sequence()
  args.set_obj(1, held1)
  m_menu_item_compat__set_content_description.invoke_static_void(args)
  m_menu_item_compat__set_content_description.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_menu_item_compat__set_icon_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuItemCompat", b"setIconTintList", b"(Landroid/view/MenuItem;Landroid/content/res/ColorStateList;)V",
  true,
)

///|
/// Applies a tint to the item's icon.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuItemCompat#setIconTintList(android.view.MenuItem,%20android.content.res.ColorStateList)>
pub fn[T0 : @AndroidView.IsMenuItem, T1 : @AndroidContentRes.IsColorStateList] MenuItemCompat::set_icon_tint_list(
  item : T0,
  tint : T1?,
) -> Unit {
  let args = m_menu_item_compat__set_icon_tint_list.borrow_args(2)
  let held0 = item.as_menu_item().as_jobject()
  args.set_obj(0, held0)
  let held1 = match tint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  args.set_obj(1, held1)
  m_menu_item_compat__set_icon_tint_list.invoke_static_void(args)
  m_menu_item_compat__set_icon_tint_list.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_menu_item_compat__set_icon_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuItemCompat", b"setIconTintMode", b"(Landroid/view/MenuItem;Landroid/graphics/PorterDuff$Mode;)V",
  true,
)

///|
/// Specifies the blending mode used to apply the tint specified by `#setIconTintList(MenuItem, ColorStateList)` to the item's icon.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuItemCompat#setIconTintMode(android.view.MenuItem,%20android.graphics.PorterDuff.Mode)>
pub fn[T0 : @AndroidView.IsMenuItem, T1 : @AndroidGraphics.IsPorterDuff_Mode] MenuItemCompat::set_icon_tint_mode(
  item : T0,
  tint_mode : T1?,
) -> Unit {
  let args = m_menu_item_compat__set_icon_tint_mode.borrow_args(2)
  let held0 = item.as_menu_item().as_jobject()
  args.set_obj(0, held0)
  let held1 = match tint_mode {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_porter_duff_mode().as_jobject()
  }
  args.set_obj(1, held1)
  m_menu_item_compat__set_icon_tint_mode.invoke_static_void(args)
  m_menu_item_compat__set_icon_tint_mode.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_menu_item_compat__set_numeric_shortcut : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuItemCompat", b"setNumericShortcut", b"(Landroid/view/MenuItem;CI)V",
  true,
)

///|
/// Change the numeric shortcut and modifiers associated with this item.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuItemCompat#setNumericShortcut(android.view.MenuItem,%20char,%20int)>
pub fn[T : @AndroidView.IsMenuItem] MenuItemCompat::set_numeric_shortcut(
  item : T,
  numeric_char : UInt16,
  numeric_modifiers : Int32,
) -> Unit {
  let args = m_menu_item_compat__set_numeric_shortcut.borrow_args(3)
  let held0 = item.as_menu_item().as_jobject()
  args.set_obj(0, held0)
  args.set_u16(1, numeric_char)
  args.set_i32(2, numeric_modifiers)
  m_menu_item_compat__set_numeric_shortcut.invoke_static_void(args)
  m_menu_item_compat__set_numeric_shortcut.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_menu_item_compat__set_on_action_expand_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuItemCompat", b"setOnActionExpandListener", b"(Landroid/view/MenuItem;Landroidx/core/view/MenuItemCompat$OnActionExpandListener;)Landroid/view/MenuItem;",
  true,
)

///|
/// Set an `OnActionExpandListener` on this menu item to be notified when the associated action view is expanded or collapsed.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuItemCompat#setOnActionExpandListener(android.view.MenuItem,%20androidx.core.view.MenuItemCompat.OnActionExpandListener)>
pub fn[
  T0 : @AndroidView.IsMenuItem,
  T1 : IsMenuItemCompat_OnActionExpandListener,
] MenuItemCompat::set_on_action_expand_listener(
  item : T0,
  listener : T1,
) -> @AndroidView.MenuItem? {
  let args = m_menu_item_compat__set_on_action_expand_listener.borrow_args(2)
  let held0 = item.as_menu_item().as_jobject()
  args.set_obj(0, held0)
  let held1 = listener
    .as_menu_item_compat_on_action_expand_listener()
    .as_jobject()
  args.set_obj(1, held1)
  let value = m_menu_item_compat__set_on_action_expand_listener.invoke_static_obj(
    args,
  )
  m_menu_item_compat__set_on_action_expand_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.MenuItem::from_jobject(obj))
  }
}

///|
let m_menu_item_compat__set_shortcut : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuItemCompat", b"setShortcut", b"(Landroid/view/MenuItem;CCII)V",
  true,
)

///|
/// Change both the numeric and alphabetic shortcut associated with this item.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuItemCompat#setShortcut(android.view.MenuItem,%20char,%20char,%20int,%20int)>
pub fn[T : @AndroidView.IsMenuItem] MenuItemCompat::set_shortcut(
  item : T,
  numeric_char : UInt16,
  alpha_char : UInt16,
  numeric_modifiers : Int32,
  alpha_modifiers : Int32,
) -> Unit {
  let args = m_menu_item_compat__set_shortcut.borrow_args(5)
  let held0 = item.as_menu_item().as_jobject()
  args.set_obj(0, held0)
  args.set_u16(1, numeric_char)
  args.set_u16(2, alpha_char)
  args.set_i32(3, numeric_modifiers)
  args.set_i32(4, alpha_modifiers)
  m_menu_item_compat__set_shortcut.invoke_static_void(args)
  m_menu_item_compat__set_shortcut.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_menu_item_compat__set_show_as_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuItemCompat", b"setShowAsAction", b"(Landroid/view/MenuItem;I)V",
  true,
)

///|
/// Sets how this item should display in the presence of a compatible Action Bar.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuItemCompat#setShowAsAction(android.view.MenuItem,%20int)>
pub fn[T : @AndroidView.IsMenuItem] MenuItemCompat::set_show_as_action(
  item : T,
  action_enum : Int32,
) -> Unit {
  let args = m_menu_item_compat__set_show_as_action.borrow_args(2)
  let held0 = item.as_menu_item().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, action_enum)
  m_menu_item_compat__set_show_as_action.invoke_static_void(args)
  m_menu_item_compat__set_show_as_action.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_menu_item_compat__set_tooltip_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuItemCompat", b"setTooltipText", b"(Landroid/view/MenuItem;Ljava/lang/CharSequence;)V",
  true,
)

///|
/// Change the tooltip text associated with this menu item.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuItemCompat#setTooltipText(android.view.MenuItem,%20java.lang.CharSequence)>
pub fn[T0 : @AndroidView.IsMenuItem, T1 : @JavaLang.ToCharSequence] MenuItemCompat::set_tooltip_text(
  item : T0,
  tooltip_text : T1,
) -> Unit {
  let args = m_menu_item_compat__set_tooltip_text.borrow_args(2)
  let held0 = item.as_menu_item().as_jobject()
  args.set_obj(0, held0)
  let held1 = tooltip_text.to_char_sequence()
  args.set_obj(1, held1)
  m_menu_item_compat__set_tooltip_text.invoke_static_void(args)
  m_menu_item_compat__set_tooltip_text.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] MenuItemCompat::cast(
  obj : T,
) -> MenuItemCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
