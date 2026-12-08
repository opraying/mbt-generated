///|
/// Base class for activities that wish to use some of the newer platform features on older Android devices.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity>
/// java: androidx.appcompat.app.AppCompatActivity
pub struct AppCompatActivity(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AppCompatActivity with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AppCompatActivity with fn from_jobject(obj) {
  AppCompatActivity(obj)
}

///|
pub impl @JniRuntime.JavaObject for AppCompatActivity with fn static_class_name() {
  Some(b"androidx/appcompat/app/AppCompatActivity")
}

///|
pub impl Eq for AppCompatActivity with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AppCompatActivity with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AppCompatActivity with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AppCompatActivity with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AppCompatActivity with Eq::{equal, not_equal}

///|
pub extend AppCompatActivity with Hash::{hash_combine, hash}

///|
pub extend AppCompatActivity with Show::{output, to_string}

///|
pub impl @debug.Debug for AppCompatActivity with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AppCompatActivity",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AppCompatActivity with @debug.Debug::{to_repr}

///|
pub(open) trait IsAppCompatActivity {
  fn as_app_compat_activity(Self) -> AppCompatActivity
}

///|
pub impl IsAppCompatActivity for AppCompatActivity with fn as_app_compat_activity(
  self,
) {
  self
}

///|
pub extend AppCompatActivity with IsAppCompatActivity::{as_app_compat_activity}

///|
pub impl @AndroidApp.IsActivity for AppCompatActivity with fn as_activity(self) {
  @AndroidApp.Activity::from_jobject(self.0)
}

///|
pub extend AppCompatActivity with @AndroidApp.IsActivity::{as_activity}

///|
pub impl @AndroidContent.IsComponentCallbacks for AppCompatActivity with fn as_component_callbacks(
  self,
) {
  @AndroidContent.ComponentCallbacks::from_jobject(self.0)
}

///|
pub extend AppCompatActivity with @AndroidContent.IsComponentCallbacks::{
  as_component_callbacks,
}

///|
pub impl @AndroidContent.IsComponentCallbacks2 for AppCompatActivity with fn as_component_callbacks2(
  self,
) {
  @AndroidContent.ComponentCallbacks2::from_jobject(self.0)
}

///|
pub extend AppCompatActivity with @AndroidContent.IsComponentCallbacks2::{
  as_component_callbacks2,
}

///|
pub impl @AndroidContent.IsContext for AppCompatActivity with fn as_context(
  self,
) {
  @AndroidContent.Context::from_jobject(self.0)
}

///|
pub extend AppCompatActivity with @AndroidContent.IsContext::{as_context}

///|
pub impl @AndroidContent.IsContextWrapper for AppCompatActivity with fn as_context_wrapper(
  self,
) {
  @AndroidContent.ContextWrapper::from_jobject(self.0)
}

///|
pub extend AppCompatActivity with @AndroidContent.IsContextWrapper::{
  as_context_wrapper,
}

///|
pub impl @AndroidView.IsContextThemeWrapper for AppCompatActivity with fn as_context_theme_wrapper(
  self,
) {
  @AndroidView.ContextThemeWrapper::from_jobject(self.0)
}

///|
pub extend AppCompatActivity with @AndroidView.IsContextThemeWrapper::{
  as_context_theme_wrapper,
}

///|
pub impl @AndroidView.IsKeyEvent_Callback for AppCompatActivity with fn as_key_event_callback(
  self,
) {
  @AndroidView.KeyEvent_Callback::from_jobject(self.0)
}

///|
pub extend AppCompatActivity with @AndroidView.IsKeyEvent_Callback::{
  as_key_event_callback,
}

///|
pub impl @AndroidView.IsLayoutInflater_Factory for AppCompatActivity with fn as_layout_inflater_factory(
  self,
) {
  @AndroidView.LayoutInflater_Factory::from_jobject(self.0)
}

///|
pub extend AppCompatActivity with @AndroidView.IsLayoutInflater_Factory::{
  as_layout_inflater_factory,
}

///|
pub impl @AndroidView.IsLayoutInflater_Factory2 for AppCompatActivity with fn as_layout_inflater_factory2(
  self,
) {
  @AndroidView.LayoutInflater_Factory2::from_jobject(self.0)
}

///|
pub extend AppCompatActivity with @AndroidView.IsLayoutInflater_Factory2::{
  as_layout_inflater_factory2,
}

///|
pub impl @AndroidView.IsView_OnCreateContextMenuListener for AppCompatActivity with fn as_view_on_create_context_menu_listener(
  self,
) {
  @AndroidView.View_OnCreateContextMenuListener::from_jobject(self.0)
}

///|
pub extend AppCompatActivity with @AndroidView.IsView_OnCreateContextMenuListener::{
  as_view_on_create_context_menu_listener,
}

///|
pub impl @AndroidView.IsWindow_Callback for AppCompatActivity with fn as_window_callback(
  self,
) {
  @AndroidView.Window_Callback::from_jobject(self.0)
}

///|
pub extend AppCompatActivity with @AndroidView.IsWindow_Callback::{
  as_window_callback,
}

///|
pub impl @AndroidxActivity.IsComponentActivity for AppCompatActivity with fn as_component_activity(
  self,
) {
  @AndroidxActivity.ComponentActivity::from_jobject(self.0)
}

///|
pub extend AppCompatActivity with @AndroidxActivity.IsComponentActivity::{
  as_component_activity,
}

///|
pub impl @AndroidxActivity.IsFullyDrawnReporterOwner for AppCompatActivity with fn as_fully_drawn_reporter_owner(
  self,
) {
  @AndroidxActivity.FullyDrawnReporterOwner::from_jobject(self.0)
}

///|
pub extend AppCompatActivity with @AndroidxActivity.IsFullyDrawnReporterOwner::{
  as_fully_drawn_reporter_owner,
}

///|
pub impl @AndroidxActivity.IsOnBackPressedDispatcherOwner for AppCompatActivity with fn as_on_back_pressed_dispatcher_owner(
  self,
) {
  @AndroidxActivity.OnBackPressedDispatcherOwner::from_jobject(self.0)
}

///|
pub extend AppCompatActivity with @AndroidxActivity.IsOnBackPressedDispatcherOwner::{
  as_on_back_pressed_dispatcher_owner,
}

///|
pub impl @AndroidxActivityContextaware.IsContextAware for AppCompatActivity with fn as_context_aware(
  self,
) {
  @AndroidxActivityContextaware.ContextAware::from_jobject(self.0)
}

///|
pub extend AppCompatActivity with @AndroidxActivityContextaware.IsContextAware::{
  as_context_aware,
}

///|
pub impl @AndroidxActivityResult.IsActivityResultCaller for AppCompatActivity with fn as_activity_result_caller(
  self,
) {
  @AndroidxActivityResult.ActivityResultCaller::from_jobject(self.0)
}

///|
pub extend AppCompatActivity with @AndroidxActivityResult.IsActivityResultCaller::{
  as_activity_result_caller,
}

///|
pub impl @AndroidxActivityResult.IsActivityResultRegistryOwner for AppCompatActivity with fn as_activity_result_registry_owner(
  self,
) {
  @AndroidxActivityResult.ActivityResultRegistryOwner::from_jobject(self.0)
}

///|
pub extend AppCompatActivity with @AndroidxActivityResult.IsActivityResultRegistryOwner::{
  as_activity_result_registry_owner,
}

///|
pub impl IsActionBarDrawerToggle_DelegateProvider for AppCompatActivity with fn as_action_bar_drawer_toggle_delegate_provider(
  self,
) {
  ActionBarDrawerToggle_DelegateProvider::from_jobject(self.0)
}

///|
pub extend AppCompatActivity with IsActionBarDrawerToggle_DelegateProvider::{
  as_action_bar_drawer_toggle_delegate_provider,
}

///|
pub impl IsAppCompatCallback for AppCompatActivity with fn as_app_compat_callback(
  self,
) {
  AppCompatCallback::from_jobject(self.0)
}

///|
pub extend AppCompatActivity with IsAppCompatCallback::{as_app_compat_callback}

///|
pub impl @AndroidxCoreApp.IsActivityCompat_OnRequestPermissionsResultCallback for AppCompatActivity with fn as_activity_compat_on_request_permissions_result_callback(
  self,
) {
  @AndroidxCoreApp.ActivityCompat_OnRequestPermissionsResultCallback::from_jobject(
    self.0,
  )
}

///|
pub extend AppCompatActivity with @AndroidxCoreApp.IsActivityCompat_OnRequestPermissionsResultCallback::{
  as_activity_compat_on_request_permissions_result_callback,
}

///|
pub impl @AndroidxCoreApp.IsActivityCompat_RequestPermissionsRequestCodeValidator for AppCompatActivity with fn as_activity_compat_request_permissions_request_code_validator(
  self,
) {
  @AndroidxCoreApp.ActivityCompat_RequestPermissionsRequestCodeValidator::from_jobject(
    self.0,
  )
}

///|
pub extend AppCompatActivity with @AndroidxCoreApp.IsActivityCompat_RequestPermissionsRequestCodeValidator::{
  as_activity_compat_request_permissions_request_code_validator,
}

///|
pub impl @AndroidxCoreApp.IsCoreComponentActivity for AppCompatActivity with fn as_core_component_activity(
  self,
) {
  @AndroidxCoreApp.CoreComponentActivity::from_jobject(self.0)
}

///|
pub extend AppCompatActivity with @AndroidxCoreApp.IsCoreComponentActivity::{
  as_core_component_activity,
}

///|
pub impl @AndroidxCoreApp.IsOnMultiWindowModeChangedProvider for AppCompatActivity with fn as_on_multi_window_mode_changed_provider(
  self,
) {
  @AndroidxCoreApp.OnMultiWindowModeChangedProvider::from_jobject(self.0)
}

///|
pub extend AppCompatActivity with @AndroidxCoreApp.IsOnMultiWindowModeChangedProvider::{
  as_on_multi_window_mode_changed_provider,
}

///|
pub impl @AndroidxCoreApp.IsOnNewIntentProvider for AppCompatActivity with fn as_on_new_intent_provider(
  self,
) {
  @AndroidxCoreApp.OnNewIntentProvider::from_jobject(self.0)
}

///|
pub extend AppCompatActivity with @AndroidxCoreApp.IsOnNewIntentProvider::{
  as_on_new_intent_provider,
}

///|
pub impl @AndroidxCoreApp.IsOnPictureInPictureModeChangedProvider for AppCompatActivity with fn as_on_picture_in_picture_mode_changed_provider(
  self,
) {
  @AndroidxCoreApp.OnPictureInPictureModeChangedProvider::from_jobject(self.0)
}

///|
pub extend AppCompatActivity with @AndroidxCoreApp.IsOnPictureInPictureModeChangedProvider::{
  as_on_picture_in_picture_mode_changed_provider,
}

///|
pub impl @AndroidxCoreApp.IsOnPictureInPictureUiStateChangedProvider for AppCompatActivity with fn as_on_picture_in_picture_ui_state_changed_provider(
  self,
) {
  @AndroidxCoreApp.OnPictureInPictureUiStateChangedProvider::from_jobject(
    self.0,
  )
}

///|
pub extend AppCompatActivity with @AndroidxCoreApp.IsOnPictureInPictureUiStateChangedProvider::{
  as_on_picture_in_picture_ui_state_changed_provider,
}

///|
pub impl @AndroidxCoreApp.IsOnUserLeaveHintProvider for AppCompatActivity with fn as_on_user_leave_hint_provider(
  self,
) {
  @AndroidxCoreApp.OnUserLeaveHintProvider::from_jobject(self.0)
}

///|
pub extend AppCompatActivity with @AndroidxCoreApp.IsOnUserLeaveHintProvider::{
  as_on_user_leave_hint_provider,
}

///|
pub impl @AndroidxCoreApp.IsPictureInPictureProvider for AppCompatActivity with fn as_picture_in_picture_provider(
  self,
) {
  @AndroidxCoreApp.PictureInPictureProvider::from_jobject(self.0)
}

///|
pub extend AppCompatActivity with @AndroidxCoreApp.IsPictureInPictureProvider::{
  as_picture_in_picture_provider,
}

///|
pub impl @AndroidxCoreApp.IsTaskStackBuilder_SupportParentable for AppCompatActivity with fn as_task_stack_builder_support_parentable(
  self,
) {
  @AndroidxCoreApp.TaskStackBuilder_SupportParentable::from_jobject(self.0)
}

///|
pub extend AppCompatActivity with @AndroidxCoreApp.IsTaskStackBuilder_SupportParentable::{
  as_task_stack_builder_support_parentable,
}

///|
pub impl @AndroidxCoreContent.IsOnConfigurationChangedProvider for AppCompatActivity with fn as_on_configuration_changed_provider(
  self,
) {
  @AndroidxCoreContent.OnConfigurationChangedProvider::from_jobject(self.0)
}

///|
pub extend AppCompatActivity with @AndroidxCoreContent.IsOnConfigurationChangedProvider::{
  as_on_configuration_changed_provider,
}

///|
pub impl @AndroidxCoreContent.IsOnTrimMemoryProvider for AppCompatActivity with fn as_on_trim_memory_provider(
  self,
) {
  @AndroidxCoreContent.OnTrimMemoryProvider::from_jobject(self.0)
}

///|
pub extend AppCompatActivity with @AndroidxCoreContent.IsOnTrimMemoryProvider::{
  as_on_trim_memory_provider,
}

///|
pub impl @AndroidxCoreView.IsKeyEventDispatcher_Component for AppCompatActivity with fn as_key_event_dispatcher_component(
  self,
) {
  @AndroidxCoreView.KeyEventDispatcher_Component::from_jobject(self.0)
}

///|
pub extend AppCompatActivity with @AndroidxCoreView.IsKeyEventDispatcher_Component::{
  as_key_event_dispatcher_component,
}

///|
pub impl @AndroidxCoreView.IsMenuHost for AppCompatActivity with fn as_menu_host(
  self,
) {
  @AndroidxCoreView.MenuHost::from_jobject(self.0)
}

///|
pub extend AppCompatActivity with @AndroidxCoreView.IsMenuHost::{as_menu_host}

///|
pub impl @AndroidxFragmentApp.IsFragmentActivity for AppCompatActivity with fn as_fragment_activity(
  self,
) {
  @AndroidxFragmentApp.FragmentActivity::from_jobject(self.0)
}

///|
pub extend AppCompatActivity with @AndroidxFragmentApp.IsFragmentActivity::{
  as_fragment_activity,
}

///|
pub impl @AndroidxLifecycle.IsHasDefaultViewModelProviderFactory for AppCompatActivity with fn as_has_default_view_model_provider_factory(
  self,
) {
  @AndroidxLifecycle.HasDefaultViewModelProviderFactory::from_jobject(self.0)
}

///|
pub extend AppCompatActivity with @AndroidxLifecycle.IsHasDefaultViewModelProviderFactory::{
  as_has_default_view_model_provider_factory,
}

///|
pub impl @AndroidxLifecycle.IsLifecycleOwner for AppCompatActivity with fn as_lifecycle_owner(
  self,
) {
  @AndroidxLifecycle.LifecycleOwner::from_jobject(self.0)
}

///|
pub extend AppCompatActivity with @AndroidxLifecycle.IsLifecycleOwner::{
  as_lifecycle_owner,
}

///|
pub impl @AndroidxLifecycle.IsViewModelStoreOwner for AppCompatActivity with fn as_view_model_store_owner(
  self,
) {
  @AndroidxLifecycle.ViewModelStoreOwner::from_jobject(self.0)
}

///|
pub extend AppCompatActivity with @AndroidxLifecycle.IsViewModelStoreOwner::{
  as_view_model_store_owner,
}

///|
pub impl @AndroidxNavigationevent.IsNavigationEventDispatcherOwner for AppCompatActivity with fn as_navigation_event_dispatcher_owner(
  self,
) {
  @AndroidxNavigationevent.NavigationEventDispatcherOwner::from_jobject(self.0)
}

///|
pub extend AppCompatActivity with @AndroidxNavigationevent.IsNavigationEventDispatcherOwner::{
  as_navigation_event_dispatcher_owner,
}

///|
pub impl @AndroidxSavedstate.IsSavedStateRegistryOwner for AppCompatActivity with fn as_saved_state_registry_owner(
  self,
) {
  @AndroidxSavedstate.SavedStateRegistryOwner::from_jobject(self.0)
}

///|
pub extend AppCompatActivity with @AndroidxSavedstate.IsSavedStateRegistryOwner::{
  as_saved_state_registry_owner,
}

///|
pub impl @JavaLang.IsObject for AppCompatActivity with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AppCompatActivity with @JavaLang.IsObject::{as_object}

///|
let m_app_compat_activity__add_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"addContentView", b"(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#addContentView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] AppCompatActivity::add_content_view(
  self : AppCompatActivity,
  view : T0,
  params : T1,
) -> Unit {
  m_app_compat_activity__add_content_view.invoke_void_obj_obj(
    self.0,
    view.as_view().as_jobject(),
    params.as_view_group_layout_params().as_jobject(),
  )
}

///|
let m_app_compat_activity__attach_base_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"attachBaseContext", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#attachBaseContext(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] AppCompatActivity::attach_base_context(
  self : AppCompatActivity,
  new_base : T,
) -> Unit {
  m_app_compat_activity__attach_base_context.invoke_void_obj(
    self.0,
    new_base.as_context().as_jobject(),
  )
}

///|
let m_app_compat_activity__close_options_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"closeOptionsMenu", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#closeOptionsMenu()>
pub fn AppCompatActivity::close_options_menu(self : AppCompatActivity) -> Unit {
  m_app_compat_activity__close_options_menu.invoke_void_0(self.0)
}

///|
let m_app_compat_activity__delegate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"getDelegate", b"()Landroidx/appcompat/app/AppCompatDelegate;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#getDelegate()>
pub fn AppCompatActivity::delegate(
  self : AppCompatActivity,
) -> AppCompatDelegate {
  let value = m_app_compat_activity__delegate.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      AppCompatDelegate::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AppCompatDelegate::from_jobject(obj)
  }
}

///|
let m_app_compat_activity__dispatch_key_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"dispatchKeyEvent", b"(Landroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#dispatchKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AppCompatActivity::dispatch_key_event(
  self : AppCompatActivity,
  event : T,
) -> Bool {
  let value = m_app_compat_activity__dispatch_key_event.invoke_bool_obj(
    self.0,
    event.as_key_event().as_jobject(),
  )
  value
}

///|
let m_app_compat_activity__drawer_toggle_delegate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"getDrawerToggleDelegate", b"()Landroidx/appcompat/app/ActionBarDrawerToggle$Delegate;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#getDrawerToggleDelegate()>
pub fn AppCompatActivity::drawer_toggle_delegate(
  self : AppCompatActivity,
) -> ActionBarDrawerToggle_Delegate? {
  let value = m_app_compat_activity__drawer_toggle_delegate.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ActionBarDrawerToggle_Delegate::from_jobject(obj))
  }
}

///|
let m_app_compat_activity__find_view_by_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"findViewById", b"(I)Landroid/view/View;",
  false,
)

///|
/// signature: <T:Landroid/view/View;>(I)TT;
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#findViewById(int)>
pub fn AppCompatActivity::find_view_by_id(
  self : AppCompatActivity,
  id : Int32,
) -> @AndroidView.View? {
  let value = m_app_compat_activity__find_view_by_id.invoke_obj_i32(self.0, id)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_app_compat_activity__invalidate_options_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"invalidateOptionsMenu", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#invalidateOptionsMenu()>
pub fn AppCompatActivity::invalidate_options_menu(
  self : AppCompatActivity,
) -> Unit {
  m_app_compat_activity__invalidate_options_menu.invoke_void_0(self.0)
}

///|
let m_app_compat_activity__menu_inflater : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"getMenuInflater", b"()Landroid/view/MenuInflater;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#getMenuInflater()>
pub fn AppCompatActivity::menu_inflater(
  self : AppCompatActivity,
) -> @AndroidView.MenuInflater {
  let value = m_app_compat_activity__menu_inflater.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.MenuInflater::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.MenuInflater::from_jobject(obj)
  }
}

///|
let m_app_compat_activity__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"<init>", b"()V", false,
)

///|
/// Default constructor for AppCompatActivity.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#AppCompatActivity()>
pub fn AppCompatActivity::new() -> AppCompatActivity {
  let made = m_app_compat_activity__new.invoke_new_0()
  match made {
    Some(obj) => AppCompatActivity::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AppCompatActivity::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_app_compat_activity__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"<init>", b"(I)V", false,
)

///|
/// Alternate constructor that can be used to provide a default layout that will be inflated as part of super.onCreate(savedInstanceState).
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#AppCompatActivity(int)>
pub fn AppCompatActivity::new_int(
  content_layout_id : Int32,
) -> AppCompatActivity {
  let made = m_app_compat_activity__new_int.invoke_new_i32(content_layout_id)
  match made {
    Some(obj) => AppCompatActivity::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AppCompatActivity::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_app_compat_activity__on_configuration_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"onConfigurationChanged", b"(Landroid/content/res/Configuration;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] AppCompatActivity::on_configuration_changed(
  self : AppCompatActivity,
  new_config : T,
) -> Unit {
  m_app_compat_activity__on_configuration_changed.invoke_void_obj(
    self.0,
    new_config.as_configuration().as_jobject(),
  )
}

///|
let m_app_compat_activity__on_content_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"onContentChanged", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#onContentChanged()>
pub fn AppCompatActivity::on_content_changed(self : AppCompatActivity) -> Unit {
  m_app_compat_activity__on_content_changed.invoke_void_0(self.0)
}

///|
let m_app_compat_activity__on_create_support_navigate_up_task_stack : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"onCreateSupportNavigateUpTaskStack",
  b"(Landroidx/core/app/TaskStackBuilder;)V", false,
)

///|
/// Support version of `#onCreateNavigateUpTaskStack(android.app.TaskStackBuilder)`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#onCreateSupportNavigateUpTaskStack(androidx.core.app.TaskStackBuilder)>
pub fn[T : @AndroidxCoreApp.IsTaskStackBuilder] AppCompatActivity::on_create_support_navigate_up_task_stack(
  self : AppCompatActivity,
  builder : T,
) -> Unit {
  m_app_compat_activity__on_create_support_navigate_up_task_stack.invoke_void_obj(
    self.0,
    builder.as_task_stack_builder().as_jobject(),
  )
}

///|
let m_app_compat_activity__on_destroy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"onDestroy", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#onDestroy()>
pub fn AppCompatActivity::on_destroy(self : AppCompatActivity) -> Unit {
  m_app_compat_activity__on_destroy.invoke_void_0(self.0)
}

///|
let m_app_compat_activity__on_key_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"onKeyDown", b"(ILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#onKeyDown(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AppCompatActivity::on_key_down(
  self : AppCompatActivity,
  key_code : Int32,
  event : T,
) -> Bool {
  let args = m_app_compat_activity__on_key_down.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_app_compat_activity__on_key_down.invoke_bool(self.0, args)
  m_app_compat_activity__on_key_down.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_app_compat_activity__on_locales_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"onLocalesChanged", b"(Landroidx/core/os/LocaleListCompat;)V",
  false,
)

///|
/// Called when the locales have been changed.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#onLocalesChanged(androidx.core.os.LocaleListCompat)>
pub fn[T : @AndroidxCoreOs.IsLocaleListCompat] AppCompatActivity::on_locales_changed(
  self : AppCompatActivity,
  locales : T,
) -> Unit {
  m_app_compat_activity__on_locales_changed.invoke_void_obj(
    self.0,
    locales.as_locale_list_compat().as_jobject(),
  )
}

///|
let m_app_compat_activity__on_menu_item_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"onMenuItemSelected", b"(ILandroid/view/MenuItem;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#onMenuItemSelected(int,%20android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] AppCompatActivity::on_menu_item_selected(
  self : AppCompatActivity,
  feature_id : Int32,
  item : T,
) -> Bool {
  let args = m_app_compat_activity__on_menu_item_selected.borrow_args(2)
  args.set_i32(0, feature_id)
  let held1 = item.as_menu_item().as_jobject()
  args.set_obj(1, held1)
  let value = m_app_compat_activity__on_menu_item_selected.invoke_bool(
    self.0,
    args,
  )
  m_app_compat_activity__on_menu_item_selected.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_app_compat_activity__on_menu_opened : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"onMenuOpened", b"(ILandroid/view/Menu;)Z",
  false,
)

///|
/// Please note: AppCompat uses its own feature id for the action bar: `AppCompatDelegate#FEATURE_SUPPORT_ACTION_BAR FEATURE_SUPPORT_ACTION_BAR`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#onMenuOpened(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] AppCompatActivity::on_menu_opened(
  self : AppCompatActivity,
  feature_id : Int32,
  menu : T,
) -> Bool {
  let args = m_app_compat_activity__on_menu_opened.borrow_args(2)
  args.set_i32(0, feature_id)
  let held1 = menu.as_menu().as_jobject()
  args.set_obj(1, held1)
  let value = m_app_compat_activity__on_menu_opened.invoke_bool(self.0, args)
  m_app_compat_activity__on_menu_opened.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_app_compat_activity__on_night_mode_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"onNightModeChanged", b"(I)V", false,
)

///|
/// Called when the night mode has changed.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#onNightModeChanged(int)>
pub fn AppCompatActivity::on_night_mode_changed(
  self : AppCompatActivity,
  mode : Int32,
) -> Unit {
  m_app_compat_activity__on_night_mode_changed.invoke_void_i32(self.0, mode)
}

///|
let m_app_compat_activity__on_panel_closed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"onPanelClosed", b"(ILandroid/view/Menu;)V",
  false,
)

///|
/// Please note: AppCompat uses its own feature id for the action bar: `AppCompatDelegate#FEATURE_SUPPORT_ACTION_BAR FEATURE_SUPPORT_ACTION_BAR`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#onPanelClosed(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] AppCompatActivity::on_panel_closed(
  self : AppCompatActivity,
  feature_id : Int32,
  menu : T,
) -> Unit {
  m_app_compat_activity__on_panel_closed.invoke_void_i32_obj(
    self.0,
    feature_id,
    menu.as_menu().as_jobject(),
  )
}

///|
let m_app_compat_activity__on_post_create_ret_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"onPostCreate", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#onPostCreate(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] AppCompatActivity::on_post_create_ret_void(
  self : AppCompatActivity,
  saved_instance_state : T?,
) -> Unit {
  let held0 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_app_compat_activity__on_post_create_ret_void.invoke_void_obj(self.0, held0)
}

///|
let m_app_compat_activity__on_post_resume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"onPostResume", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#onPostResume()>
pub fn AppCompatActivity::on_post_resume(self : AppCompatActivity) -> Unit {
  m_app_compat_activity__on_post_resume.invoke_void_0(self.0)
}

///|
let m_app_compat_activity__on_prepare_support_navigate_up_task_stack : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"onPrepareSupportNavigateUpTaskStack",
  b"(Landroidx/core/app/TaskStackBuilder;)V", false,
)

///|
/// Support version of `#onPrepareNavigateUpTaskStack(android.app.TaskStackBuilder)`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#onPrepareSupportNavigateUpTaskStack(androidx.core.app.TaskStackBuilder)>
pub fn[T : @AndroidxCoreApp.IsTaskStackBuilder] AppCompatActivity::on_prepare_support_navigate_up_task_stack(
  self : AppCompatActivity,
  builder : T,
) -> Unit {
  m_app_compat_activity__on_prepare_support_navigate_up_task_stack.invoke_void_obj(
    self.0,
    builder.as_task_stack_builder().as_jobject(),
  )
}

///|
let m_app_compat_activity__on_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"onStart", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#onStart()>
pub fn AppCompatActivity::on_start(self : AppCompatActivity) -> Unit {
  m_app_compat_activity__on_start.invoke_void_0(self.0)
}

///|
let m_app_compat_activity__on_stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"onStop", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#onStop()>
pub fn AppCompatActivity::on_stop(self : AppCompatActivity) -> Unit {
  m_app_compat_activity__on_stop.invoke_void_0(self.0)
}

///|
let m_app_compat_activity__on_support_action_mode_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"onSupportActionModeFinished", b"(Landroidx/appcompat/view/ActionMode;)V",
  false,
)

///|
/// Notifies the activity that a support action mode has finished.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#onSupportActionModeFinished(androidx.appcompat.view.ActionMode)>
pub fn[T : @AndroidxAppcompatView.IsActionMode] AppCompatActivity::on_support_action_mode_finished(
  self : AppCompatActivity,
  mode : T,
) -> Unit {
  m_app_compat_activity__on_support_action_mode_finished.invoke_void_obj(
    self.0,
    mode.as_action_mode().as_jobject(),
  )
}

///|
let m_app_compat_activity__on_support_action_mode_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"onSupportActionModeStarted", b"(Landroidx/appcompat/view/ActionMode;)V",
  false,
)

///|
/// Notifies the Activity that a support action mode has been started.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#onSupportActionModeStarted(androidx.appcompat.view.ActionMode)>
pub fn[T : @AndroidxAppcompatView.IsActionMode] AppCompatActivity::on_support_action_mode_started(
  self : AppCompatActivity,
  mode : T,
) -> Unit {
  m_app_compat_activity__on_support_action_mode_started.invoke_void_obj(
    self.0,
    mode.as_action_mode().as_jobject(),
  )
}

///|
let m_app_compat_activity__on_support_content_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"onSupportContentChanged", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#onSupportContentChanged()>
pub fn AppCompatActivity::on_support_content_changed(
  self : AppCompatActivity,
) -> Unit {
  m_app_compat_activity__on_support_content_changed.invoke_void_0(self.0)
}

///|
let m_app_compat_activity__on_support_navigate_up : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"onSupportNavigateUp", b"()Z", false,
)

///|
/// This method is called whenever the user chooses to navigate Up within your application's activity hierarchy from the action bar.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#onSupportNavigateUp()>
pub fn AppCompatActivity::on_support_navigate_up(
  self : AppCompatActivity,
) -> Bool {
  let value = m_app_compat_activity__on_support_navigate_up.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_app_compat_activity__on_title_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"onTitleChanged", b"(Ljava/lang/CharSequence;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#onTitleChanged(java.lang.CharSequence,%20int)>
pub fn[T : @JavaLang.ToCharSequence] AppCompatActivity::on_title_changed(
  self : AppCompatActivity,
  title : T,
  color : Int32,
) -> Unit {
  m_app_compat_activity__on_title_changed.invoke_void_obj_i32(
    self.0,
    title.to_char_sequence(),
    color,
  )
}

///|
let m_app_compat_activity__on_window_starting_support_action_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"onWindowStartingSupportActionMode",
  b"(Landroidx/appcompat/view/ActionMode$Callback;)Landroidx/appcompat/view/ActionMode;",
  false,
)

///|
/// Called when a support action mode is being started for this window.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#onWindowStartingSupportActionMode(androidx.appcompat.view.ActionMode.Callback)>
pub fn[T : @AndroidxAppcompatView.IsActionMode_Callback] AppCompatActivity::on_window_starting_support_action_mode(
  self : AppCompatActivity,
  callback : T,
) -> @AndroidxAppcompatView.ActionMode? {
  let value = m_app_compat_activity__on_window_starting_support_action_mode.invoke_obj_obj(
    self.0,
    callback.as_action_mode_callback().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidxAppcompatView.ActionMode::from_jobject(obj))
  }
}

///|
let m_app_compat_activity__open_options_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"openOptionsMenu", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#openOptionsMenu()>
pub fn AppCompatActivity::open_options_menu(self : AppCompatActivity) -> Unit {
  m_app_compat_activity__open_options_menu.invoke_void_0(self.0)
}

///|
let m_app_compat_activity__resources : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"getResources", b"()Landroid/content/res/Resources;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#getResources()>
pub fn AppCompatActivity::resources(
  self : AppCompatActivity,
) -> @AndroidContentRes.Resources {
  let value = m_app_compat_activity__resources.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContentRes.Resources::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContentRes.Resources::from_jobject(obj)
  }
}

///|
let m_app_compat_activity__set_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"setContentView", b"(Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#setContentView(android.view.View)>
pub fn[T : @AndroidView.IsView] AppCompatActivity::set_content_view(
  self : AppCompatActivity,
  view : T,
) -> Unit {
  m_app_compat_activity__set_content_view.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_app_compat_activity__set_content_view_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"setContentView", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#setContentView(int)>
pub fn AppCompatActivity::set_content_view_int(
  self : AppCompatActivity,
  layout_res_id : Int32,
) -> Unit {
  m_app_compat_activity__set_content_view_int.invoke_void_i32(
    self.0,
    layout_res_id,
  )
}

///|
let m_app_compat_activity__set_content_view_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"setContentView", b"(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#setContentView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] AppCompatActivity::set_content_view_layout_params(
  self : AppCompatActivity,
  view : T0,
  params : T1,
) -> Unit {
  m_app_compat_activity__set_content_view_layout_params.invoke_void_obj_obj(
    self.0,
    view.as_view().as_jobject(),
    params.as_view_group_layout_params().as_jobject(),
  )
}

///|
let m_app_compat_activity__set_support_action_bar : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"setSupportActionBar", b"(Landroidx/appcompat/widget/Toolbar;)V",
  false,
)

///|
/// Set a `android.widget.Toolbar Toolbar` to act as the `androidx.appcompat.app.ActionBar` for this Activity window.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#setSupportActionBar(androidx.appcompat.widget.Toolbar)>
pub fn[T : @AndroidxAppcompatWidget.IsToolbar] AppCompatActivity::set_support_action_bar(
  self : AppCompatActivity,
  toolbar : T?,
) -> Unit {
  let held0 = match toolbar {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_toolbar().as_jobject()
  }
  m_app_compat_activity__set_support_action_bar.invoke_void_obj(self.0, held0)
}

///|
let m_app_compat_activity__set_support_progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"setSupportProgress", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#setSupportProgress(int)>
pub fn AppCompatActivity::set_support_progress(
  self : AppCompatActivity,
  progress : Int32,
) -> Unit {
  m_app_compat_activity__set_support_progress.invoke_void_i32(self.0, progress)
}

///|
let m_app_compat_activity__set_support_progress_bar_indeterminate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"setSupportProgressBarIndeterminate",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#setSupportProgressBarIndeterminate(boolean)>
pub fn AppCompatActivity::set_support_progress_bar_indeterminate(
  self : AppCompatActivity,
  indeterminate : Bool,
) -> Unit {
  m_app_compat_activity__set_support_progress_bar_indeterminate.invoke_void_bool(
    self.0,
    indeterminate,
  )
}

///|
let m_app_compat_activity__set_support_progress_bar_indeterminate_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"setSupportProgressBarIndeterminateVisibility",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#setSupportProgressBarIndeterminateVisibility(boolean)>
pub fn AppCompatActivity::set_support_progress_bar_indeterminate_visibility(
  self : AppCompatActivity,
  visible : Bool,
) -> Unit {
  m_app_compat_activity__set_support_progress_bar_indeterminate_visibility.invoke_void_bool(
    self.0,
    visible,
  )
}

///|
let m_app_compat_activity__set_support_progress_bar_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"setSupportProgressBarVisibility",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#setSupportProgressBarVisibility(boolean)>
pub fn AppCompatActivity::set_support_progress_bar_visibility(
  self : AppCompatActivity,
  visible : Bool,
) -> Unit {
  m_app_compat_activity__set_support_progress_bar_visibility.invoke_void_bool(
    self.0,
    visible,
  )
}

///|
let m_app_compat_activity__set_theme_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"setTheme", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#setTheme(int)>
pub fn AppCompatActivity::set_theme_int(
  self : AppCompatActivity,
  res_id : Int32,
) -> Unit {
  m_app_compat_activity__set_theme_int.invoke_void_i32(self.0, res_id)
}

///|
let m_app_compat_activity__start_support_action_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"startSupportActionMode", b"(Landroidx/appcompat/view/ActionMode$Callback;)Landroidx/appcompat/view/ActionMode;",
  false,
)

///|
/// Start an action mode.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#startSupportActionMode(androidx.appcompat.view.ActionMode.Callback)>
pub fn[T : @AndroidxAppcompatView.IsActionMode_Callback] AppCompatActivity::start_support_action_mode(
  self : AppCompatActivity,
  callback : T,
) -> @AndroidxAppcompatView.ActionMode? {
  let value = m_app_compat_activity__start_support_action_mode.invoke_obj_obj(
    self.0,
    callback.as_action_mode_callback().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidxAppcompatView.ActionMode::from_jobject(obj))
  }
}

///|
let m_app_compat_activity__support_action_bar : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"getSupportActionBar", b"()Landroidx/appcompat/app/ActionBar;",
  false,
)

///|
/// Support library version of `android.app.Activity#getActionBar`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#getSupportActionBar()>
pub fn AppCompatActivity::support_action_bar(
  self : AppCompatActivity,
) -> ActionBar? {
  let value = m_app_compat_activity__support_action_bar.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ActionBar::from_jobject(obj))
  }
}

///|
let m_app_compat_activity__support_invalidate_options_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"supportInvalidateOptionsMenu", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#supportInvalidateOptionsMenu()>
pub fn AppCompatActivity::support_invalidate_options_menu(
  self : AppCompatActivity,
) -> Unit {
  m_app_compat_activity__support_invalidate_options_menu.invoke_void_0(self.0)
}

///|
let m_app_compat_activity__support_navigate_up_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"supportNavigateUpTo", b"(Landroid/content/Intent;)V",
  false,
)

///|
/// Navigate from sourceActivity to the activity specified by upIntent, finishing sourceActivity in the process.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#supportNavigateUpTo(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] AppCompatActivity::support_navigate_up_to(
  self : AppCompatActivity,
  up_intent : T,
) -> Unit {
  m_app_compat_activity__support_navigate_up_to.invoke_void_obj(
    self.0,
    up_intent.as_intent().as_jobject(),
  )
}

///|
let m_app_compat_activity__support_parent_activity_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"getSupportParentActivityIntent",
  b"()Landroid/content/Intent;", false,
)

///|
/// Obtain an `android.content.Intent` that will launch an explicit target activity specified by sourceActivity's `androidx.core.app.NavUtils#PARENT_ACTIVITY` &lt;meta-data&gt; element
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#getSupportParentActivityIntent()>
pub fn AppCompatActivity::support_parent_activity_intent(
  self : AppCompatActivity,
) -> @AndroidContent.Intent? {
  let value = m_app_compat_activity__support_parent_activity_intent.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

///|
let m_app_compat_activity__support_request_window_feature : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"supportRequestWindowFeature", b"(I)Z",
  false,
)

///|
/// Enable extended support library window features.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#supportRequestWindowFeature(int)>
pub fn AppCompatActivity::support_request_window_feature(
  self : AppCompatActivity,
  feature_id : Int32,
) -> Bool {
  let value = m_app_compat_activity__support_request_window_feature.invoke_bool_i32(
    self.0,
    feature_id,
  )
  value
}

///|
let m_app_compat_activity__support_should_up_recreate_task : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"supportShouldUpRecreateTask", b"(Landroid/content/Intent;)Z",
  false,
)

///|
/// Returns true if sourceActivity should recreate the task when navigating 'up' by using targetIntent.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatActivity#supportShouldUpRecreateTask(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] AppCompatActivity::support_should_up_recreate_task(
  self : AppCompatActivity,
  target_intent : T,
) -> Bool {
  let value = m_app_compat_activity__support_should_up_recreate_task.invoke_bool_obj(
    self.0,
    target_intent.as_intent().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] AppCompatActivity::cast(
  obj : T,
) -> AppCompatActivity? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentActivity#onActivityResult(int,%20int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] AppCompatActivity::on_activity_result_ret_void(
  self : AppCompatActivity,
  request_code : Int32,
  result_code : Int32,
  data : T?,
) -> Unit {
  self
  .as_fragment_activity()
  .on_activity_result_ret_void(request_code, result_code, data)
}

///|
/// Reverses the Activity Scene entry Transition and triggers the calling Activity to reverse its exit Transition.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentActivity#supportFinishAfterTransition()>
pub fn AppCompatActivity::support_finish_after_transition(
  self : AppCompatActivity,
) -> Unit {
  self.as_fragment_activity().support_finish_after_transition()
}

///|
/// When `android.app.ActivityOptions#makeSceneTransitionAnimation(Activity,` android.view.View, String)} was used to start an Activity, callback will be called to handle shared elements
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentActivity#setEnterSharedElementCallback(androidx.core.app.SharedElementCallback)>
pub fn[T : @AndroidxCoreApp.IsSharedElementCallback] AppCompatActivity::set_enter_shared_element_callback_shared_element_callback(
  self : AppCompatActivity,
  callback : T?,
) -> Unit {
  self
  .as_fragment_activity()
  .set_enter_shared_element_callback_shared_element_callback(callback)
}

///|
/// When `android.app.ActivityOptions#makeSceneTransitionAnimation(Activity,` android.view.View, String)} was used to start an Activity, listener will be called to handle shared elements
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentActivity#setExitSharedElementCallback(androidx.core.app.SharedElementCallback)>
pub fn[T : @AndroidxCoreApp.IsSharedElementCallback] AppCompatActivity::set_exit_shared_element_callback_shared_element_callback(
  self : AppCompatActivity,
  listener : T?,
) -> Unit {
  self
  .as_fragment_activity()
  .set_exit_shared_element_callback_shared_element_callback(listener)
}

///|
/// Support library version of `android.app.Activity#postponeEnterTransition()` that works only on API 21 and later.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentActivity#supportPostponeEnterTransition()>
pub fn AppCompatActivity::support_postpone_enter_transition(
  self : AppCompatActivity,
) -> Unit {
  self.as_fragment_activity().support_postpone_enter_transition()
}

///|
/// Support library version of `android.app.Activity#startPostponedEnterTransition()` that only works with API 21 and later.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentActivity#supportStartPostponedEnterTransition()>
pub fn AppCompatActivity::support_start_postponed_enter_transition(
  self : AppCompatActivity,
) -> Unit {
  self.as_fragment_activity().support_start_postponed_enter_transition()
}

///|
/// Perform initialization of all fragments.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentActivity#onCreate(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] AppCompatActivity::on_create_ret_void(
  self : AppCompatActivity,
  saved_instance_state : T?,
) -> Unit {
  self.as_fragment_activity().on_create_ret_void(saved_instance_state)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentActivity#onCreateView(android.view.View,%20java.lang.String,%20android.content.Context,%20android.util.AttributeSet)>
pub fn[
  T0 : @AndroidView.IsView,
  T2 : @AndroidContent.IsContext,
  T3 : @AndroidUtil.IsAttributeSet,
] AppCompatActivity::on_create_view_view_string_context_attribute_set(
  self : AppCompatActivity,
  parent : T0?,
  name : String,
  context : T2,
  attrs : T3,
) -> @AndroidView.View? {
  self
  .as_fragment_activity()
  .on_create_view_view_string_context_attribute_set(
    parent, name, context, attrs,
  )
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentActivity#onCreateView(java.lang.String,%20android.content.Context,%20android.util.AttributeSet)>
pub fn[T1 : @AndroidContent.IsContext, T2 : @AndroidUtil.IsAttributeSet] AppCompatActivity::on_create_view(
  self : AppCompatActivity,
  name : String,
  context : T1,
  attrs : T2,
) -> @AndroidView.View? {
  self.as_fragment_activity().on_create_view(name, context, attrs)
}

///|
/// Dispatch onPause() to fragments.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentActivity#onPause()>
pub fn AppCompatActivity::on_pause(self : AppCompatActivity) -> Unit {
  self.as_fragment_activity().on_pause()
}

///|
/// Hook in to note that fragment state is no longer saved.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentActivity#onStateNotSaved()>
pub fn AppCompatActivity::on_state_not_saved(self : AppCompatActivity) -> Unit {
  self.as_fragment_activity().on_state_not_saved()
}

///|
/// Dispatch onResume() to fragments.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentActivity#onResume()>
pub fn AppCompatActivity::on_resume(self : AppCompatActivity) -> Unit {
  self.as_fragment_activity().on_resume()
}

///|
/// This is the fragment-orientated version of `#onResume()` that you can override to perform operations in the Activity at the same point where its fragments are resumed.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentActivity#onResumeFragments()>
pub fn AppCompatActivity::on_resume_fragments(self : AppCompatActivity) -> Unit {
  self.as_fragment_activity().on_resume_fragments()
}

///|
/// Print the Activity's state into the given stream.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentActivity#dump(java.lang.String,%20java.io.FileDescriptor,%20java.io.PrintWriter,%20java.lang.String[])>
pub fn[T1 : @JavaIo.IsFileDescriptor, T2 : @JavaIo.IsPrintWriter] AppCompatActivity::dump(
  self : AppCompatActivity,
  prefix : String,
  fd : T1?,
  writer : T2,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  self.as_fragment_activity().dump(prefix, fd, writer, args_)
}

///|
/// Called when a fragment is attached to the activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentActivity#onAttachFragment(androidx.fragment.app.Fragment)>
pub fn[T : @AndroidxFragmentApp.IsFragment] AppCompatActivity::on_attach_fragment_fragment(
  self : AppCompatActivity,
  fragment : T,
) -> Unit {
  self.as_fragment_activity().on_attach_fragment_fragment(fragment)
}

///|
/// Return the FragmentManager for interacting with fragments associated with this activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentActivity#getSupportFragmentManager()>
pub fn AppCompatActivity::support_fragment_manager(
  self : AppCompatActivity,
) -> @AndroidxFragmentApp.FragmentManager {
  self.as_fragment_activity().support_fragment_manager()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentActivity#getSupportLoaderManager()>
pub fn AppCompatActivity::support_loader_manager(
  self : AppCompatActivity,
) -> @AndroidxLoaderApp.LoaderManager {
  self.as_fragment_activity().support_loader_manager()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentActivity#validateRequestPermissionsRequestCode(int)>
pub fn AppCompatActivity::validate_request_permissions_request_code(
  self : AppCompatActivity,
  request_code : Int32,
) -> Unit {
  self
  .as_fragment_activity()
  .validate_request_permissions_request_code(request_code)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentActivity#onRequestPermissionsResult(int,%20java.lang.String[],%20int[])>
pub fn AppCompatActivity::on_request_permissions_result_ret_void(
  self : AppCompatActivity,
  request_code : Int32,
  permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
  grant_results : @JniRuntime.JIntArray,
) -> Unit {
  self
  .as_fragment_activity()
  .on_request_permissions_result_ret_void(
    request_code, permissions, grant_results,
  )
}

///|
/// Called by Fragment.startActivityForResult() to implement its behavior.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentActivity#startActivityFromFragment(androidx.fragment.app.Fragment,%20android.content.Intent,%20int)>
pub fn[T0 : @AndroidxFragmentApp.IsFragment, T1 : @AndroidContent.IsIntent] AppCompatActivity::start_activity_from_fragment_fragment_intent_int(
  self : AppCompatActivity,
  fragment : T0,
  intent : T1,
  request_code : Int32,
) -> Unit {
  self
  .as_fragment_activity()
  .start_activity_from_fragment_fragment_intent_int(
    fragment, intent, request_code,
  )
}

///|
/// Called by Fragment.startActivityForResult() to implement its behavior.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentActivity#startActivityFromFragment(androidx.fragment.app.Fragment,%20android.content.Intent,%20int,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidxFragmentApp.IsFragment,
  T1 : @AndroidContent.IsIntent,
  T3 : @AndroidOs.IsBundle,
] AppCompatActivity::start_activity_from_fragment_fragment_intent_int_bundle(
  self : AppCompatActivity,
  fragment : T0,
  intent : T1,
  request_code : Int32,
  options : T3?,
) -> Unit {
  self
  .as_fragment_activity()
  .start_activity_from_fragment_fragment_intent_int_bundle(
    fragment, intent, request_code, options,
  )
}

///|
/// Called by Fragment.startIntentSenderForResult() to implement its behavior.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentActivity#startIntentSenderFromFragment(androidx.fragment.app.Fragment,%20android.content.IntentSender,%20int,%20android.content.Intent,%20int,%20int,%20int,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidxFragmentApp.IsFragment,
  T1 : @AndroidContent.IsIntentSender,
  T3 : @AndroidContent.IsIntent,
  T7 : @AndroidOs.IsBundle,
] AppCompatActivity::start_intent_sender_from_fragment(
  self : AppCompatActivity,
  fragment : T0,
  intent : T1,
  request_code : Int32,
  fill_in_intent : T3?,
  flags_mask : Int32,
  flags_values : Int32,
  extra_flags : Int32,
  options : T7?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_fragment_activity()
  .start_intent_sender_from_fragment(
    fragment, intent, request_code, fill_in_intent, flags_mask, flags_values, extra_flags,
    options,
  )
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#getFullyDrawnReporter()>
pub fn AppCompatActivity::fully_drawn_reporter(
  self : AppCompatActivity,
) -> @AndroidxActivity.FullyDrawnReporter {
  self.as_component_activity().fully_drawn_reporter()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#getActivityResultRegistry()>
pub fn AppCompatActivity::activity_result_registry(
  self : AppCompatActivity,
) -> @AndroidxActivityResult.ActivityResultRegistry {
  self.as_component_activity().activity_result_registry()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#onSaveInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] AppCompatActivity::on_save_instance_state_ret_void(
  self : AppCompatActivity,
  out_state : T,
) -> Unit {
  self.as_component_activity().on_save_instance_state_ret_void(out_state)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#onRetainNonConfigurationInstance()>
pub fn AppCompatActivity::on_retain_non_configuration_instance(
  self : AppCompatActivity,
) -> @JavaLang.Object? {
  self.as_component_activity().on_retain_non_configuration_instance()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#onRetainCustomNonConfigurationInstance()>
pub fn AppCompatActivity::on_retain_custom_non_configuration_instance(
  self : AppCompatActivity,
) -> @JavaLang.Object? {
  self.as_component_activity().on_retain_custom_non_configuration_instance()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#getLastCustomNonConfigurationInstance()>
pub fn AppCompatActivity::last_custom_non_configuration_instance(
  self : AppCompatActivity,
) -> @JavaLang.Object? {
  self.as_component_activity().last_custom_non_configuration_instance()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#initializeViewTreeOwners()>
pub fn AppCompatActivity::initialize_view_tree_owners(
  self : AppCompatActivity,
) -> Unit {
  self.as_component_activity().initialize_view_tree_owners()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#peekAvailableContext()>
pub fn AppCompatActivity::peek_available_context(
  self : AppCompatActivity,
) -> @AndroidContent.Context? {
  self.as_component_activity().peek_available_context()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#addOnContextAvailableListener(androidx.activity.contextaware.OnContextAvailableListener)>
pub fn[T : @AndroidxActivityContextaware.IsOnContextAvailableListener] AppCompatActivity::add_on_context_available_listener(
  self : AppCompatActivity,
  listener : T,
) -> Unit {
  self.as_component_activity().add_on_context_available_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#removeOnContextAvailableListener(androidx.activity.contextaware.OnContextAvailableListener)>
pub fn[T : @AndroidxActivityContextaware.IsOnContextAvailableListener] AppCompatActivity::remove_on_context_available_listener(
  self : AppCompatActivity,
  listener : T,
) -> Unit {
  self.as_component_activity().remove_on_context_available_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#onPreparePanel(int,%20android.view.View,%20android.view.Menu)>
pub fn[T1 : @AndroidView.IsView, T2 : @AndroidView.IsMenu] AppCompatActivity::on_prepare_panel(
  self : AppCompatActivity,
  feature_id : Int32,
  view : T1?,
  menu : T2,
) -> Bool {
  self.as_component_activity().on_prepare_panel(feature_id, view, menu)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#onCreatePanelMenu(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] AppCompatActivity::on_create_panel_menu(
  self : AppCompatActivity,
  feature_id : Int32,
  menu : T,
) -> Bool {
  self.as_component_activity().on_create_panel_menu(feature_id, menu)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#addMenuProvider(androidx.core.view.MenuProvider)>
pub fn[T : @AndroidxCoreView.IsMenuProvider] AppCompatActivity::add_menu_provider(
  self : AppCompatActivity,
  provider : T,
) -> Unit {
  self.as_component_activity().add_menu_provider(provider)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#addMenuProvider(androidx.core.view.MenuProvider,%20androidx.lifecycle.LifecycleOwner)>
pub fn[
  T0 : @AndroidxCoreView.IsMenuProvider,
  T1 : @AndroidxLifecycle.IsLifecycleOwner,
] AppCompatActivity::add_menu_provider_lifecycle_owner(
  self : AppCompatActivity,
  provider : T0,
  owner : T1,
) -> Unit {
  self
  .as_component_activity()
  .add_menu_provider_lifecycle_owner(provider, owner)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#addMenuProvider(androidx.core.view.MenuProvider,%20androidx.lifecycle.LifecycleOwner,%20androidx.lifecycle.Lifecycle.State)>
pub fn[
  T0 : @AndroidxCoreView.IsMenuProvider,
  T1 : @AndroidxLifecycle.IsLifecycleOwner,
  T2 : @AndroidxLifecycle.IsLifecycle_State,
] AppCompatActivity::add_menu_provider_lifecycle_owner_state(
  self : AppCompatActivity,
  provider : T0,
  owner : T1,
  state : T2,
) -> Unit {
  self
  .as_component_activity()
  .add_menu_provider_lifecycle_owner_state(provider, owner, state)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#removeMenuProvider(androidx.core.view.MenuProvider)>
pub fn[T : @AndroidxCoreView.IsMenuProvider] AppCompatActivity::remove_menu_provider(
  self : AppCompatActivity,
  provider : T,
) -> Unit {
  self.as_component_activity().remove_menu_provider(provider)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#invalidateMenu()>
pub fn AppCompatActivity::invalidate_menu(self : AppCompatActivity) -> Unit {
  self.as_component_activity().invalidate_menu()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#getLifecycle()>
pub fn AppCompatActivity::lifecycle(
  self : AppCompatActivity,
) -> @AndroidxLifecycle.Lifecycle {
  self.as_component_activity().lifecycle()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#getViewModelStore()>
pub fn AppCompatActivity::view_model_store(
  self : AppCompatActivity,
) -> @AndroidxLifecycle.ViewModelStore {
  self.as_component_activity().view_model_store()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#getDefaultViewModelProviderFactory()>
pub fn AppCompatActivity::default_view_model_provider_factory(
  self : AppCompatActivity,
) -> @AndroidxLifecycle.ViewModelProvider_Factory {
  self.as_component_activity().default_view_model_provider_factory()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#getDefaultViewModelCreationExtras()>
pub fn AppCompatActivity::default_view_model_creation_extras(
  self : AppCompatActivity,
) -> @AndroidxLifecycleViewmodel.CreationExtras {
  self.as_component_activity().default_view_model_creation_extras()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#onBackPressed()>
pub fn AppCompatActivity::on_back_pressed(self : AppCompatActivity) -> Unit {
  self.as_component_activity().on_back_pressed()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#getOnBackPressedDispatcher()>
pub fn AppCompatActivity::on_back_pressed_dispatcher(
  self : AppCompatActivity,
) -> @AndroidxActivity.OnBackPressedDispatcher {
  self.as_component_activity().on_back_pressed_dispatcher()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#getNavigationEventDispatcher()>
pub fn AppCompatActivity::navigation_event_dispatcher(
  self : AppCompatActivity,
) -> @AndroidxNavigationevent.NavigationEventDispatcher {
  self.as_component_activity().navigation_event_dispatcher()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#getSavedStateRegistry()>
pub fn AppCompatActivity::saved_state_registry(
  self : AppCompatActivity,
) -> @AndroidxSavedstate.SavedStateRegistry {
  self.as_component_activity().saved_state_registry()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#startActivityForResult(android.content.Intent,%20int)>
pub fn[T : @AndroidContent.IsIntent] AppCompatActivity::start_activity_for_result(
  self : AppCompatActivity,
  intent : T,
  request_code : Int32,
) -> Unit {
  self.as_component_activity().start_activity_for_result(intent, request_code)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#startActivityForResult(android.content.Intent,%20int,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] AppCompatActivity::start_activity_for_result_bundle(
  self : AppCompatActivity,
  intent : T0,
  request_code : Int32,
  options : T2?,
) -> Unit {
  self
  .as_component_activity()
  .start_activity_for_result_bundle(intent, request_code, options)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#startIntentSenderForResult(android.content.IntentSender,%20int,%20android.content.Intent,%20int,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsIntentSender, T2 : @AndroidContent.IsIntent] AppCompatActivity::start_intent_sender_for_result(
  self : AppCompatActivity,
  intent : T0,
  request_code : Int32,
  fill_in_intent : T2?,
  flags_mask : Int32,
  flags_values : Int32,
  extra_flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_component_activity()
  .start_intent_sender_for_result(
    intent, request_code, fill_in_intent, flags_mask, flags_values, extra_flags,
  )
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#startIntentSenderForResult(android.content.IntentSender,%20int,%20android.content.Intent,%20int,%20int,%20int,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntentSender,
  T2 : @AndroidContent.IsIntent,
  T6 : @AndroidOs.IsBundle,
] AppCompatActivity::start_intent_sender_for_result_bundle(
  self : AppCompatActivity,
  intent : T0,
  request_code : Int32,
  fill_in_intent : T2?,
  flags_mask : Int32,
  flags_values : Int32,
  extra_flags : Int32,
  options : T6?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_component_activity()
  .start_intent_sender_for_result_bundle(
    intent, request_code, fill_in_intent, flags_mask, flags_values, extra_flags,
    options,
  )
}

///|
/// signature: <I:Ljava/lang/Object;O:Ljava/lang/Object;>(Landroidx/activity/result/contract/ActivityResultContract<TI;TO;>;Landroidx/activity/result/ActivityResultRegistry;Landroidx/activity/result/ActivityResultCallback<TO;>;)Landroidx/activity/result/ActivityResultLauncher<TI;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#registerForActivityResult(androidx.activity.result.contract.ActivityResultContract,%20androidx.activity.result.ActivityResultRegistry,%20androidx.activity.result.ActivityResultCallback)>
pub fn[
  I,
  O,
  T1 : @AndroidxActivityResult.IsActivityResultRegistry,
  T2 : @AndroidxActivityResult.IsActivityResultCallback,
] AppCompatActivity::register_for_activity_result_activity_result_registry_activity_result_callback(
  self : AppCompatActivity,
  contract : @AndroidxActivityResultContract.ActivityResultContract[I, O],
  registry : T1,
  callback : T2,
) -> @AndroidxActivityResult.ActivityResultLauncher[I] {
  self
  .as_component_activity()
  .register_for_activity_result_activity_result_registry_activity_result_callback(
    contract, registry, callback,
  )
}

///|
/// signature: <I:Ljava/lang/Object;O:Ljava/lang/Object;>(Landroidx/activity/result/contract/ActivityResultContract<TI;TO;>;Landroidx/activity/result/ActivityResultCallback<TO;>;)Landroidx/activity/result/ActivityResultLauncher<TI;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#registerForActivityResult(androidx.activity.result.contract.ActivityResultContract,%20androidx.activity.result.ActivityResultCallback)>
pub fn[I, O, T : @AndroidxActivityResult.IsActivityResultCallback] AppCompatActivity::register_for_activity_result(
  self : AppCompatActivity,
  contract : @AndroidxActivityResultContract.ActivityResultContract[I, O],
  callback : T,
) -> @AndroidxActivityResult.ActivityResultLauncher[I] {
  self.as_component_activity().register_for_activity_result(contract, callback)
}

///|
/// signature: (Landroidx/core/util/Consumer<Landroid/content/res/Configuration;>;)V
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#addOnConfigurationChangedListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] AppCompatActivity::add_on_configuration_changed_listener(
  self : AppCompatActivity,
  listener : T,
) -> Unit {
  self.as_component_activity().add_on_configuration_changed_listener(listener)
}

///|
/// signature: (Landroidx/core/util/Consumer<Landroid/content/res/Configuration;>;)V
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#removeOnConfigurationChangedListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] AppCompatActivity::remove_on_configuration_changed_listener(
  self : AppCompatActivity,
  listener : T,
) -> Unit {
  self
  .as_component_activity()
  .remove_on_configuration_changed_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#onTrimMemory(int)>
pub fn AppCompatActivity::on_trim_memory(
  self : AppCompatActivity,
  level : Int32,
) -> Unit {
  self.as_component_activity().on_trim_memory(level)
}

///|
/// signature: (Landroidx/core/util/Consumer<Ljava/lang/Integer;>;)V
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#addOnTrimMemoryListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] AppCompatActivity::add_on_trim_memory_listener(
  self : AppCompatActivity,
  listener : T,
) -> Unit {
  self.as_component_activity().add_on_trim_memory_listener(listener)
}

///|
/// signature: (Landroidx/core/util/Consumer<Ljava/lang/Integer;>;)V
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#removeOnTrimMemoryListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] AppCompatActivity::remove_on_trim_memory_listener(
  self : AppCompatActivity,
  listener : T,
) -> Unit {
  self.as_component_activity().remove_on_trim_memory_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#onNewIntent(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] AppCompatActivity::on_new_intent_ret_void(
  self : AppCompatActivity,
  intent : T,
) -> Unit {
  self.as_component_activity().on_new_intent_ret_void(intent)
}

///|
/// signature: (Landroidx/core/util/Consumer<Landroid/content/Intent;>;)V
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#addOnNewIntentListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] AppCompatActivity::add_on_new_intent_listener(
  self : AppCompatActivity,
  listener : T,
) -> Unit {
  self.as_component_activity().add_on_new_intent_listener(listener)
}

///|
/// signature: (Landroidx/core/util/Consumer<Landroid/content/Intent;>;)V
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#removeOnNewIntentListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] AppCompatActivity::remove_on_new_intent_listener(
  self : AppCompatActivity,
  listener : T,
) -> Unit {
  self.as_component_activity().remove_on_new_intent_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#onMultiWindowModeChanged(boolean)>
pub fn AppCompatActivity::on_multi_window_mode_changed(
  self : AppCompatActivity,
  is_in_multi_window_mode : Bool,
) -> Unit {
  self
  .as_component_activity()
  .on_multi_window_mode_changed(is_in_multi_window_mode)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#onMultiWindowModeChanged(boolean,%20android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] AppCompatActivity::on_multi_window_mode_changed_configuration(
  self : AppCompatActivity,
  is_in_multi_window_mode : Bool,
  new_config : T,
) -> Unit {
  self
  .as_component_activity()
  .on_multi_window_mode_changed_configuration(
    is_in_multi_window_mode, new_config,
  )
}

///|
/// signature: (Landroidx/core/util/Consumer<Landroidx/core/app/MultiWindowModeChangedInfo;>;)V
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#addOnMultiWindowModeChangedListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] AppCompatActivity::add_on_multi_window_mode_changed_listener(
  self : AppCompatActivity,
  listener : T,
) -> Unit {
  self
  .as_component_activity()
  .add_on_multi_window_mode_changed_listener(listener)
}

///|
/// signature: (Landroidx/core/util/Consumer<Landroidx/core/app/MultiWindowModeChangedInfo;>;)V
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#removeOnMultiWindowModeChangedListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] AppCompatActivity::remove_on_multi_window_mode_changed_listener(
  self : AppCompatActivity,
  listener : T,
) -> Unit {
  self
  .as_component_activity()
  .remove_on_multi_window_mode_changed_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#onPictureInPictureModeChanged(boolean)>
pub fn AppCompatActivity::on_picture_in_picture_mode_changed(
  self : AppCompatActivity,
  is_in_picture_in_picture_mode : Bool,
) -> Unit {
  self
  .as_component_activity()
  .on_picture_in_picture_mode_changed(is_in_picture_in_picture_mode)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#onPictureInPictureModeChanged(boolean,%20android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] AppCompatActivity::on_picture_in_picture_mode_changed_configuration(
  self : AppCompatActivity,
  is_in_picture_in_picture_mode : Bool,
  new_config : T,
) -> Unit {
  self
  .as_component_activity()
  .on_picture_in_picture_mode_changed_configuration(
    is_in_picture_in_picture_mode, new_config,
  )
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#onPictureInPictureUiStateChanged(android.app.PictureInPictureUiState)>
pub fn[T : @AndroidApp.IsPictureInPictureUiState] AppCompatActivity::on_picture_in_picture_ui_state_changed(
  self : AppCompatActivity,
  pip_state : T,
) -> Unit {
  self.as_component_activity().on_picture_in_picture_ui_state_changed(pip_state)
}

///|
/// signature: (Landroidx/core/util/Consumer<Landroidx/core/app/PictureInPictureModeChangedInfo;>;)V
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#addOnPictureInPictureModeChangedListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] AppCompatActivity::add_on_picture_in_picture_mode_changed_listener(
  self : AppCompatActivity,
  listener : T,
) -> Unit {
  self
  .as_component_activity()
  .add_on_picture_in_picture_mode_changed_listener(listener)
}

///|
/// signature: (Landroidx/core/util/Consumer<Landroidx/core/app/PictureInPictureModeChangedInfo;>;)V
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#removeOnPictureInPictureModeChangedListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] AppCompatActivity::remove_on_picture_in_picture_mode_changed_listener(
  self : AppCompatActivity,
  listener : T,
) -> Unit {
  self
  .as_component_activity()
  .remove_on_picture_in_picture_mode_changed_listener(listener)
}

///|
/// signature: (Landroidx/core/util/Consumer<Landroidx/core/app/PictureInPictureUiStateCompat;>;)V
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#addOnPictureInPictureUiStateChangedListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] AppCompatActivity::add_on_picture_in_picture_ui_state_changed_listener(
  self : AppCompatActivity,
  listener : T,
) -> Unit {
  self
  .as_component_activity()
  .add_on_picture_in_picture_ui_state_changed_listener(listener)
}

///|
/// signature: (Landroidx/core/util/Consumer<Landroidx/core/app/PictureInPictureUiStateCompat;>;)V
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#removeOnPictureInPictureUiStateChangedListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] AppCompatActivity::remove_on_picture_in_picture_ui_state_changed_listener(
  self : AppCompatActivity,
  listener : T,
) -> Unit {
  self
  .as_component_activity()
  .remove_on_picture_in_picture_ui_state_changed_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#enterPictureInPictureMode(androidx.core.app.PictureInPictureParamsCompat)>
pub fn[T : @AndroidxCoreApp.IsPictureInPictureParamsCompat] AppCompatActivity::enter_picture_in_picture_mode_picture_in_picture_params_compat(
  self : AppCompatActivity,
  params : T,
) -> Unit {
  self
  .as_component_activity()
  .enter_picture_in_picture_mode_picture_in_picture_params_compat(params)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#setPictureInPictureParams(androidx.core.app.PictureInPictureParamsCompat)>
pub fn[T : @AndroidxCoreApp.IsPictureInPictureParamsCompat] AppCompatActivity::set_picture_in_picture_params_picture_in_picture_params_compat(
  self : AppCompatActivity,
  params : T,
) -> Unit {
  self
  .as_component_activity()
  .set_picture_in_picture_params_picture_in_picture_params_compat(params)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#onUserLeaveHint()>
pub fn AppCompatActivity::on_user_leave_hint(self : AppCompatActivity) -> Unit {
  self.as_component_activity().on_user_leave_hint()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#addOnUserLeaveHintListener(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] AppCompatActivity::add_on_user_leave_hint_listener(
  self : AppCompatActivity,
  listener : T,
) -> Unit {
  self.as_component_activity().add_on_user_leave_hint_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#removeOnUserLeaveHintListener(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] AppCompatActivity::remove_on_user_leave_hint_listener(
  self : AppCompatActivity,
  listener : T,
) -> Unit {
  self.as_component_activity().remove_on_user_leave_hint_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#reportFullyDrawn()>
pub fn AppCompatActivity::report_fully_drawn(self : AppCompatActivity) -> Unit {
  self.as_component_activity().report_fully_drawn()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/ComponentActivity#putExtraData(androidx.core.app.ComponentActivity.ExtraData)>
pub fn[T : @AndroidxCoreApp.IsComponentActivity_ExtraData] AppCompatActivity::put_extra_data(
  self : AppCompatActivity,
  extra_data : T,
) -> Unit {
  self.as_core_component_activity().put_extra_data(extra_data)
}

///|
/// signature: <T:Landroidx/core/app/ComponentActivity$ExtraData;>(Ljava/lang/Class<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/androidx/core/app/ComponentActivity#getExtraData(java.lang.Class)>
pub fn[T : @JniRuntime.JavaObject] AppCompatActivity::get_extra_data(
  self : AppCompatActivity,
  extra_data_class : @JavaLang.Class[T],
) -> T? {
  self.as_core_component_activity().get_extra_data(extra_data_class)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/ComponentActivity#superDispatchKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AppCompatActivity::super_dispatch_key_event(
  self : AppCompatActivity,
  event : T,
) -> Bool {
  self.as_core_component_activity().super_dispatch_key_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/ComponentActivity#dispatchKeyShortcutEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AppCompatActivity::dispatch_key_shortcut_event(
  self : AppCompatActivity,
  event : T,
) -> Bool {
  self.as_core_component_activity().dispatch_key_shortcut_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/ComponentActivity#shouldDumpInternalState(java.lang.String[])>
pub fn AppCompatActivity::should_dump_internal_state(
  self : AppCompatActivity,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Bool {
  self.as_core_component_activity().should_dump_internal_state(args_)
}

///|
/// Returns the intent that started this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getIntent()>
pub fn AppCompatActivity::intent(
  self : AppCompatActivity,
) -> @AndroidContent.Intent? {
  self.as_activity().intent()
}

///|
/// Changes the intent returned by `#getIntent`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setIntent(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] AppCompatActivity::set_intent(
  self : AppCompatActivity,
  new_intent : T,
) -> Unit {
  self.as_activity().set_intent(new_intent)
}

///|
/// Returns the ComponentCaller instance of the app that launched this activity with the intent from `#getIntent()`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#getCaller()>
pub fn AppCompatActivity::caller(
  self : AppCompatActivity,
) -> @AndroidApp.ComponentCaller? raise @JniRuntime.JniError {
  self.as_activity().caller()
}

///|
/// Changes the intent returned by `#getIntent`, and ComponentCaller returned by `#getCaller`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setIntent(android.content.Intent,%20android.app.ComponentCaller)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidApp.IsComponentCaller] AppCompatActivity::set_intent_component_caller(
  self : AppCompatActivity,
  new_intent : T0?,
  new_caller : T1?,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().set_intent_component_caller(new_intent, new_caller)
}

///|
/// Sets the `android.content.LocusId` for this activity.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setLocusContext(android.content.LocusId,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsLocusId, T1 : @AndroidOs.IsBundle] AppCompatActivity::set_locus_context(
  self : AppCompatActivity,
  locus_id : T0?,
  bundle : T1?,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().set_locus_context(locus_id, bundle)
}

///|
/// Return the application that owns this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getApplication()>
pub fn AppCompatActivity::application(
  self : AppCompatActivity,
) -> @AndroidApp.Application? {
  self.as_activity().application()
}

///|
/// Whether this is a child `Activity` of an `ActivityGroup`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isChild()>
pub fn AppCompatActivity::is_child(self : AppCompatActivity) -> Bool {
  self.as_activity().is_child()
}

///|
/// Returns the parent `Activity` if this is a child `Activity` of an `ActivityGroup`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getParent()>
pub fn AppCompatActivity::parent(
  self : AppCompatActivity,
) -> @AndroidApp.Activity? {
  self.as_activity().parent()
}

///|
/// Retrieve the window manager for showing custom windows.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getWindowManager()>
pub fn AppCompatActivity::window_manager(
  self : AppCompatActivity,
) -> @AndroidView.WindowManager {
  self.as_activity().window_manager()
}

///|
/// Retrieve the current `android.view.Window` for the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getWindow()>
pub fn AppCompatActivity::window(
  self : AppCompatActivity,
) -> @AndroidView.Window {
  self.as_activity().window()
}

///|
/// Return the LoaderManager for this activity, creating it if needed.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getLoaderManager()>
pub fn AppCompatActivity::loader_manager(
  self : AppCompatActivity,
) -> @AndroidApp.LoaderManager? {
  self.as_activity().loader_manager()
}

///|
/// Calls `android.view.Window#getCurrentFocus` on the Window of this Activity to return the currently focused view.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getCurrentFocus()>
pub fn AppCompatActivity::current_focus(
  self : AppCompatActivity,
) -> @AndroidView.View? {
  self.as_activity().current_focus()
}

///|
/// Register an `Application.ActivityLifecycleCallbacks` instance that receives lifecycle callbacks for only this Activity.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#registerActivityLifecycleCallbacks(android.app.Application.ActivityLifecycleCallbacks)>
pub fn[T : @AndroidApp.IsApplication_ActivityLifecycleCallbacks] AppCompatActivity::register_activity_lifecycle_callbacks(
  self : AppCompatActivity,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().register_activity_lifecycle_callbacks(callback)
}

///|
/// Unregister an `Application.ActivityLifecycleCallbacks` previously registered with `#registerActivityLifecycleCallbacks`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#unregisterActivityLifecycleCallbacks(android.app.Application.ActivityLifecycleCallbacks)>
pub fn[T : @AndroidApp.IsApplication_ActivityLifecycleCallbacks] AppCompatActivity::unregister_activity_lifecycle_callbacks(
  self : AppCompatActivity,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().unregister_activity_lifecycle_callbacks(callback)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#registerComponentCallbacks(android.content.ComponentCallbacks)>
pub fn[T : @AndroidContent.IsComponentCallbacks] AppCompatActivity::register_component_callbacks(
  self : AppCompatActivity,
  callback : T,
) -> Unit {
  self.as_activity().register_component_callbacks(callback)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#unregisterComponentCallbacks(android.content.ComponentCallbacks)>
pub fn[T : @AndroidContent.IsComponentCallbacks] AppCompatActivity::unregister_component_callbacks(
  self : AppCompatActivity,
  callback : T,
) -> Unit {
  self.as_activity().unregister_component_callbacks(callback)
}

///|
/// Get the interface that activity use to talk to the splash screen.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#getSplashScreen()>
pub fn AppCompatActivity::splash_screen(
  self : AppCompatActivity,
) -> @AndroidWindow.SplashScreen raise @JniRuntime.JniError {
  self.as_activity().splash_screen()
}

///|
/// Same as `#onCreate(android.os.Bundle)` but called for those activities created with the attribute `android.R.attr#persistableMode` set to persistAcrossReboots.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreate(android.os.Bundle,%20android.os.PersistableBundle)>
pub fn[T0 : @AndroidOs.IsBundle, T1 : @AndroidOs.IsPersistableBundle] AppCompatActivity::on_create_persistable_bundle(
  self : AppCompatActivity,
  saved_instance_state : T0?,
  persistent_state : T1?,
) -> Unit {
  self
  .as_activity()
  .on_create_persistable_bundle(saved_instance_state, persistent_state)
}

///|
/// This method is called after `#onStart` when the activity is being re-initialized from a previously saved state, given here in savedInstanceState.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onRestoreInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] AppCompatActivity::on_restore_instance_state(
  self : AppCompatActivity,
  saved_instance_state : T,
) -> Unit {
  self.as_activity().on_restore_instance_state(saved_instance_state)
}

///|
/// This is the same as `#onRestoreInstanceState(Bundle)` but is called for activities created with the attribute `android.R.attr#persistableMode` set to persistAcrossReboots.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onRestoreInstanceState(android.os.Bundle,%20android.os.PersistableBundle)>
pub fn[T0 : @AndroidOs.IsBundle, T1 : @AndroidOs.IsPersistableBundle] AppCompatActivity::on_restore_instance_state_persistable_bundle(
  self : AppCompatActivity,
  saved_instance_state : T0?,
  persistent_state : T1?,
) -> Unit {
  self
  .as_activity()
  .on_restore_instance_state_persistable_bundle(
    saved_instance_state, persistent_state,
  )
}

///|
/// This is the same as `#onPostCreate(Bundle)` but is called for activities created with the attribute `android.R.attr#persistableMode` set to persistAcrossReboots.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPostCreate(android.os.Bundle,%20android.os.PersistableBundle)>
pub fn[T0 : @AndroidOs.IsBundle, T1 : @AndroidOs.IsPersistableBundle] AppCompatActivity::on_post_create_persistable_bundle(
  self : AppCompatActivity,
  saved_instance_state : T0?,
  persistent_state : T1?,
) -> Unit {
  self
  .as_activity()
  .on_post_create_persistable_bundle(saved_instance_state, persistent_state)
}

///|
/// Called after `#onStop` when the current activity is being re-displayed to the user (the user has navigated back to it).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onRestart()>
pub fn AppCompatActivity::on_restart(self : AppCompatActivity) -> Unit {
  self.as_activity().on_restart()
}

///|
/// Called when activity gets or loses the top resumed position in the system.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onTopResumedActivityChanged(boolean)>
pub fn AppCompatActivity::on_top_resumed_activity_changed(
  self : AppCompatActivity,
  is_top_resumed_activity : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().on_top_resumed_activity_changed(is_top_resumed_activity)
}

///|
/// Check whether this activity is running as part of a voice interaction with the user.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isVoiceInteraction()>
pub fn AppCompatActivity::is_voice_interaction(
  self : AppCompatActivity,
) -> Bool {
  self.as_activity().is_voice_interaction()
}

///|
/// Like `#isVoiceInteraction`, but only returns `true` if this is also the root of a voice interaction.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isVoiceInteractionRoot()>
pub fn AppCompatActivity::is_voice_interaction_root(
  self : AppCompatActivity,
) -> Bool {
  self.as_activity().is_voice_interaction_root()
}

///|
/// Retrieve the active `VoiceInteractor` that the user is going through to interact with this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getVoiceInteractor()>
pub fn AppCompatActivity::voice_interactor(
  self : AppCompatActivity,
) -> @AndroidApp.VoiceInteractor? {
  self.as_activity().voice_interactor()
}

///|
/// Queries whether the currently enabled voice interaction service supports returning a voice interactor for use by the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isLocalVoiceInteractionSupported()>
pub fn AppCompatActivity::is_local_voice_interaction_supported(
  self : AppCompatActivity,
) -> Bool {
  self.as_activity().is_local_voice_interaction_supported()
}

///|
/// Starts a local voice interaction session.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startLocalVoiceInteraction(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] AppCompatActivity::start_local_voice_interaction(
  self : AppCompatActivity,
  private_options : T,
) -> Unit {
  self.as_activity().start_local_voice_interaction(private_options)
}

///|
/// Callback to indicate that `#startLocalVoiceInteraction(Bundle)` has resulted in a voice interaction session being started.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onLocalVoiceInteractionStarted()>
pub fn AppCompatActivity::on_local_voice_interaction_started(
  self : AppCompatActivity,
) -> Unit {
  self.as_activity().on_local_voice_interaction_started()
}

///|
/// Callback to indicate that the local voice interaction has stopped either because it was requested through a call to `#stopLocalVoiceInteraction()` or because it was canceled by the
/// Docs: <https://developer.android.com/reference/android/app/Activity#onLocalVoiceInteractionStopped()>
pub fn AppCompatActivity::on_local_voice_interaction_stopped(
  self : AppCompatActivity,
) -> Unit {
  self.as_activity().on_local_voice_interaction_stopped()
}

///|
/// Request to terminate the current voice interaction that was previously started using `#startLocalVoiceInteraction(Bundle)`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#stopLocalVoiceInteraction()>
pub fn AppCompatActivity::stop_local_voice_interaction(
  self : AppCompatActivity,
) -> Unit {
  self.as_activity().stop_local_voice_interaction()
}

///|
/// Same as `#onNewIntent(Intent)`, but with an extra parameter for the ComponentCaller instance associated with the app that sent the intent.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onNewIntent(android.content.Intent,%20android.app.ComponentCaller)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidApp.IsComponentCaller] AppCompatActivity::on_new_intent_component_caller(
  self : AppCompatActivity,
  intent : T0,
  caller : T1,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().on_new_intent_component_caller(intent, caller)
}

///|
/// This is the same as `#onSaveInstanceState` but is called for activities created with the attribute `android.R.attr#persistableMode` set to persistAcrossReboots.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onSaveInstanceState(android.os.Bundle,%20android.os.PersistableBundle)>
pub fn[T0 : @AndroidOs.IsBundle, T1 : @AndroidOs.IsPersistableBundle] AppCompatActivity::on_save_instance_state_persistable_bundle(
  self : AppCompatActivity,
  out_state : T0,
  out_persistent_state : T1,
) -> Unit {
  self
  .as_activity()
  .on_save_instance_state_persistable_bundle(out_state, out_persistent_state)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateThumbnail(android.graphics.Bitmap,%20android.graphics.Canvas)>
pub fn[T0 : @AndroidGraphics.IsBitmap, T1 : @AndroidGraphics.IsCanvas] AppCompatActivity::on_create_thumbnail(
  self : AppCompatActivity,
  out_bitmap : T0,
  canvas : T1,
) -> Bool {
  self.as_activity().on_create_thumbnail(out_bitmap, canvas)
}

///|
/// Generate a new description for this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateDescription()>
pub fn AppCompatActivity::on_create_description(
  self : AppCompatActivity,
) -> @JavaLang.CharSequence? {
  self.as_activity().on_create_description()
}

///|
/// This is called when the user is requesting an assist, to build a full `Intent#ACTION_ASSIST` Intent with all of the context of the current application.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onProvideAssistData(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] AppCompatActivity::on_provide_assist_data(
  self : AppCompatActivity,
  data : T,
) -> Unit {
  self.as_activity().on_provide_assist_data(data)
}

///|
/// This is called when the user is requesting an assist, to provide references to content related to the current activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onProvideAssistContent(android.app.assist.AssistContent)>
pub fn[T : @AndroidAppAssist.IsAssistContent] AppCompatActivity::on_provide_assist_content(
  self : AppCompatActivity,
  out_content : T,
) -> Unit {
  self.as_activity().on_provide_assist_content(out_content)
}

///|
/// Returns the list of direct actions supported by the app.
/// signature: (Landroid/os/CancellationSignal;Ljava/util/function/Consumer<Ljava/util/List<Landroid/app/DirectAction;>;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onGetDirectActions(android.os.CancellationSignal,%20java.util.function.Consumer)>
pub fn[T0 : @AndroidOs.IsCancellationSignal, T1 : @JavaUtilFunction.IsConsumer] AppCompatActivity::on_get_direct_actions(
  self : AppCompatActivity,
  cancellation_signal : T0,
  callback : T1,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().on_get_direct_actions(cancellation_signal, callback)
}

///|
/// This is called to perform an action previously defined by the app.
/// signature: (Ljava/lang/String;Landroid/os/Bundle;Landroid/os/CancellationSignal;Ljava/util/function/Consumer<Landroid/os/Bundle;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPerformDirectAction(java.lang.String,%20android.os.Bundle,%20android.os.CancellationSignal,%20java.util.function.Consumer)>
pub fn[
  T1 : @AndroidOs.IsBundle,
  T2 : @AndroidOs.IsCancellationSignal,
  T3 : @JavaUtilFunction.IsConsumer,
] AppCompatActivity::on_perform_direct_action(
  self : AppCompatActivity,
  action_id : String,
  arguments : T1,
  cancellation_signal : T2,
  result_listener : T3,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_activity()
  .on_perform_direct_action(
    action_id, arguments, cancellation_signal, result_listener,
  )
}

///|
/// Request the Keyboard Shortcuts screen to show up.
/// Docs: <https://developer.android.com/reference/android/app/Activity#requestShowKeyboardShortcuts()>
pub fn AppCompatActivity::request_show_keyboard_shortcuts(
  self : AppCompatActivity,
) -> Unit {
  self.as_activity().request_show_keyboard_shortcuts()
}

///|
/// Dismiss the Keyboard Shortcuts screen.
/// Docs: <https://developer.android.com/reference/android/app/Activity#dismissKeyboardShortcutsHelper()>
pub fn AppCompatActivity::dismiss_keyboard_shortcuts_helper(
  self : AppCompatActivity,
) -> Unit {
  self.as_activity().dismiss_keyboard_shortcuts_helper()
}

///|
/// signature: (Ljava/util/List<Landroid/view/KeyboardShortcutGroup;>;Landroid/view/Menu;I)V
/// Docs: <https://developer.android.com/reference/android/app/Activity#onProvideKeyboardShortcuts(java.util.List,%20android.view.Menu,%20int)>
pub fn[T0 : @JavaUtil.IsList, T1 : @AndroidView.IsMenu] AppCompatActivity::on_provide_keyboard_shortcuts(
  self : AppCompatActivity,
  data : T0,
  menu : T1,
  device_id : Int32,
) -> Unit {
  self.as_activity().on_provide_keyboard_shortcuts(data, menu, device_id)
}

///|
/// Ask to have the current assistant shown to the user.
/// Docs: <https://developer.android.com/reference/android/app/Activity#showAssist(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] AppCompatActivity::show_assist(
  self : AppCompatActivity,
  args_ : T,
) -> Bool {
  self.as_activity().show_assist(args_)
}

///|
/// Returns true if the activity is currently in multi-window mode.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isInMultiWindowMode()>
pub fn AppCompatActivity::is_in_multi_window_mode(
  self : AppCompatActivity,
) -> Bool {
  self.as_activity().is_in_multi_window_mode()
}

///|
/// Returns true if the activity is currently in picture-in-picture mode.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isInPictureInPictureMode()>
pub fn AppCompatActivity::is_in_picture_in_picture_mode(
  self : AppCompatActivity,
) -> Bool {
  self.as_activity().is_in_picture_in_picture_mode()
}

///|
/// Puts the activity in picture-in-picture mode if possible in the current system state.
/// Docs: <https://developer.android.com/reference/android/app/Activity#enterPictureInPictureMode()>
pub fn AppCompatActivity::enter_picture_in_picture_mode(
  self : AppCompatActivity,
) -> Unit {
  self.as_activity().enter_picture_in_picture_mode()
}

///|
/// Puts the activity in picture-in-picture mode if possible in the current system state.
/// Docs: <https://developer.android.com/reference/android/app/Activity#enterPictureInPictureMode(android.app.PictureInPictureParams)>
pub fn[T : @AndroidApp.IsPictureInPictureParams] AppCompatActivity::enter_picture_in_picture_mode_picture_in_picture_params(
  self : AppCompatActivity,
  params : T,
) -> Bool {
  self
  .as_activity()
  .enter_picture_in_picture_mode_picture_in_picture_params(params)
}

///|
/// Updates the properties of the picture-in-picture activity, or sets it to be used later when `#enterPictureInPictureMode()` is called.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setPictureInPictureParams(android.app.PictureInPictureParams)>
pub fn[T : @AndroidApp.IsPictureInPictureParams] AppCompatActivity::set_picture_in_picture_params(
  self : AppCompatActivity,
  params : T,
) -> Unit {
  self.as_activity().set_picture_in_picture_params(params)
}

///|
/// Return the number of actions that will be displayed in the picture-in-picture UI when the user interacts with the activity currently in picture-in-picture mode.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getMaxNumPictureInPictureActions()>
pub fn AppCompatActivity::max_num_picture_in_picture_actions(
  self : AppCompatActivity,
) -> Int32 {
  self.as_activity().max_num_picture_in_picture_actions()
}

///|
/// This method is called by the system in various cases where picture in picture mode should be entered if supported.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPictureInPictureRequested()>
pub fn AppCompatActivity::on_picture_in_picture_requested(
  self : AppCompatActivity,
) -> Bool raise @JniRuntime.JniError {
  self.as_activity().on_picture_in_picture_requested()
}

///|
/// Request to put the activity into fullscreen.
/// signature: (ILandroid/os/OutcomeReceiver<Ljava/lang/Void;Ljava/lang/Throwable;>;)V
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#requestFullscreenMode(int,%20android.os.OutcomeReceiver)>
pub fn[T : @AndroidOs.IsOutcomeReceiver] AppCompatActivity::request_fullscreen_mode(
  self : AppCompatActivity,
  request : Int32,
  approval_callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().request_fullscreen_mode(request, approval_callback)
}

///|
/// Specifies a preference to dock big overlays like the expanded picture-in-picture on TV (see `PictureInPictureParams.Builder#setExpandedAspectRatio`).
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setShouldDockBigOverlays(boolean)>
pub fn AppCompatActivity::set_should_dock_big_overlays(
  self : AppCompatActivity,
  should_dock_big_overlays : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().set_should_dock_big_overlays(should_dock_big_overlays)
}

///|
/// Returns whether big overlays should be docked next to the activity as set by `#setShouldDockBigOverlays`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#shouldDockBigOverlays()>
pub fn AppCompatActivity::should_dock_big_overlays(
  self : AppCompatActivity,
) -> Bool raise @JniRuntime.JniError {
  self.as_activity().should_dock_big_overlays()
}

///|
/// If this activity is being destroyed because it can not handle a configuration parameter being changed (and thus its `#onConfigurationChanged(Configuration)` method is not being called),
/// Docs: <https://developer.android.com/reference/android/app/Activity#getChangingConfigurations()>
pub fn AppCompatActivity::changing_configurations(
  self : AppCompatActivity,
) -> Int32 {
  self.as_activity().changing_configurations()
}

///|
/// Retrieve the non-configuration instance data that was previously returned by `#onRetainNonConfigurationInstance()`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getLastNonConfigurationInstance()>
pub fn AppCompatActivity::last_non_configuration_instance(
  self : AppCompatActivity,
) -> @JavaLang.Object? {
  self.as_activity().last_non_configuration_instance()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onLowMemory()>
pub fn AppCompatActivity::on_low_memory(self : AppCompatActivity) -> Unit {
  self.as_activity().on_low_memory()
}

///|
/// Return the FragmentManager for interacting with fragments associated with this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getFragmentManager()>
pub fn AppCompatActivity::fragment_manager(
  self : AppCompatActivity,
) -> @AndroidApp.FragmentManager? {
  self.as_activity().fragment_manager()
}

///|
/// Called when a Fragment is being attached to this activity, immediately after the call to its `Fragment#onAttach Fragment.onAttach()` method and before `Fragment#onCreate Fragment.onCreate()`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onAttachFragment(android.app.Fragment)>
pub fn[T : @AndroidApp.IsFragment] AppCompatActivity::on_attach_fragment(
  self : AppCompatActivity,
  fragment : T,
) -> Unit {
  self.as_activity().on_attach_fragment(fragment)
}

///|
/// Wrapper around `ContentResolver#query(android.net.Uri , String[], String, String[], String)` that gives the resulting `Cursor` to call `#startManagingCursor` so that the activity will
/// Docs: <https://developer.android.com/reference/android/app/Activity#managedQuery(android.net.Uri,%20java.lang.String[],%20java.lang.String,%20java.lang.String[],%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] AppCompatActivity::managed_query(
  self : AppCompatActivity,
  uri : T,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString],
  selection : String,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString],
  sort_order : String,
) -> @AndroidDatabase.Cursor? {
  self
  .as_activity()
  .managed_query(uri, projection, selection, selection_args, sort_order)
}

///|
/// This method allows the activity to take care of managing the given `Cursor`'s lifecycle for you based on the activity's lifecycle.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startManagingCursor(android.database.Cursor)>
pub fn[T : @AndroidDatabase.IsCursor] AppCompatActivity::start_managing_cursor(
  self : AppCompatActivity,
  c : T,
) -> Unit {
  self.as_activity().start_managing_cursor(c)
}

///|
/// Given a Cursor that was previously given to `#startManagingCursor`, stop the activity's management of that cursor.
/// Docs: <https://developer.android.com/reference/android/app/Activity#stopManagingCursor(android.database.Cursor)>
pub fn[T : @AndroidDatabase.IsCursor] AppCompatActivity::stop_managing_cursor(
  self : AppCompatActivity,
  c : T,
) -> Unit {
  self.as_activity().stop_managing_cursor(c)
}

///|
/// Finds a view that was identified by the `android:id` XML attribute that was processed in `#onCreate`, or throws an IllegalArgumentException if the ID is invalid, or there is no matching
/// signature: <T:Landroid/view/View;>(I)TT;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#requireViewById(int)>
pub fn AppCompatActivity::require_view_by_id(
  self : AppCompatActivity,
  id : Int32,
) -> @AndroidView.View raise @JniRuntime.JniError {
  self.as_activity().require_view_by_id(id)
}

///|
/// Retrieve a reference to this activity's ActionBar.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getActionBar()>
pub fn AppCompatActivity::action_bar(
  self : AppCompatActivity,
) -> @AndroidApp.ActionBar? {
  self.as_activity().action_bar()
}

///|
/// Set a `android.widget.Toolbar Toolbar` to act as the `ActionBar` for this Activity window.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setActionBar(android.widget.Toolbar)>
pub fn[T : @AndroidWidget.IsToolbar] AppCompatActivity::set_action_bar(
  self : AppCompatActivity,
  toolbar : T?,
) -> Unit {
  self.as_activity().set_action_bar(toolbar)
}

///|
/// Retrieve the `TransitionManager` responsible for default transitions in this window.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getContentTransitionManager()>
pub fn AppCompatActivity::content_transition_manager(
  self : AppCompatActivity,
) -> @AndroidTransition.TransitionManager? {
  self.as_activity().content_transition_manager()
}

///|
/// Set the `TransitionManager` to use for default transitions in this window.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setContentTransitionManager(android.transition.TransitionManager)>
pub fn[T : @AndroidTransition.IsTransitionManager] AppCompatActivity::set_content_transition_manager(
  self : AppCompatActivity,
  tm : T,
) -> Unit {
  self.as_activity().set_content_transition_manager(tm)
}

///|
/// Retrieve the `Scene` representing this window's current content.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getContentScene()>
pub fn AppCompatActivity::content_scene(
  self : AppCompatActivity,
) -> @AndroidTransition.Scene? {
  self.as_activity().content_scene()
}

///|
/// Sets whether this activity is finished when touched outside its window's bounds.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setFinishOnTouchOutside(boolean)>
pub fn AppCompatActivity::set_finish_on_touch_outside(
  self : AppCompatActivity,
  finish : Bool,
) -> Unit {
  self.as_activity().set_finish_on_touch_outside(finish)
}

///|
/// Select the default key handling for this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setDefaultKeyMode(int)>
pub fn AppCompatActivity::set_default_key_mode(
  self : AppCompatActivity,
  mode : Int32,
) -> Unit {
  self.as_activity().set_default_key_mode(mode)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyLongPress(int, KeyEvent)` KeyEvent.Callback.onKeyLongPress()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onKeyLongPress(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AppCompatActivity::on_key_long_press(
  self : AppCompatActivity,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_activity().on_key_long_press(key_code, event)
}

///|
/// Called when a key was released and not handled by any of the views inside of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onKeyUp(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AppCompatActivity::on_key_up(
  self : AppCompatActivity,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_activity().on_key_up(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyMultiple(int, int, KeyEvent)` KeyEvent.Callback.onKeyMultiple()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onKeyMultiple(int,%20int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AppCompatActivity::on_key_multiple(
  self : AppCompatActivity,
  key_code : Int32,
  repeat_count : Int32,
  event : T,
) -> Bool {
  self.as_activity().on_key_multiple(key_code, repeat_count, event)
}

///|
/// Called when a key shortcut event is not handled by any of the views in the Activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onKeyShortcut(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AppCompatActivity::on_key_shortcut(
  self : AppCompatActivity,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_activity().on_key_shortcut(key_code, event)
}

///|
/// Called when a touch screen event was not handled by any of the views inside of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AppCompatActivity::on_touch_event(
  self : AppCompatActivity,
  event : T,
) -> Bool {
  self.as_activity().on_touch_event(event)
}

///|
/// Called when the trackball was moved and not handled by any of the views inside of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AppCompatActivity::on_trackball_event(
  self : AppCompatActivity,
  event : T,
) -> Bool {
  self.as_activity().on_trackball_event(event)
}

///|
/// Called when a generic motion event was not handled by any of the views inside of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AppCompatActivity::on_generic_motion_event(
  self : AppCompatActivity,
  event : T,
) -> Bool {
  self.as_activity().on_generic_motion_event(event)
}

///|
/// Called whenever a key, touch, or trackball event is dispatched to the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onUserInteraction()>
pub fn AppCompatActivity::on_user_interaction(self : AppCompatActivity) -> Unit {
  self.as_activity().on_user_interaction()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onWindowAttributesChanged(android.view.WindowManager.LayoutParams)>
pub fn[T : @AndroidView.IsWindowManager_LayoutParams] AppCompatActivity::on_window_attributes_changed(
  self : AppCompatActivity,
  params : T,
) -> Unit {
  self.as_activity().on_window_attributes_changed(params)
}

///|
/// Called when the current `Window` of the activity gains or loses focus.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onWindowFocusChanged(boolean)>
pub fn AppCompatActivity::on_window_focus_changed(
  self : AppCompatActivity,
  has_focus : Bool,
) -> Unit {
  self.as_activity().on_window_focus_changed(has_focus)
}

///|
/// Called when the main window associated with the activity has been attached to the window manager.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onAttachedToWindow()>
pub fn AppCompatActivity::on_attached_to_window(
  self : AppCompatActivity,
) -> Unit {
  self.as_activity().on_attached_to_window()
}

///|
/// Called when the main window associated with the activity has been detached from the window manager.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onDetachedFromWindow()>
pub fn AppCompatActivity::on_detached_from_window(
  self : AppCompatActivity,
) -> Unit {
  self.as_activity().on_detached_from_window()
}

///|
/// Returns true if this activity's main window currently has window focus.
/// Docs: <https://developer.android.com/reference/android/app/Activity#hasWindowFocus()>
pub fn AppCompatActivity::has_window_focus(self : AppCompatActivity) -> Bool {
  self.as_activity().has_window_focus()
}

///|
/// Called to process touch screen events.
/// Docs: <https://developer.android.com/reference/android/app/Activity#dispatchTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AppCompatActivity::dispatch_touch_event(
  self : AppCompatActivity,
  ev : T,
) -> Bool {
  self.as_activity().dispatch_touch_event(ev)
}

///|
/// Called to process trackball events.
/// Docs: <https://developer.android.com/reference/android/app/Activity#dispatchTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AppCompatActivity::dispatch_trackball_event(
  self : AppCompatActivity,
  ev : T,
) -> Bool {
  self.as_activity().dispatch_trackball_event(ev)
}

///|
/// Called to process generic motion events.
/// Docs: <https://developer.android.com/reference/android/app/Activity#dispatchGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AppCompatActivity::dispatch_generic_motion_event(
  self : AppCompatActivity,
  ev : T,
) -> Bool {
  self.as_activity().dispatch_generic_motion_event(ev)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#dispatchPopulateAccessibilityEvent(android.view.accessibility.AccessibilityEvent)>
pub fn[T : @AndroidViewAccessibility.IsAccessibilityEvent] AppCompatActivity::dispatch_populate_accessibility_event(
  self : AppCompatActivity,
  event : T,
) -> Bool {
  self.as_activity().dispatch_populate_accessibility_event(event)
}

///|
/// Default implementation of `android.view.Window.Callback#onCreatePanelView` for activities.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreatePanelView(int)>
pub fn AppCompatActivity::on_create_panel_view(
  self : AppCompatActivity,
  feature_id : Int32,
) -> @AndroidView.View? {
  self.as_activity().on_create_panel_view(feature_id)
}

///|
/// Initialize the contents of the Activity's standard options menu.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] AppCompatActivity::on_create_options_menu(
  self : AppCompatActivity,
  menu : T,
) -> Bool {
  self.as_activity().on_create_options_menu(menu)
}

///|
/// Prepare the Screen's standard options menu to be displayed.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPrepareOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] AppCompatActivity::on_prepare_options_menu(
  self : AppCompatActivity,
  menu : T,
) -> Bool {
  self.as_activity().on_prepare_options_menu(menu)
}

///|
/// This hook is called whenever an item in your options menu is selected.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onOptionsItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] AppCompatActivity::on_options_item_selected(
  self : AppCompatActivity,
  item : T,
) -> Bool {
  self.as_activity().on_options_item_selected(item)
}

///|
/// This method is called whenever the user chooses to navigate Up within your application's activity hierarchy from the action bar.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onNavigateUp()>
pub fn AppCompatActivity::on_navigate_up(self : AppCompatActivity) -> Bool {
  self.as_activity().on_navigate_up()
}

///|
/// This is called when a child activity of this one attempts to navigate up.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onNavigateUpFromChild(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] AppCompatActivity::on_navigate_up_from_child(
  self : AppCompatActivity,
  child : T,
) -> Bool {
  self.as_activity().on_navigate_up_from_child(child)
}

///|
/// Define the synthetic task stack that will be generated during Up navigation from a different task.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateNavigateUpTaskStack(android.app.TaskStackBuilder)>
pub fn[T : @AndroidApp.IsTaskStackBuilder] AppCompatActivity::on_create_navigate_up_task_stack(
  self : AppCompatActivity,
  builder : T,
) -> Unit {
  self.as_activity().on_create_navigate_up_task_stack(builder)
}

///|
/// Prepare the synthetic task stack that will be generated during Up navigation from a different task.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPrepareNavigateUpTaskStack(android.app.TaskStackBuilder)>
pub fn[T : @AndroidApp.IsTaskStackBuilder] AppCompatActivity::on_prepare_navigate_up_task_stack(
  self : AppCompatActivity,
  builder : T,
) -> Unit {
  self.as_activity().on_prepare_navigate_up_task_stack(builder)
}

///|
/// This hook is called whenever the options menu is being closed (either by the user canceling the menu with the back/menu button, or when an item is selected).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onOptionsMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] AppCompatActivity::on_options_menu_closed(
  self : AppCompatActivity,
  menu : T,
) -> Unit {
  self.as_activity().on_options_menu_closed(menu)
}

///|
/// Called when a context menu for the `view` is about to be shown.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateContextMenu(android.view.ContextMenu,%20android.view.View,%20android.view.ContextMenu.ContextMenuInfo)>
pub fn[
  T0 : @AndroidView.IsContextMenu,
  T1 : @AndroidView.IsView,
  T2 : @AndroidView.IsContextMenu_ContextMenuInfo,
] AppCompatActivity::on_create_context_menu(
  self : AppCompatActivity,
  menu : T0,
  v : T1,
  menu_info : T2,
) -> Unit {
  self.as_activity().on_create_context_menu(menu, v, menu_info)
}

///|
/// Registers a context menu to be shown for the given view (multiple views can show the context menu).
/// Docs: <https://developer.android.com/reference/android/app/Activity#registerForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] AppCompatActivity::register_for_context_menu(
  self : AppCompatActivity,
  view : T,
) -> Unit {
  self.as_activity().register_for_context_menu(view)
}

///|
/// Prevents a context menu to be shown for the given view.
/// Docs: <https://developer.android.com/reference/android/app/Activity#unregisterForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] AppCompatActivity::unregister_for_context_menu(
  self : AppCompatActivity,
  view : T,
) -> Unit {
  self.as_activity().unregister_for_context_menu(view)
}

///|
/// Programmatically opens the context menu for a particular `view`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#openContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] AppCompatActivity::open_context_menu(
  self : AppCompatActivity,
  view : T,
) -> Unit {
  self.as_activity().open_context_menu(view)
}

///|
/// Programmatically closes the most recently opened context menu, if showing.
/// Docs: <https://developer.android.com/reference/android/app/Activity#closeContextMenu()>
pub fn AppCompatActivity::close_context_menu(self : AppCompatActivity) -> Unit {
  self.as_activity().close_context_menu()
}

///|
/// This hook is called whenever an item in a context menu is selected.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onContextItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] AppCompatActivity::on_context_item_selected(
  self : AppCompatActivity,
  item : T,
) -> Bool {
  self.as_activity().on_context_item_selected(item)
}

///|
/// This hook is called whenever the context menu is being closed (either by the user canceling the menu with the back/menu button, or when an item is selected).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onContextMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] AppCompatActivity::on_context_menu_closed(
  self : AppCompatActivity,
  menu : T,
) -> Unit {
  self.as_activity().on_context_menu_closed(menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateDialog(int)>
pub fn AppCompatActivity::on_create_dialog(
  self : AppCompatActivity,
  id : Int32,
) -> @AndroidApp.Dialog? {
  self.as_activity().on_create_dialog(id)
}

///|
/// Callback for creating dialogs that are managed (saved and restored) for you by the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateDialog(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] AppCompatActivity::on_create_dialog_bundle(
  self : AppCompatActivity,
  id : Int32,
  args_ : T,
) -> @AndroidApp.Dialog? {
  self.as_activity().on_create_dialog_bundle(id, args_)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPrepareDialog(int,%20android.app.Dialog)>
pub fn[T : @AndroidApp.IsDialog] AppCompatActivity::on_prepare_dialog(
  self : AppCompatActivity,
  id : Int32,
  dialog : T,
) -> Unit {
  self.as_activity().on_prepare_dialog(id, dialog)
}

///|
/// Provides an opportunity to prepare a managed dialog before it is being shown.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPrepareDialog(int,%20android.app.Dialog,%20android.os.Bundle)>
pub fn[T1 : @AndroidApp.IsDialog, T2 : @AndroidOs.IsBundle] AppCompatActivity::on_prepare_dialog_bundle(
  self : AppCompatActivity,
  id : Int32,
  dialog : T1,
  args_ : T2,
) -> Unit {
  self.as_activity().on_prepare_dialog_bundle(id, dialog, args_)
}

///|
/// Simple version of `#showDialog(int, Bundle)` that does not take any arguments.
/// Docs: <https://developer.android.com/reference/android/app/Activity#showDialog(int)>
pub fn AppCompatActivity::show_dialog(
  self : AppCompatActivity,
  id : Int32,
) -> Unit {
  self.as_activity().show_dialog(id)
}

///|
/// Show a dialog managed by this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#showDialog(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] AppCompatActivity::show_dialog_bundle(
  self : AppCompatActivity,
  id : Int32,
  args_ : T,
) -> Bool {
  self.as_activity().show_dialog_bundle(id, args_)
}

///|
/// Dismiss a dialog that was previously shown via `#showDialog(int)`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#dismissDialog(int)>
pub fn AppCompatActivity::dismiss_dialog(
  self : AppCompatActivity,
  id : Int32,
) -> Unit {
  self.as_activity().dismiss_dialog(id)
}

///|
/// Removes any internal references to a dialog managed by this Activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#removeDialog(int)>
pub fn AppCompatActivity::remove_dialog(
  self : AppCompatActivity,
  id : Int32,
) -> Unit {
  self.as_activity().remove_dialog(id)
}

///|
/// This hook is called when the user signals the desire to start a search.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onSearchRequested(android.view.SearchEvent)>
pub fn[T : @AndroidView.IsSearchEvent] AppCompatActivity::on_search_requested_search_event(
  self : AppCompatActivity,
  search_event : T?,
) -> Bool {
  self.as_activity().on_search_requested_search_event(search_event)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onSearchRequested()>
pub fn AppCompatActivity::on_search_requested(self : AppCompatActivity) -> Bool {
  self.as_activity().on_search_requested()
}

///|
/// During the onSearchRequested() callbacks, this function will return the `SearchEvent` that triggered the callback, if it exists.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getSearchEvent()>
pub fn AppCompatActivity::search_event(
  self : AppCompatActivity,
) -> @AndroidView.SearchEvent? {
  self.as_activity().search_event()
}

///|
/// This hook is called to launch the search UI.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startSearch(java.lang.String,%20boolean,%20android.os.Bundle,%20boolean)>
pub fn[T : @AndroidOs.IsBundle] AppCompatActivity::start_search(
  self : AppCompatActivity,
  initial_query : String?,
  select_initial_query : Bool,
  app_search_data : T?,
  global_search : Bool,
) -> Unit {
  self
  .as_activity()
  .start_search(
    initial_query, select_initial_query, app_search_data, global_search,
  )
}

///|
/// Similar to `#startSearch`, but actually fires off the search query after invoking the search dialog.
/// Docs: <https://developer.android.com/reference/android/app/Activity#triggerSearch(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] AppCompatActivity::trigger_search(
  self : AppCompatActivity,
  query : String,
  app_search_data : T?,
) -> Unit {
  self.as_activity().trigger_search(query, app_search_data)
}

///|
/// Request that key events come to this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#takeKeyEvents(boolean)>
pub fn AppCompatActivity::take_key_events(
  self : AppCompatActivity,
  get : Bool,
) -> Unit {
  self.as_activity().take_key_events(get)
}

///|
/// Enable extended window features.
/// Docs: <https://developer.android.com/reference/android/app/Activity#requestWindowFeature(int)>
pub fn AppCompatActivity::request_window_feature(
  self : AppCompatActivity,
  feature_id : Int32,
) -> Bool {
  self.as_activity().request_window_feature(feature_id)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableResource`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setFeatureDrawableResource(int,%20int)>
pub fn AppCompatActivity::set_feature_drawable_resource(
  self : AppCompatActivity,
  feature_id : Int32,
  res_id : Int32,
) -> Unit {
  self.as_activity().set_feature_drawable_resource(feature_id, res_id)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableUri`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setFeatureDrawableUri(int,%20android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] AppCompatActivity::set_feature_drawable_uri(
  self : AppCompatActivity,
  feature_id : Int32,
  uri : T,
) -> Unit {
  self.as_activity().set_feature_drawable_uri(feature_id, uri)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawable(int, Drawable)`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setFeatureDrawable(int,%20android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] AppCompatActivity::set_feature_drawable(
  self : AppCompatActivity,
  feature_id : Int32,
  drawable : T,
) -> Unit {
  self.as_activity().set_feature_drawable(feature_id, drawable)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableAlpha`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setFeatureDrawableAlpha(int,%20int)>
pub fn AppCompatActivity::set_feature_drawable_alpha(
  self : AppCompatActivity,
  feature_id : Int32,
  alpha : Int32,
) -> Unit {
  self.as_activity().set_feature_drawable_alpha(feature_id, alpha)
}

///|
/// Convenience for calling `android.view.Window#getLayoutInflater`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getLayoutInflater()>
pub fn AppCompatActivity::layout_inflater(
  self : AppCompatActivity,
) -> @AndroidView.LayoutInflater {
  self.as_activity().layout_inflater()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onApplyThemeResource(android.content.res.Resources.Theme,%20int,%20boolean)>
pub fn[T : @AndroidContentRes.IsResources_Theme] AppCompatActivity::on_apply_theme_resource(
  self : AppCompatActivity,
  theme : T,
  resid : Int32,
  first : Bool,
) -> Unit {
  self.as_activity().on_apply_theme_resource(theme, resid, first)
}

///|
/// Requests permissions to be granted to this application.
/// Docs: <https://developer.android.com/reference/android/app/Activity#requestPermissions(java.lang.String[],%20int)>
pub fn AppCompatActivity::request_permissions(
  self : AppCompatActivity,
  permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
  request_code : Int32,
) -> Unit {
  self.as_activity().request_permissions(permissions, request_code)
}

///|
/// Requests permissions to be granted to this application.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#requestPermissions(java.lang.String[],%20int,%20int)>
pub fn AppCompatActivity::request_permissions_int(
  self : AppCompatActivity,
  permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
  request_code : Int32,
  device_id : Int32,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_activity()
  .request_permissions_int(permissions, request_code, device_id)
}

///|
/// Callback for the result from requesting permissions.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onRequestPermissionsResult(int,%20java.lang.String[],%20int[],%20int)>
pub fn AppCompatActivity::on_request_permissions_result_int(
  self : AppCompatActivity,
  request_code : Int32,
  permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
  grant_results : @JniRuntime.JIntArray,
  device_id : Int32,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_activity()
  .on_request_permissions_result_int(
    request_code, permissions, grant_results, device_id,
  )
}

///|
/// Gets whether you should show UI with rationale before requesting a permission.
/// Docs: <https://developer.android.com/reference/android/app/Activity#shouldShowRequestPermissionRationale(java.lang.String)>
pub fn AppCompatActivity::should_show_request_permission_rationale(
  self : AppCompatActivity,
  permission : String,
) -> Bool {
  self.as_activity().should_show_request_permission_rationale(permission)
}

///|
/// Gets whether you should show UI with rationale before requesting a permission.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#shouldShowRequestPermissionRationale(java.lang.String,%20int)>
pub fn AppCompatActivity::should_show_request_permission_rationale_int(
  self : AppCompatActivity,
  permission : String,
  device_id : Int32,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_activity()
  .should_show_request_permission_rationale_int(permission, device_id)
}

///|
/// Returns whether there are any activity transitions currently running on this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isActivityTransitionRunning()>
pub fn AppCompatActivity::is_activity_transition_running(
  self : AppCompatActivity,
) -> Bool {
  self.as_activity().is_activity_transition_running()
}

///|
/// Same as `#startActivity(Intent, Bundle)` with no options specified.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivity(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] AppCompatActivity::start_activity(
  self : AppCompatActivity,
  intent : T,
) -> Unit {
  self.as_activity().start_activity(intent)
}

///|
/// Launch a new activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivity(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] AppCompatActivity::start_activity_bundle(
  self : AppCompatActivity,
  intent : T0,
  options : T1?,
) -> Unit {
  self.as_activity().start_activity_bundle(intent, options)
}

///|
/// Same as `#startActivities(Intent[], Bundle)` with no options specified.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivities(android.content.Intent[])>
pub fn AppCompatActivity::start_activities(
  self : AppCompatActivity,
  intents : @JniRuntime.JObjectArray[@AndroidContent.Intent],
) -> Unit {
  self.as_activity().start_activities(intents)
}

///|
/// Launch a new activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivities(android.content.Intent[],%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] AppCompatActivity::start_activities_bundle(
  self : AppCompatActivity,
  intents : @JniRuntime.JObjectArray[@AndroidContent.Intent],
  options : T?,
) -> Unit {
  self.as_activity().start_activities_bundle(intents, options)
}

///|
/// Same as calling `#startIntentSender(IntentSender, Intent, int, int, int, Bundle)` with no options.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startIntentSender(android.content.IntentSender,%20android.content.Intent,%20int,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsIntentSender, T1 : @AndroidContent.IsIntent] AppCompatActivity::start_intent_sender(
  self : AppCompatActivity,
  intent : T0,
  fill_in_intent : T1?,
  flags_mask : Int32,
  flags_values : Int32,
  extra_flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_activity()
  .start_intent_sender(
    intent, fill_in_intent, flags_mask, flags_values, extra_flags,
  )
}

///|
/// Like `#startActivity(Intent, Bundle)`, but taking a IntentSender to start; see `#startIntentSenderForResult(IntentSender, int, Intent, int, int, int, Bundle)` for more information.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startIntentSender(android.content.IntentSender,%20android.content.Intent,%20int,%20int,%20int,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntentSender,
  T1 : @AndroidContent.IsIntent,
  T5 : @AndroidOs.IsBundle,
] AppCompatActivity::start_intent_sender_bundle(
  self : AppCompatActivity,
  intent : T0,
  fill_in_intent : T1?,
  flags_mask : Int32,
  flags_values : Int32,
  extra_flags : Int32,
  options : T5?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_activity()
  .start_intent_sender_bundle(
    intent, fill_in_intent, flags_mask, flags_values, extra_flags, options,
  )
}

///|
/// Same as calling `#startActivityIfNeeded(Intent, int, Bundle)` with no options.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivityIfNeeded(android.content.Intent,%20int)>
pub fn[T : @AndroidContent.IsIntent] AppCompatActivity::start_activity_if_needed(
  self : AppCompatActivity,
  intent : T,
  request_code : Int32,
) -> Bool {
  self.as_activity().start_activity_if_needed(intent, request_code)
}

///|
/// A special variation to launch an activity only if a new activity instance is needed to handle the given Intent.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivityIfNeeded(android.content.Intent,%20int,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] AppCompatActivity::start_activity_if_needed_bundle(
  self : AppCompatActivity,
  intent : T0,
  request_code : Int32,
  options : T2?,
) -> Bool {
  self
  .as_activity()
  .start_activity_if_needed_bundle(intent, request_code, options)
}

///|
/// Same as calling `#startNextMatchingActivity(Intent, Bundle)` with no options.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startNextMatchingActivity(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] AppCompatActivity::start_next_matching_activity(
  self : AppCompatActivity,
  intent : T,
) -> Bool {
  self.as_activity().start_next_matching_activity(intent)
}

///|
/// Special version of starting an activity, for use when you are replacing other activity components.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startNextMatchingActivity(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] AppCompatActivity::start_next_matching_activity_bundle(
  self : AppCompatActivity,
  intent : T0,
  options : T1?,
) -> Bool {
  self.as_activity().start_next_matching_activity_bundle(intent, options)
}

///|
/// Same as calling `#startActivityFromChild(Activity, Intent, int, Bundle)` with no options.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivityFromChild(android.app.Activity,%20android.content.Intent,%20int)>
pub fn[T0 : @AndroidApp.IsActivity, T1 : @AndroidContent.IsIntent] AppCompatActivity::start_activity_from_child(
  self : AppCompatActivity,
  child : T0,
  intent : T1,
  request_code : Int32,
) -> Unit {
  self.as_activity().start_activity_from_child(child, intent, request_code)
}

///|
/// This is called when a child activity of this one calls its `#startActivity` or `#startActivityForResult` method.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivityFromChild(android.app.Activity,%20android.content.Intent,%20int,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidApp.IsActivity,
  T1 : @AndroidContent.IsIntent,
  T3 : @AndroidOs.IsBundle,
] AppCompatActivity::start_activity_from_child_bundle(
  self : AppCompatActivity,
  child : T0,
  intent : T1,
  request_code : Int32,
  options : T3?,
) -> Unit {
  self
  .as_activity()
  .start_activity_from_child_bundle(child, intent, request_code, options)
}

///|
/// Same as calling `#startActivityFromFragment(Fragment, Intent, int, Bundle)` with no options.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivityFromFragment(android.app.Fragment,%20android.content.Intent,%20int)>
pub fn[T0 : @AndroidApp.IsFragment, T1 : @AndroidContent.IsIntent] AppCompatActivity::start_activity_from_fragment(
  self : AppCompatActivity,
  fragment : T0,
  intent : T1,
  request_code : Int32,
) -> Unit {
  self
  .as_activity()
  .start_activity_from_fragment(fragment, intent, request_code)
}

///|
/// This is called when a Fragment in this activity calls its `Fragment#startActivity` or `Fragment#startActivityForResult` method.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivityFromFragment(android.app.Fragment,%20android.content.Intent,%20int,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidApp.IsFragment,
  T1 : @AndroidContent.IsIntent,
  T3 : @AndroidOs.IsBundle,
] AppCompatActivity::start_activity_from_fragment_bundle(
  self : AppCompatActivity,
  fragment : T0,
  intent : T1,
  request_code : Int32,
  options : T3?,
) -> Unit {
  self
  .as_activity()
  .start_activity_from_fragment_bundle(fragment, intent, request_code, options)
}

///|
/// Same as calling `#startIntentSenderFromChild(Activity, IntentSender,` int, Intent, int, int, int, Bundle)} with no options.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startIntentSenderFromChild(android.app.Activity,%20android.content.IntentSender,%20int,%20android.content.Intent,%20int,%20int,%20int)>
pub fn[
  T0 : @AndroidApp.IsActivity,
  T1 : @AndroidContent.IsIntentSender,
  T3 : @AndroidContent.IsIntent,
] AppCompatActivity::start_intent_sender_from_child(
  self : AppCompatActivity,
  child : T0,
  intent : T1,
  request_code : Int32,
  fill_in_intent : T3,
  flags_mask : Int32,
  flags_values : Int32,
  extra_flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_activity()
  .start_intent_sender_from_child(
    child, intent, request_code, fill_in_intent, flags_mask, flags_values, extra_flags,
  )
}

///|
/// Like `#startActivityFromChild(Activity, Intent, int)`, but taking a IntentSender; see `#startIntentSenderForResult(IntentSender, int, Intent, int, int, int)` for more information.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startIntentSenderFromChild(android.app.Activity,%20android.content.IntentSender,%20int,%20android.content.Intent,%20int,%20int,%20int,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidApp.IsActivity,
  T1 : @AndroidContent.IsIntentSender,
  T3 : @AndroidContent.IsIntent,
  T7 : @AndroidOs.IsBundle,
] AppCompatActivity::start_intent_sender_from_child_bundle(
  self : AppCompatActivity,
  child : T0,
  intent : T1,
  request_code : Int32,
  fill_in_intent : T3,
  flags_mask : Int32,
  flags_values : Int32,
  extra_flags : Int32,
  options : T7?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_activity()
  .start_intent_sender_from_child_bundle(
    child, intent, request_code, fill_in_intent, flags_mask, flags_values, extra_flags,
    options,
  )
}

///|
/// Customizes the animation for the activity transition with this activity.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#overrideActivityTransition(int,%20int,%20int)>
pub fn AppCompatActivity::override_activity_transition(
  self : AppCompatActivity,
  override_type : Int32,
  enter_anim : Int32,
  exit_anim : Int32,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_activity()
  .override_activity_transition(override_type, enter_anim, exit_anim)
}

///|
/// Customizes the animation for the activity transition with this activity.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#overrideActivityTransition(int,%20int,%20int,%20int)>
pub fn AppCompatActivity::override_activity_transition_int(
  self : AppCompatActivity,
  override_type : Int32,
  enter_anim : Int32,
  exit_anim : Int32,
  background_color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_activity()
  .override_activity_transition_int(
    override_type, enter_anim, exit_anim, background_color,
  )
}

///|
/// Clears the animations which are set from `#overrideActivityTransition`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#clearOverrideActivityTransition(int)>
pub fn AppCompatActivity::clear_override_activity_transition(
  self : AppCompatActivity,
  override_type : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().clear_override_activity_transition(override_type)
}

///|
/// Call immediately after one of the flavors of `#startActivity(Intent)` or `#finish` to specify an explicit transition animation to perform next.
/// Docs: <https://developer.android.com/reference/android/app/Activity#overridePendingTransition(int,%20int)>
pub fn AppCompatActivity::override_pending_transition(
  self : AppCompatActivity,
  enter_anim : Int32,
  exit_anim : Int32,
) -> Unit {
  self.as_activity().override_pending_transition(enter_anim, exit_anim)
}

///|
/// Call immediately after one of the flavors of `#startActivity(Intent)` or `#finish` to specify an explicit transition animation to perform next.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#overridePendingTransition(int,%20int,%20int)>
pub fn AppCompatActivity::override_pending_transition_int(
  self : AppCompatActivity,
  enter_anim : Int32,
  exit_anim : Int32,
  background_color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_activity()
  .override_pending_transition_int(enter_anim, exit_anim, background_color)
}

///|
/// Call this to set the result that your activity will return to its caller.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setResult(int)>
pub fn AppCompatActivity::set_result(
  self : AppCompatActivity,
  result_code : Int32,
) -> Unit {
  self.as_activity().set_result(result_code)
}

///|
/// Call this to set the result that your activity will return to its caller.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setResult(int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] AppCompatActivity::set_result_intent(
  self : AppCompatActivity,
  result_code : Int32,
  data : T,
) -> Unit {
  self.as_activity().set_result_intent(result_code, data)
}

///|
/// Return information about who launched this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getReferrer()>
pub fn AppCompatActivity::referrer(
  self : AppCompatActivity,
) -> @AndroidNet.Uri? {
  self.as_activity().referrer()
}

///|
/// Override to generate the desired referrer for the content currently being shown by the app.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onProvideReferrer()>
pub fn AppCompatActivity::on_provide_referrer(
  self : AppCompatActivity,
) -> @AndroidNet.Uri? {
  self.as_activity().on_provide_referrer()
}

///|
/// Return the name of the package that invoked this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getCallingPackage()>
pub fn AppCompatActivity::calling_package(self : AppCompatActivity) -> String? {
  self.as_activity().calling_package()
}

///|
/// Return the name of the activity that invoked this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getCallingActivity()>
pub fn AppCompatActivity::calling_activity(
  self : AppCompatActivity,
) -> @AndroidContent.ComponentName? {
  self.as_activity().calling_activity()
}

///|
/// Returns the uid of the app that initially launched this activity.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#getLaunchedFromUid()>
pub fn AppCompatActivity::launched_from_uid(
  self : AppCompatActivity,
) -> Int32 raise @JniRuntime.JniError {
  self.as_activity().launched_from_uid()
}

///|
/// Returns the package name of the app that initially launched this activity.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#getLaunchedFromPackage()>
pub fn AppCompatActivity::launched_from_package(
  self : AppCompatActivity,
) -> String? raise @JniRuntime.JniError {
  self.as_activity().launched_from_package()
}

///|
/// Returns the ComponentCaller instance of the app that initially launched this activity.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#getInitialCaller()>
pub fn AppCompatActivity::initial_caller(
  self : AppCompatActivity,
) -> @AndroidApp.ComponentCaller raise @JniRuntime.JniError {
  self.as_activity().initial_caller()
}

///|
/// Returns the ComponentCaller instance of the app that re-launched this activity with a new intent via `#onNewIntent` or `#onActivityResult`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#getCurrentCaller()>
pub fn AppCompatActivity::current_caller(
  self : AppCompatActivity,
) -> @AndroidApp.ComponentCaller raise @JniRuntime.JniError {
  self.as_activity().current_caller()
}

///|
/// Control whether this activity's main window is visible.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setVisible(boolean)>
pub fn AppCompatActivity::set_visible(
  self : AppCompatActivity,
  visible : Bool,
) -> Unit {
  self.as_activity().set_visible(visible)
}

///|
/// Check to see whether this activity is in the process of finishing, either because you called `#finish` on it or someone else has requested that it finished.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isFinishing()>
pub fn AppCompatActivity::is_finishing(self : AppCompatActivity) -> Bool {
  self.as_activity().is_finishing()
}

///|
/// Returns true if the final `#onDestroy()` call has been made on the Activity, so this instance is now dead.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isDestroyed()>
pub fn AppCompatActivity::is_destroyed(self : AppCompatActivity) -> Bool {
  self.as_activity().is_destroyed()
}

///|
/// Check to see whether this activity is in the process of being destroyed in order to be recreated with a new configuration.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isChangingConfigurations()>
pub fn AppCompatActivity::is_changing_configurations(
  self : AppCompatActivity,
) -> Bool {
  self.as_activity().is_changing_configurations()
}

///|
/// Cause this Activity to be recreated with a new instance.
/// Docs: <https://developer.android.com/reference/android/app/Activity#recreate()>
pub fn AppCompatActivity::recreate(self : AppCompatActivity) -> Unit {
  self.as_activity().recreate()
}

///|
/// Call this when your activity is done and should be closed.
/// Docs: <https://developer.android.com/reference/android/app/Activity#finish()>
pub fn AppCompatActivity::finish(self : AppCompatActivity) -> Unit {
  self.as_activity().finish()
}

///|
/// Finish this activity as well as all activities immediately below it in the current task that have the same affinity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#finishAffinity()>
pub fn AppCompatActivity::finish_affinity(self : AppCompatActivity) -> Unit {
  self.as_activity().finish_affinity()
}

///|
/// This is called when a child activity of this one calls its `#finish` method.
/// Docs: <https://developer.android.com/reference/android/app/Activity#finishFromChild(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] AppCompatActivity::finish_from_child(
  self : AppCompatActivity,
  child : T,
) -> Unit {
  self.as_activity().finish_from_child(child)
}

///|
/// Reverses the Activity Scene entry Transition and triggers the calling Activity to reverse its exit Transition.
/// Docs: <https://developer.android.com/reference/android/app/Activity#finishAfterTransition()>
pub fn AppCompatActivity::finish_after_transition(
  self : AppCompatActivity,
) -> Unit {
  self.as_activity().finish_after_transition()
}

///|
/// Force finish another activity that you had previously started with `#startActivityForResult`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#finishActivity(int)>
pub fn AppCompatActivity::finish_activity(
  self : AppCompatActivity,
  request_code : Int32,
) -> Unit {
  self.as_activity().finish_activity(request_code)
}

///|
/// This is called when a child activity of this one calls its finishActivity().
/// Docs: <https://developer.android.com/reference/android/app/Activity#finishActivityFromChild(android.app.Activity,%20int)>
pub fn[T : @AndroidApp.IsActivity] AppCompatActivity::finish_activity_from_child(
  self : AppCompatActivity,
  child : T,
  request_code : Int32,
) -> Unit {
  self.as_activity().finish_activity_from_child(child, request_code)
}

///|
/// Call this when your activity is done and should be closed and the task should be completely removed as a part of finishing the root activity of the task.
/// Docs: <https://developer.android.com/reference/android/app/Activity#finishAndRemoveTask()>
pub fn AppCompatActivity::finish_and_remove_task(
  self : AppCompatActivity,
) -> Unit {
  self.as_activity().finish_and_remove_task()
}

///|
/// Ask that the local app instance of this activity be released to free up its memory.
/// Docs: <https://developer.android.com/reference/android/app/Activity#releaseInstance()>
pub fn AppCompatActivity::release_instance(self : AppCompatActivity) -> Bool {
  self.as_activity().release_instance()
}

///|
/// Same as `#onActivityResult(int, int, Intent)`, but with an extra parameter for the ComponentCaller instance associated with the app that sent the result.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onActivityResult(int,%20int,%20android.content.Intent,%20android.app.ComponentCaller)>
pub fn[T2 : @AndroidContent.IsIntent, T3 : @AndroidApp.IsComponentCaller] AppCompatActivity::on_activity_result_component_caller(
  self : AppCompatActivity,
  request_code : Int32,
  result_code : Int32,
  data : T2?,
  caller : T3,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_activity()
  .on_activity_result_component_caller(request_code, result_code, data, caller)
}

///|
/// Called when an activity you launched with an activity transition exposes this Activity through a returning activity transition, giving you the resultCode and any additional data from
/// Docs: <https://developer.android.com/reference/android/app/Activity#onActivityReenter(int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] AppCompatActivity::on_activity_reenter(
  self : AppCompatActivity,
  result_code : Int32,
  data : T,
) -> Unit {
  self.as_activity().on_activity_reenter(result_code, data)
}

///|
/// Create a new PendingIntent object which you can hand to others for them to use to send result data back to your `#onActivityResult` callback.
/// Docs: <https://developer.android.com/reference/android/app/Activity#createPendingResult(int,%20android.content.Intent,%20int)>
pub fn[T : @AndroidContent.IsIntent] AppCompatActivity::create_pending_result(
  self : AppCompatActivity,
  request_code : Int32,
  data : T,
  flags : Int32,
) -> @AndroidApp.PendingIntent? {
  self.as_activity().create_pending_result(request_code, data, flags)
}

///|
/// Change the desired orientation of this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setRequestedOrientation(int)>
pub fn AppCompatActivity::set_requested_orientation(
  self : AppCompatActivity,
  requested_orientation : Int32,
) -> Unit {
  self.as_activity().set_requested_orientation(requested_orientation)
}

///|
/// Return the current requested orientation of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getRequestedOrientation()>
pub fn AppCompatActivity::requested_orientation(
  self : AppCompatActivity,
) -> Int32 {
  self.as_activity().requested_orientation()
}

///|
/// Return the identifier of the task this activity is in.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getTaskId()>
pub fn AppCompatActivity::task_id(self : AppCompatActivity) -> Int32 {
  self.as_activity().task_id()
}

///|
/// Return whether this activity is the root of a task.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isTaskRoot()>
pub fn AppCompatActivity::is_task_root(self : AppCompatActivity) -> Bool {
  self.as_activity().is_task_root()
}

///|
/// Move the task containing this activity to the back of the activity stack.
/// Docs: <https://developer.android.com/reference/android/app/Activity#moveTaskToBack(boolean)>
pub fn AppCompatActivity::move_task_to_back(
  self : AppCompatActivity,
  non_root : Bool,
) -> Bool {
  self.as_activity().move_task_to_back(non_root)
}

///|
/// Returns class name for this activity with the package prefix removed.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getLocalClassName()>
pub fn AppCompatActivity::local_class_name(self : AppCompatActivity) -> String {
  self.as_activity().local_class_name()
}

///|
/// Returns the complete component name of this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getComponentName()>
pub fn AppCompatActivity::component_name(
  self : AppCompatActivity,
) -> @AndroidContent.ComponentName? {
  self.as_activity().component_name()
}

///|
/// Retrieve a `SharedPreferences` object for accessing preferences that are private to this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getPreferences(int)>
pub fn AppCompatActivity::get_preferences(
  self : AppCompatActivity,
  mode : Int32,
) -> @AndroidContent.SharedPreferences? {
  self.as_activity().get_preferences(mode)
}

///|
/// Indicates whether this activity is launched from a bubble.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#isLaunchedFromBubble()>
pub fn AppCompatActivity::is_launched_from_bubble(
  self : AppCompatActivity,
) -> Bool raise @JniRuntime.JniError {
  self.as_activity().is_launched_from_bubble()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#getSystemService(java.lang.String)>
pub fn AppCompatActivity::get_system_service(
  self : AppCompatActivity,
  name : String,
) -> @JavaLang.Object? {
  self.as_activity().get_system_service(name)
}

///|
/// Change the title associated with this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AppCompatActivity::set_title(
  self : AppCompatActivity,
  title : T,
) -> Unit {
  self.as_activity().set_title(title)
}

///|
/// Change the title associated with this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setTitle(int)>
pub fn AppCompatActivity::set_title_int(
  self : AppCompatActivity,
  title_id : Int32,
) -> Unit {
  self.as_activity().set_title_int(title_id)
}

///|
/// Change the color of the title associated with this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setTitleColor(int)>
pub fn AppCompatActivity::set_title_color(
  self : AppCompatActivity,
  text_color : Int32,
) -> Unit {
  self.as_activity().set_title_color(text_color)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#getTitle()>
pub fn AppCompatActivity::title(
  self : AppCompatActivity,
) -> @JavaLang.CharSequence? {
  self.as_activity().title()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#getTitleColor()>
pub fn AppCompatActivity::title_color(self : AppCompatActivity) -> Int32 {
  self.as_activity().title_color()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onChildTitleChanged(android.app.Activity,%20java.lang.CharSequence)>
pub fn[T0 : @AndroidApp.IsActivity, T1 : @JavaLang.ToCharSequence] AppCompatActivity::on_child_title_changed(
  self : AppCompatActivity,
  child_activity : T0,
  title : T1,
) -> Unit {
  self.as_activity().on_child_title_changed(child_activity, title)
}

///|
/// Sets information describing the task with this activity for presentation inside the Recents System UI.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setTaskDescription(android.app.ActivityManager.TaskDescription)>
pub fn[T : @AndroidApp.IsActivityManager_TaskDescription] AppCompatActivity::set_task_description(
  self : AppCompatActivity,
  task_description : T,
) -> Unit {
  self.as_activity().set_task_description(task_description)
}

///|
/// Sets the visibility of the progress bar in the title.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setProgressBarVisibility(boolean)>
pub fn AppCompatActivity::set_progress_bar_visibility(
  self : AppCompatActivity,
  visible : Bool,
) -> Unit {
  self.as_activity().set_progress_bar_visibility(visible)
}

///|
/// Sets the visibility of the indeterminate progress bar in the title.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setProgressBarIndeterminateVisibility(boolean)>
pub fn AppCompatActivity::set_progress_bar_indeterminate_visibility(
  self : AppCompatActivity,
  visible : Bool,
) -> Unit {
  self.as_activity().set_progress_bar_indeterminate_visibility(visible)
}

///|
/// Sets whether the horizontal progress bar in the title should be indeterminate (the circular is always indeterminate).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setProgressBarIndeterminate(boolean)>
pub fn AppCompatActivity::set_progress_bar_indeterminate(
  self : AppCompatActivity,
  indeterminate : Bool,
) -> Unit {
  self.as_activity().set_progress_bar_indeterminate(indeterminate)
}

///|
/// Sets the progress for the progress bars in the title.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setProgress(int)>
pub fn AppCompatActivity::set_progress(
  self : AppCompatActivity,
  progress : Int32,
) -> Unit {
  self.as_activity().set_progress(progress)
}

///|
/// Sets the secondary progress for the progress bar in the title.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setSecondaryProgress(int)>
pub fn AppCompatActivity::set_secondary_progress(
  self : AppCompatActivity,
  secondary_progress : Int32,
) -> Unit {
  self.as_activity().set_secondary_progress(secondary_progress)
}

///|
/// Suggests an audio stream whose volume should be changed by the hardware volume controls.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setVolumeControlStream(int)>
pub fn AppCompatActivity::set_volume_control_stream(
  self : AppCompatActivity,
  stream_type : Int32,
) -> Unit {
  self.as_activity().set_volume_control_stream(stream_type)
}

///|
/// Gets the suggested audio stream whose volume should be changed by the hardware volume controls.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getVolumeControlStream()>
pub fn AppCompatActivity::volume_control_stream(
  self : AppCompatActivity,
) -> Int32 {
  self.as_activity().volume_control_stream()
}

///|
/// Sets a `MediaController` to send media keys and volume changes to.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setMediaController(android.media.session.MediaController)>
pub fn[T : @AndroidMediaSession.IsMediaController] AppCompatActivity::set_media_controller(
  self : AppCompatActivity,
  controller : T,
) -> Unit {
  self.as_activity().set_media_controller(controller)
}

///|
/// Gets the controller which should be receiving media key and volume events while this activity is in the foreground.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getMediaController()>
pub fn AppCompatActivity::media_controller(
  self : AppCompatActivity,
) -> @AndroidMediaSession.MediaController? {
  self.as_activity().media_controller()
}

///|
/// Runs the specified action on the UI thread.
/// Docs: <https://developer.android.com/reference/android/app/Activity#runOnUiThread(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] AppCompatActivity::run_on_ui_thread(
  self : AppCompatActivity,
  action : T,
) -> Unit {
  self.as_activity().run_on_ui_thread(action)
}

///|
/// Bit indicating that this activity is "immersive" and should not be interrupted by notifications if possible.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isImmersive()>
pub fn AppCompatActivity::is_immersive(self : AppCompatActivity) -> Bool {
  self.as_activity().is_immersive()
}

///|
/// Convert an activity, which particularly with `android.R.attr#windowIsTranslucent` or `android.R.attr#windowIsFloating` attribute, to a fullscreen opaque activity, or convert it from
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setTranslucent(boolean)>
pub fn AppCompatActivity::set_translucent(
  self : AppCompatActivity,
  translucent : Bool,
) -> Bool raise @JniRuntime.JniError {
  self.as_activity().set_translucent(translucent)
}

///|
/// Activities that want to remain visible behind a translucent activity above them must call this method anytime between the start of `#onResume()` and the return from `#onPause()`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#requestVisibleBehind(boolean)>
pub fn AppCompatActivity::request_visible_behind(
  self : AppCompatActivity,
  visible : Bool,
) -> Bool {
  self.as_activity().request_visible_behind(visible)
}

///|
/// Called when a translucent activity over this activity is becoming opaque or another activity is being launched.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onVisibleBehindCanceled()>
pub fn AppCompatActivity::on_visible_behind_canceled(
  self : AppCompatActivity,
) -> Unit {
  self.as_activity().on_visible_behind_canceled()
}

///|
/// Activities cannot draw during the period that their windows are animating in.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onEnterAnimationComplete()>
pub fn AppCompatActivity::on_enter_animation_complete(
  self : AppCompatActivity,
) -> Unit {
  self.as_activity().on_enter_animation_complete()
}

///|
/// Adjust the current immersive mode setting.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setImmersive(boolean)>
pub fn AppCompatActivity::set_immersive(
  self : AppCompatActivity,
  i : Bool,
) -> Unit {
  self.as_activity().set_immersive(i)
}

///|
/// Enable or disable virtual reality (VR) mode for this Activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setVrModeEnabled(boolean,%20android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] AppCompatActivity::set_vr_mode_enabled(
  self : AppCompatActivity,
  enabled : Bool,
  requested_component : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().set_vr_mode_enabled(enabled, requested_component)
}

///|
/// Start an action mode of the default type `ActionMode#TYPE_PRIMARY`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActionMode(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] AppCompatActivity::start_action_mode(
  self : AppCompatActivity,
  callback : T,
) -> @AndroidView.ActionMode? {
  self.as_activity().start_action_mode(callback)
}

///|
/// Start an action mode of the given type.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActionMode(android.view.ActionMode.Callback,%20int)>
pub fn[T : @AndroidView.IsActionMode_Callback] AppCompatActivity::start_action_mode_int(
  self : AppCompatActivity,
  callback : T,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  self.as_activity().start_action_mode_int(callback, type_)
}

///|
/// Give the Activity a chance to control the UI for an action mode requested by the system.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onWindowStartingActionMode(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] AppCompatActivity::on_window_starting_action_mode(
  self : AppCompatActivity,
  callback : T,
) -> @AndroidView.ActionMode? {
  self.as_activity().on_window_starting_action_mode(callback)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onWindowStartingActionMode(android.view.ActionMode.Callback,%20int)>
pub fn[T : @AndroidView.IsActionMode_Callback] AppCompatActivity::on_window_starting_action_mode_int(
  self : AppCompatActivity,
  callback : T,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  self.as_activity().on_window_starting_action_mode_int(callback, type_)
}

///|
/// Notifies the Activity that an action mode has been started.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onActionModeStarted(android.view.ActionMode)>
pub fn[T : @AndroidView.IsActionMode] AppCompatActivity::on_action_mode_started(
  self : AppCompatActivity,
  mode : T,
) -> Unit {
  self.as_activity().on_action_mode_started(mode)
}

///|
/// Notifies the activity that an action mode has finished.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onActionModeFinished(android.view.ActionMode)>
pub fn[T : @AndroidView.IsActionMode] AppCompatActivity::on_action_mode_finished(
  self : AppCompatActivity,
  mode : T,
) -> Unit {
  self.as_activity().on_action_mode_finished(mode)
}

///|
/// Returns true if the app should recreate the task when navigating 'up' from this activity by using targetIntent.
/// Docs: <https://developer.android.com/reference/android/app/Activity#shouldUpRecreateTask(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] AppCompatActivity::should_up_recreate_task(
  self : AppCompatActivity,
  target_intent : T,
) -> Bool {
  self.as_activity().should_up_recreate_task(target_intent)
}

///|
/// Navigate from this activity to the activity specified by upIntent, finishing this activity in the process.
/// Docs: <https://developer.android.com/reference/android/app/Activity#navigateUpTo(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] AppCompatActivity::navigate_up_to(
  self : AppCompatActivity,
  up_intent : T,
) -> Bool {
  self.as_activity().navigate_up_to(up_intent)
}

///|
/// This is called when a child activity of this one calls its `#navigateUpTo` method.
/// Docs: <https://developer.android.com/reference/android/app/Activity#navigateUpToFromChild(android.app.Activity,%20android.content.Intent)>
pub fn[T0 : @AndroidApp.IsActivity, T1 : @AndroidContent.IsIntent] AppCompatActivity::navigate_up_to_from_child(
  self : AppCompatActivity,
  child : T0,
  up_intent : T1,
) -> Bool {
  self.as_activity().navigate_up_to_from_child(child, up_intent)
}

///|
/// Obtain an `Intent` that will launch an explicit target activity specified by this activity's logical parent.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getParentActivityIntent()>
pub fn AppCompatActivity::parent_activity_intent(
  self : AppCompatActivity,
) -> @AndroidContent.Intent? {
  self.as_activity().parent_activity_intent()
}

///|
/// When `android.app.ActivityOptions#makeSceneTransitionAnimation(Activity,` android.view.View, String)} was used to start an Activity, callback will be called to handle shared elements
/// Docs: <https://developer.android.com/reference/android/app/Activity#setEnterSharedElementCallback(android.app.SharedElementCallback)>
pub fn[T : @AndroidApp.IsSharedElementCallback] AppCompatActivity::set_enter_shared_element_callback(
  self : AppCompatActivity,
  callback : T,
) -> Unit {
  self.as_activity().set_enter_shared_element_callback(callback)
}

///|
/// When `android.app.ActivityOptions#makeSceneTransitionAnimation(Activity,` android.view.View, String)} was used to start an Activity, callback will be called to handle shared elements
/// Docs: <https://developer.android.com/reference/android/app/Activity#setExitSharedElementCallback(android.app.SharedElementCallback)>
pub fn[T : @AndroidApp.IsSharedElementCallback] AppCompatActivity::set_exit_shared_element_callback(
  self : AppCompatActivity,
  callback : T,
) -> Unit {
  self.as_activity().set_exit_shared_element_callback(callback)
}

///|
/// Postpone the entering activity transition when Activity was started with `android.app.ActivityOptions#makeSceneTransitionAnimation(Activity,` android.util.Pair[])}.
/// Docs: <https://developer.android.com/reference/android/app/Activity#postponeEnterTransition()>
pub fn AppCompatActivity::postpone_enter_transition(
  self : AppCompatActivity,
) -> Unit {
  self.as_activity().postpone_enter_transition()
}

///|
/// Begin postponed transitions after `#postponeEnterTransition()` was called.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startPostponedEnterTransition()>
pub fn AppCompatActivity::start_postponed_enter_transition(
  self : AppCompatActivity,
) -> Unit {
  self.as_activity().start_postponed_enter_transition()
}

///|
/// Create `DragAndDropPermissions` object bound to this activity and controlling the access permissions for content URIs associated with the `DragEvent`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#requestDragAndDropPermissions(android.view.DragEvent)>
pub fn[T : @AndroidView.IsDragEvent] AppCompatActivity::request_drag_and_drop_permissions(
  self : AppCompatActivity,
  event : T,
) -> @AndroidView.DragAndDropPermissions? {
  self.as_activity().request_drag_and_drop_permissions(event)
}

///|
/// Request to put this activity in a mode where the user is locked to a restricted set of applications.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startLockTask()>
pub fn AppCompatActivity::start_lock_task(self : AppCompatActivity) -> Unit {
  self.as_activity().start_lock_task()
}

///|
/// Stop the current task from being locked.
/// Docs: <https://developer.android.com/reference/android/app/Activity#stopLockTask()>
pub fn AppCompatActivity::stop_lock_task(self : AppCompatActivity) -> Unit {
  self.as_activity().stop_lock_task()
}

///|
/// Shows the user the system defined message for telling the user how to exit lock task mode.
/// Docs: <https://developer.android.com/reference/android/app/Activity#showLockTaskEscapeMessage()>
pub fn AppCompatActivity::show_lock_task_escape_message(
  self : AppCompatActivity,
) -> Unit {
  self.as_activity().show_lock_task_escape_message()
}

///|
/// If set to false, this indicates to the system that it should never take a screenshot of the activity to be used as a representation in recents screen.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setRecentsScreenshotEnabled(boolean)>
pub fn AppCompatActivity::set_recents_screenshot_enabled(
  self : AppCompatActivity,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().set_recents_screenshot_enabled(enabled)
}

///|
/// Specifies whether an `Activity` should be shown on top of the lock screen whenever the lockscreen is up and the activity is resumed.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setShowWhenLocked(boolean)>
pub fn AppCompatActivity::set_show_when_locked(
  self : AppCompatActivity,
  show_when_locked : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().set_show_when_locked(show_when_locked)
}

///|
/// Specifies whether this `Activity` should be shown on top of the lock screen whenever the lockscreen is up and this activity has another activity behind it with the showWhenLock attribute
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setInheritShowWhenLocked(boolean)>
pub fn AppCompatActivity::set_inherit_show_when_locked(
  self : AppCompatActivity,
  inherit_show_when_locked : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().set_inherit_show_when_locked(inherit_show_when_locked)
}

///|
/// Specifies whether the screen should be turned on when the `Activity` is resumed.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setTurnScreenOn(boolean)>
pub fn AppCompatActivity::set_turn_screen_on(
  self : AppCompatActivity,
  turn_screen_on : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().set_turn_screen_on(turn_screen_on)
}

///|
/// Specifies whether the activities below this one in the task can also start other activities or finish the task.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setAllowCrossUidActivitySwitchFromBelow(boolean)>
pub fn AppCompatActivity::set_allow_cross_uid_activity_switch_from_below(
  self : AppCompatActivity,
  allowed : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().set_allow_cross_uid_activity_switch_from_below(allowed)
}

///|
/// Returns the `OnBackInvokedDispatcher` instance associated with the window that this activity is attached to.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#getOnBackInvokedDispatcher()>
pub fn AppCompatActivity::on_back_invoked_dispatcher(
  self : AppCompatActivity,
) -> @AndroidWindow.OnBackInvokedDispatcher raise @JniRuntime.JniError {
  self.as_activity().on_back_invoked_dispatcher()
}

///|
/// Registers a screen capture callback for this activity.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#registerScreenCaptureCallback(java.util.concurrent.Executor,%20android.app.Activity.ScreenCaptureCallback)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : @AndroidApp.IsActivity_ScreenCaptureCallback,
] AppCompatActivity::register_screen_capture_callback(
  self : AppCompatActivity,
  executor : T0,
  callback : T1,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().register_screen_capture_callback(executor, callback)
}

///|
/// Unregisters a screen capture callback for this surface.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#unregisterScreenCaptureCallback(android.app.Activity.ScreenCaptureCallback)>
pub fn[T : @AndroidApp.IsActivity_ScreenCaptureCallback] AppCompatActivity::unregister_screen_capture_callback(
  self : AppCompatActivity,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().unregister_screen_capture_callback(callback)
}

///|
/// Called when pointer capture is enabled or disabled for the current window.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onPointerCaptureChanged(boolean)>
pub fn AppCompatActivity::on_pointer_capture_changed(
  self : AppCompatActivity,
  has_capture : Bool,
) -> Unit {
  self.as_window_callback().on_pointer_capture_changed(has_capture)
}

///|
/// Call to set an "override configuration" on this context -- this is a configuration that replies one or more values of the standard configuration that is applied to the context.
/// Docs: <https://developer.android.com/reference/android/view/ContextThemeWrapper#applyOverrideConfiguration(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] AppCompatActivity::apply_override_configuration(
  self : AppCompatActivity,
  override_configuration : T,
) -> Unit {
  self
  .as_context_theme_wrapper()
  .apply_override_configuration(override_configuration)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ContextThemeWrapper#getAssets()>
pub fn AppCompatActivity::assets(
  self : AppCompatActivity,
) -> @AndroidContentRes.AssetManager {
  self.as_context_theme_wrapper().assets()
}

///|
/// Set the configure the current theme.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ContextThemeWrapper#setTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] AppCompatActivity::set_theme_theme(
  self : AppCompatActivity,
  theme : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_theme_wrapper().set_theme_theme(theme)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ContextThemeWrapper#getTheme()>
pub fn AppCompatActivity::theme(
  self : AppCompatActivity,
) -> @AndroidContentRes.Resources_Theme {
  self.as_context_theme_wrapper().theme()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getBaseContext()>
pub fn AppCompatActivity::base_context(
  self : AppCompatActivity,
) -> @AndroidContent.Context? {
  self.as_context_wrapper().base_context()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getContentResolver()>
pub fn AppCompatActivity::content_resolver(
  self : AppCompatActivity,
) -> @AndroidContent.ContentResolver {
  self.as_context_wrapper().content_resolver()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getMainLooper()>
pub fn AppCompatActivity::main_looper(
  self : AppCompatActivity,
) -> @AndroidOs.Looper {
  self.as_context_wrapper().main_looper()
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getMainExecutor()>
pub fn AppCompatActivity::main_executor(
  self : AppCompatActivity,
) -> @JavaUtilConcurrent.Executor? raise @JniRuntime.JniError {
  self.as_context_wrapper().main_executor()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getApplicationContext()>
pub fn AppCompatActivity::application_context(
  self : AppCompatActivity,
) -> @AndroidContent.Context {
  self.as_context_wrapper().application_context()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getClassLoader()>
pub fn AppCompatActivity::class_loader(
  self : AppCompatActivity,
) -> @JavaLang.ClassLoader {
  self.as_context_wrapper().class_loader()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getPackageName()>
pub fn AppCompatActivity::package_name(self : AppCompatActivity) -> String {
  self.as_context_wrapper().package_name()
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getOpPackageName()>
pub fn AppCompatActivity::op_package_name(
  self : AppCompatActivity,
) -> String? raise @JniRuntime.JniError {
  self.as_context_wrapper().op_package_name()
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getAttributionTag()>
pub fn AppCompatActivity::attribution_tag(
  self : AppCompatActivity,
) -> String? raise @JniRuntime.JniError {
  self.as_context_wrapper().attribution_tag()
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getParams()>
pub fn AppCompatActivity::params(
  self : AppCompatActivity,
) -> @AndroidContent.ContextParams? raise @JniRuntime.JniError {
  self.as_context_wrapper().params()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getPackageResourcePath()>
pub fn AppCompatActivity::package_resource_path(
  self : AppCompatActivity,
) -> String? {
  self.as_context_wrapper().package_resource_path()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getPackageCodePath()>
pub fn AppCompatActivity::package_code_path(
  self : AppCompatActivity,
) -> String? {
  self.as_context_wrapper().package_code_path()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getSharedPreferences(java.lang.String,%20int)>
pub fn AppCompatActivity::get_shared_preferences(
  self : AppCompatActivity,
  name : String,
  mode : Int32,
) -> @AndroidContent.SharedPreferences {
  self.as_context_wrapper().get_shared_preferences(name, mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#moveSharedPreferencesFrom(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] AppCompatActivity::move_shared_preferences_from(
  self : AppCompatActivity,
  source_context : T,
  name : String,
) -> Bool {
  self.as_context_wrapper().move_shared_preferences_from(source_context, name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#deleteSharedPreferences(java.lang.String)>
pub fn AppCompatActivity::delete_shared_preferences(
  self : AppCompatActivity,
  name : String,
) -> Bool {
  self.as_context_wrapper().delete_shared_preferences(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#openFileInput(java.lang.String)>
pub fn AppCompatActivity::open_file_input(
  self : AppCompatActivity,
  name : String,
) -> @JavaIo.FileInputStream? raise @JniRuntime.JniError {
  self.as_context_wrapper().open_file_input(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#openFileOutput(java.lang.String,%20int)>
pub fn AppCompatActivity::open_file_output(
  self : AppCompatActivity,
  name : String,
  mode : Int32,
) -> @JavaIo.FileOutputStream? raise @JniRuntime.JniError {
  self.as_context_wrapper().open_file_output(name, mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#deleteFile(java.lang.String)>
pub fn AppCompatActivity::delete_file(
  self : AppCompatActivity,
  name : String,
) -> Bool {
  self.as_context_wrapper().delete_file(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getFileStreamPath(java.lang.String)>
pub fn AppCompatActivity::get_file_stream_path(
  self : AppCompatActivity,
  name : String,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_file_stream_path(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#fileList()>
pub fn AppCompatActivity::file_list(
  self : AppCompatActivity,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_context_wrapper().file_list()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDataDir()>
pub fn AppCompatActivity::data_dir(self : AppCompatActivity) -> @JavaIo.File? {
  self.as_context_wrapper().data_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getFilesDir()>
pub fn AppCompatActivity::files_dir(self : AppCompatActivity) -> @JavaIo.File {
  self.as_context_wrapper().files_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getNoBackupFilesDir()>
pub fn AppCompatActivity::no_backup_files_dir(
  self : AppCompatActivity,
) -> @JavaIo.File? {
  self.as_context_wrapper().no_backup_files_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalFilesDir(java.lang.String)>
pub fn AppCompatActivity::get_external_files_dir(
  self : AppCompatActivity,
  type_ : String?,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_external_files_dir(type_)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalFilesDirs(java.lang.String)>
pub fn AppCompatActivity::get_external_files_dirs(
  self : AppCompatActivity,
  type_ : String,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().get_external_files_dirs(type_)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getObbDir()>
pub fn AppCompatActivity::obb_dir(self : AppCompatActivity) -> @JavaIo.File? {
  self.as_context_wrapper().obb_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getObbDirs()>
pub fn AppCompatActivity::obb_dirs(
  self : AppCompatActivity,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().obb_dirs()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getCacheDir()>
pub fn AppCompatActivity::cache_dir(self : AppCompatActivity) -> @JavaIo.File {
  self.as_context_wrapper().cache_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getCodeCacheDir()>
pub fn AppCompatActivity::code_cache_dir(
  self : AppCompatActivity,
) -> @JavaIo.File? {
  self.as_context_wrapper().code_cache_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalCacheDir()>
pub fn AppCompatActivity::external_cache_dir(
  self : AppCompatActivity,
) -> @JavaIo.File? {
  self.as_context_wrapper().external_cache_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalCacheDirs()>
pub fn AppCompatActivity::external_cache_dirs(
  self : AppCompatActivity,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().external_cache_dirs()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalMediaDirs()>
pub fn AppCompatActivity::external_media_dirs(
  self : AppCompatActivity,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().external_media_dirs()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDir(java.lang.String,%20int)>
pub fn AppCompatActivity::get_dir(
  self : AppCompatActivity,
  name : String,
  mode : Int32,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_dir(name, mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#moveDatabaseFrom(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] AppCompatActivity::move_database_from(
  self : AppCompatActivity,
  source_context : T,
  name : String,
) -> Bool {
  self.as_context_wrapper().move_database_from(source_context, name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#deleteDatabase(java.lang.String)>
pub fn AppCompatActivity::delete_database(
  self : AppCompatActivity,
  name : String,
) -> Bool {
  self.as_context_wrapper().delete_database(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDatabasePath(java.lang.String)>
pub fn AppCompatActivity::get_database_path(
  self : AppCompatActivity,
  name : String,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_database_path(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#databaseList()>
pub fn AppCompatActivity::database_list(
  self : AppCompatActivity,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_context_wrapper().database_list()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getWallpaper()>
pub fn AppCompatActivity::wallpaper(
  self : AppCompatActivity,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_context_wrapper().wallpaper()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#peekWallpaper()>
pub fn AppCompatActivity::peek_wallpaper(
  self : AppCompatActivity,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_context_wrapper().peek_wallpaper()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getWallpaperDesiredMinimumWidth()>
pub fn AppCompatActivity::wallpaper_desired_minimum_width(
  self : AppCompatActivity,
) -> Int32 {
  self.as_context_wrapper().wallpaper_desired_minimum_width()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getWallpaperDesiredMinimumHeight()>
pub fn AppCompatActivity::wallpaper_desired_minimum_height(
  self : AppCompatActivity,
) -> Int32 {
  self.as_context_wrapper().wallpaper_desired_minimum_height()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#setWallpaper(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] AppCompatActivity::set_wallpaper(
  self : AppCompatActivity,
  bitmap : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().set_wallpaper(bitmap)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#setWallpaper(java.io.InputStream)>
pub fn[T : @JavaIo.IsInputStream] AppCompatActivity::set_wallpaper_input_stream(
  self : AppCompatActivity,
  data : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().set_wallpaper_input_stream(data)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#clearWallpaper()>
pub fn AppCompatActivity::clear_wallpaper(
  self : AppCompatActivity,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().clear_wallpaper()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcast(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] AppCompatActivity::send_broadcast(
  self : AppCompatActivity,
  intent : T,
) -> Unit {
  self.as_context_wrapper().send_broadcast(intent)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcast(android.content.Intent,%20java.lang.String)>
pub fn[T : @AndroidContent.IsIntent] AppCompatActivity::send_broadcast_string(
  self : AppCompatActivity,
  intent : T,
  receiver_permission : String?,
) -> Unit {
  self.as_context_wrapper().send_broadcast_string(intent, receiver_permission)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcast(android.content.Intent,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] AppCompatActivity::send_broadcast_string_bundle(
  self : AppCompatActivity,
  intent : T0,
  receiver_permission : String?,
  options : T2?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .send_broadcast_string_bundle(intent, receiver_permission, options)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String)>
pub fn[T : @AndroidContent.IsIntent] AppCompatActivity::send_ordered_broadcast(
  self : AppCompatActivity,
  intent : T,
  receiver_permission : String?,
) -> Unit {
  self.as_context_wrapper().send_ordered_broadcast(intent, receiver_permission)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] AppCompatActivity::send_ordered_broadcast_bundle(
  self : AppCompatActivity,
  intent : T0,
  receiver_permission : String?,
  options : T2?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_bundle(intent, receiver_permission, options)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T2 : @AndroidContent.IsBroadcastReceiver,
  T3 : @AndroidOs.IsHandler,
  T6 : @AndroidOs.IsBundle,
] AppCompatActivity::send_ordered_broadcast_broadcast_receiver_handler_int_string_bundle(
  self : AppCompatActivity,
  intent : T0,
  receiver_permission : String?,
  result_receiver : T2?,
  scheduler : T3?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T6?,
) -> Unit {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_broadcast_receiver_handler_int_string_bundle(
    intent, receiver_permission, result_receiver, scheduler, initial_code, initial_data,
    initial_extras,
  )
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20android.os.Bundle,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T2 : @AndroidOs.IsBundle,
  T3 : @AndroidContent.IsBroadcastReceiver,
  T4 : @AndroidOs.IsHandler,
  T7 : @AndroidOs.IsBundle,
] AppCompatActivity::send_ordered_broadcast_bundle_broadcast_receiver_handler_int_string_bundle(
  self : AppCompatActivity,
  intent : T0,
  receiver_permission : String?,
  options : T2?,
  result_receiver : T3?,
  scheduler : T4?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T7?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_bundle_broadcast_receiver_handler_int_string_bundle(
    intent, receiver_permission, options, result_receiver, scheduler, initial_code,
    initial_data, initial_extras,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcastAsUser(android.content.Intent,%20android.os.UserHandle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] AppCompatActivity::send_broadcast_as_user(
  self : AppCompatActivity,
  intent : T0,
  user : T1,
) -> Unit {
  self.as_context_wrapper().send_broadcast_as_user(intent, user)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcastAsUser(android.content.Intent,%20android.os.UserHandle,%20java.lang.String)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] AppCompatActivity::send_broadcast_as_user_string(
  self : AppCompatActivity,
  intent : T0,
  user : T1,
  receiver_permission : String,
) -> Unit {
  self
  .as_context_wrapper()
  .send_broadcast_as_user_string(intent, user, receiver_permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcastAsUser(android.content.Intent,%20android.os.UserHandle,%20java.lang.String,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidOs.IsUserHandle,
  T3 : @AndroidContent.IsBroadcastReceiver,
  T4 : @AndroidOs.IsHandler,
  T7 : @AndroidOs.IsBundle,
] AppCompatActivity::send_ordered_broadcast_as_user(
  self : AppCompatActivity,
  intent : T0,
  user : T1,
  receiver_permission : String?,
  result_receiver : T3?,
  scheduler : T4?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T7?,
) -> Unit {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_as_user(
    intent, user, receiver_permission, result_receiver, scheduler, initial_code,
    initial_data, initial_extras,
  )
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20java.lang.String,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T3 : @AndroidContent.IsBroadcastReceiver,
  T4 : @AndroidOs.IsHandler,
  T7 : @AndroidOs.IsBundle,
] AppCompatActivity::send_ordered_broadcast_string_broadcast_receiver_handler_int_string_bundle(
  self : AppCompatActivity,
  intent : T0,
  receiver_permission : String?,
  receiver_app_op : String?,
  result_receiver : T3?,
  scheduler : T4?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T7?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_string_broadcast_receiver_handler_int_string_bundle(
    intent, receiver_permission, receiver_app_op, result_receiver, scheduler, initial_code,
    initial_data, initial_extras,
  )
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20int,%20java.lang.String,%20java.lang.String,%20android.content.BroadcastReceiver,%20android.os.Handler,%20java.lang.String,%20android.os.Bundle,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T4 : @AndroidContent.IsBroadcastReceiver,
  T5 : @AndroidOs.IsHandler,
  T7 : @AndroidOs.IsBundle,
  T8 : @AndroidOs.IsBundle,
] AppCompatActivity::send_ordered_broadcast_int_string_string_broadcast_receiver_handler_string_bundle_bundle(
  self : AppCompatActivity,
  intent : T0,
  initial_code : Int32,
  receiver_permission : String?,
  receiver_app_op : String?,
  result_receiver : T4?,
  scheduler : T5?,
  initial_data : String?,
  initial_extras : T7?,
  options : T8?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_int_string_string_broadcast_receiver_handler_string_bundle_bundle(
    intent, initial_code, receiver_permission, receiver_app_op, result_receiver,
    scheduler, initial_data, initial_extras, options,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyBroadcast(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] AppCompatActivity::send_sticky_broadcast(
  self : AppCompatActivity,
  intent : T,
) -> Unit {
  self.as_context_wrapper().send_sticky_broadcast(intent)
}

///|
/// Perform a `#sendBroadcast(Intent)` that is "sticky," meaning the Intent you are sending stays around after the broadcast is complete, so that others can quickly retrieve that data through
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyBroadcast(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] AppCompatActivity::send_sticky_broadcast_bundle(
  self : AppCompatActivity,
  intent : T0,
  options : T1?,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().send_sticky_broadcast_bundle(intent, options)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyOrderedBroadcast(android.content.Intent,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsBroadcastReceiver,
  T2 : @AndroidOs.IsHandler,
  T5 : @AndroidOs.IsBundle,
] AppCompatActivity::send_sticky_ordered_broadcast(
  self : AppCompatActivity,
  intent : T0,
  result_receiver : T1?,
  scheduler : T2?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T5?,
) -> Unit {
  self
  .as_context_wrapper()
  .send_sticky_ordered_broadcast(
    intent, result_receiver, scheduler, initial_code, initial_data, initial_extras,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#removeStickyBroadcast(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] AppCompatActivity::remove_sticky_broadcast(
  self : AppCompatActivity,
  intent : T,
) -> Unit {
  self.as_context_wrapper().remove_sticky_broadcast(intent)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyBroadcastAsUser(android.content.Intent,%20android.os.UserHandle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] AppCompatActivity::send_sticky_broadcast_as_user(
  self : AppCompatActivity,
  intent : T0,
  user : T1,
) -> Unit {
  self.as_context_wrapper().send_sticky_broadcast_as_user(intent, user)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyOrderedBroadcastAsUser(android.content.Intent,%20android.os.UserHandle,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidOs.IsUserHandle,
  T2 : @AndroidContent.IsBroadcastReceiver,
  T3 : @AndroidOs.IsHandler,
  T6 : @AndroidOs.IsBundle,
] AppCompatActivity::send_sticky_ordered_broadcast_as_user(
  self : AppCompatActivity,
  intent : T0,
  user : T1,
  result_receiver : T2?,
  scheduler : T3?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T6?,
) -> Unit {
  self
  .as_context_wrapper()
  .send_sticky_ordered_broadcast_as_user(
    intent, user, result_receiver, scheduler, initial_code, initial_data, initial_extras,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#removeStickyBroadcastAsUser(android.content.Intent,%20android.os.UserHandle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] AppCompatActivity::remove_sticky_broadcast_as_user(
  self : AppCompatActivity,
  intent : T0,
  user : T1,
) -> Unit {
  self.as_context_wrapper().remove_sticky_broadcast_as_user(intent, user)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerReceiver(android.content.BroadcastReceiver,%20android.content.IntentFilter)>
pub fn[
  T0 : @AndroidContent.IsBroadcastReceiver,
  T1 : @AndroidContent.IsIntentFilter,
] AppCompatActivity::register_receiver(
  self : AppCompatActivity,
  receiver : T0?,
  filter : T1,
) -> @AndroidContent.Intent? {
  self.as_context_wrapper().register_receiver(receiver, filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerReceiver(android.content.BroadcastReceiver,%20android.content.IntentFilter,%20int)>
pub fn[
  T0 : @AndroidContent.IsBroadcastReceiver,
  T1 : @AndroidContent.IsIntentFilter,
] AppCompatActivity::register_receiver_int(
  self : AppCompatActivity,
  receiver : T0?,
  filter : T1,
  flags : Int32,
) -> @AndroidContent.Intent? {
  self.as_context_wrapper().register_receiver_int(receiver, filter, flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerReceiver(android.content.BroadcastReceiver,%20android.content.IntentFilter,%20java.lang.String,%20android.os.Handler)>
pub fn[
  T0 : @AndroidContent.IsBroadcastReceiver,
  T1 : @AndroidContent.IsIntentFilter,
  T3 : @AndroidOs.IsHandler,
] AppCompatActivity::register_receiver_string_handler(
  self : AppCompatActivity,
  receiver : T0?,
  filter : T1,
  broadcast_permission : String?,
  scheduler : T3?,
) -> @AndroidContent.Intent? {
  self
  .as_context_wrapper()
  .register_receiver_string_handler(
    receiver, filter, broadcast_permission, scheduler,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerReceiver(android.content.BroadcastReceiver,%20android.content.IntentFilter,%20java.lang.String,%20android.os.Handler,%20int)>
pub fn[
  T0 : @AndroidContent.IsBroadcastReceiver,
  T1 : @AndroidContent.IsIntentFilter,
  T3 : @AndroidOs.IsHandler,
] AppCompatActivity::register_receiver_string_handler_int(
  self : AppCompatActivity,
  receiver : T0?,
  filter : T1,
  broadcast_permission : String?,
  scheduler : T3?,
  flags : Int32,
) -> @AndroidContent.Intent? {
  self
  .as_context_wrapper()
  .register_receiver_string_handler_int(
    receiver, filter, broadcast_permission, scheduler, flags,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#unregisterReceiver(android.content.BroadcastReceiver)>
pub fn[T : @AndroidContent.IsBroadcastReceiver] AppCompatActivity::unregister_receiver(
  self : AppCompatActivity,
  receiver : T,
) -> Unit {
  self.as_context_wrapper().unregister_receiver(receiver)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startService(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] AppCompatActivity::start_service(
  self : AppCompatActivity,
  service : T,
) -> @AndroidContent.ComponentName? {
  self.as_context_wrapper().start_service(service)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startForegroundService(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] AppCompatActivity::start_foreground_service(
  self : AppCompatActivity,
  service : T,
) -> @AndroidContent.ComponentName? {
  self.as_context_wrapper().start_foreground_service(service)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#stopService(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] AppCompatActivity::stop_service(
  self : AppCompatActivity,
  name : T,
) -> Bool {
  self.as_context_wrapper().stop_service(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindService(android.content.Intent,%20android.content.ServiceConnection,%20int)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidContent.IsServiceConnection] AppCompatActivity::bind_service(
  self : AppCompatActivity,
  service : T0,
  conn : T1,
  flags : Int32,
) -> Bool {
  self.as_context_wrapper().bind_service(service, conn, flags)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindService(android.content.Intent,%20android.content.ServiceConnection,%20android.content.Context.BindServiceFlags)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsServiceConnection,
  T2 : @AndroidContent.IsContext_BindServiceFlags,
] AppCompatActivity::bind_service_bind_service_flags(
  self : AppCompatActivity,
  service : T0,
  conn : T1,
  flags : T2,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .bind_service_bind_service_flags(service, conn, flags)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindService(android.content.Intent,%20int,%20java.util.concurrent.Executor,%20android.content.ServiceConnection)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : @AndroidContent.IsServiceConnection,
] AppCompatActivity::bind_service_int_executor_service_connection(
  self : AppCompatActivity,
  service : T0,
  flags : Int32,
  executor : T2,
  conn : T3,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .bind_service_int_executor_service_connection(service, flags, executor, conn)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindService(android.content.Intent,%20android.content.Context.BindServiceFlags,%20java.util.concurrent.Executor,%20android.content.ServiceConnection)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsContext_BindServiceFlags,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : @AndroidContent.IsServiceConnection,
] AppCompatActivity::bind_service_bind_service_flags_executor_service_connection(
  self : AppCompatActivity,
  service : T0,
  flags : T1,
  executor : T2,
  conn : T3,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .bind_service_bind_service_flags_executor_service_connection(
    service, flags, executor, conn,
  )
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindIsolatedService(android.content.Intent,%20int,%20java.lang.String,%20java.util.concurrent.Executor,%20android.content.ServiceConnection)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T3 : @JavaUtilConcurrent.IsExecutor,
  T4 : @AndroidContent.IsServiceConnection,
] AppCompatActivity::bind_isolated_service(
  self : AppCompatActivity,
  service : T0,
  flags : Int32,
  instance_name : String,
  executor : T3,
  conn : T4,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .bind_isolated_service(service, flags, instance_name, executor, conn)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindServiceAsUser(android.content.Intent,%20android.content.ServiceConnection,%20int,%20android.os.UserHandle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsServiceConnection,
  T3 : @AndroidOs.IsUserHandle,
] AppCompatActivity::bind_service_as_user(
  self : AppCompatActivity,
  service : T0,
  conn : T1,
  flags : Int32,
  user : T3,
) -> Bool raise @JniRuntime.JniError {
  self.as_context_wrapper().bind_service_as_user(service, conn, flags, user)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindServiceAsUser(android.content.Intent,%20android.content.ServiceConnection,%20android.content.Context.BindServiceFlags,%20android.os.UserHandle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsServiceConnection,
  T2 : @AndroidContent.IsContext_BindServiceFlags,
  T3 : @AndroidOs.IsUserHandle,
] AppCompatActivity::bind_service_as_user_bind_service_flags_user_handle(
  self : AppCompatActivity,
  service : T0,
  conn : T1,
  flags : T2,
  user : T3,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .bind_service_as_user_bind_service_flags_user_handle(
    service, conn, flags, user,
  )
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#updateServiceGroup(android.content.ServiceConnection,%20int,%20int)>
pub fn[T : @AndroidContent.IsServiceConnection] AppCompatActivity::update_service_group(
  self : AppCompatActivity,
  conn : T,
  group : Int32,
  importance : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().update_service_group(conn, group, importance)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#unbindService(android.content.ServiceConnection)>
pub fn[T : @AndroidContent.IsServiceConnection] AppCompatActivity::unbind_service(
  self : AppCompatActivity,
  conn : T,
) -> Unit {
  self.as_context_wrapper().unbind_service(conn)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startInstrumentation(android.content.ComponentName,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsComponentName, T2 : @AndroidOs.IsBundle] AppCompatActivity::start_instrumentation(
  self : AppCompatActivity,
  class_name : T0,
  profile_file : String?,
  arguments : T2?,
) -> Bool {
  self
  .as_context_wrapper()
  .start_instrumentation(class_name, profile_file, arguments)
}

///|
/// signature: (Ljava/lang/Class<*>;)Ljava/lang/String;
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getSystemServiceName(java.lang.Class)>
pub fn[T : @JavaLang.IsClass] AppCompatActivity::get_system_service_name(
  self : AppCompatActivity,
  service_class : T,
) -> String? {
  self.as_context_wrapper().get_system_service_name(service_class)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkPermission(java.lang.String,%20int,%20int)>
pub fn AppCompatActivity::check_permission(
  self : AppCompatActivity,
  permission : String,
  pid : Int32,
  uid : Int32,
) -> Int32 {
  self.as_context_wrapper().check_permission(permission, pid, uid)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingPermission(java.lang.String)>
pub fn AppCompatActivity::check_calling_permission(
  self : AppCompatActivity,
  permission : String,
) -> Int32 {
  self.as_context_wrapper().check_calling_permission(permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingOrSelfPermission(java.lang.String)>
pub fn AppCompatActivity::check_calling_or_self_permission(
  self : AppCompatActivity,
  permission : String,
) -> Int32 {
  self.as_context_wrapper().check_calling_or_self_permission(permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkSelfPermission(java.lang.String)>
pub fn AppCompatActivity::check_self_permission(
  self : AppCompatActivity,
  permission : String,
) -> Int32 {
  self.as_context_wrapper().check_self_permission(permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforcePermission(java.lang.String,%20int,%20int,%20java.lang.String)>
pub fn AppCompatActivity::enforce_permission(
  self : AppCompatActivity,
  permission : String,
  pid : Int32,
  uid : Int32,
  message : String?,
) -> Unit {
  self.as_context_wrapper().enforce_permission(permission, pid, uid, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingPermission(java.lang.String,%20java.lang.String)>
pub fn AppCompatActivity::enforce_calling_permission(
  self : AppCompatActivity,
  permission : String,
  message : String?,
) -> Unit {
  self.as_context_wrapper().enforce_calling_permission(permission, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingOrSelfPermission(java.lang.String,%20java.lang.String)>
pub fn AppCompatActivity::enforce_calling_or_self_permission(
  self : AppCompatActivity,
  permission : String,
  message : String?,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_calling_or_self_permission(permission, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#grantUriPermission(java.lang.String,%20android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] AppCompatActivity::grant_uri_permission(
  self : AppCompatActivity,
  to_package : String,
  uri : T,
  mode_flags : Int32,
) -> Unit {
  self.as_context_wrapper().grant_uri_permission(to_package, uri, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#revokeUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] AppCompatActivity::revoke_uri_permission(
  self : AppCompatActivity,
  uri : T,
  mode_flags : Int32,
) -> Unit {
  self.as_context_wrapper().revoke_uri_permission(uri, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#revokeUriPermission(java.lang.String,%20android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] AppCompatActivity::revoke_uri_permission_string_uri_int(
  self : AppCompatActivity,
  target_package : String,
  uri : T,
  mode_flags : Int32,
) -> Unit {
  self
  .as_context_wrapper()
  .revoke_uri_permission_string_uri_int(target_package, uri, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkUriPermission(android.net.Uri,%20int,%20int,%20int)>
pub fn[T : @AndroidNet.IsUri] AppCompatActivity::check_uri_permission(
  self : AppCompatActivity,
  uri : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> Int32 {
  self.as_context_wrapper().check_uri_permission(uri, pid, uid, mode_flags)
}

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkContentUriPermissionFull(android.net.Uri,%20int,%20int,%20int)>
pub fn[T : @AndroidNet.IsUri] AppCompatActivity::check_content_uri_permission_full(
  self : AppCompatActivity,
  uri : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .check_content_uri_permission_full(uri, pid, uid, mode_flags)
}

///|
/// signature: (Ljava/util/List<Landroid/net/Uri;>;III)[I
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkUriPermissions(java.util.List,%20int,%20int,%20int)>
pub fn[T : @JavaUtil.IsList] AppCompatActivity::check_uri_permissions(
  self : AppCompatActivity,
  uris : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_context_wrapper().check_uri_permissions(uris, pid, uid, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] AppCompatActivity::check_calling_uri_permission(
  self : AppCompatActivity,
  uri : T,
  mode_flags : Int32,
) -> Int32 {
  self.as_context_wrapper().check_calling_uri_permission(uri, mode_flags)
}

///|
/// signature: (Ljava/util/List<Landroid/net/Uri;>;I)[I
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingUriPermissions(java.util.List,%20int)>
pub fn[T : @JavaUtil.IsList] AppCompatActivity::check_calling_uri_permissions(
  self : AppCompatActivity,
  uris : T,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_context_wrapper().check_calling_uri_permissions(uris, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingOrSelfUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] AppCompatActivity::check_calling_or_self_uri_permission(
  self : AppCompatActivity,
  uri : T,
  mode_flags : Int32,
) -> Int32 {
  self
  .as_context_wrapper()
  .check_calling_or_self_uri_permission(uri, mode_flags)
}

///|
/// signature: (Ljava/util/List<Landroid/net/Uri;>;I)[I
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingOrSelfUriPermissions(java.util.List,%20int)>
pub fn[T : @JavaUtil.IsList] AppCompatActivity::check_calling_or_self_uri_permissions(
  self : AppCompatActivity,
  uris : T,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .check_calling_or_self_uri_permissions(uris, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkUriPermission(android.net.Uri,%20java.lang.String,%20java.lang.String,%20int,%20int,%20int)>
pub fn[T : @AndroidNet.IsUri] AppCompatActivity::check_uri_permission_string_string_int_int_int(
  self : AppCompatActivity,
  uri : T?,
  read_permission : String?,
  write_permission : String?,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> Int32 {
  self
  .as_context_wrapper()
  .check_uri_permission_string_string_int_int_int(
    uri, read_permission, write_permission, pid, uid, mode_flags,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceUriPermission(android.net.Uri,%20int,%20int,%20int,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] AppCompatActivity::enforce_uri_permission(
  self : AppCompatActivity,
  uri : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
  message : String,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_uri_permission(uri, pid, uid, mode_flags, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingUriPermission(android.net.Uri,%20int,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] AppCompatActivity::enforce_calling_uri_permission(
  self : AppCompatActivity,
  uri : T,
  mode_flags : Int32,
  message : String,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_calling_uri_permission(uri, mode_flags, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingOrSelfUriPermission(android.net.Uri,%20int,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] AppCompatActivity::enforce_calling_or_self_uri_permission(
  self : AppCompatActivity,
  uri : T,
  mode_flags : Int32,
  message : String,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_calling_or_self_uri_permission(uri, mode_flags, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceUriPermission(android.net.Uri,%20java.lang.String,%20java.lang.String,%20int,%20int,%20int,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] AppCompatActivity::enforce_uri_permission_string_string_int_int_int_string(
  self : AppCompatActivity,
  uri : T?,
  read_permission : String?,
  write_permission : String?,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
  message : String?,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_uri_permission_string_string_int_int_int_string(
    uri, read_permission, write_permission, pid, uid, mode_flags, message,
  )
}

///|
/// signature: (Ljava/util/Collection<Ljava/lang/String;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#revokeSelfPermissionsOnKill(java.util.Collection)>
pub fn[T : @JavaUtil.IsCollection] AppCompatActivity::revoke_self_permissions_on_kill(
  self : AppCompatActivity,
  permissions : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().revoke_self_permissions_on_kill(permissions)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createPackageContext(java.lang.String,%20int)>
pub fn AppCompatActivity::create_package_context(
  self : AppCompatActivity,
  package_name : String,
  flags : Int32,
) -> @AndroidContent.Context? raise @JniRuntime.JniError {
  self.as_context_wrapper().create_package_context(package_name, flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createContextForSplit(java.lang.String)>
pub fn AppCompatActivity::create_context_for_split(
  self : AppCompatActivity,
  split_name : String,
) -> @AndroidContent.Context? raise @JniRuntime.JniError {
  self.as_context_wrapper().create_context_for_split(split_name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createConfigurationContext(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] AppCompatActivity::create_configuration_context(
  self : AppCompatActivity,
  override_configuration : T,
) -> @AndroidContent.Context? {
  self.as_context_wrapper().create_configuration_context(override_configuration)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createDeviceContext(int)>
pub fn AppCompatActivity::create_device_context(
  self : AppCompatActivity,
  device_id : Int32,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_device_context(device_id)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createWindowContext(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] AppCompatActivity::create_window_context(
  self : AppCompatActivity,
  type_ : Int32,
  options : T?,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_window_context(type_, options)
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createContext(android.content.ContextParams)>
pub fn[T : @AndroidContent.IsContextParams] AppCompatActivity::create_context(
  self : AppCompatActivity,
  context_params : T,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_context(context_params)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createAttributionContext(java.lang.String)>
pub fn AppCompatActivity::create_attribution_context(
  self : AppCompatActivity,
  attribution_tag : String?,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_attribution_context(attribution_tag)
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getAttributionSource()>
pub fn AppCompatActivity::attribution_source(
  self : AppCompatActivity,
) -> @AndroidContent.AttributionSource raise @JniRuntime.JniError {
  self.as_context_wrapper().attribution_source()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#isRestricted()>
pub fn AppCompatActivity::is_restricted(self : AppCompatActivity) -> Bool {
  self.as_context_wrapper().is_restricted()
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDeviceId()>
pub fn AppCompatActivity::device_id(
  self : AppCompatActivity,
) -> Int32 raise @JniRuntime.JniError {
  self.as_context_wrapper().device_id()
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerDeviceIdChangeListener(java.util.concurrent.Executor,%20java.util.function.IntConsumer)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : @JavaUtilFunction.IsIntConsumer,
] AppCompatActivity::register_device_id_change_listener(
  self : AppCompatActivity,
  executor : T0,
  listener : T1,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .register_device_id_change_listener(executor, listener)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#unregisterDeviceIdChangeListener(java.util.function.IntConsumer)>
pub fn[T : @JavaUtilFunction.IsIntConsumer] AppCompatActivity::unregister_device_id_change_listener(
  self : AppCompatActivity,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().unregister_device_id_change_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createDeviceProtectedStorageContext()>
pub fn AppCompatActivity::create_device_protected_storage_context(
  self : AppCompatActivity,
) -> @AndroidContent.Context? {
  self.as_context_wrapper().create_device_protected_storage_context()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#isDeviceProtectedStorage()>
pub fn AppCompatActivity::is_device_protected_storage(
  self : AppCompatActivity,
) -> Bool {
  self.as_context_wrapper().is_device_protected_storage()
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#isUiContext()>
pub fn AppCompatActivity::is_ui_context(
  self : AppCompatActivity,
) -> Bool raise @JniRuntime.JniError {
  self.as_context_wrapper().is_ui_context()
}

///|
/// Return a localized, styled CharSequence from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/android/content/Context#getText(int)>
pub fn AppCompatActivity::get_text(
  self : AppCompatActivity,
  res_id : Int32,
) -> @JavaLang.CharSequence {
  self.as_context().get_text(res_id)
}

///|
/// Returns a localized string from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/android/content/Context#getString(int)>
pub fn AppCompatActivity::get_string(
  self : AppCompatActivity,
  res_id : Int32,
) -> String {
  self.as_context().get_string(res_id)
}

///|
/// Returns a localized formatted string from the application's package's default string table, substituting the format arguments as defined in `java.util.Formatter` and `java.lang.String#format`.
/// Docs: <https://developer.android.com/reference/android/content/Context#getString(int,%20java.lang.Object[])>
pub fn AppCompatActivity::get_string_array_object(
  self : AppCompatActivity,
  res_id : Int32,
  format_args : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> String {
  self.as_context().get_string_array_object(res_id, format_args)
}

///|
/// Returns a color associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getColor(int)>
pub fn AppCompatActivity::get_color(
  self : AppCompatActivity,
  id : Int32,
) -> Int32 {
  self.as_context().get_color(id)
}

///|
/// Returns a drawable object associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getDrawable(int)>
pub fn AppCompatActivity::get_drawable(
  self : AppCompatActivity,
  id : Int32,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_context().get_drawable(id)
}

///|
/// Returns a color state list associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getColorStateList(int)>
pub fn AppCompatActivity::get_color_state_list(
  self : AppCompatActivity,
  id : Int32,
) -> @AndroidContentRes.ColorStateList {
  self.as_context().get_color_state_list(id)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(int[])>
pub fn AppCompatActivity::obtain_styled_attributes(
  self : AppCompatActivity,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  self.as_context().obtain_styled_attributes(attrs)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(int,%20int[])>
pub fn AppCompatActivity::obtain_styled_attributes_int_array_int(
  self : AppCompatActivity,
  resid : Int32,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  self.as_context().obtain_styled_attributes_int_array_int(resid, attrs)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(android.util.AttributeSet,%20int[])>
pub fn[T : @AndroidUtil.IsAttributeSet] AppCompatActivity::obtain_styled_attributes_attribute_set_array_int(
  self : AppCompatActivity,
  set : T?,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  self.as_context().obtain_styled_attributes_attribute_set_array_int(set, attrs)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(android.util.AttributeSet,%20int[],%20int,%20int)>
pub fn[T : @AndroidUtil.IsAttributeSet] AppCompatActivity::obtain_styled_attributes_attribute_set_array_int_int_int(
  self : AppCompatActivity,
  set : T?,
  attrs : @JniRuntime.JIntArray,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> @AndroidContentRes.TypedArray {
  self
  .as_context()
  .obtain_styled_attributes_attribute_set_array_int_int_int(
    set, attrs, def_style_attr, def_style_res,
  )
}

///|
/// Broadcast the given intent to all interested BroadcastReceivers, allowing an array of required permissions to be enforced.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#sendBroadcastWithMultiplePermissions(android.content.Intent,%20java.lang.String[])>
pub fn[T : @AndroidContent.IsIntent] AppCompatActivity::send_broadcast_with_multiple_permissions(
  self : AppCompatActivity,
  intent : T,
  receiver_permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context()
  .send_broadcast_with_multiple_permissions(intent, receiver_permissions)
}

///|
/// See `#bindIsolatedService(Intent, int, String, Executor,ServiceConnection)` Call `BindServiceFlags#of(long)` to obtain a BindServiceFlags object.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#bindIsolatedService(android.content.Intent,%20android.content.Context.BindServiceFlags,%20java.lang.String,%20java.util.concurrent.Executor,%20android.content.ServiceConnection)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsContext_BindServiceFlags,
  T3 : @JavaUtilConcurrent.IsExecutor,
  T4 : @AndroidContent.IsServiceConnection,
] AppCompatActivity::bind_isolated_service_bind_service_flags_string_executor_service_connection(
  self : AppCompatActivity,
  service : T0,
  flags : T1,
  instance_name : String,
  executor : T3,
  conn : T4,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context()
  .bind_isolated_service_bind_service_flags_string_executor_service_connection(
    service, flags, instance_name, executor, conn,
  )
}

///|
/// Return the handle to a system-level service by class.
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/Class<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/android/content/Context#getSystemService(java.lang.Class)>
pub fn[T : @JniRuntime.JavaObject] AppCompatActivity::get_system_service_class(
  self : AppCompatActivity,
  service_class : @JavaLang.Class[T],
) -> T? {
  self.as_context().get_system_service_class(service_class)
}

///|
/// Triggers the asynchronous revocation of a runtime permission.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#revokeSelfPermissionOnKill(java.lang.String)>
pub fn AppCompatActivity::revoke_self_permission_on_kill(
  self : AppCompatActivity,
  perm_name : String,
) -> Unit raise @JniRuntime.JniError {
  self.as_context().revoke_self_permission_on_kill(perm_name)
}

///|
/// MoonBit side of `mbt.sub.androidx.appcompat.app.AppCompatActivity`, a generated Java subclass of this type.
/// Each method gets the Java object first. A `raise` becomes a
/// `RuntimeException` in Java. Methods marked `= _` default to nothing (when
/// void auto-super runs first) or call `super_<method>`.
pub(open) trait AppCompatActivityImpl {
  fn on_configuration_changed(
    Self,
    AppCompatActivity,
    @AndroidContentRes.Configuration?,
  ) -> Unit raise = _
  fn on_start(Self, AppCompatActivity) -> Unit raise = _
  fn on_stop(Self, AppCompatActivity) -> Unit raise = _
  fn on_destroy(Self, AppCompatActivity) -> Unit raise = _
  fn on_activity_result_ret_void(
    Self,
    AppCompatActivity,
    Int32,
    Int32,
    @AndroidContent.Intent?,
  ) -> Unit raise = _
  fn on_create_ret_void(Self, AppCompatActivity, @AndroidOs.Bundle?) -> Unit raise = _
  fn on_pause(Self, AppCompatActivity) -> Unit raise = _
  fn on_resume(Self, AppCompatActivity) -> Unit raise = _
  fn on_request_permissions_result_ret_void(
    Self,
    AppCompatActivity,
    Int32,
    @JniRuntime.JObjectArray[@JavaLang.JString]?,
    @JniRuntime.JIntArray?,
  ) -> Unit raise = _
  fn on_save_instance_state_ret_void(Self, AppCompatActivity, @AndroidOs.Bundle) -> Unit raise = _
  fn on_new_intent_ret_void(Self, AppCompatActivity, @AndroidContent.Intent) -> Unit raise = _
  fn on_create(
    Self,
    AppCompatActivity,
    @AndroidOs.Bundle?,
    @AndroidOs.PersistableBundle?,
  ) -> Unit raise = _
  fn on_save_instance_state(
    Self,
    AppCompatActivity,
    @AndroidOs.Bundle,
    @AndroidOs.PersistableBundle,
  ) -> Unit raise = _
}

///|
let m_app_compat_activity_super_on_configuration_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"onConfigurationChanged", b"(Landroid/content/res/Configuration;)V",
  false,
)

///|
/// Calls `super.onConfigurationChanged` non-virtually on `androidx.appcompat.app.AppCompatActivity`.
pub fn AppCompatActivity::super_on_configuration_changed(
  self : AppCompatActivity,
  a0 : @AndroidContentRes.Configuration?,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(b"androidx/appcompat/app/AppCompatActivity") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_app_compat_activity_super_on_configuration_changed.borrow_args(1)
  let held0 = match a0 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(0, held0)
  m_app_compat_activity_super_on_configuration_changed.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  m_app_compat_activity_super_on_configuration_changed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

///|
let m_app_compat_activity_super_on_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"onStart", b"()V", false,
)

///|
/// Calls `super.onStart` non-virtually on `androidx.appcompat.app.AppCompatActivity`.
pub fn AppCompatActivity::super_on_start(
  self : AppCompatActivity,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(b"androidx/appcompat/app/AppCompatActivity") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = @JniRuntime.Args::make(0)
  m_app_compat_activity_super_on_start.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  @JniRuntime.check_jni()
}

///|
let m_app_compat_activity_super_on_stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"onStop", b"()V", false,
)

///|
/// Calls `super.onStop` non-virtually on `androidx.appcompat.app.AppCompatActivity`.
pub fn AppCompatActivity::super_on_stop(
  self : AppCompatActivity,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(b"androidx/appcompat/app/AppCompatActivity") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = @JniRuntime.Args::make(0)
  m_app_compat_activity_super_on_stop.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  @JniRuntime.check_jni()
}

///|
let m_app_compat_activity_super_on_destroy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"onDestroy", b"()V", false,
)

///|
/// Calls `super.onDestroy` non-virtually on `androidx.appcompat.app.AppCompatActivity`.
pub fn AppCompatActivity::super_on_destroy(
  self : AppCompatActivity,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(b"androidx/appcompat/app/AppCompatActivity") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = @JniRuntime.Args::make(0)
  m_app_compat_activity_super_on_destroy.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  @JniRuntime.check_jni()
}

///|
let m_app_compat_activity_super_on_activity_result_ret_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"onActivityResult", b"(IILandroid/content/Intent;)V",
  false,
)

///|
/// Calls `super.onActivityResult` non-virtually on `androidx.appcompat.app.AppCompatActivity`.
pub fn AppCompatActivity::super_on_activity_result_ret_void(
  self : AppCompatActivity,
  a0 : Int32,
  a1 : Int32,
  a2 : @AndroidContent.Intent?,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(b"androidx/appcompat/app/AppCompatActivity") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_app_compat_activity_super_on_activity_result_ret_void.borrow_args(
    3,
  )
  args.set_i32(0, a0)
  args.set_i32(1, a1)
  let held2 = match a2 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(2, held2)
  m_app_compat_activity_super_on_activity_result_ret_void.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  m_app_compat_activity_super_on_activity_result_ret_void.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
let m_app_compat_activity_super_on_create_ret_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"onCreate", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Calls `super.onCreate` non-virtually on `androidx.appcompat.app.AppCompatActivity`.
pub fn AppCompatActivity::super_on_create_ret_void(
  self : AppCompatActivity,
  a0 : @AndroidOs.Bundle?,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(b"androidx/appcompat/app/AppCompatActivity") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_app_compat_activity_super_on_create_ret_void.borrow_args(1)
  let held0 = match a0 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(0, held0)
  m_app_compat_activity_super_on_create_ret_void.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  m_app_compat_activity_super_on_create_ret_void.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

///|
let m_app_compat_activity_super_on_pause : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"onPause", b"()V", false,
)

///|
/// Calls `super.onPause` non-virtually on `androidx.appcompat.app.AppCompatActivity`.
pub fn AppCompatActivity::super_on_pause(
  self : AppCompatActivity,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(b"androidx/appcompat/app/AppCompatActivity") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = @JniRuntime.Args::make(0)
  m_app_compat_activity_super_on_pause.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  @JniRuntime.check_jni()
}

///|
let m_app_compat_activity_super_on_resume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"onResume", b"()V", false,
)

///|
/// Calls `super.onResume` non-virtually on `androidx.appcompat.app.AppCompatActivity`.
pub fn AppCompatActivity::super_on_resume(
  self : AppCompatActivity,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(b"androidx/appcompat/app/AppCompatActivity") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = @JniRuntime.Args::make(0)
  m_app_compat_activity_super_on_resume.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  @JniRuntime.check_jni()
}

///|
let m_app_compat_activity_super_on_request_permissions_result_ret_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"onRequestPermissionsResult", b"(I[Ljava/lang/String;[I)V",
  false,
)

///|
/// Calls `super.onRequestPermissionsResult` non-virtually on `androidx.appcompat.app.AppCompatActivity`.
pub fn AppCompatActivity::super_on_request_permissions_result_ret_void(
  self : AppCompatActivity,
  a0 : Int32,
  a1 : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  a2 : @JniRuntime.JIntArray?,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(b"androidx/appcompat/app/AppCompatActivity") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_app_compat_activity_super_on_request_permissions_result_ret_void.borrow_args(
    3,
  )
  args.set_i32(0, a0)
  let held1 = match a1 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match a2 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(2, held2)
  m_app_compat_activity_super_on_request_permissions_result_ret_void.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  m_app_compat_activity_super_on_request_permissions_result_ret_void.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
let m_app_compat_activity_super_on_save_instance_state_ret_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"onSaveInstanceState", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Calls `super.onSaveInstanceState` non-virtually on `androidx.appcompat.app.AppCompatActivity`.
pub fn AppCompatActivity::super_on_save_instance_state_ret_void(
  self : AppCompatActivity,
  a0 : @AndroidOs.Bundle,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(b"androidx/appcompat/app/AppCompatActivity") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_app_compat_activity_super_on_save_instance_state_ret_void.borrow_args(
    1,
  )
  let held0 = a0.as_jobject()
  args.set_obj(0, held0)
  m_app_compat_activity_super_on_save_instance_state_ret_void.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  m_app_compat_activity_super_on_save_instance_state_ret_void.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

///|
let m_app_compat_activity_super_on_new_intent_ret_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"onNewIntent", b"(Landroid/content/Intent;)V",
  false,
)

///|
/// Calls `super.onNewIntent` non-virtually on `androidx.appcompat.app.AppCompatActivity`.
pub fn AppCompatActivity::super_on_new_intent_ret_void(
  self : AppCompatActivity,
  a0 : @AndroidContent.Intent,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(b"androidx/appcompat/app/AppCompatActivity") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_app_compat_activity_super_on_new_intent_ret_void.borrow_args(1)
  let held0 = a0.as_jobject()
  args.set_obj(0, held0)
  m_app_compat_activity_super_on_new_intent_ret_void.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  m_app_compat_activity_super_on_new_intent_ret_void.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

///|
let m_app_compat_activity_super_on_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"onCreate", b"(Landroid/os/Bundle;Landroid/os/PersistableBundle;)V",
  false,
)

///|
/// Calls `super.onCreate` non-virtually on `androidx.appcompat.app.AppCompatActivity`.
pub fn AppCompatActivity::super_on_create(
  self : AppCompatActivity,
  a0 : @AndroidOs.Bundle?,
  a1 : @AndroidOs.PersistableBundle?,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(b"androidx/appcompat/app/AppCompatActivity") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_app_compat_activity_super_on_create.borrow_args(2)
  let held0 = match a0 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match a1 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(1, held1)
  m_app_compat_activity_super_on_create.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  m_app_compat_activity_super_on_create.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

///|
let m_app_compat_activity_super_on_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatActivity", b"onSaveInstanceState", b"(Landroid/os/Bundle;Landroid/os/PersistableBundle;)V",
  false,
)

///|
/// Calls `super.onSaveInstanceState` non-virtually on `androidx.appcompat.app.AppCompatActivity`.
pub fn AppCompatActivity::super_on_save_instance_state(
  self : AppCompatActivity,
  a0 : @AndroidOs.Bundle,
  a1 : @AndroidOs.PersistableBundle,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(b"androidx/appcompat/app/AppCompatActivity") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_app_compat_activity_super_on_save_instance_state.borrow_args(2)
  let held0 = a0.as_jobject()
  args.set_obj(0, held0)
  let held1 = a1.as_jobject()
  args.set_obj(1, held1)
  m_app_compat_activity_super_on_save_instance_state.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  m_app_compat_activity_super_on_save_instance_state.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

///|
/// Java already ran `super.onConfigurationChanged`.
impl AppCompatActivityImpl with fn on_configuration_changed(_self, _host, _a0) {
  ()
}

///|
/// Java already ran `super.onStart`.
impl AppCompatActivityImpl with fn on_start(_self, _host) {
  ()
}

///|
/// Java already ran `super.onStop`.
impl AppCompatActivityImpl with fn on_stop(_self, _host) {
  ()
}

///|
/// Java already ran `super.onDestroy`.
impl AppCompatActivityImpl with fn on_destroy(_self, _host) {
  ()
}

///|
/// Java already ran `super.onActivityResult`.
impl AppCompatActivityImpl with fn on_activity_result_ret_void(
  _self,
  _host,
  _a0,
  _a1,
  _a2,
) {
  ()
}

///|
/// Java already ran `super.onCreate`.
impl AppCompatActivityImpl with fn on_create_ret_void(_self, _host, _a0) {
  ()
}

///|
/// Java already ran `super.onPause`.
impl AppCompatActivityImpl with fn on_pause(_self, _host) {
  ()
}

///|
/// Java already ran `super.onResume`.
impl AppCompatActivityImpl with fn on_resume(_self, _host) {
  ()
}

///|
/// Java already ran `super.onRequestPermissionsResult`.
impl AppCompatActivityImpl with fn on_request_permissions_result_ret_void(
  _self,
  _host,
  _a0,
  _a1,
  _a2,
) {
  ()
}

///|
/// Java already ran `super.onSaveInstanceState`.
impl AppCompatActivityImpl with fn on_save_instance_state_ret_void(
  _self,
  _host,
  _a0,
) {
  ()
}

///|
/// Java already ran `super.onNewIntent`.
impl AppCompatActivityImpl with fn on_new_intent_ret_void(_self, _host, _a0) {
  ()
}

///|
/// Java already ran `super.onCreate`.
impl AppCompatActivityImpl with fn on_create(_self, _host, _a0, _a1) {
  ()
}

///|
/// Java already ran `super.onSaveInstanceState`.
impl AppCompatActivityImpl with fn on_save_instance_state(
  _self,
  _host,
  _a0,
  _a1,
) {
  ()
}

///|
fn dispatch_app_compat_activity_impl(
  target : &AppCompatActivityImpl,
  obj : @JniRuntime.JObject,
  key : String,
  args : Array[@JniRuntime.JObject?],
) -> @JniRuntime.JObject? raise {
  ignore(args)
  let host : AppCompatActivity = AppCompatActivity::from_jobject(obj)
  match key {
    "on_configuration_changed" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(@AndroidContentRes.Configuration::from_jobject(obj))
      }
      target.on_configuration_changed(host, a0)
      None
    }
    "on_start" => {
      target.on_start(host)
      None
    }
    "on_stop" => {
      target.on_stop(host)
      None
    }
    "on_destroy" => {
      target.on_destroy(host)
      None
    }
    "on_activity_result_ret_void" => {
      let a0 = @JniRuntime.unbox_int(args[1])
      let a1 = @JniRuntime.unbox_int(args[2])
      let a2 = match args[3] {
        None => None
        Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
      }
      target.on_activity_result_ret_void(host, a0, a1, a2)
      None
    }
    "on_create_ret_void" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
      }
      target.on_create_ret_void(host, a0)
      None
    }
    "on_pause" => {
      target.on_pause(host)
      None
    }
    "on_resume" => {
      target.on_resume(host)
      None
    }
    "on_request_permissions_result_ret_void" => {
      let a0 = @JniRuntime.unbox_int(args[1])
      let a1 = match args[2] {
        None => None
        Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
      }
      let a2 = match args[3] {
        None => None
        Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
      }
      target.on_request_permissions_result_ret_void(host, a0, a1, a2)
      None
    }
    "on_save_instance_state_ret_void" => {
      let a0 = match args[1] {
        None => {
          @JniRuntime.abort_null()
          @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
      }
      target.on_save_instance_state_ret_void(host, a0)
      None
    }
    "on_new_intent_ret_void" => {
      let a0 = match args[1] {
        None => {
          @JniRuntime.abort_null()
          @AndroidContent.Intent::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => @AndroidContent.Intent::from_jobject(obj)
      }
      target.on_new_intent_ret_void(host, a0)
      None
    }
    "on_create" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
      }
      let a1 = match args[2] {
        None => None
        Some(obj) => Some(@AndroidOs.PersistableBundle::from_jobject(obj))
      }
      target.on_create(host, a0, a1)
      None
    }
    "on_save_instance_state" => {
      let a0 = match args[1] {
        None => {
          @JniRuntime.abort_null()
          @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
      }
      let a1 = match args[2] {
        None => {
          @JniRuntime.abort_null()
          @AndroidOs.PersistableBundle::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => @AndroidOs.PersistableBundle::from_jobject(obj)
      }
      target.on_save_instance_state(host, a0, a1)
      None
    }
    _ => None
  }
}

///|
fn dispatch_app_compat_activity_impl_fast(
  target : &AppCompatActivityImpl,
  obj : @JniRuntime.JObject,
  key : String,
  obj0 : @JniRuntime.JObject?,
  a0 : Int32,
  a1 : Int32,
  a2 : Int32,
  a3 : Int32,
  a4 : Int32,
) -> Int32 raise {
  ignore(obj0)
  ignore(a0)
  ignore(a1)
  ignore(a2)
  ignore(a3)
  ignore(a4)
  let host : AppCompatActivity = AppCompatActivity::from_jobject(obj)
  match key {
    "on_configuration_changed" => {
      let arg0 = match obj0 {
        None => None
        Some(obj) => Some(@AndroidContentRes.Configuration::from_jobject(obj))
      }
      target.on_configuration_changed(host, arg0)
      0
    }
    "on_start" => {
      target.on_start(host)
      0
    }
    "on_stop" => {
      target.on_stop(host)
      0
    }
    "on_destroy" => {
      target.on_destroy(host)
      0
    }
    "on_create_ret_void" => {
      let arg0 = match obj0 {
        None => None
        Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
      }
      target.on_create_ret_void(host, arg0)
      0
    }
    "on_pause" => {
      target.on_pause(host)
      0
    }
    "on_resume" => {
      target.on_resume(host)
      0
    }
    "on_save_instance_state_ret_void" => {
      let arg0 = match obj0 {
        None => {
          @JniRuntime.abort_null()
          @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
      }
      target.on_save_instance_state_ret_void(host, arg0)
      0
    }
    "on_new_intent_ret_void" => {
      let arg0 = match obj0 {
        None => {
          @JniRuntime.abort_null()
          @AndroidContent.Intent::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => @AndroidContent.Intent::from_jobject(obj)
      }
      target.on_new_intent_ret_void(host, arg0)
      0
    }
    _ => 0
  }
}

///|
let m_app_compat_activity_impl_new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"mbt/sub/androidx/appcompat/app/AppCompatActivity", b"<init>", b"(J)V", false,
)

///|
/// A new `mbt.sub.androidx.appcompat.app.AppCompatActivity` whose overridden methods call `target`.
/// The Java object owns `target`: it is released after the object is
/// collected. Keep a `JWeak`, not the object itself, inside `target`.
pub fn AppCompatActivity::from_impl(
  target : &AppCompatActivityImpl,
) -> AppCompatActivity raise @JniRuntime.JniError {
  let handle = @JniRuntime.pin_override_fast(
    (obj, key, args) => {
      dispatch_app_compat_activity_impl(target, obj, key, args)
    },
    (obj, key, obj0, a0, a1, a2, a3, a4) => {
      dispatch_app_compat_activity_impl_fast(
        target, obj, key, obj0, a0, a1, a2, a3, a4,
      )
    },
  )
  let args = @JniRuntime.Args::make(1)
  args.set_i64(0, handle)
  let made = m_app_compat_activity_impl_new.invoke_new(args)
  match made {
    Some(obj) => AppCompatActivity::from_jobject(obj)
    None => {
      @JniRuntime.drop_override(handle)
      @JniRuntime.check_jni()
      raise @JniRuntime.JniError::Missing
    }
  }
}

///|
let m_app_compat_activity_impl_new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"mbt/sub/androidx/appcompat/app/AppCompatActivity", b"<init>", b"(JI)V", false,
)

///|
/// A new `mbt.sub.androidx.appcompat.app.AppCompatActivity` whose overridden methods call `target`.
/// The Java object owns `target`: it is released after the object is
/// collected. Keep a `JWeak`, not the object itself, inside `target`.
pub fn AppCompatActivity::from_impl_int(
  target : &AppCompatActivityImpl,
  content_layout_id : Int32,
) -> AppCompatActivity raise @JniRuntime.JniError {
  let handle = @JniRuntime.pin_override_fast(
    (obj, key, args) => {
      dispatch_app_compat_activity_impl(target, obj, key, args)
    },
    (obj, key, obj0, a0, a1, a2, a3, a4) => {
      dispatch_app_compat_activity_impl_fast(
        target, obj, key, obj0, a0, a1, a2, a3, a4,
      )
    },
  )
  let args = @JniRuntime.Args::make(2)
  args.set_i64(0, handle)
  args.set_i32(1, content_layout_id)
  let made = m_app_compat_activity_impl_new_int.invoke_new(args)
  match made {
    Some(obj) => AppCompatActivity::from_jobject(obj)
    None => {
      @JniRuntime.drop_override(handle)
      @JniRuntime.check_jni()
      raise @JniRuntime.JniError::Missing
    }
  }
}

///|
/// Java code that creates `mbt.sub.androidx.appcompat.app.AppCompatActivity` itself (WorkManager, FragmentManager,
/// a manifest entry) gets its MoonBit side from `make`. One factory per class:
/// raises `JniError` (`IllegalStateException`) when one is registered already;
/// use `AppCompatActivity::replace_impl_factory` to swap it.
pub fn AppCompatActivity::register_impl_factory(
  make : (AppCompatActivity) -> &AppCompatActivityImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.register_override_factory(
    "mbt/sub/androidx/appcompat/app/AppCompatActivity",
    obj => {
      let target = make(AppCompatActivity::from_jobject(obj))
      @JniRuntime.pin_override_fast(
        (stub, key, args) => {
          dispatch_app_compat_activity_impl(target, stub, key, args)
        },
        (stub, key, obj0, a0, a1, a2, a3, a4) => {
          dispatch_app_compat_activity_impl_fast(
            target, stub, key, obj0, a0, a1, a2, a3, a4,
          )
        },
      )
    },
  )
}

///|
/// Installs `make` as the factory of `mbt.sub.androidx.appcompat.app.AppCompatActivity`, replacing an earlier one
/// (or registering the first). A Java constructor already running the old
/// factory finishes with it; the old factory is released after.
pub fn AppCompatActivity::replace_impl_factory(
  make : (AppCompatActivity) -> &AppCompatActivityImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.replace_override_factory(
    "mbt/sub/androidx/appcompat/app/AppCompatActivity",
    obj => {
      let target = make(AppCompatActivity::from_jobject(obj))
      @JniRuntime.pin_override_fast(
        (stub, key, args) => {
          dispatch_app_compat_activity_impl(target, stub, key, args)
        },
        (stub, key, obj0, a0, a1, a2, a3, a4) => {
          dispatch_app_compat_activity_impl_fast(
            target, stub, key, obj0, a0, a1, a2, a3, a4,
          )
        },
      )
    },
  )
}

///|
/// `mbt.sub.androidx.appcompat.app.AppCompatActivity`, for `Class` arguments and manifests.
pub fn AppCompatActivity::impl_class_name() -> String {
  "mbt.sub.androidx.appcompat.app.AppCompatActivity"
}
