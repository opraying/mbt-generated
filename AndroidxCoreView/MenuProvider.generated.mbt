///|
/// Interface for indicating that a component will be supplying `MenuItem`s to the component owning the app bar.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuProvider>
/// java: androidx.core.view.MenuProvider
pub struct MenuProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MenuProvider with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MenuProvider with fn from_jobject(obj) {
  MenuProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for MenuProvider with fn static_class_name() {
  Some(b"androidx/core/view/MenuProvider")
}

///|
pub impl Eq for MenuProvider with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MenuProvider with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MenuProvider with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MenuProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MenuProvider with Eq::{equal, not_equal}

///|
pub extend MenuProvider with Hash::{hash_combine, hash}

///|
pub extend MenuProvider with Show::{output, to_string}

///|
pub impl @debug.Debug for MenuProvider with fn to_repr(self) {
  @debug.Repr::opaque_("MenuProvider", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MenuProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsMenuProvider {
  fn as_menu_provider(Self) -> MenuProvider
}

///|
pub impl IsMenuProvider for MenuProvider with fn as_menu_provider(self) {
  self
}

///|
pub extend MenuProvider with IsMenuProvider::{as_menu_provider}

///|
pub impl @JavaLang.IsObject for MenuProvider with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MenuProvider with @JavaLang.IsObject::{as_object}

///|
let m_menu_provider__on_create_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuProvider", b"onCreateMenu", b"(Landroid/view/Menu;Landroid/view/MenuInflater;)V",
  false,
)

///|
/// Called by the `MenuHost` to allow the `MenuProvider` to inflate `MenuItem`s into the menu.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuProvider#onCreateMenu(android.view.Menu,%20android.view.MenuInflater)>
pub fn[T0 : @AndroidView.IsMenu, T1 : @AndroidView.IsMenuInflater] MenuProvider::on_create_menu(
  self : MenuProvider,
  menu : T0,
  menu_inflater : T1,
) -> Unit {
  m_menu_provider__on_create_menu.invoke_void_obj_obj(
    self.0,
    menu.as_menu().as_jobject(),
    menu_inflater.as_menu_inflater().as_jobject(),
  )
}

///|
let m_menu_provider__on_menu_closed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuProvider", b"onMenuClosed", b"(Landroid/view/Menu;)V",
  false,
)

///|
/// Called by the `MenuHost` when the `Menu` is closed.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuProvider#onMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] MenuProvider::on_menu_closed(
  self : MenuProvider,
  menu : T,
) -> Unit {
  m_menu_provider__on_menu_closed.invoke_void_obj(
    self.0,
    menu.as_menu().as_jobject(),
  )
}

///|
let m_menu_provider__on_menu_item_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuProvider", b"onMenuItemSelected", b"(Landroid/view/MenuItem;)Z",
  false,
)

///|
/// Called by the `MenuHost` when a `MenuItem` is selected from the menu.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuProvider#onMenuItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] MenuProvider::on_menu_item_selected(
  self : MenuProvider,
  menu_item : T,
) -> Bool {
  let value = m_menu_provider__on_menu_item_selected.invoke_bool_obj(
    self.0,
    menu_item.as_menu_item().as_jobject(),
  )
  value
}

///|
let m_menu_provider__on_prepare_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuProvider", b"onPrepareMenu", b"(Landroid/view/Menu;)V",
  false,
)

///|
/// Called by the `MenuHost` right before the `Menu` is shown.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuProvider#onPrepareMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] MenuProvider::on_prepare_menu(
  self : MenuProvider,
  menu : T,
) -> Unit {
  m_menu_provider__on_prepare_menu.invoke_void_obj(
    self.0,
    menu.as_menu().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] MenuProvider::cast(obj : T) -> MenuProvider? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.view.MenuProvider`.
pub fn MenuProvider::implement(
  on_create_menu? : (@AndroidView.Menu, @AndroidView.MenuInflater) -> Unit raise?,
  on_menu_item_selected? : (@AndroidView.MenuItem) -> Bool raise?,
) -> MenuProvider raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/view/MenuProvider"],
    (__sig, __args) => {
      if __sig ==
        "onCreateMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V" &&
        __args.length() >= 2 {
        match on_create_menu {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidView.Menu = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                @AndroidView.Menu::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @AndroidView.Menu::from_jobject(obj)
            }
            let __a1 : @AndroidView.MenuInflater = match __args[1] {
              None => {
                @JniRuntime.abort_null()
                @AndroidView.MenuInflater::from_jobject(
                  @JniRuntime.null_object(),
                )
              }
              Some(obj) => @AndroidView.MenuInflater::from_jobject(obj)
            }
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig == "onMenuItemSelected(Landroid/view/MenuItem;)Z" &&
        __args.length() >= 1 {
        match on_menu_item_selected {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : @AndroidView.MenuItem = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                @AndroidView.MenuItem::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @AndroidView.MenuItem::from_jobject(obj)
            }
            Some(@JniRuntime.box_bool(__cb(__a0)))
          }
        }
      } else {
        None
      }
    },
  )
  MenuProvider::from_jobject(__proxy)
}
