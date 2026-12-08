///|
/// Interface definition for a callback to be invoked when a menu item marked with #SHOW_AS_ACTION_COLLAPSE_ACTION_VIEW} is expanded or collapsed.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuItemCompat.OnActionExpandListener>
/// java: androidx.core.view.MenuItemCompat$OnActionExpandListener
pub struct MenuItemCompat_OnActionExpandListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MenuItemCompat_OnActionExpandListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MenuItemCompat_OnActionExpandListener with fn from_jobject(
  obj,
) {
  MenuItemCompat_OnActionExpandListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for MenuItemCompat_OnActionExpandListener with fn static_class_name() {
  Some(b"androidx/core/view/MenuItemCompat$OnActionExpandListener")
}

///|
pub impl Eq for MenuItemCompat_OnActionExpandListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MenuItemCompat_OnActionExpandListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MenuItemCompat_OnActionExpandListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MenuItemCompat_OnActionExpandListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MenuItemCompat_OnActionExpandListener with Eq::{equal, not_equal}

///|
pub extend MenuItemCompat_OnActionExpandListener with Hash::{hash_combine, hash}

///|
pub extend MenuItemCompat_OnActionExpandListener with Show::{output, to_string}

///|
pub impl @debug.Debug for MenuItemCompat_OnActionExpandListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MenuItemCompat_OnActionExpandListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MenuItemCompat_OnActionExpandListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsMenuItemCompat_OnActionExpandListener {
  fn as_menu_item_compat_on_action_expand_listener(Self) -> MenuItemCompat_OnActionExpandListener
}

///|
pub impl IsMenuItemCompat_OnActionExpandListener for MenuItemCompat_OnActionExpandListener with fn as_menu_item_compat_on_action_expand_listener(
  self,
) {
  self
}

///|
pub extend MenuItemCompat_OnActionExpandListener with IsMenuItemCompat_OnActionExpandListener::{
  as_menu_item_compat_on_action_expand_listener,
}

///|
pub impl @JavaLang.IsObject for MenuItemCompat_OnActionExpandListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MenuItemCompat_OnActionExpandListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_menu_item_compat_on_action_expand_listener__on_menu_item_action_collapse : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuItemCompat$OnActionExpandListener", b"onMenuItemActionCollapse",
  b"(Landroid/view/MenuItem;)Z", false,
)

///|
/// Called when a menu item with `#SHOW_AS_ACTION_COLLAPSE_ACTION_VIEW` is collapsed.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuItemCompat.OnActionExpandListener#onMenuItemActionCollapse(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] MenuItemCompat_OnActionExpandListener::on_menu_item_action_collapse(
  self : MenuItemCompat_OnActionExpandListener,
  item : T,
) -> Bool {
  let value = m_menu_item_compat_on_action_expand_listener__on_menu_item_action_collapse.invoke_bool_obj(
    self.0,
    item.as_menu_item().as_jobject(),
  )
  value
}

///|
let m_menu_item_compat_on_action_expand_listener__on_menu_item_action_expand : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuItemCompat$OnActionExpandListener", b"onMenuItemActionExpand",
  b"(Landroid/view/MenuItem;)Z", false,
)

///|
/// Called when a menu item with `#SHOW_AS_ACTION_COLLAPSE_ACTION_VIEW` is expanded.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuItemCompat.OnActionExpandListener#onMenuItemActionExpand(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] MenuItemCompat_OnActionExpandListener::on_menu_item_action_expand(
  self : MenuItemCompat_OnActionExpandListener,
  item : T,
) -> Bool {
  let value = m_menu_item_compat_on_action_expand_listener__on_menu_item_action_expand.invoke_bool_obj(
    self.0,
    item.as_menu_item().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] MenuItemCompat_OnActionExpandListener::cast(
  obj : T,
) -> MenuItemCompat_OnActionExpandListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.view.MenuItemCompat$OnActionExpandListener`.
pub fn MenuItemCompat_OnActionExpandListener::implement(
  on_menu_item_action_expand? : (@AndroidView.MenuItem?) -> Bool raise?,
  on_menu_item_action_collapse? : (@AndroidView.MenuItem?) -> Bool raise?,
) -> MenuItemCompat_OnActionExpandListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/view/MenuItemCompat$OnActionExpandListener"],
    (__sig, __args) => {
      if __sig == "onMenuItemActionExpand(Landroid/view/MenuItem;)Z" &&
        __args.length() >= 1 {
        match on_menu_item_action_expand {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : @AndroidView.MenuItem? = match __args[0] {
              None => None
              Some(obj) => Some(@AndroidView.MenuItem::from_jobject(obj))
            }
            Some(@JniRuntime.box_bool(__cb(__a0)))
          }
        }
      } else if __sig == "onMenuItemActionCollapse(Landroid/view/MenuItem;)Z" &&
        __args.length() >= 1 {
        match on_menu_item_action_collapse {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : @AndroidView.MenuItem? = match __args[0] {
              None => None
              Some(obj) => Some(@AndroidView.MenuItem::from_jobject(obj))
            }
            Some(@JniRuntime.box_bool(__cb(__a0)))
          }
        }
      } else {
        None
      }
    },
  )
  MenuItemCompat_OnActionExpandListener::from_jobject(__proxy)
}
