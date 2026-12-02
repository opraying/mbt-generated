/// Helper class for implementing `MenuHost`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuHostHelper>
/// java: androidx.core.view.MenuHostHelper
pub struct MenuHostHelper(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for MenuHostHelper with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for MenuHostHelper with from_jobject(obj) {
  MenuHostHelper(obj)
}

pub impl @JniRuntime.JavaObject for MenuHostHelper with static_class_name() {
  Some(b"androidx/core/view/MenuHostHelper")
}

pub impl Eq for MenuHostHelper with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for MenuHostHelper with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for MenuHostHelper with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend MenuHostHelper with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend MenuHostHelper with Eq::{equal, not_equal}

pub extend MenuHostHelper with Hash::{hash_combine, hash}

pub extend MenuHostHelper with Show::{output, to_string}

pub impl @debug.Debug for MenuHostHelper with to_repr(self) {
  @debug.Repr::opaque_("MenuHostHelper", @debug.Repr::literal(self.0.to_string()))
}

pub extend MenuHostHelper with @debug.Debug::{to_repr}

pub(open) trait IsMenuHostHelper {
  as_menu_host_helper(Self) -> MenuHostHelper
}

pub impl IsMenuHostHelper for MenuHostHelper with as_menu_host_helper(self) {
  self
}

pub extend MenuHostHelper with IsMenuHostHelper::{as_menu_host_helper}

pub impl @JavaLang.IsObject for MenuHostHelper with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend MenuHostHelper with @JavaLang.IsObject::{as_object}

let m_menu_host_helper__add_menu_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/MenuHostHelper", b"addMenuProvider", b"(Landroidx/core/view/MenuProvider;)V", false)
/// Adds the given `MenuProvider` to the helper.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuHostHelper#addMenuProvider(androidx.core.view.MenuProvider)>
pub fn[T : IsMenuProvider] MenuHostHelper::add_menu_provider(self : MenuHostHelper, provider : T) -> Unit {
  m_menu_host_helper__add_menu_provider.invoke_void_obj(self.0, provider.as_menu_provider().as_jobject())
}

let m_menu_host_helper__add_menu_provider_lifecycle_owner : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/MenuHostHelper", b"addMenuProvider", b"(Landroidx/core/view/MenuProvider;Landroidx/lifecycle/LifecycleOwner;)V", false)
/// Adds the given `MenuProvider` to the helper.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuHostHelper#addMenuProvider(androidx.core.view.MenuProvider,%20androidx.lifecycle.LifecycleOwner)>
pub fn[T0 : IsMenuProvider, T1 : @AndroidxLifecycle.IsLifecycleOwner] MenuHostHelper::add_menu_provider_lifecycle_owner(self : MenuHostHelper, provider : T0, owner : T1) -> Unit {
  let args = m_menu_host_helper__add_menu_provider_lifecycle_owner.borrow_args(2)
  let held0 = provider.as_menu_provider().as_jobject()
  args.set_obj(0, held0)
  let held1 = owner.as_lifecycle_owner().as_jobject()
  args.set_obj(1, held1)
  m_menu_host_helper__add_menu_provider_lifecycle_owner.invoke_void(self.0, args)
  m_menu_host_helper__add_menu_provider_lifecycle_owner.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_menu_host_helper__add_menu_provider_lifecycle_owner_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/MenuHostHelper", b"addMenuProvider", b"(Landroidx/core/view/MenuProvider;Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Lifecycle$State;)V", false)
/// Adds the given `MenuProvider` to the helper once the given `LifecycleOwner` reaches the given `Lifecycle.State`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuHostHelper#addMenuProvider(androidx.core.view.MenuProvider,%20androidx.lifecycle.LifecycleOwner,%20androidx.lifecycle.Lifecycle.State)>
pub fn[T0 : IsMenuProvider, T1 : @AndroidxLifecycle.IsLifecycleOwner, T2 : @AndroidxLifecycle.IsLifecycle_State] MenuHostHelper::add_menu_provider_lifecycle_owner_state(self : MenuHostHelper, provider : T0, owner : T1, state : T2) -> Unit {
  let args = m_menu_host_helper__add_menu_provider_lifecycle_owner_state.borrow_args(3)
  let held0 = provider.as_menu_provider().as_jobject()
  args.set_obj(0, held0)
  let held1 = owner.as_lifecycle_owner().as_jobject()
  args.set_obj(1, held1)
  let held2 = state.as_lifecycle_state().as_jobject()
  args.set_obj(2, held2)
  m_menu_host_helper__add_menu_provider_lifecycle_owner_state.invoke_void(self.0, args)
  m_menu_host_helper__add_menu_provider_lifecycle_owner_state.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

let m_menu_host_helper__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/MenuHostHelper", b"<init>", b"(Ljava/lang/Runnable;)V", false)
/// Construct a new MenuHostHelper.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuHostHelper#MenuHostHelper(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] MenuHostHelper::new(on_invalidate_menu_callback : T) -> MenuHostHelper {
  let made = m_menu_host_helper__new.invoke_new_obj(on_invalidate_menu_callback.as_runnable().as_jobject())
  match made {
    Some(obj) => MenuHostHelper::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MenuHostHelper::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_menu_host_helper__on_create_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/MenuHostHelper", b"onCreateMenu", b"(Landroid/view/Menu;Landroid/view/MenuInflater;)V", false)
/// Inflates the entire `Menu`, which will include all `MenuItem`s provided by all current `MenuProvider`s.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuHostHelper#onCreateMenu(android.view.Menu,%20android.view.MenuInflater)>
pub fn[T0 : @AndroidView.IsMenu, T1 : @AndroidView.IsMenuInflater] MenuHostHelper::on_create_menu(self : MenuHostHelper, menu : T0, menu_inflater : T1) -> Unit {
  let args = m_menu_host_helper__on_create_menu.borrow_args(2)
  let held0 = menu.as_menu().as_jobject()
  args.set_obj(0, held0)
  let held1 = menu_inflater.as_menu_inflater().as_jobject()
  args.set_obj(1, held1)
  m_menu_host_helper__on_create_menu.invoke_void(self.0, args)
  m_menu_host_helper__on_create_menu.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_menu_host_helper__on_menu_closed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/MenuHostHelper", b"onMenuClosed", b"(Landroid/view/Menu;)V", false)
/// Called when the given `Menu`, which was provided by one of the current `MenuProvider`s, is closed.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuHostHelper#onMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] MenuHostHelper::on_menu_closed(self : MenuHostHelper, menu : T) -> Unit {
  m_menu_host_helper__on_menu_closed.invoke_void_obj(self.0, menu.as_menu().as_jobject())
}

let m_menu_host_helper__on_menu_item_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/MenuHostHelper", b"onMenuItemSelected", b"(Landroid/view/MenuItem;)Z", false)
/// Called whenever one of the menu items from any of the current `MenuProvider`s is selected.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuHostHelper#onMenuItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] MenuHostHelper::on_menu_item_selected(self : MenuHostHelper, item : T) -> Bool {
  let value = m_menu_host_helper__on_menu_item_selected.invoke_bool_obj(self.0, item.as_menu_item().as_jobject())
  value
}

let m_menu_host_helper__on_prepare_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/MenuHostHelper", b"onPrepareMenu", b"(Landroid/view/Menu;)V", false)
/// Called right before the given `Menu`, which was provided by one of the current `MenuProvider`s, is to be shown.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuHostHelper#onPrepareMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] MenuHostHelper::on_prepare_menu(self : MenuHostHelper, menu : T) -> Unit {
  m_menu_host_helper__on_prepare_menu.invoke_void_obj(self.0, menu.as_menu().as_jobject())
}

let m_menu_host_helper__remove_menu_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/MenuHostHelper", b"removeMenuProvider", b"(Landroidx/core/view/MenuProvider;)V", false)
/// Removes the given `MenuProvider` from the helper.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuHostHelper#removeMenuProvider(androidx.core.view.MenuProvider)>
pub fn[T : IsMenuProvider] MenuHostHelper::remove_menu_provider(self : MenuHostHelper, provider : T) -> Unit {
  m_menu_host_helper__remove_menu_provider.invoke_void_obj(self.0, provider.as_menu_provider().as_jobject())
}

pub fn[T : @JniRuntime.JavaObject] MenuHostHelper::cast(obj : T) -> MenuHostHelper? {
  @JniRuntime.cast(obj.as_jobject())
}

