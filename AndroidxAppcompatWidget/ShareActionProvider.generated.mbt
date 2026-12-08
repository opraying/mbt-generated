///|
/// Provides a share action, which is suitable for an activity's app bar.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ShareActionProvider>
/// java: androidx.appcompat.widget.ShareActionProvider
pub struct ShareActionProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ShareActionProvider with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ShareActionProvider with fn from_jobject(
  obj,
) {
  ShareActionProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for ShareActionProvider with fn static_class_name() {
  Some(b"androidx/appcompat/widget/ShareActionProvider")
}

///|
pub impl Eq for ShareActionProvider with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ShareActionProvider with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ShareActionProvider with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ShareActionProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ShareActionProvider with Eq::{equal, not_equal}

///|
pub extend ShareActionProvider with Hash::{hash_combine, hash}

///|
pub extend ShareActionProvider with Show::{output, to_string}

///|
pub impl @debug.Debug for ShareActionProvider with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ShareActionProvider",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ShareActionProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsShareActionProvider {
  fn as_share_action_provider(Self) -> ShareActionProvider
}

///|
pub impl IsShareActionProvider for ShareActionProvider with fn as_share_action_provider(
  self,
) {
  self
}

///|
pub extend ShareActionProvider with IsShareActionProvider::{
  as_share_action_provider,
}

///|
pub impl @AndroidxCoreView.IsActionProvider for ShareActionProvider with fn as_action_provider(
  self,
) {
  @AndroidxCoreView.ActionProvider::from_jobject(self.0)
}

///|
pub extend ShareActionProvider with @AndroidxCoreView.IsActionProvider::{
  as_action_provider,
}

///|
pub impl @JavaLang.IsObject for ShareActionProvider with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ShareActionProvider with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ShareActionProvider#DEFAULT_SHARE_HISTORY_FILE_NAME>
pub const ShareActionProvider_DEFAULT_SHARE_HISTORY_FILE_NAME : String = "share_history.xml"

///|
let m_share_action_provider__has_sub_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ShareActionProvider", b"hasSubMenu", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ShareActionProvider#hasSubMenu()>
pub fn ShareActionProvider::has_sub_menu(self : ShareActionProvider) -> Bool {
  let value = m_share_action_provider__has_sub_menu.invoke_bool_0(self.0)
  value
}

///|
let m_share_action_provider__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ShareActionProvider", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Creates a new instance.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ShareActionProvider#ShareActionProvider(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] ShareActionProvider::new(
  context : T,
) -> ShareActionProvider {
  let made = m_share_action_provider__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => ShareActionProvider::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ShareActionProvider::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_share_action_provider__on_create_action_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ShareActionProvider", b"onCreateActionView", b"()Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ShareActionProvider#onCreateActionView()>
pub fn ShareActionProvider::on_create_action_view(
  self : ShareActionProvider,
) -> @AndroidView.View? {
  let value = m_share_action_provider__on_create_action_view.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_share_action_provider__on_prepare_sub_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ShareActionProvider", b"onPrepareSubMenu", b"(Landroid/view/SubMenu;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ShareActionProvider#onPrepareSubMenu(android.view.SubMenu)>
pub fn[T : @AndroidView.IsSubMenu] ShareActionProvider::on_prepare_sub_menu(
  self : ShareActionProvider,
  sub_menu : T,
) -> Unit {
  m_share_action_provider__on_prepare_sub_menu.invoke_void_obj(
    self.0,
    sub_menu.as_sub_menu().as_jobject(),
  )
}

///|
let m_share_action_provider__set_on_share_target_selected_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ShareActionProvider", b"setOnShareTargetSelectedListener",
  b"(Landroidx/appcompat/widget/ShareActionProvider$OnShareTargetSelectedListener;)V",
  false,
)

///|
/// Sets a listener to be notified when a share target has been selected.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ShareActionProvider#setOnShareTargetSelectedListener(androidx.appcompat.widget.ShareActionProvider.OnShareTargetSelectedListener)>
pub fn[T : IsShareActionProvider_OnShareTargetSelectedListener] ShareActionProvider::set_on_share_target_selected_listener(
  self : ShareActionProvider,
  listener : T,
) -> Unit {
  m_share_action_provider__set_on_share_target_selected_listener.invoke_void_obj(
    self.0,
    listener
    .as_share_action_provider_on_share_target_selected_listener()
    .as_jobject(),
  )
}

///|
let m_share_action_provider__set_share_history_file_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ShareActionProvider", b"setShareHistoryFileName", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Sets the file name of a file for persisting the share history which history will be used for ordering share targets.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ShareActionProvider#setShareHistoryFileName(java.lang.String)>
pub fn ShareActionProvider::set_share_history_file_name(
  self : ShareActionProvider,
  share_history_file : String,
) -> Unit {
  let args = m_share_action_provider__set_share_history_file_name.borrow_args(1)
  args.set_string(0, share_history_file)
  m_share_action_provider__set_share_history_file_name.invoke_void(self.0, args)
  args.drop_locals()
  m_share_action_provider__set_share_history_file_name.release_args()
}

///|
let m_share_action_provider__set_share_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ShareActionProvider", b"setShareIntent", b"(Landroid/content/Intent;)V",
  false,
)

///|
/// Sets an intent with information about the share action.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ShareActionProvider#setShareIntent(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ShareActionProvider::set_share_intent(
  self : ShareActionProvider,
  share_intent : T,
) -> Unit {
  m_share_action_provider__set_share_intent.invoke_void_obj(
    self.0,
    share_intent.as_intent().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ShareActionProvider::cast(
  obj : T,
) -> ShareActionProvider? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Gets the context associated with this action provider.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ActionProvider#getContext()>
pub fn ShareActionProvider::context(
  self : ShareActionProvider,
) -> @AndroidContent.Context {
  self.as_action_provider().context()
}

///|
/// Factory method called by the Android framework to create new action views.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ActionProvider#onCreateActionView(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] ShareActionProvider::on_create_action_view_menu_item(
  self : ShareActionProvider,
  for_item : T,
) -> @AndroidView.View {
  self.as_action_provider().on_create_action_view_menu_item(for_item)
}

///|
/// The result of this method determines whether or not `#isVisible()` will be used by the `MenuItem` this ActionProvider is bound to help determine its visibility.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ActionProvider#overridesItemVisibility()>
pub fn ShareActionProvider::overrides_item_visibility(
  self : ShareActionProvider,
) -> Bool {
  self.as_action_provider().overrides_item_visibility()
}

///|
/// If `#overridesItemVisibility()` returns true, the return value of this method will help determine the visibility of the `MenuItem` this ActionProvider is bound to.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ActionProvider#isVisible()>
pub fn ShareActionProvider::is_visible(self : ShareActionProvider) -> Bool {
  self.as_action_provider().is_visible()
}

///|
/// If this ActionProvider is associated with an item in a menu, refresh the visibility of the item based on `#overridesItemVisibility()` and `#isVisible()`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ActionProvider#refreshVisibility()>
pub fn ShareActionProvider::refresh_visibility(
  self : ShareActionProvider,
) -> Unit {
  self.as_action_provider().refresh_visibility()
}

///|
/// Performs an optional default action.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ActionProvider#onPerformDefaultAction()>
pub fn ShareActionProvider::on_perform_default_action(
  self : ShareActionProvider,
) -> Bool {
  self.as_action_provider().on_perform_default_action()
}

///|
/// Notify the system that the visibility of an action view's sub-UI such as an anchored popup has changed.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ActionProvider#subUiVisibilityChanged(boolean)>
pub fn ShareActionProvider::sub_ui_visibility_changed(
  self : ShareActionProvider,
  is_visible : Bool,
) -> Unit {
  self.as_action_provider().sub_ui_visibility_changed(is_visible)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ActionProvider#setSubUiVisibilityListener(androidx.core.view.ActionProvider.SubUiVisibilityListener)>
pub fn[T : @AndroidxCoreView.IsActionProvider_SubUiVisibilityListener] ShareActionProvider::set_sub_ui_visibility_listener(
  self : ShareActionProvider,
  listener : T,
) -> Unit {
  self.as_action_provider().set_sub_ui_visibility_listener(listener)
}

///|
/// Set a listener to be notified when this ActionProvider's overridden visibility changes.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ActionProvider#setVisibilityListener(androidx.core.view.ActionProvider.VisibilityListener)>
pub fn[T : @AndroidxCoreView.IsActionProvider_VisibilityListener] ShareActionProvider::set_visibility_listener(
  self : ShareActionProvider,
  listener : T,
) -> Unit {
  self.as_action_provider().set_visibility_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ActionProvider#reset()>
pub fn ShareActionProvider::reset(self : ShareActionProvider) -> Unit {
  self.as_action_provider().reset()
}
