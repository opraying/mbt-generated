///|
/// Interface definition for a callback to be invoked when a menu item marked with `MenuItem#SHOW_AS_ACTION_COLLAPSE_ACTION_VIEW` is expanded or collapsed.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem.OnActionExpandListener>
/// java: android.view.MenuItem$OnActionExpandListener
pub struct MenuItem_OnActionExpandListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MenuItem_OnActionExpandListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MenuItem_OnActionExpandListener with fn from_jobject(
  obj,
) {
  MenuItem_OnActionExpandListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for MenuItem_OnActionExpandListener with fn static_class_name() {
  Some(b"android/view/MenuItem$OnActionExpandListener")
}

///|
pub impl Eq for MenuItem_OnActionExpandListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MenuItem_OnActionExpandListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MenuItem_OnActionExpandListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MenuItem_OnActionExpandListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MenuItem_OnActionExpandListener with Eq::{equal, not_equal}

///|
pub extend MenuItem_OnActionExpandListener with Hash::{hash_combine, hash}

///|
pub extend MenuItem_OnActionExpandListener with Show::{output, to_string}

///|
pub impl @debug.Debug for MenuItem_OnActionExpandListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MenuItem_OnActionExpandListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MenuItem_OnActionExpandListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsMenuItem_OnActionExpandListener {
  fn as_menu_item_on_action_expand_listener(Self) -> MenuItem_OnActionExpandListener
}

///|
pub impl IsMenuItem_OnActionExpandListener for MenuItem_OnActionExpandListener with fn as_menu_item_on_action_expand_listener(
  self,
) {
  self
}

///|
pub extend MenuItem_OnActionExpandListener with IsMenuItem_OnActionExpandListener::{
  as_menu_item_on_action_expand_listener,
}

///|
pub impl @JavaLang.IsObject for MenuItem_OnActionExpandListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MenuItem_OnActionExpandListener with @JavaLang.IsObject::{as_object}

///|
let m_menu_item_on_action_expand_listener__on_menu_item_action_collapse : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem$OnActionExpandListener", b"onMenuItemActionCollapse", b"(Landroid/view/MenuItem;)Z",
  false,
)

///|
/// Called when a menu item with `MenuItem#SHOW_AS_ACTION_COLLAPSE_ACTION_VIEW` is collapsed.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem.OnActionExpandListener#onMenuItemActionCollapse(android.view.MenuItem)>
pub fn[T : IsMenuItem] MenuItem_OnActionExpandListener::on_menu_item_action_collapse(
  self : MenuItem_OnActionExpandListener,
  item : T,
) -> Bool {
  let value = m_menu_item_on_action_expand_listener__on_menu_item_action_collapse.invoke_bool_obj(
    self.0,
    item.as_menu_item().as_jobject(),
  )
  value
}

///|
let m_menu_item_on_action_expand_listener__on_menu_item_action_expand : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem$OnActionExpandListener", b"onMenuItemActionExpand", b"(Landroid/view/MenuItem;)Z",
  false,
)

///|
/// Called when a menu item with `MenuItem#SHOW_AS_ACTION_COLLAPSE_ACTION_VIEW` is expanded.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem.OnActionExpandListener#onMenuItemActionExpand(android.view.MenuItem)>
pub fn[T : IsMenuItem] MenuItem_OnActionExpandListener::on_menu_item_action_expand(
  self : MenuItem_OnActionExpandListener,
  item : T,
) -> Bool {
  let value = m_menu_item_on_action_expand_listener__on_menu_item_action_expand.invoke_bool_obj(
    self.0,
    item.as_menu_item().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] MenuItem_OnActionExpandListener::cast(
  obj : T,
) -> MenuItem_OnActionExpandListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.MenuItem$OnActionExpandListener`.
pub fn MenuItem_OnActionExpandListener::implement(
  on_menu_item_action_expand? : (MenuItem) -> Bool raise?,
  on_menu_item_action_collapse? : (MenuItem) -> Bool raise?,
) -> MenuItem_OnActionExpandListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/MenuItem$OnActionExpandListener"],
    (__sig, __args) => {
      if __sig == "onMenuItemActionExpand(Landroid/view/MenuItem;)Z" &&
        __args.length() >= 1 {
        match on_menu_item_action_expand {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : MenuItem = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                MenuItem::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => MenuItem::from_jobject(obj)
            }
            Some(@JniRuntime.box_bool(__cb(__a0)))
          }
        }
      } else if __sig == "onMenuItemActionCollapse(Landroid/view/MenuItem;)Z" &&
        __args.length() >= 1 {
        match on_menu_item_action_collapse {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : MenuItem = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                MenuItem::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => MenuItem::from_jobject(obj)
            }
            Some(@JniRuntime.box_bool(__cb(__a0)))
          }
        }
      } else {
        None
      }
    },
  )
  MenuItem_OnActionExpandListener::from_jobject(__proxy)
}
