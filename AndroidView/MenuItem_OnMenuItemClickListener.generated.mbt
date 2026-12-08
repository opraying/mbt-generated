///|
/// Interface definition for a callback to be invoked when a menu item is clicked.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem.OnMenuItemClickListener>
/// java: android.view.MenuItem$OnMenuItemClickListener
pub struct MenuItem_OnMenuItemClickListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MenuItem_OnMenuItemClickListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MenuItem_OnMenuItemClickListener with fn from_jobject(
  obj,
) {
  MenuItem_OnMenuItemClickListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for MenuItem_OnMenuItemClickListener with fn static_class_name() {
  Some(b"android/view/MenuItem$OnMenuItemClickListener")
}

///|
pub impl Eq for MenuItem_OnMenuItemClickListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MenuItem_OnMenuItemClickListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MenuItem_OnMenuItemClickListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MenuItem_OnMenuItemClickListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MenuItem_OnMenuItemClickListener with Eq::{equal, not_equal}

///|
pub extend MenuItem_OnMenuItemClickListener with Hash::{hash_combine, hash}

///|
pub extend MenuItem_OnMenuItemClickListener with Show::{output, to_string}

///|
pub impl @debug.Debug for MenuItem_OnMenuItemClickListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MenuItem_OnMenuItemClickListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MenuItem_OnMenuItemClickListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsMenuItem_OnMenuItemClickListener {
  fn as_menu_item_on_menu_item_click_listener(Self) -> MenuItem_OnMenuItemClickListener
}

///|
pub impl IsMenuItem_OnMenuItemClickListener for MenuItem_OnMenuItemClickListener with fn as_menu_item_on_menu_item_click_listener(
  self,
) {
  self
}

///|
pub extend MenuItem_OnMenuItemClickListener with IsMenuItem_OnMenuItemClickListener::{
  as_menu_item_on_menu_item_click_listener,
}

///|
pub impl @JavaLang.IsObject for MenuItem_OnMenuItemClickListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MenuItem_OnMenuItemClickListener with @JavaLang.IsObject::{as_object}

///|
let m_menu_item_on_menu_item_click_listener__on_menu_item_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MenuItem$OnMenuItemClickListener", b"onMenuItemClick", b"(Landroid/view/MenuItem;)Z",
  false,
)

///|
/// Called when a menu item has been invoked.
/// Docs: <https://developer.android.com/reference/android/view/MenuItem.OnMenuItemClickListener#onMenuItemClick(android.view.MenuItem)>
pub fn[T : IsMenuItem] MenuItem_OnMenuItemClickListener::on_menu_item_click(
  self : MenuItem_OnMenuItemClickListener,
  item : T,
) -> Bool {
  let value = m_menu_item_on_menu_item_click_listener__on_menu_item_click.invoke_bool_obj(
    self.0,
    item.as_menu_item().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] MenuItem_OnMenuItemClickListener::cast(
  obj : T,
) -> MenuItem_OnMenuItemClickListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.MenuItem$OnMenuItemClickListener.onMenuItemClick`.
pub fn MenuItem_OnMenuItemClickListener::implement(
  on_menu_item_click : (MenuItem) -> Bool raise?,
) -> MenuItem_OnMenuItemClickListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/MenuItem$OnMenuItemClickListener"],
    (__sig, __args) => {
      if __sig == "onMenuItemClick(Landroid/view/MenuItem;)Z" &&
        __args.length() >= 1 {
        let __a0 : MenuItem = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            MenuItem::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => MenuItem::from_jobject(obj)
        }
        Some(@JniRuntime.box_bool(on_menu_item_click(__a0)))
      } else {
        None
      }
    },
  )
  MenuItem_OnMenuItemClickListener::from_jobject(__proxy)
}
