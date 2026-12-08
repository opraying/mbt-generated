///|
/// The media route action provider displays a `MediaRouteButton media route button` in the application's `ActionBar` to allow the user to select routes and to control the currently selected
/// Docs: <https://developer.android.com/reference/android/app/MediaRouteActionProvider>
/// java: android.app.MediaRouteActionProvider
pub struct MediaRouteActionProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaRouteActionProvider with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaRouteActionProvider with fn from_jobject(
  obj,
) {
  MediaRouteActionProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaRouteActionProvider with fn static_class_name() {
  Some(b"android/app/MediaRouteActionProvider")
}

///|
pub impl Eq for MediaRouteActionProvider with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaRouteActionProvider with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaRouteActionProvider with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaRouteActionProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaRouteActionProvider with Eq::{equal, not_equal}

///|
pub extend MediaRouteActionProvider with Hash::{hash_combine, hash}

///|
pub extend MediaRouteActionProvider with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaRouteActionProvider with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaRouteActionProvider",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaRouteActionProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaRouteActionProvider {
  fn as_media_route_action_provider(Self) -> MediaRouteActionProvider
}

///|
pub impl IsMediaRouteActionProvider for MediaRouteActionProvider with fn as_media_route_action_provider(
  self,
) {
  self
}

///|
pub extend MediaRouteActionProvider with IsMediaRouteActionProvider::{
  as_media_route_action_provider,
}

///|
pub impl @AndroidView.IsActionProvider for MediaRouteActionProvider with fn as_action_provider(
  self,
) {
  @AndroidView.ActionProvider::from_jobject(self.0)
}

///|
pub extend MediaRouteActionProvider with @AndroidView.IsActionProvider::{
  as_action_provider,
}

///|
pub impl @JavaLang.IsObject for MediaRouteActionProvider with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaRouteActionProvider with @JavaLang.IsObject::{as_object}

///|
let m_media_route_action_provider__is_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/MediaRouteActionProvider", b"isVisible", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/MediaRouteActionProvider#isVisible()>
pub fn MediaRouteActionProvider::is_visible(
  self : MediaRouteActionProvider,
) -> Bool {
  let value = m_media_route_action_provider__is_visible.invoke_bool_0(self.0)
  value
}

///|
let m_media_route_action_provider__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/MediaRouteActionProvider", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/MediaRouteActionProvider#MediaRouteActionProvider(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] MediaRouteActionProvider::new(
  context : T,
) -> MediaRouteActionProvider {
  let made = m_media_route_action_provider__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => MediaRouteActionProvider::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaRouteActionProvider::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_media_route_action_provider__on_create_action_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/MediaRouteActionProvider", b"onCreateActionView", b"()Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/MediaRouteActionProvider#onCreateActionView()>
pub fn MediaRouteActionProvider::on_create_action_view(
  self : MediaRouteActionProvider,
) -> @AndroidView.View? {
  let value = m_media_route_action_provider__on_create_action_view.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_media_route_action_provider__on_create_action_view_menu_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/MediaRouteActionProvider", b"onCreateActionView", b"(Landroid/view/MenuItem;)Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/MediaRouteActionProvider#onCreateActionView(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] MediaRouteActionProvider::on_create_action_view_menu_item(
  self : MediaRouteActionProvider,
  item : T,
) -> @AndroidView.View? {
  let value = m_media_route_action_provider__on_create_action_view_menu_item.invoke_obj_obj(
    self.0,
    item.as_menu_item().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_media_route_action_provider__on_perform_default_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/MediaRouteActionProvider", b"onPerformDefaultAction", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/MediaRouteActionProvider#onPerformDefaultAction()>
pub fn MediaRouteActionProvider::on_perform_default_action(
  self : MediaRouteActionProvider,
) -> Bool {
  let value = m_media_route_action_provider__on_perform_default_action.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_media_route_action_provider__overrides_item_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/MediaRouteActionProvider", b"overridesItemVisibility", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/MediaRouteActionProvider#overridesItemVisibility()>
pub fn MediaRouteActionProvider::overrides_item_visibility(
  self : MediaRouteActionProvider,
) -> Bool {
  let value = m_media_route_action_provider__overrides_item_visibility.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_media_route_action_provider__set_extended_settings_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/MediaRouteActionProvider", b"setExtendedSettingsClickListener", b"(Landroid/view/View$OnClickListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/MediaRouteActionProvider#setExtendedSettingsClickListener(android.view.View.OnClickListener)>
pub fn[T : @AndroidView.IsView_OnClickListener] MediaRouteActionProvider::set_extended_settings_click_listener(
  self : MediaRouteActionProvider,
  listener : T,
) -> Unit {
  m_media_route_action_provider__set_extended_settings_click_listener.invoke_void_obj(
    self.0,
    listener.as_view_on_click_listener().as_jobject(),
  )
}

///|
let m_media_route_action_provider__set_route_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/MediaRouteActionProvider", b"setRouteTypes", b"(I)V", false,
)

///|
/// Sets the types of routes that will be shown in the media route chooser dialog launched by this button.
/// Docs: <https://developer.android.com/reference/android/app/MediaRouteActionProvider#setRouteTypes(int)>
pub fn MediaRouteActionProvider::set_route_types(
  self : MediaRouteActionProvider,
  types : Int32,
) -> Unit {
  m_media_route_action_provider__set_route_types.invoke_void_i32(self.0, types)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaRouteActionProvider::cast(
  obj : T,
) -> MediaRouteActionProvider? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// If this ActionProvider is associated with an item in a menu, refresh the visibility of the item based on `#overridesItemVisibility()` and `#isVisible()`.
/// Docs: <https://developer.android.com/reference/android/view/ActionProvider#refreshVisibility()>
pub fn MediaRouteActionProvider::refresh_visibility(
  self : MediaRouteActionProvider,
) -> Unit {
  self.as_action_provider().refresh_visibility()
}

///|
/// Determines if this ActionProvider has a submenu associated with it.
/// Docs: <https://developer.android.com/reference/android/view/ActionProvider#hasSubMenu()>
pub fn MediaRouteActionProvider::has_sub_menu(
  self : MediaRouteActionProvider,
) -> Bool {
  self.as_action_provider().has_sub_menu()
}

///|
/// Called to prepare an associated submenu for the menu item backed by this ActionProvider.
/// Docs: <https://developer.android.com/reference/android/view/ActionProvider#onPrepareSubMenu(android.view.SubMenu)>
pub fn[T : @AndroidView.IsSubMenu] MediaRouteActionProvider::on_prepare_sub_menu(
  self : MediaRouteActionProvider,
  sub_menu : T,
) -> Unit {
  self.as_action_provider().on_prepare_sub_menu(sub_menu)
}

///|
/// Set a listener to be notified when this ActionProvider's overridden visibility changes.
/// Docs: <https://developer.android.com/reference/android/view/ActionProvider#setVisibilityListener(android.view.ActionProvider.VisibilityListener)>
pub fn[T : @AndroidView.IsActionProvider_VisibilityListener] MediaRouteActionProvider::set_visibility_listener(
  self : MediaRouteActionProvider,
  listener : T?,
) -> Unit {
  self.as_action_provider().set_visibility_listener(listener)
}
