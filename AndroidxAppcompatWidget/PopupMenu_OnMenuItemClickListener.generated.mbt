///|
/// Interface responsible for receiving menu item click events if the items themselves do not have individual item click listeners.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/PopupMenu.OnMenuItemClickListener>
/// java: androidx.appcompat.widget.PopupMenu$OnMenuItemClickListener
pub struct PopupMenu_OnMenuItemClickListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PopupMenu_OnMenuItemClickListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PopupMenu_OnMenuItemClickListener with fn from_jobject(
  obj,
) {
  PopupMenu_OnMenuItemClickListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for PopupMenu_OnMenuItemClickListener with fn static_class_name() {
  Some(b"androidx/appcompat/widget/PopupMenu$OnMenuItemClickListener")
}

///|
pub impl Eq for PopupMenu_OnMenuItemClickListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PopupMenu_OnMenuItemClickListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PopupMenu_OnMenuItemClickListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PopupMenu_OnMenuItemClickListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PopupMenu_OnMenuItemClickListener with Eq::{equal, not_equal}

///|
pub extend PopupMenu_OnMenuItemClickListener with Hash::{hash_combine, hash}

///|
pub extend PopupMenu_OnMenuItemClickListener with Show::{output, to_string}

///|
pub impl @debug.Debug for PopupMenu_OnMenuItemClickListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PopupMenu_OnMenuItemClickListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PopupMenu_OnMenuItemClickListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsPopupMenu_OnMenuItemClickListener {
  fn as_popup_menu_on_menu_item_click_listener(Self) -> PopupMenu_OnMenuItemClickListener
}

///|
pub impl IsPopupMenu_OnMenuItemClickListener for PopupMenu_OnMenuItemClickListener with fn as_popup_menu_on_menu_item_click_listener(
  self,
) {
  self
}

///|
pub extend PopupMenu_OnMenuItemClickListener with IsPopupMenu_OnMenuItemClickListener::{
  as_popup_menu_on_menu_item_click_listener,
}

///|
pub impl @JavaLang.IsObject for PopupMenu_OnMenuItemClickListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PopupMenu_OnMenuItemClickListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_popup_menu_on_menu_item_click_listener__on_menu_item_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/PopupMenu$OnMenuItemClickListener", b"onMenuItemClick",
  b"(Landroid/view/MenuItem;)Z", false,
)

///|
/// This method will be invoked when a menu item is clicked if the item itself did not already handle the event.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/PopupMenu.OnMenuItemClickListener#onMenuItemClick(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] PopupMenu_OnMenuItemClickListener::on_menu_item_click(
  self : PopupMenu_OnMenuItemClickListener,
  item : T,
) -> Bool {
  let value = m_popup_menu_on_menu_item_click_listener__on_menu_item_click.invoke_bool_obj(
    self.0,
    item.as_menu_item().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] PopupMenu_OnMenuItemClickListener::cast(
  obj : T,
) -> PopupMenu_OnMenuItemClickListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.appcompat.widget.PopupMenu$OnMenuItemClickListener.onMenuItemClick`.
pub fn PopupMenu_OnMenuItemClickListener::implement(
  on_menu_item_click : (@AndroidView.MenuItem?) -> Bool raise?,
) -> PopupMenu_OnMenuItemClickListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/appcompat/widget/PopupMenu$OnMenuItemClickListener"],
    (__sig, __args) => {
      if __sig == "onMenuItemClick(Landroid/view/MenuItem;)Z" &&
        __args.length() >= 1 {
        let __a0 : @AndroidView.MenuItem? = match __args[0] {
          None => None
          Some(obj) => Some(@AndroidView.MenuItem::from_jobject(obj))
        }
        Some(@JniRuntime.box_bool(on_menu_item_click(__a0)))
      } else {
        None
      }
    },
  )
  PopupMenu_OnMenuItemClickListener::from_jobject(__proxy)
}
