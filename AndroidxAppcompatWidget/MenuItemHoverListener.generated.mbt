///|
/// An interface notified when a menu item is hovered.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/MenuItemHoverListener>
/// java: androidx.appcompat.widget.MenuItemHoverListener
pub struct MenuItemHoverListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MenuItemHoverListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MenuItemHoverListener with fn from_jobject(
  obj,
) {
  MenuItemHoverListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for MenuItemHoverListener with fn static_class_name() {
  Some(b"androidx/appcompat/widget/MenuItemHoverListener")
}

///|
pub impl Eq for MenuItemHoverListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MenuItemHoverListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MenuItemHoverListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MenuItemHoverListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MenuItemHoverListener with Eq::{equal, not_equal}

///|
pub extend MenuItemHoverListener with Hash::{hash_combine, hash}

///|
pub extend MenuItemHoverListener with Show::{output, to_string}

///|
pub impl @debug.Debug for MenuItemHoverListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MenuItemHoverListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MenuItemHoverListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsMenuItemHoverListener {
  fn as_menu_item_hover_listener(Self) -> MenuItemHoverListener
}

///|
pub impl IsMenuItemHoverListener for MenuItemHoverListener with fn as_menu_item_hover_listener(
  self,
) {
  self
}

///|
pub extend MenuItemHoverListener with IsMenuItemHoverListener::{
  as_menu_item_hover_listener,
}

///|
pub impl @JavaLang.IsObject for MenuItemHoverListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MenuItemHoverListener with @JavaLang.IsObject::{as_object}

///|
let m_menu_item_hover_listener__on_item_hover_enter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/MenuItemHoverListener", b"onItemHoverEnter", b"(Landroidx/appcompat/view/menu/MenuBuilder;Landroid/view/MenuItem;)V",
  false,
)

///|
/// Called when hover enters a menu item.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/MenuItemHoverListener#onItemHoverEnter(androidx.appcompat.view.menu.MenuBuilder,%20android.view.MenuItem)>
pub fn[
  T0 : @AndroidxAppcompatViewMenu.IsMenuBuilder,
  T1 : @AndroidView.IsMenuItem,
] MenuItemHoverListener::on_item_hover_enter(
  self : MenuItemHoverListener,
  menu : T0,
  item : T1,
) -> Unit {
  m_menu_item_hover_listener__on_item_hover_enter.invoke_void_obj_obj(
    self.0,
    menu.as_menu_builder().as_jobject(),
    item.as_menu_item().as_jobject(),
  )
}

///|
let m_menu_item_hover_listener__on_item_hover_exit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/MenuItemHoverListener", b"onItemHoverExit", b"(Landroidx/appcompat/view/menu/MenuBuilder;Landroid/view/MenuItem;)V",
  false,
)

///|
/// Called when hover exits a menu item.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/MenuItemHoverListener#onItemHoverExit(androidx.appcompat.view.menu.MenuBuilder,%20android.view.MenuItem)>
pub fn[
  T0 : @AndroidxAppcompatViewMenu.IsMenuBuilder,
  T1 : @AndroidView.IsMenuItem,
] MenuItemHoverListener::on_item_hover_exit(
  self : MenuItemHoverListener,
  menu : T0,
  item : T1,
) -> Unit {
  m_menu_item_hover_listener__on_item_hover_exit.invoke_void_obj_obj(
    self.0,
    menu.as_menu_builder().as_jobject(),
    item.as_menu_item().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] MenuItemHoverListener::cast(
  obj : T,
) -> MenuItemHoverListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.appcompat.widget.MenuItemHoverListener`.
pub fn MenuItemHoverListener::implement(
  on_item_hover_exit? : (
    @AndroidxAppcompatViewMenu.MenuBuilder,
    @AndroidView.MenuItem,
  ) -> Unit raise?,
  on_item_hover_enter? : (
    @AndroidxAppcompatViewMenu.MenuBuilder,
    @AndroidView.MenuItem,
  ) -> Unit raise?,
) -> MenuItemHoverListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/appcompat/widget/MenuItemHoverListener"],
    (__sig, __args) => {
      if __sig ==
        "onItemHoverExit(Landroidx/appcompat/view/menu/MenuBuilder;Landroid/view/MenuItem;)V" &&
        __args.length() >= 2 {
        match on_item_hover_exit {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidxAppcompatViewMenu.MenuBuilder = match
              __args[0] {
              None => {
                @JniRuntime.abort_null()
                @AndroidxAppcompatViewMenu.MenuBuilder::from_jobject(
                  @JniRuntime.null_object(),
                )
              }
              Some(obj) =>
                @AndroidxAppcompatViewMenu.MenuBuilder::from_jobject(obj)
            }
            let __a1 : @AndroidView.MenuItem = match __args[1] {
              None => {
                @JniRuntime.abort_null()
                @AndroidView.MenuItem::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @AndroidView.MenuItem::from_jobject(obj)
            }
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig ==
        "onItemHoverEnter(Landroidx/appcompat/view/menu/MenuBuilder;Landroid/view/MenuItem;)V" &&
        __args.length() >= 2 {
        match on_item_hover_enter {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidxAppcompatViewMenu.MenuBuilder = match
              __args[0] {
              None => {
                @JniRuntime.abort_null()
                @AndroidxAppcompatViewMenu.MenuBuilder::from_jobject(
                  @JniRuntime.null_object(),
                )
              }
              Some(obj) =>
                @AndroidxAppcompatViewMenu.MenuBuilder::from_jobject(obj)
            }
            let __a1 : @AndroidView.MenuItem = match __args[1] {
              None => {
                @JniRuntime.abort_null()
                @AndroidView.MenuItem::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @AndroidView.MenuItem::from_jobject(obj)
            }
            __cb(__a0, __a1)
            None
          }
        }
      } else {
        None
      }
    },
  )
  MenuItemHoverListener::from_jobject(__proxy)
}
