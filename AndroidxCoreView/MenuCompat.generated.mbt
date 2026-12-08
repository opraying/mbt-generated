///|
/// Helper for accessing features in `Menu`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuCompat>
/// java: androidx.core.view.MenuCompat
pub struct MenuCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MenuCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MenuCompat with fn from_jobject(obj) {
  MenuCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for MenuCompat with fn static_class_name() {
  Some(b"androidx/core/view/MenuCompat")
}

///|
pub impl Eq for MenuCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MenuCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MenuCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MenuCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MenuCompat with Eq::{equal, not_equal}

///|
pub extend MenuCompat with Hash::{hash_combine, hash}

///|
pub extend MenuCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for MenuCompat with fn to_repr(self) {
  @debug.Repr::opaque_("MenuCompat", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MenuCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsMenuCompat {
  fn as_menu_compat(Self) -> MenuCompat
}

///|
pub impl IsMenuCompat for MenuCompat with fn as_menu_compat(self) {
  self
}

///|
pub extend MenuCompat with IsMenuCompat::{as_menu_compat}

///|
pub impl @JavaLang.IsObject for MenuCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MenuCompat with @JavaLang.IsObject::{as_object}

///|
let m_menu_compat__set_group_divider_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuCompat", b"setGroupDividerEnabled", b"(Landroid/view/Menu;Z)V",
  true,
)

///|
/// Enable or disable the group dividers.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuCompat#setGroupDividerEnabled(android.view.Menu,%20boolean)>
pub fn[T : @AndroidView.IsMenu] MenuCompat::set_group_divider_enabled(
  menu : T,
  enabled : Bool,
) -> Unit {
  let args = m_menu_compat__set_group_divider_enabled.borrow_args(2)
  let held0 = menu.as_menu().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, enabled)
  m_menu_compat__set_group_divider_enabled.invoke_static_void(args)
  m_menu_compat__set_group_divider_enabled.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_menu_compat__set_show_as_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuCompat", b"setShowAsAction", b"(Landroid/view/MenuItem;I)V",
  true,
)

///|
/// Call `MenuItem#setShowAsAction(int) MenuItem.setShowAsAction()`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuCompat#setShowAsAction(android.view.MenuItem,%20int)>
pub fn[T : @AndroidView.IsMenuItem] MenuCompat::set_show_as_action(
  item : T,
  action_enum : Int32,
) -> Unit {
  let args = m_menu_compat__set_show_as_action.borrow_args(2)
  let held0 = item.as_menu_item().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, action_enum)
  m_menu_compat__set_show_as_action.invoke_static_void(args)
  m_menu_compat__set_show_as_action.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] MenuCompat::cast(obj : T) -> MenuCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
