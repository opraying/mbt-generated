///|
/// This class is a mediator for accomplishing a given task, for example sharing a file.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ActionProvider>
/// java: androidx.core.view.ActionProvider
pub struct ActionProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionProvider with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionProvider with fn from_jobject(obj) {
  ActionProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionProvider with fn static_class_name() {
  Some(b"androidx/core/view/ActionProvider")
}

///|
pub impl Eq for ActionProvider with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionProvider with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionProvider with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionProvider with Eq::{equal, not_equal}

///|
pub extend ActionProvider with Hash::{hash_combine, hash}

///|
pub extend ActionProvider with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionProvider with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActionProvider",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionProvider {
  fn as_action_provider(Self) -> ActionProvider
}

///|
pub impl IsActionProvider for ActionProvider with fn as_action_provider(self) {
  self
}

///|
pub extend ActionProvider with IsActionProvider::{as_action_provider}

///|
pub impl @JavaLang.IsObject for ActionProvider with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActionProvider with @JavaLang.IsObject::{as_object}

///|
let m_action_provider__context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ActionProvider", b"getContext", b"()Landroid/content/Context;",
  false,
)

///|
/// Gets the context associated with this action provider.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ActionProvider#getContext()>
pub fn ActionProvider::context(
  self : ActionProvider,
) -> @AndroidContent.Context {
  let value = m_action_provider__context.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.Context::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.Context::from_jobject(obj)
  }
}

///|
let m_action_provider__has_sub_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ActionProvider", b"hasSubMenu", b"()Z", false,
)

///|
/// Determines if this ActionProvider has a submenu associated with it.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ActionProvider#hasSubMenu()>
pub fn ActionProvider::has_sub_menu(self : ActionProvider) -> Bool {
  let value = m_action_provider__has_sub_menu.invoke_bool_0(self.0)
  value
}

///|
let m_action_provider__is_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ActionProvider", b"isVisible", b"()Z", false,
)

///|
/// If `#overridesItemVisibility()` returns true, the return value of this method will help determine the visibility of the `MenuItem` this ActionProvider is bound to.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ActionProvider#isVisible()>
pub fn ActionProvider::is_visible(self : ActionProvider) -> Bool {
  let value = m_action_provider__is_visible.invoke_bool_0(self.0)
  value
}

///|
let m_action_provider__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ActionProvider", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Creates a new instance.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ActionProvider#ActionProvider(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] ActionProvider::new(
  context : T,
) -> ActionProvider {
  let made = m_action_provider__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => ActionProvider::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActionProvider::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_action_provider__on_create_action_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ActionProvider", b"onCreateActionView", b"()Landroid/view/View;",
  false,
)

///|
/// Factory method for creating new action views.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ActionProvider#onCreateActionView()>
pub fn ActionProvider::on_create_action_view(
  self : ActionProvider,
) -> @AndroidView.View {
  let value = m_action_provider__on_create_action_view.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.View::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.View::from_jobject(obj)
  }
}

///|
let m_action_provider__on_create_action_view_menu_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ActionProvider", b"onCreateActionView", b"(Landroid/view/MenuItem;)Landroid/view/View;",
  false,
)

///|
/// Factory method called by the Android framework to create new action views.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ActionProvider#onCreateActionView(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] ActionProvider::on_create_action_view_menu_item(
  self : ActionProvider,
  for_item : T,
) -> @AndroidView.View {
  let value = m_action_provider__on_create_action_view_menu_item.invoke_obj_obj(
    self.0,
    for_item.as_menu_item().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.View::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.View::from_jobject(obj)
  }
}

///|
let m_action_provider__on_perform_default_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ActionProvider", b"onPerformDefaultAction", b"()Z", false,
)

///|
/// Performs an optional default action.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ActionProvider#onPerformDefaultAction()>
pub fn ActionProvider::on_perform_default_action(self : ActionProvider) -> Bool {
  let value = m_action_provider__on_perform_default_action.invoke_bool_0(self.0)
  value
}

///|
let m_action_provider__on_prepare_sub_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ActionProvider", b"onPrepareSubMenu", b"(Landroid/view/SubMenu;)V",
  false,
)

///|
/// Called to prepare an associated submenu for the menu item backed by this ActionProvider.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ActionProvider#onPrepareSubMenu(android.view.SubMenu)>
pub fn[T : @AndroidView.IsSubMenu] ActionProvider::on_prepare_sub_menu(
  self : ActionProvider,
  sub_menu : T,
) -> Unit {
  m_action_provider__on_prepare_sub_menu.invoke_void_obj(
    self.0,
    sub_menu.as_sub_menu().as_jobject(),
  )
}

///|
let m_action_provider__overrides_item_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ActionProvider", b"overridesItemVisibility", b"()Z", false,
)

///|
/// The result of this method determines whether or not `#isVisible()` will be used by the `MenuItem` this ActionProvider is bound to help determine its visibility.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ActionProvider#overridesItemVisibility()>
pub fn ActionProvider::overrides_item_visibility(self : ActionProvider) -> Bool {
  let value = m_action_provider__overrides_item_visibility.invoke_bool_0(self.0)
  value
}

///|
let m_action_provider__refresh_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ActionProvider", b"refreshVisibility", b"()V", false,
)

///|
/// If this ActionProvider is associated with an item in a menu, refresh the visibility of the item based on `#overridesItemVisibility()` and `#isVisible()`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ActionProvider#refreshVisibility()>
pub fn ActionProvider::refresh_visibility(self : ActionProvider) -> Unit {
  m_action_provider__refresh_visibility.invoke_void_0(self.0)
}

///|
let m_action_provider__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ActionProvider", b"reset", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ActionProvider#reset()>
pub fn ActionProvider::reset(self : ActionProvider) -> Unit {
  m_action_provider__reset.invoke_void_0(self.0)
}

///|
let m_action_provider__set_sub_ui_visibility_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ActionProvider", b"setSubUiVisibilityListener", b"(Landroidx/core/view/ActionProvider$SubUiVisibilityListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ActionProvider#setSubUiVisibilityListener(androidx.core.view.ActionProvider.SubUiVisibilityListener)>
pub fn[T : IsActionProvider_SubUiVisibilityListener] ActionProvider::set_sub_ui_visibility_listener(
  self : ActionProvider,
  listener : T,
) -> Unit {
  m_action_provider__set_sub_ui_visibility_listener.invoke_void_obj(
    self.0,
    listener.as_action_provider_sub_ui_visibility_listener().as_jobject(),
  )
}

///|
let m_action_provider__set_visibility_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ActionProvider", b"setVisibilityListener", b"(Landroidx/core/view/ActionProvider$VisibilityListener;)V",
  false,
)

///|
/// Set a listener to be notified when this ActionProvider's overridden visibility changes.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ActionProvider#setVisibilityListener(androidx.core.view.ActionProvider.VisibilityListener)>
pub fn[T : IsActionProvider_VisibilityListener] ActionProvider::set_visibility_listener(
  self : ActionProvider,
  listener : T,
) -> Unit {
  m_action_provider__set_visibility_listener.invoke_void_obj(
    self.0,
    listener.as_action_provider_visibility_listener().as_jobject(),
  )
}

///|
let m_action_provider__sub_ui_visibility_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ActionProvider", b"subUiVisibilityChanged", b"(Z)V", false,
)

///|
/// Notify the system that the visibility of an action view's sub-UI such as an anchored popup has changed.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ActionProvider#subUiVisibilityChanged(boolean)>
pub fn ActionProvider::sub_ui_visibility_changed(
  self : ActionProvider,
  is_visible : Bool,
) -> Unit {
  m_action_provider__sub_ui_visibility_changed.invoke_void_bool(
    self.0,
    is_visible,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ActionProvider::cast(
  obj : T,
) -> ActionProvider? {
  @JniRuntime.cast(obj.as_jobject())
}
