///|
/// Static library support version of the framework's `android.widget.PopupMenu`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/PopupMenu>
/// java: androidx.appcompat.widget.PopupMenu
pub struct PopupMenu(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PopupMenu with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PopupMenu with fn from_jobject(obj) {
  PopupMenu(obj)
}

///|
pub impl @JniRuntime.JavaObject for PopupMenu with fn static_class_name() {
  Some(b"androidx/appcompat/widget/PopupMenu")
}

///|
pub impl Eq for PopupMenu with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PopupMenu with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PopupMenu with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PopupMenu with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PopupMenu with Eq::{equal, not_equal}

///|
pub extend PopupMenu with Hash::{hash_combine, hash}

///|
pub extend PopupMenu with Show::{output, to_string}

///|
pub impl @debug.Debug for PopupMenu with fn to_repr(self) {
  @debug.Repr::opaque_("PopupMenu", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend PopupMenu with @debug.Debug::{to_repr}

///|
pub(open) trait IsPopupMenu {
  fn as_popup_menu(Self) -> PopupMenu
}

///|
pub impl IsPopupMenu for PopupMenu with fn as_popup_menu(self) {
  self
}

///|
pub extend PopupMenu with IsPopupMenu::{as_popup_menu}

///|
pub impl @JavaLang.IsObject for PopupMenu with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PopupMenu with @JavaLang.IsObject::{as_object}

///|
let m_popup_menu__dismiss : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/PopupMenu", b"dismiss", b"()V", false,
)

///|
/// Dismiss the menu popup.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/PopupMenu#dismiss()>
pub fn PopupMenu::dismiss(self : PopupMenu) -> Unit {
  m_popup_menu__dismiss.invoke_void_0(self.0)
}

///|
let m_popup_menu__drag_to_open_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/PopupMenu", b"getDragToOpenListener", b"()Landroid/view/View$OnTouchListener;",
  false,
)

///|
/// Returns an `View.OnTouchListener` that can be added to the anchor view to implement drag-to-open behavior.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/PopupMenu#getDragToOpenListener()>
pub fn PopupMenu::drag_to_open_listener(
  self : PopupMenu,
) -> @AndroidView.View_OnTouchListener {
  let value = m_popup_menu__drag_to_open_listener.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.View_OnTouchListener::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.View_OnTouchListener::from_jobject(obj)
  }
}

///|
let m_popup_menu__gravity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/PopupMenu", b"getGravity", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/PopupMenu#getGravity()>
pub fn PopupMenu::gravity(self : PopupMenu) -> Int32 {
  let value = m_popup_menu__gravity.invoke_i32_0(self.0)
  value
}

///|
let m_popup_menu__inflate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/PopupMenu", b"inflate", b"(I)V", false,
)

///|
/// Inflate a menu resource into this PopupMenu.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/PopupMenu#inflate(int)>
pub fn PopupMenu::inflate(self : PopupMenu, menu_res : Int32) -> Unit {
  m_popup_menu__inflate.invoke_void_i32(self.0, menu_res)
}

///|
let m_popup_menu__menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/PopupMenu", b"getMenu", b"()Landroid/view/Menu;", false,
)

///|
/// Returns the `Menu` associated with this popup.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/PopupMenu#getMenu()>
pub fn PopupMenu::menu(self : PopupMenu) -> @AndroidView.Menu {
  let value = m_popup_menu__menu.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.Menu::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.Menu::from_jobject(obj)
  }
}

///|
let m_popup_menu__menu_inflater : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/PopupMenu", b"getMenuInflater", b"()Landroid/view/MenuInflater;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/PopupMenu#getMenuInflater()>
pub fn PopupMenu::menu_inflater(self : PopupMenu) -> @AndroidView.MenuInflater {
  let value = m_popup_menu__menu_inflater.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.MenuInflater::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.MenuInflater::from_jobject(obj)
  }
}

///|
let m_popup_menu__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/PopupMenu", b"<init>", b"(Landroid/content/Context;Landroid/view/View;)V",
  false,
)

///|
/// Constructor to create a new popup menu with an anchor view.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/PopupMenu#PopupMenu(android.content.Context,%20android.view.View)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidView.IsView] PopupMenu::new(
  context : T0,
  anchor : T1,
) -> PopupMenu {
  let args = m_popup_menu__new.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = anchor.as_view().as_jobject()
  args.set_obj(1, held1)
  let made = m_popup_menu__new.invoke_new(args)
  m_popup_menu__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => PopupMenu::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PopupMenu::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_popup_menu__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/PopupMenu", b"<init>", b"(Landroid/content/Context;Landroid/view/View;I)V",
  false,
)

///|
/// Constructor to create a new popup menu with an anchor view and alignment gravity.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/PopupMenu#PopupMenu(android.content.Context,%20android.view.View,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidView.IsView] PopupMenu::new_int(
  context : T0,
  anchor : T1,
  gravity : Int32,
) -> PopupMenu {
  let args = m_popup_menu__new_int.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = anchor.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, gravity)
  let made = m_popup_menu__new_int.invoke_new(args)
  m_popup_menu__new_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => PopupMenu::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PopupMenu::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_popup_menu__new_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/PopupMenu", b"<init>", b"(Landroid/content/Context;Landroid/view/View;III)V",
  false,
)

///|
/// Constructor a create a new popup menu with a specific style.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/PopupMenu#PopupMenu(android.content.Context,%20android.view.View,%20int,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidView.IsView] PopupMenu::new_int_int_int(
  context : T0,
  anchor : T1,
  gravity : Int32,
  popup_style_attr : Int32,
  popup_style_res : Int32,
) -> PopupMenu {
  let args = m_popup_menu__new_int_int_int.borrow_args(5)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = anchor.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, gravity)
  args.set_i32(3, popup_style_attr)
  args.set_i32(4, popup_style_res)
  let made = m_popup_menu__new_int_int_int.invoke_new(args)
  m_popup_menu__new_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => PopupMenu::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PopupMenu::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_popup_menu__set_force_show_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/PopupMenu", b"setForceShowIcon", b"(Z)V", false,
)

///|
/// Sets whether the popup menu's adapter is forced to show icons in the menu item views.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/PopupMenu#setForceShowIcon(boolean)>
pub fn PopupMenu::set_force_show_icon(
  self : PopupMenu,
  force_show_icon : Bool,
) -> Unit {
  m_popup_menu__set_force_show_icon.invoke_void_bool(self.0, force_show_icon)
}

///|
let m_popup_menu__set_gravity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/PopupMenu", b"setGravity", b"(I)V", false,
)

///|
/// Sets the gravity used to align the popup window to its anchor view.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/PopupMenu#setGravity(int)>
pub fn PopupMenu::set_gravity(self : PopupMenu, gravity : Int32) -> Unit {
  m_popup_menu__set_gravity.invoke_void_i32(self.0, gravity)
}

///|
let m_popup_menu__set_on_dismiss_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/PopupMenu", b"setOnDismissListener", b"(Landroidx/appcompat/widget/PopupMenu$OnDismissListener;)V",
  false,
)

///|
/// Sets a listener that will be notified when this menu is dismissed.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/PopupMenu#setOnDismissListener(androidx.appcompat.widget.PopupMenu.OnDismissListener)>
pub fn[T : IsPopupMenu_OnDismissListener] PopupMenu::set_on_dismiss_listener(
  self : PopupMenu,
  listener : T,
) -> Unit {
  m_popup_menu__set_on_dismiss_listener.invoke_void_obj(
    self.0,
    listener.as_popup_menu_on_dismiss_listener().as_jobject(),
  )
}

///|
let m_popup_menu__set_on_menu_item_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/PopupMenu", b"setOnMenuItemClickListener", b"(Landroidx/appcompat/widget/PopupMenu$OnMenuItemClickListener;)V",
  false,
)

///|
/// Sets a listener that will be notified when the user selects an item from the menu.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/PopupMenu#setOnMenuItemClickListener(androidx.appcompat.widget.PopupMenu.OnMenuItemClickListener)>
pub fn[T : IsPopupMenu_OnMenuItemClickListener] PopupMenu::set_on_menu_item_click_listener(
  self : PopupMenu,
  listener : T,
) -> Unit {
  m_popup_menu__set_on_menu_item_click_listener.invoke_void_obj(
    self.0,
    listener.as_popup_menu_on_menu_item_click_listener().as_jobject(),
  )
}

///|
let m_popup_menu__show : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/PopupMenu", b"show", b"()V", false,
)

///|
/// Show the menu popup anchored to the view specified during construction.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/PopupMenu#show()>
pub fn PopupMenu::show(self : PopupMenu) -> Unit {
  m_popup_menu__show.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] PopupMenu::cast(obj : T) -> PopupMenu? {
  @JniRuntime.cast(obj.as_jobject())
}
