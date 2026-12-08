///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity>
/// java: androidx.activity.ComponentActivity
pub struct ComponentActivity(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComponentActivity with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComponentActivity with fn from_jobject(obj) {
  ComponentActivity(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComponentActivity with fn static_class_name() {
  Some(b"androidx/activity/ComponentActivity")
}

///|
pub impl Eq for ComponentActivity with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComponentActivity with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComponentActivity with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComponentActivity with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComponentActivity with Eq::{equal, not_equal}

///|
pub extend ComponentActivity with Hash::{hash_combine, hash}

///|
pub extend ComponentActivity with Show::{output, to_string}

///|
pub impl @debug.Debug for ComponentActivity with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComponentActivity",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComponentActivity with @debug.Debug::{to_repr}

///|
pub(open) trait IsComponentActivity {
  fn as_component_activity(Self) -> ComponentActivity
}

///|
pub impl IsComponentActivity for ComponentActivity with fn as_component_activity(
  self,
) {
  self
}

///|
pub extend ComponentActivity with IsComponentActivity::{as_component_activity}

///|
pub impl @AndroidApp.IsActivity for ComponentActivity with fn as_activity(self) {
  @AndroidApp.Activity::from_jobject(self.0)
}

///|
pub extend ComponentActivity with @AndroidApp.IsActivity::{as_activity}

///|
pub impl @AndroidContent.IsComponentCallbacks for ComponentActivity with fn as_component_callbacks(
  self,
) {
  @AndroidContent.ComponentCallbacks::from_jobject(self.0)
}

///|
pub extend ComponentActivity with @AndroidContent.IsComponentCallbacks::{
  as_component_callbacks,
}

///|
pub impl @AndroidContent.IsComponentCallbacks2 for ComponentActivity with fn as_component_callbacks2(
  self,
) {
  @AndroidContent.ComponentCallbacks2::from_jobject(self.0)
}

///|
pub extend ComponentActivity with @AndroidContent.IsComponentCallbacks2::{
  as_component_callbacks2,
}

///|
pub impl @AndroidContent.IsContext for ComponentActivity with fn as_context(
  self,
) {
  @AndroidContent.Context::from_jobject(self.0)
}

///|
pub extend ComponentActivity with @AndroidContent.IsContext::{as_context}

///|
pub impl @AndroidContent.IsContextWrapper for ComponentActivity with fn as_context_wrapper(
  self,
) {
  @AndroidContent.ContextWrapper::from_jobject(self.0)
}

///|
pub extend ComponentActivity with @AndroidContent.IsContextWrapper::{
  as_context_wrapper,
}

///|
pub impl @AndroidView.IsContextThemeWrapper for ComponentActivity with fn as_context_theme_wrapper(
  self,
) {
  @AndroidView.ContextThemeWrapper::from_jobject(self.0)
}

///|
pub extend ComponentActivity with @AndroidView.IsContextThemeWrapper::{
  as_context_theme_wrapper,
}

///|
pub impl @AndroidView.IsKeyEvent_Callback for ComponentActivity with fn as_key_event_callback(
  self,
) {
  @AndroidView.KeyEvent_Callback::from_jobject(self.0)
}

///|
pub extend ComponentActivity with @AndroidView.IsKeyEvent_Callback::{
  as_key_event_callback,
}

///|
pub impl @AndroidView.IsLayoutInflater_Factory for ComponentActivity with fn as_layout_inflater_factory(
  self,
) {
  @AndroidView.LayoutInflater_Factory::from_jobject(self.0)
}

///|
pub extend ComponentActivity with @AndroidView.IsLayoutInflater_Factory::{
  as_layout_inflater_factory,
}

///|
pub impl @AndroidView.IsLayoutInflater_Factory2 for ComponentActivity with fn as_layout_inflater_factory2(
  self,
) {
  @AndroidView.LayoutInflater_Factory2::from_jobject(self.0)
}

///|
pub extend ComponentActivity with @AndroidView.IsLayoutInflater_Factory2::{
  as_layout_inflater_factory2,
}

///|
pub impl @AndroidView.IsView_OnCreateContextMenuListener for ComponentActivity with fn as_view_on_create_context_menu_listener(
  self,
) {
  @AndroidView.View_OnCreateContextMenuListener::from_jobject(self.0)
}

///|
pub extend ComponentActivity with @AndroidView.IsView_OnCreateContextMenuListener::{
  as_view_on_create_context_menu_listener,
}

///|
pub impl @AndroidView.IsWindow_Callback for ComponentActivity with fn as_window_callback(
  self,
) {
  @AndroidView.Window_Callback::from_jobject(self.0)
}

///|
pub extend ComponentActivity with @AndroidView.IsWindow_Callback::{
  as_window_callback,
}

///|
pub impl IsFullyDrawnReporterOwner for ComponentActivity with fn as_fully_drawn_reporter_owner(
  self,
) {
  FullyDrawnReporterOwner::from_jobject(self.0)
}

///|
pub extend ComponentActivity with IsFullyDrawnReporterOwner::{
  as_fully_drawn_reporter_owner,
}

///|
pub impl IsOnBackPressedDispatcherOwner for ComponentActivity with fn as_on_back_pressed_dispatcher_owner(
  self,
) {
  OnBackPressedDispatcherOwner::from_jobject(self.0)
}

///|
pub extend ComponentActivity with IsOnBackPressedDispatcherOwner::{
  as_on_back_pressed_dispatcher_owner,
}

///|
pub impl @AndroidxActivityContextaware.IsContextAware for ComponentActivity with fn as_context_aware(
  self,
) {
  @AndroidxActivityContextaware.ContextAware::from_jobject(self.0)
}

///|
pub extend ComponentActivity with @AndroidxActivityContextaware.IsContextAware::{
  as_context_aware,
}

///|
pub impl @AndroidxActivityResult.IsActivityResultCaller for ComponentActivity with fn as_activity_result_caller(
  self,
) {
  @AndroidxActivityResult.ActivityResultCaller::from_jobject(self.0)
}

///|
pub extend ComponentActivity with @AndroidxActivityResult.IsActivityResultCaller::{
  as_activity_result_caller,
}

///|
pub impl @AndroidxActivityResult.IsActivityResultRegistryOwner for ComponentActivity with fn as_activity_result_registry_owner(
  self,
) {
  @AndroidxActivityResult.ActivityResultRegistryOwner::from_jobject(self.0)
}

///|
pub extend ComponentActivity with @AndroidxActivityResult.IsActivityResultRegistryOwner::{
  as_activity_result_registry_owner,
}

///|
pub impl @AndroidxCoreApp.IsCoreComponentActivity for ComponentActivity with fn as_core_component_activity(
  self,
) {
  @AndroidxCoreApp.CoreComponentActivity::from_jobject(self.0)
}

///|
pub extend ComponentActivity with @AndroidxCoreApp.IsCoreComponentActivity::{
  as_core_component_activity,
}

///|
pub impl @AndroidxCoreApp.IsOnMultiWindowModeChangedProvider for ComponentActivity with fn as_on_multi_window_mode_changed_provider(
  self,
) {
  @AndroidxCoreApp.OnMultiWindowModeChangedProvider::from_jobject(self.0)
}

///|
pub extend ComponentActivity with @AndroidxCoreApp.IsOnMultiWindowModeChangedProvider::{
  as_on_multi_window_mode_changed_provider,
}

///|
pub impl @AndroidxCoreApp.IsOnNewIntentProvider for ComponentActivity with fn as_on_new_intent_provider(
  self,
) {
  @AndroidxCoreApp.OnNewIntentProvider::from_jobject(self.0)
}

///|
pub extend ComponentActivity with @AndroidxCoreApp.IsOnNewIntentProvider::{
  as_on_new_intent_provider,
}

///|
pub impl @AndroidxCoreApp.IsOnPictureInPictureModeChangedProvider for ComponentActivity with fn as_on_picture_in_picture_mode_changed_provider(
  self,
) {
  @AndroidxCoreApp.OnPictureInPictureModeChangedProvider::from_jobject(self.0)
}

///|
pub extend ComponentActivity with @AndroidxCoreApp.IsOnPictureInPictureModeChangedProvider::{
  as_on_picture_in_picture_mode_changed_provider,
}

///|
pub impl @AndroidxCoreApp.IsOnPictureInPictureUiStateChangedProvider for ComponentActivity with fn as_on_picture_in_picture_ui_state_changed_provider(
  self,
) {
  @AndroidxCoreApp.OnPictureInPictureUiStateChangedProvider::from_jobject(
    self.0,
  )
}

///|
pub extend ComponentActivity with @AndroidxCoreApp.IsOnPictureInPictureUiStateChangedProvider::{
  as_on_picture_in_picture_ui_state_changed_provider,
}

///|
pub impl @AndroidxCoreApp.IsOnUserLeaveHintProvider for ComponentActivity with fn as_on_user_leave_hint_provider(
  self,
) {
  @AndroidxCoreApp.OnUserLeaveHintProvider::from_jobject(self.0)
}

///|
pub extend ComponentActivity with @AndroidxCoreApp.IsOnUserLeaveHintProvider::{
  as_on_user_leave_hint_provider,
}

///|
pub impl @AndroidxCoreApp.IsPictureInPictureProvider for ComponentActivity with fn as_picture_in_picture_provider(
  self,
) {
  @AndroidxCoreApp.PictureInPictureProvider::from_jobject(self.0)
}

///|
pub extend ComponentActivity with @AndroidxCoreApp.IsPictureInPictureProvider::{
  as_picture_in_picture_provider,
}

///|
pub impl @AndroidxCoreContent.IsOnConfigurationChangedProvider for ComponentActivity with fn as_on_configuration_changed_provider(
  self,
) {
  @AndroidxCoreContent.OnConfigurationChangedProvider::from_jobject(self.0)
}

///|
pub extend ComponentActivity with @AndroidxCoreContent.IsOnConfigurationChangedProvider::{
  as_on_configuration_changed_provider,
}

///|
pub impl @AndroidxCoreContent.IsOnTrimMemoryProvider for ComponentActivity with fn as_on_trim_memory_provider(
  self,
) {
  @AndroidxCoreContent.OnTrimMemoryProvider::from_jobject(self.0)
}

///|
pub extend ComponentActivity with @AndroidxCoreContent.IsOnTrimMemoryProvider::{
  as_on_trim_memory_provider,
}

///|
pub impl @AndroidxCoreView.IsKeyEventDispatcher_Component for ComponentActivity with fn as_key_event_dispatcher_component(
  self,
) {
  @AndroidxCoreView.KeyEventDispatcher_Component::from_jobject(self.0)
}

///|
pub extend ComponentActivity with @AndroidxCoreView.IsKeyEventDispatcher_Component::{
  as_key_event_dispatcher_component,
}

///|
pub impl @AndroidxCoreView.IsMenuHost for ComponentActivity with fn as_menu_host(
  self,
) {
  @AndroidxCoreView.MenuHost::from_jobject(self.0)
}

///|
pub extend ComponentActivity with @AndroidxCoreView.IsMenuHost::{as_menu_host}

///|
pub impl @AndroidxLifecycle.IsHasDefaultViewModelProviderFactory for ComponentActivity with fn as_has_default_view_model_provider_factory(
  self,
) {
  @AndroidxLifecycle.HasDefaultViewModelProviderFactory::from_jobject(self.0)
}

///|
pub extend ComponentActivity with @AndroidxLifecycle.IsHasDefaultViewModelProviderFactory::{
  as_has_default_view_model_provider_factory,
}

///|
pub impl @AndroidxLifecycle.IsLifecycleOwner for ComponentActivity with fn as_lifecycle_owner(
  self,
) {
  @AndroidxLifecycle.LifecycleOwner::from_jobject(self.0)
}

///|
pub extend ComponentActivity with @AndroidxLifecycle.IsLifecycleOwner::{
  as_lifecycle_owner,
}

///|
pub impl @AndroidxLifecycle.IsViewModelStoreOwner for ComponentActivity with fn as_view_model_store_owner(
  self,
) {
  @AndroidxLifecycle.ViewModelStoreOwner::from_jobject(self.0)
}

///|
pub extend ComponentActivity with @AndroidxLifecycle.IsViewModelStoreOwner::{
  as_view_model_store_owner,
}

///|
pub impl @AndroidxNavigationevent.IsNavigationEventDispatcherOwner for ComponentActivity with fn as_navigation_event_dispatcher_owner(
  self,
) {
  @AndroidxNavigationevent.NavigationEventDispatcherOwner::from_jobject(self.0)
}

///|
pub extend ComponentActivity with @AndroidxNavigationevent.IsNavigationEventDispatcherOwner::{
  as_navigation_event_dispatcher_owner,
}

///|
pub impl @AndroidxSavedstate.IsSavedStateRegistryOwner for ComponentActivity with fn as_saved_state_registry_owner(
  self,
) {
  @AndroidxSavedstate.SavedStateRegistryOwner::from_jobject(self.0)
}

///|
pub extend ComponentActivity with @AndroidxSavedstate.IsSavedStateRegistryOwner::{
  as_saved_state_registry_owner,
}

///|
pub impl @JavaLang.IsObject for ComponentActivity with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComponentActivity with @JavaLang.IsObject::{as_object}

///|
let m_component_activity__activity_result_registry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"getActivityResultRegistry", b"()Landroidx/activity/result/ActivityResultRegistry;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#getActivityResultRegistry()>
pub fn ComponentActivity::activity_result_registry(
  self : ComponentActivity,
) -> @AndroidxActivityResult.ActivityResultRegistry {
  let value = m_component_activity__activity_result_registry.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxActivityResult.ActivityResultRegistry::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxActivityResult.ActivityResultRegistry::from_jobject(obj)
  }
}

///|
let m_component_activity__add_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"addContentView", b"(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#addContentView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] ComponentActivity::add_content_view(
  self : ComponentActivity,
  view : T0?,
  params : T1?,
) -> Unit {
  let held0 = match view {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view().as_jobject()
  }
  let held1 = match params {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view_group_layout_params().as_jobject()
  }
  m_component_activity__add_content_view.invoke_void_obj_obj(
    self.0,
    held0,
    held1,
  )
}

///|
let m_component_activity__add_menu_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"addMenuProvider", b"(Landroidx/core/view/MenuProvider;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#addMenuProvider(androidx.core.view.MenuProvider)>
pub fn[T : @AndroidxCoreView.IsMenuProvider] ComponentActivity::add_menu_provider(
  self : ComponentActivity,
  provider : T,
) -> Unit {
  m_component_activity__add_menu_provider.invoke_void_obj(
    self.0,
    provider.as_menu_provider().as_jobject(),
  )
}

///|
let m_component_activity__add_menu_provider_lifecycle_owner : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"addMenuProvider", b"(Landroidx/core/view/MenuProvider;Landroidx/lifecycle/LifecycleOwner;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#addMenuProvider(androidx.core.view.MenuProvider,%20androidx.lifecycle.LifecycleOwner)>
pub fn[
  T0 : @AndroidxCoreView.IsMenuProvider,
  T1 : @AndroidxLifecycle.IsLifecycleOwner,
] ComponentActivity::add_menu_provider_lifecycle_owner(
  self : ComponentActivity,
  provider : T0,
  owner : T1,
) -> Unit {
  m_component_activity__add_menu_provider_lifecycle_owner.invoke_void_obj_obj(
    self.0,
    provider.as_menu_provider().as_jobject(),
    owner.as_lifecycle_owner().as_jobject(),
  )
}

///|
let m_component_activity__add_menu_provider_lifecycle_owner_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"addMenuProvider", b"(Landroidx/core/view/MenuProvider;Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Lifecycle$State;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#addMenuProvider(androidx.core.view.MenuProvider,%20androidx.lifecycle.LifecycleOwner,%20androidx.lifecycle.Lifecycle.State)>
pub fn[
  T0 : @AndroidxCoreView.IsMenuProvider,
  T1 : @AndroidxLifecycle.IsLifecycleOwner,
  T2 : @AndroidxLifecycle.IsLifecycle_State,
] ComponentActivity::add_menu_provider_lifecycle_owner_state(
  self : ComponentActivity,
  provider : T0,
  owner : T1,
  state : T2,
) -> Unit {
  let args = m_component_activity__add_menu_provider_lifecycle_owner_state.borrow_args(
    3,
  )
  let held0 = provider.as_menu_provider().as_jobject()
  args.set_obj(0, held0)
  let held1 = owner.as_lifecycle_owner().as_jobject()
  args.set_obj(1, held1)
  let held2 = state.as_lifecycle_state().as_jobject()
  args.set_obj(2, held2)
  m_component_activity__add_menu_provider_lifecycle_owner_state.invoke_void(
    self.0,
    args,
  )
  m_component_activity__add_menu_provider_lifecycle_owner_state.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_component_activity__add_on_configuration_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"addOnConfigurationChangedListener", b"(Landroidx/core/util/Consumer;)V",
  false,
)

///|
/// signature: (Landroidx/core/util/Consumer<Landroid/content/res/Configuration;>;)V
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#addOnConfigurationChangedListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] ComponentActivity::add_on_configuration_changed_listener(
  self : ComponentActivity,
  listener : T,
) -> Unit {
  m_component_activity__add_on_configuration_changed_listener.invoke_void_obj(
    self.0,
    listener.as_consumer().as_jobject(),
  )
}

///|
let m_component_activity__add_on_context_available_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"addOnContextAvailableListener", b"(Landroidx/activity/contextaware/OnContextAvailableListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#addOnContextAvailableListener(androidx.activity.contextaware.OnContextAvailableListener)>
pub fn[T : @AndroidxActivityContextaware.IsOnContextAvailableListener] ComponentActivity::add_on_context_available_listener(
  self : ComponentActivity,
  listener : T,
) -> Unit {
  m_component_activity__add_on_context_available_listener.invoke_void_obj(
    self.0,
    listener.as_on_context_available_listener().as_jobject(),
  )
}

///|
let m_component_activity__add_on_multi_window_mode_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"addOnMultiWindowModeChangedListener",
  b"(Landroidx/core/util/Consumer;)V", false,
)

///|
/// signature: (Landroidx/core/util/Consumer<Landroidx/core/app/MultiWindowModeChangedInfo;>;)V
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#addOnMultiWindowModeChangedListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] ComponentActivity::add_on_multi_window_mode_changed_listener(
  self : ComponentActivity,
  listener : T,
) -> Unit {
  m_component_activity__add_on_multi_window_mode_changed_listener.invoke_void_obj(
    self.0,
    listener.as_consumer().as_jobject(),
  )
}

///|
let m_component_activity__add_on_new_intent_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"addOnNewIntentListener", b"(Landroidx/core/util/Consumer;)V",
  false,
)

///|
/// signature: (Landroidx/core/util/Consumer<Landroid/content/Intent;>;)V
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#addOnNewIntentListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] ComponentActivity::add_on_new_intent_listener(
  self : ComponentActivity,
  listener : T,
) -> Unit {
  m_component_activity__add_on_new_intent_listener.invoke_void_obj(
    self.0,
    listener.as_consumer().as_jobject(),
  )
}

///|
let m_component_activity__add_on_picture_in_picture_mode_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"addOnPictureInPictureModeChangedListener",
  b"(Landroidx/core/util/Consumer;)V", false,
)

///|
/// signature: (Landroidx/core/util/Consumer<Landroidx/core/app/PictureInPictureModeChangedInfo;>;)V
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#addOnPictureInPictureModeChangedListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] ComponentActivity::add_on_picture_in_picture_mode_changed_listener(
  self : ComponentActivity,
  listener : T,
) -> Unit {
  m_component_activity__add_on_picture_in_picture_mode_changed_listener.invoke_void_obj(
    self.0,
    listener.as_consumer().as_jobject(),
  )
}

///|
let m_component_activity__add_on_picture_in_picture_ui_state_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"addOnPictureInPictureUiStateChangedListener",
  b"(Landroidx/core/util/Consumer;)V", false,
)

///|
/// signature: (Landroidx/core/util/Consumer<Landroidx/core/app/PictureInPictureUiStateCompat;>;)V
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#addOnPictureInPictureUiStateChangedListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] ComponentActivity::add_on_picture_in_picture_ui_state_changed_listener(
  self : ComponentActivity,
  listener : T,
) -> Unit {
  m_component_activity__add_on_picture_in_picture_ui_state_changed_listener.invoke_void_obj(
    self.0,
    listener.as_consumer().as_jobject(),
  )
}

///|
let m_component_activity__add_on_trim_memory_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"addOnTrimMemoryListener", b"(Landroidx/core/util/Consumer;)V",
  false,
)

///|
/// signature: (Landroidx/core/util/Consumer<Ljava/lang/Integer;>;)V
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#addOnTrimMemoryListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] ComponentActivity::add_on_trim_memory_listener(
  self : ComponentActivity,
  listener : T,
) -> Unit {
  m_component_activity__add_on_trim_memory_listener.invoke_void_obj(
    self.0,
    listener.as_consumer().as_jobject(),
  )
}

///|
let m_component_activity__add_on_user_leave_hint_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"addOnUserLeaveHintListener", b"(Ljava/lang/Runnable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#addOnUserLeaveHintListener(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] ComponentActivity::add_on_user_leave_hint_listener(
  self : ComponentActivity,
  listener : T,
) -> Unit {
  m_component_activity__add_on_user_leave_hint_listener.invoke_void_obj(
    self.0,
    listener.as_runnable().as_jobject(),
  )
}

///|
let m_component_activity__default_view_model_creation_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"getDefaultViewModelCreationExtras", b"()Landroidx/lifecycle/viewmodel/CreationExtras;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#getDefaultViewModelCreationExtras()>
pub fn ComponentActivity::default_view_model_creation_extras(
  self : ComponentActivity,
) -> @AndroidxLifecycleViewmodel.CreationExtras {
  let value = m_component_activity__default_view_model_creation_extras.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxLifecycleViewmodel.CreationExtras::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidxLifecycleViewmodel.CreationExtras::from_jobject(obj)
  }
}

///|
let m_component_activity__default_view_model_provider_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"getDefaultViewModelProviderFactory",
  b"()Landroidx/lifecycle/ViewModelProvider$Factory;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#getDefaultViewModelProviderFactory()>
pub fn ComponentActivity::default_view_model_provider_factory(
  self : ComponentActivity,
) -> @AndroidxLifecycle.ViewModelProvider_Factory {
  let value = m_component_activity__default_view_model_provider_factory.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxLifecycle.ViewModelProvider_Factory::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidxLifecycle.ViewModelProvider_Factory::from_jobject(obj)
  }
}

///|
let m_component_activity__enter_picture_in_picture_mode_picture_in_picture_params_compat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"enterPictureInPictureMode", b"(Landroidx/core/app/PictureInPictureParamsCompat;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#enterPictureInPictureMode(androidx.core.app.PictureInPictureParamsCompat)>
pub fn[T : @AndroidxCoreApp.IsPictureInPictureParamsCompat] ComponentActivity::enter_picture_in_picture_mode_picture_in_picture_params_compat(
  self : ComponentActivity,
  params : T,
) -> Unit {
  m_component_activity__enter_picture_in_picture_mode_picture_in_picture_params_compat.invoke_void_obj(
    self.0,
    params.as_picture_in_picture_params_compat().as_jobject(),
  )
}

///|
let m_component_activity__fully_drawn_reporter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"getFullyDrawnReporter", b"()Landroidx/activity/FullyDrawnReporter;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#getFullyDrawnReporter()>
pub fn ComponentActivity::fully_drawn_reporter(
  self : ComponentActivity,
) -> FullyDrawnReporter {
  let value = m_component_activity__fully_drawn_reporter.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      FullyDrawnReporter::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => FullyDrawnReporter::from_jobject(obj)
  }
}

///|
let m_component_activity__initialize_view_tree_owners : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"initializeViewTreeOwners", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#initializeViewTreeOwners()>
pub fn ComponentActivity::initialize_view_tree_owners(
  self : ComponentActivity,
) -> Unit {
  m_component_activity__initialize_view_tree_owners.invoke_void_0(self.0)
}

///|
let m_component_activity__invalidate_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"invalidateMenu", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#invalidateMenu()>
pub fn ComponentActivity::invalidate_menu(self : ComponentActivity) -> Unit {
  m_component_activity__invalidate_menu.invoke_void_0(self.0)
}

///|
let m_component_activity__last_custom_non_configuration_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"getLastCustomNonConfigurationInstance",
  b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#getLastCustomNonConfigurationInstance()>
pub fn ComponentActivity::last_custom_non_configuration_instance(
  self : ComponentActivity,
) -> @JavaLang.Object? {
  let value = m_component_activity__last_custom_non_configuration_instance.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_component_activity__lifecycle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"getLifecycle", b"()Landroidx/lifecycle/Lifecycle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#getLifecycle()>
pub fn ComponentActivity::lifecycle(
  self : ComponentActivity,
) -> @AndroidxLifecycle.Lifecycle {
  let value = m_component_activity__lifecycle.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxLifecycle.Lifecycle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxLifecycle.Lifecycle::from_jobject(obj)
  }
}

///|
let m_component_activity__navigation_event_dispatcher : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"getNavigationEventDispatcher", b"()Landroidx/navigationevent/NavigationEventDispatcher;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#getNavigationEventDispatcher()>
pub fn ComponentActivity::navigation_event_dispatcher(
  self : ComponentActivity,
) -> @AndroidxNavigationevent.NavigationEventDispatcher {
  let value = m_component_activity__navigation_event_dispatcher.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxNavigationevent.NavigationEventDispatcher::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxNavigationevent.NavigationEventDispatcher::from_jobject(obj)
  }
}

///|
let m_component_activity__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#ComponentActivity()>
pub fn ComponentActivity::new() -> ComponentActivity {
  let made = m_component_activity__new.invoke_new_0()
  match made {
    Some(obj) => ComponentActivity::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ComponentActivity::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_component_activity__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#ComponentActivity(int)>
pub fn ComponentActivity::new_int(
  content_layout_id : Int32,
) -> ComponentActivity {
  let made = m_component_activity__new_int.invoke_new_i32(content_layout_id)
  match made {
    Some(obj) => ComponentActivity::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ComponentActivity::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_component_activity__on_activity_result_ret_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"onActivityResult", b"(IILandroid/content/Intent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#onActivityResult(int,%20int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ComponentActivity::on_activity_result_ret_void(
  self : ComponentActivity,
  request_code : Int32,
  result_code : Int32,
  data : T?,
) -> Unit {
  let args = m_component_activity__on_activity_result_ret_void.borrow_args(3)
  args.set_i32(0, request_code)
  args.set_i32(1, result_code)
  let held2 = match data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  args.set_obj(2, held2)
  m_component_activity__on_activity_result_ret_void.invoke_void(self.0, args)
  m_component_activity__on_activity_result_ret_void.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_component_activity__on_back_pressed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"onBackPressed", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#onBackPressed()>
pub fn ComponentActivity::on_back_pressed(self : ComponentActivity) -> Unit {
  m_component_activity__on_back_pressed.invoke_void_0(self.0)
}

///|
let m_component_activity__on_back_pressed_dispatcher : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"getOnBackPressedDispatcher", b"()Landroidx/activity/OnBackPressedDispatcher;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#getOnBackPressedDispatcher()>
pub fn ComponentActivity::on_back_pressed_dispatcher(
  self : ComponentActivity,
) -> OnBackPressedDispatcher {
  let value = m_component_activity__on_back_pressed_dispatcher.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      OnBackPressedDispatcher::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => OnBackPressedDispatcher::from_jobject(obj)
  }
}

///|
let m_component_activity__on_configuration_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"onConfigurationChanged", b"(Landroid/content/res/Configuration;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] ComponentActivity::on_configuration_changed(
  self : ComponentActivity,
  new_config : T,
) -> Unit {
  m_component_activity__on_configuration_changed.invoke_void_obj(
    self.0,
    new_config.as_configuration().as_jobject(),
  )
}

///|
let m_component_activity__on_create_panel_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"onCreatePanelMenu", b"(ILandroid/view/Menu;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#onCreatePanelMenu(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] ComponentActivity::on_create_panel_menu(
  self : ComponentActivity,
  feature_id : Int32,
  menu : T,
) -> Bool {
  let args = m_component_activity__on_create_panel_menu.borrow_args(2)
  args.set_i32(0, feature_id)
  let held1 = menu.as_menu().as_jobject()
  args.set_obj(1, held1)
  let value = m_component_activity__on_create_panel_menu.invoke_bool(
    self.0,
    args,
  )
  m_component_activity__on_create_panel_menu.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_component_activity__on_create_ret_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"onCreate", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#onCreate(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ComponentActivity::on_create_ret_void(
  self : ComponentActivity,
  saved_instance_state : T?,
) -> Unit {
  let held0 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_component_activity__on_create_ret_void.invoke_void_obj(self.0, held0)
}

///|
let m_component_activity__on_menu_item_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"onMenuItemSelected", b"(ILandroid/view/MenuItem;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#onMenuItemSelected(int,%20android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] ComponentActivity::on_menu_item_selected(
  self : ComponentActivity,
  feature_id : Int32,
  item : T,
) -> Bool {
  let args = m_component_activity__on_menu_item_selected.borrow_args(2)
  args.set_i32(0, feature_id)
  let held1 = item.as_menu_item().as_jobject()
  args.set_obj(1, held1)
  let value = m_component_activity__on_menu_item_selected.invoke_bool(
    self.0,
    args,
  )
  m_component_activity__on_menu_item_selected.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_component_activity__on_multi_window_mode_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"onMultiWindowModeChanged", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#onMultiWindowModeChanged(boolean)>
pub fn ComponentActivity::on_multi_window_mode_changed(
  self : ComponentActivity,
  is_in_multi_window_mode : Bool,
) -> Unit {
  m_component_activity__on_multi_window_mode_changed.invoke_void_bool(
    self.0,
    is_in_multi_window_mode,
  )
}

///|
let m_component_activity__on_multi_window_mode_changed_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"onMultiWindowModeChanged", b"(ZLandroid/content/res/Configuration;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#onMultiWindowModeChanged(boolean,%20android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] ComponentActivity::on_multi_window_mode_changed_configuration(
  self : ComponentActivity,
  is_in_multi_window_mode : Bool,
  new_config : T,
) -> Unit {
  let args = m_component_activity__on_multi_window_mode_changed_configuration.borrow_args(
    2,
  )
  args.set_bool(0, is_in_multi_window_mode)
  let held1 = new_config.as_configuration().as_jobject()
  args.set_obj(1, held1)
  m_component_activity__on_multi_window_mode_changed_configuration.invoke_void(
    self.0,
    args,
  )
  m_component_activity__on_multi_window_mode_changed_configuration.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_component_activity__on_new_intent_ret_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"onNewIntent", b"(Landroid/content/Intent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#onNewIntent(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ComponentActivity::on_new_intent_ret_void(
  self : ComponentActivity,
  intent : T,
) -> Unit {
  m_component_activity__on_new_intent_ret_void.invoke_void_obj(
    self.0,
    intent.as_intent().as_jobject(),
  )
}

///|
let m_component_activity__on_panel_closed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"onPanelClosed", b"(ILandroid/view/Menu;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#onPanelClosed(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] ComponentActivity::on_panel_closed(
  self : ComponentActivity,
  feature_id : Int32,
  menu : T,
) -> Unit {
  m_component_activity__on_panel_closed.invoke_void_i32_obj(
    self.0,
    feature_id,
    menu.as_menu().as_jobject(),
  )
}

///|
let m_component_activity__on_picture_in_picture_mode_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"onPictureInPictureModeChanged", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#onPictureInPictureModeChanged(boolean)>
pub fn ComponentActivity::on_picture_in_picture_mode_changed(
  self : ComponentActivity,
  is_in_picture_in_picture_mode : Bool,
) -> Unit {
  m_component_activity__on_picture_in_picture_mode_changed.invoke_void_bool(
    self.0,
    is_in_picture_in_picture_mode,
  )
}

///|
let m_component_activity__on_picture_in_picture_mode_changed_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"onPictureInPictureModeChanged", b"(ZLandroid/content/res/Configuration;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#onPictureInPictureModeChanged(boolean,%20android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] ComponentActivity::on_picture_in_picture_mode_changed_configuration(
  self : ComponentActivity,
  is_in_picture_in_picture_mode : Bool,
  new_config : T,
) -> Unit {
  let args = m_component_activity__on_picture_in_picture_mode_changed_configuration.borrow_args(
    2,
  )
  args.set_bool(0, is_in_picture_in_picture_mode)
  let held1 = new_config.as_configuration().as_jobject()
  args.set_obj(1, held1)
  m_component_activity__on_picture_in_picture_mode_changed_configuration.invoke_void(
    self.0,
    args,
  )
  m_component_activity__on_picture_in_picture_mode_changed_configuration.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_component_activity__on_picture_in_picture_ui_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"onPictureInPictureUiStateChanged", b"(Landroid/app/PictureInPictureUiState;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#onPictureInPictureUiStateChanged(android.app.PictureInPictureUiState)>
pub fn[T : @AndroidApp.IsPictureInPictureUiState] ComponentActivity::on_picture_in_picture_ui_state_changed(
  self : ComponentActivity,
  pip_state : T,
) -> Unit {
  m_component_activity__on_picture_in_picture_ui_state_changed.invoke_void_obj(
    self.0,
    pip_state.as_picture_in_picture_ui_state().as_jobject(),
  )
}

///|
let m_component_activity__on_prepare_panel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"onPreparePanel", b"(ILandroid/view/View;Landroid/view/Menu;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#onPreparePanel(int,%20android.view.View,%20android.view.Menu)>
pub fn[T1 : @AndroidView.IsView, T2 : @AndroidView.IsMenu] ComponentActivity::on_prepare_panel(
  self : ComponentActivity,
  feature_id : Int32,
  view : T1?,
  menu : T2,
) -> Bool {
  let args = m_component_activity__on_prepare_panel.borrow_args(3)
  args.set_i32(0, feature_id)
  let held1 = match view {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = menu.as_menu().as_jobject()
  args.set_obj(2, held2)
  let value = m_component_activity__on_prepare_panel.invoke_bool(self.0, args)
  m_component_activity__on_prepare_panel.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_component_activity__on_request_permissions_result_ret_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"onRequestPermissionsResult", b"(I[Ljava/lang/String;[I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#onRequestPermissionsResult(int,%20java.lang.String[],%20int[])>
pub fn ComponentActivity::on_request_permissions_result_ret_void(
  self : ComponentActivity,
  request_code : Int32,
  permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
  grant_results : @JniRuntime.JIntArray,
) -> Unit {
  let args = m_component_activity__on_request_permissions_result_ret_void.borrow_args(
    3,
  )
  args.set_i32(0, request_code)
  let held1 = permissions.as_jobject()
  args.set_obj(1, held1)
  let held2 = grant_results.as_jobject()
  args.set_obj(2, held2)
  m_component_activity__on_request_permissions_result_ret_void.invoke_void(
    self.0,
    args,
  )
  m_component_activity__on_request_permissions_result_ret_void.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_component_activity__on_retain_custom_non_configuration_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"onRetainCustomNonConfigurationInstance",
  b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#onRetainCustomNonConfigurationInstance()>
pub fn ComponentActivity::on_retain_custom_non_configuration_instance(
  self : ComponentActivity,
) -> @JavaLang.Object? {
  let value = m_component_activity__on_retain_custom_non_configuration_instance.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_component_activity__on_retain_non_configuration_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"onRetainNonConfigurationInstance", b"()Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#onRetainNonConfigurationInstance()>
pub fn ComponentActivity::on_retain_non_configuration_instance(
  self : ComponentActivity,
) -> @JavaLang.Object? {
  let value = m_component_activity__on_retain_non_configuration_instance.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_component_activity__on_save_instance_state_ret_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"onSaveInstanceState", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#onSaveInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ComponentActivity::on_save_instance_state_ret_void(
  self : ComponentActivity,
  out_state : T,
) -> Unit {
  m_component_activity__on_save_instance_state_ret_void.invoke_void_obj(
    self.0,
    out_state.as_bundle().as_jobject(),
  )
}

///|
let m_component_activity__on_trim_memory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"onTrimMemory", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#onTrimMemory(int)>
pub fn ComponentActivity::on_trim_memory(
  self : ComponentActivity,
  level : Int32,
) -> Unit {
  m_component_activity__on_trim_memory.invoke_void_i32(self.0, level)
}

///|
let m_component_activity__on_user_leave_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"onUserLeaveHint", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#onUserLeaveHint()>
pub fn ComponentActivity::on_user_leave_hint(self : ComponentActivity) -> Unit {
  m_component_activity__on_user_leave_hint.invoke_void_0(self.0)
}

///|
let m_component_activity__peek_available_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"peekAvailableContext", b"()Landroid/content/Context;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#peekAvailableContext()>
pub fn ComponentActivity::peek_available_context(
  self : ComponentActivity,
) -> @AndroidContent.Context? {
  let value = m_component_activity__peek_available_context.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Context::from_jobject(obj))
  }
}

///|
let m_component_activity__register_for_activity_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"registerForActivityResult", b"(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;",
  false,
)

///|
/// signature: <I:Ljava/lang/Object;O:Ljava/lang/Object;>(Landroidx/activity/result/contract/ActivityResultContract<TI;TO;>;Landroidx/activity/result/ActivityResultCallback<TO;>;)Landroidx/activity/result/ActivityResultLauncher<TI;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#registerForActivityResult(androidx.activity.result.contract.ActivityResultContract,%20androidx.activity.result.ActivityResultCallback)>
pub fn[I, O, T : @AndroidxActivityResult.IsActivityResultCallback] ComponentActivity::register_for_activity_result(
  self : ComponentActivity,
  contract : @AndroidxActivityResultContract.ActivityResultContract[I, O],
  callback : T,
) -> @AndroidxActivityResult.ActivityResultLauncher[I] {
  let value = m_component_activity__register_for_activity_result.invoke_obj_obj_obj(
    self.0,
    contract.as_jobject(),
    callback.as_activity_result_callback().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxActivityResult.ActivityResultLauncher::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxActivityResult.ActivityResultLauncher::from_jobject(obj)
  }
}

///|
let m_component_activity__register_for_activity_result_activity_result_registry_activity_result_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"registerForActivityResult", b"(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultRegistry;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;",
  false,
)

///|
/// signature: <I:Ljava/lang/Object;O:Ljava/lang/Object;>(Landroidx/activity/result/contract/ActivityResultContract<TI;TO;>;Landroidx/activity/result/ActivityResultRegistry;Landroidx/activity/result/ActivityResultCallback<TO;>;)Landroidx/activity/result/ActivityResultLauncher<TI;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#registerForActivityResult(androidx.activity.result.contract.ActivityResultContract,%20androidx.activity.result.ActivityResultRegistry,%20androidx.activity.result.ActivityResultCallback)>
pub fn[
  I,
  O,
  T1 : @AndroidxActivityResult.IsActivityResultRegistry,
  T2 : @AndroidxActivityResult.IsActivityResultCallback,
] ComponentActivity::register_for_activity_result_activity_result_registry_activity_result_callback(
  self : ComponentActivity,
  contract : @AndroidxActivityResultContract.ActivityResultContract[I, O],
  registry : T1,
  callback : T2,
) -> @AndroidxActivityResult.ActivityResultLauncher[I] {
  let args = m_component_activity__register_for_activity_result_activity_result_registry_activity_result_callback.borrow_args(
    3,
  )
  let held0 = contract.as_jobject()
  args.set_obj(0, held0)
  let held1 = registry.as_activity_result_registry().as_jobject()
  args.set_obj(1, held1)
  let held2 = callback.as_activity_result_callback().as_jobject()
  args.set_obj(2, held2)
  let value = m_component_activity__register_for_activity_result_activity_result_registry_activity_result_callback.invoke_obj(
    self.0,
    args,
  )
  m_component_activity__register_for_activity_result_activity_result_registry_activity_result_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxActivityResult.ActivityResultLauncher::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxActivityResult.ActivityResultLauncher::from_jobject(obj)
  }
}

///|
let m_component_activity__remove_menu_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"removeMenuProvider", b"(Landroidx/core/view/MenuProvider;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#removeMenuProvider(androidx.core.view.MenuProvider)>
pub fn[T : @AndroidxCoreView.IsMenuProvider] ComponentActivity::remove_menu_provider(
  self : ComponentActivity,
  provider : T,
) -> Unit {
  m_component_activity__remove_menu_provider.invoke_void_obj(
    self.0,
    provider.as_menu_provider().as_jobject(),
  )
}

///|
let m_component_activity__remove_on_configuration_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"removeOnConfigurationChangedListener",
  b"(Landroidx/core/util/Consumer;)V", false,
)

///|
/// signature: (Landroidx/core/util/Consumer<Landroid/content/res/Configuration;>;)V
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#removeOnConfigurationChangedListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] ComponentActivity::remove_on_configuration_changed_listener(
  self : ComponentActivity,
  listener : T,
) -> Unit {
  m_component_activity__remove_on_configuration_changed_listener.invoke_void_obj(
    self.0,
    listener.as_consumer().as_jobject(),
  )
}

///|
let m_component_activity__remove_on_context_available_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"removeOnContextAvailableListener", b"(Landroidx/activity/contextaware/OnContextAvailableListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#removeOnContextAvailableListener(androidx.activity.contextaware.OnContextAvailableListener)>
pub fn[T : @AndroidxActivityContextaware.IsOnContextAvailableListener] ComponentActivity::remove_on_context_available_listener(
  self : ComponentActivity,
  listener : T,
) -> Unit {
  m_component_activity__remove_on_context_available_listener.invoke_void_obj(
    self.0,
    listener.as_on_context_available_listener().as_jobject(),
  )
}

///|
let m_component_activity__remove_on_multi_window_mode_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"removeOnMultiWindowModeChangedListener",
  b"(Landroidx/core/util/Consumer;)V", false,
)

///|
/// signature: (Landroidx/core/util/Consumer<Landroidx/core/app/MultiWindowModeChangedInfo;>;)V
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#removeOnMultiWindowModeChangedListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] ComponentActivity::remove_on_multi_window_mode_changed_listener(
  self : ComponentActivity,
  listener : T,
) -> Unit {
  m_component_activity__remove_on_multi_window_mode_changed_listener.invoke_void_obj(
    self.0,
    listener.as_consumer().as_jobject(),
  )
}

///|
let m_component_activity__remove_on_new_intent_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"removeOnNewIntentListener", b"(Landroidx/core/util/Consumer;)V",
  false,
)

///|
/// signature: (Landroidx/core/util/Consumer<Landroid/content/Intent;>;)V
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#removeOnNewIntentListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] ComponentActivity::remove_on_new_intent_listener(
  self : ComponentActivity,
  listener : T,
) -> Unit {
  m_component_activity__remove_on_new_intent_listener.invoke_void_obj(
    self.0,
    listener.as_consumer().as_jobject(),
  )
}

///|
let m_component_activity__remove_on_picture_in_picture_mode_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"removeOnPictureInPictureModeChangedListener",
  b"(Landroidx/core/util/Consumer;)V", false,
)

///|
/// signature: (Landroidx/core/util/Consumer<Landroidx/core/app/PictureInPictureModeChangedInfo;>;)V
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#removeOnPictureInPictureModeChangedListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] ComponentActivity::remove_on_picture_in_picture_mode_changed_listener(
  self : ComponentActivity,
  listener : T,
) -> Unit {
  m_component_activity__remove_on_picture_in_picture_mode_changed_listener.invoke_void_obj(
    self.0,
    listener.as_consumer().as_jobject(),
  )
}

///|
let m_component_activity__remove_on_picture_in_picture_ui_state_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"removeOnPictureInPictureUiStateChangedListener",
  b"(Landroidx/core/util/Consumer;)V", false,
)

///|
/// signature: (Landroidx/core/util/Consumer<Landroidx/core/app/PictureInPictureUiStateCompat;>;)V
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#removeOnPictureInPictureUiStateChangedListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] ComponentActivity::remove_on_picture_in_picture_ui_state_changed_listener(
  self : ComponentActivity,
  listener : T,
) -> Unit {
  m_component_activity__remove_on_picture_in_picture_ui_state_changed_listener.invoke_void_obj(
    self.0,
    listener.as_consumer().as_jobject(),
  )
}

///|
let m_component_activity__remove_on_trim_memory_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"removeOnTrimMemoryListener", b"(Landroidx/core/util/Consumer;)V",
  false,
)

///|
/// signature: (Landroidx/core/util/Consumer<Ljava/lang/Integer;>;)V
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#removeOnTrimMemoryListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] ComponentActivity::remove_on_trim_memory_listener(
  self : ComponentActivity,
  listener : T,
) -> Unit {
  m_component_activity__remove_on_trim_memory_listener.invoke_void_obj(
    self.0,
    listener.as_consumer().as_jobject(),
  )
}

///|
let m_component_activity__remove_on_user_leave_hint_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"removeOnUserLeaveHintListener", b"(Ljava/lang/Runnable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#removeOnUserLeaveHintListener(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] ComponentActivity::remove_on_user_leave_hint_listener(
  self : ComponentActivity,
  listener : T,
) -> Unit {
  m_component_activity__remove_on_user_leave_hint_listener.invoke_void_obj(
    self.0,
    listener.as_runnable().as_jobject(),
  )
}

///|
let m_component_activity__report_fully_drawn : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"reportFullyDrawn", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#reportFullyDrawn()>
pub fn ComponentActivity::report_fully_drawn(self : ComponentActivity) -> Unit {
  m_component_activity__report_fully_drawn.invoke_void_0(self.0)
}

///|
let m_component_activity__saved_state_registry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"getSavedStateRegistry", b"()Landroidx/savedstate/SavedStateRegistry;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#getSavedStateRegistry()>
pub fn ComponentActivity::saved_state_registry(
  self : ComponentActivity,
) -> @AndroidxSavedstate.SavedStateRegistry {
  let value = m_component_activity__saved_state_registry.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxSavedstate.SavedStateRegistry::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidxSavedstate.SavedStateRegistry::from_jobject(obj)
  }
}

///|
let m_component_activity__set_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"setContentView", b"(Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#setContentView(android.view.View)>
pub fn[T : @AndroidView.IsView] ComponentActivity::set_content_view(
  self : ComponentActivity,
  view : T?,
) -> Unit {
  let held0 = match view {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view().as_jobject()
  }
  m_component_activity__set_content_view.invoke_void_obj(self.0, held0)
}

///|
let m_component_activity__set_content_view_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"setContentView", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#setContentView(int)>
pub fn ComponentActivity::set_content_view_int(
  self : ComponentActivity,
  layout_res_id : Int32,
) -> Unit {
  m_component_activity__set_content_view_int.invoke_void_i32(
    self.0,
    layout_res_id,
  )
}

///|
let m_component_activity__set_content_view_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"setContentView", b"(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#setContentView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] ComponentActivity::set_content_view_layout_params(
  self : ComponentActivity,
  view : T0?,
  params : T1?,
) -> Unit {
  let held0 = match view {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view().as_jobject()
  }
  let held1 = match params {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view_group_layout_params().as_jobject()
  }
  m_component_activity__set_content_view_layout_params.invoke_void_obj_obj(
    self.0,
    held0,
    held1,
  )
}

///|
let m_component_activity__set_picture_in_picture_params_picture_in_picture_params_compat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"setPictureInPictureParams", b"(Landroidx/core/app/PictureInPictureParamsCompat;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#setPictureInPictureParams(androidx.core.app.PictureInPictureParamsCompat)>
pub fn[T : @AndroidxCoreApp.IsPictureInPictureParamsCompat] ComponentActivity::set_picture_in_picture_params_picture_in_picture_params_compat(
  self : ComponentActivity,
  params : T,
) -> Unit {
  m_component_activity__set_picture_in_picture_params_picture_in_picture_params_compat.invoke_void_obj(
    self.0,
    params.as_picture_in_picture_params_compat().as_jobject(),
  )
}

///|
let m_component_activity__start_activity_for_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"startActivityForResult", b"(Landroid/content/Intent;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#startActivityForResult(android.content.Intent,%20int)>
pub fn[T : @AndroidContent.IsIntent] ComponentActivity::start_activity_for_result(
  self : ComponentActivity,
  intent : T,
  request_code : Int32,
) -> Unit {
  m_component_activity__start_activity_for_result.invoke_void_obj_i32(
    self.0,
    intent.as_intent().as_jobject(),
    request_code,
  )
}

///|
let m_component_activity__start_activity_for_result_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"startActivityForResult", b"(Landroid/content/Intent;ILandroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#startActivityForResult(android.content.Intent,%20int,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] ComponentActivity::start_activity_for_result_bundle(
  self : ComponentActivity,
  intent : T0,
  request_code : Int32,
  options : T2?,
) -> Unit {
  let args = m_component_activity__start_activity_for_result_bundle.borrow_args(
    3,
  )
  let held0 = intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, request_code)
  let held2 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  m_component_activity__start_activity_for_result_bundle.invoke_void(
    self.0,
    args,
  )
  m_component_activity__start_activity_for_result_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_component_activity__start_intent_sender_for_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"startIntentSenderForResult", b"(Landroid/content/IntentSender;ILandroid/content/Intent;III)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#startIntentSenderForResult(android.content.IntentSender,%20int,%20android.content.Intent,%20int,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsIntentSender, T2 : @AndroidContent.IsIntent] ComponentActivity::start_intent_sender_for_result(
  self : ComponentActivity,
  intent : T0,
  request_code : Int32,
  fill_in_intent : T2?,
  flags_mask : Int32,
  flags_values : Int32,
  extra_flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  let args = m_component_activity__start_intent_sender_for_result.borrow_args(6)
  let held0 = intent.as_intent_sender().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, request_code)
  let held2 = match fill_in_intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  args.set_obj(2, held2)
  args.set_i32(3, flags_mask)
  args.set_i32(4, flags_values)
  args.set_i32(5, extra_flags)
  m_component_activity__start_intent_sender_for_result.invoke_void(self.0, args)
  m_component_activity__start_intent_sender_for_result.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
let m_component_activity__start_intent_sender_for_result_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"startIntentSenderForResult", b"(Landroid/content/IntentSender;ILandroid/content/Intent;IIILandroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#startIntentSenderForResult(android.content.IntentSender,%20int,%20android.content.Intent,%20int,%20int,%20int,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntentSender,
  T2 : @AndroidContent.IsIntent,
  T6 : @AndroidOs.IsBundle,
] ComponentActivity::start_intent_sender_for_result_bundle(
  self : ComponentActivity,
  intent : T0,
  request_code : Int32,
  fill_in_intent : T2?,
  flags_mask : Int32,
  flags_values : Int32,
  extra_flags : Int32,
  options : T6?,
) -> Unit raise @JniRuntime.JniError {
  let args = m_component_activity__start_intent_sender_for_result_bundle.borrow_args(
    7,
  )
  let held0 = intent.as_intent_sender().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, request_code)
  let held2 = match fill_in_intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  args.set_obj(2, held2)
  args.set_i32(3, flags_mask)
  args.set_i32(4, flags_values)
  args.set_i32(5, extra_flags)
  let held6 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(6, held6)
  m_component_activity__start_intent_sender_for_result_bundle.invoke_void(
    self.0,
    args,
  )
  m_component_activity__start_intent_sender_for_result_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held6)
  @JniRuntime.check_jni()
}

///|
let m_component_activity__view_model_store : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity", b"getViewModelStore", b"()Landroidx/lifecycle/ViewModelStore;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity#getViewModelStore()>
pub fn ComponentActivity::view_model_store(
  self : ComponentActivity,
) -> @AndroidxLifecycle.ViewModelStore {
  let value = m_component_activity__view_model_store.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxLifecycle.ViewModelStore::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxLifecycle.ViewModelStore::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ComponentActivity::cast(
  obj : T,
) -> ComponentActivity? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/ComponentActivity#putExtraData(androidx.core.app.ComponentActivity.ExtraData)>
pub fn[T : @AndroidxCoreApp.IsComponentActivity_ExtraData] ComponentActivity::put_extra_data(
  self : ComponentActivity,
  extra_data : T,
) -> Unit {
  self.as_core_component_activity().put_extra_data(extra_data)
}

///|
/// signature: <T:Landroidx/core/app/ComponentActivity$ExtraData;>(Ljava/lang/Class<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/androidx/core/app/ComponentActivity#getExtraData(java.lang.Class)>
pub fn[T : @JniRuntime.JavaObject] ComponentActivity::get_extra_data(
  self : ComponentActivity,
  extra_data_class : @JavaLang.Class[T],
) -> T? {
  self.as_core_component_activity().get_extra_data(extra_data_class)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/ComponentActivity#superDispatchKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ComponentActivity::super_dispatch_key_event(
  self : ComponentActivity,
  event : T,
) -> Bool {
  self.as_core_component_activity().super_dispatch_key_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/ComponentActivity#dispatchKeyShortcutEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ComponentActivity::dispatch_key_shortcut_event(
  self : ComponentActivity,
  event : T,
) -> Bool {
  self.as_core_component_activity().dispatch_key_shortcut_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/ComponentActivity#dispatchKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ComponentActivity::dispatch_key_event(
  self : ComponentActivity,
  event : T,
) -> Bool {
  self.as_core_component_activity().dispatch_key_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/ComponentActivity#shouldDumpInternalState(java.lang.String[])>
pub fn ComponentActivity::should_dump_internal_state(
  self : ComponentActivity,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Bool {
  self.as_core_component_activity().should_dump_internal_state(args_)
}

///|
/// Returns the intent that started this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getIntent()>
pub fn ComponentActivity::intent(
  self : ComponentActivity,
) -> @AndroidContent.Intent? {
  self.as_activity().intent()
}

///|
/// Changes the intent returned by `#getIntent`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setIntent(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ComponentActivity::set_intent(
  self : ComponentActivity,
  new_intent : T,
) -> Unit {
  self.as_activity().set_intent(new_intent)
}

///|
/// Returns the ComponentCaller instance of the app that launched this activity with the intent from `#getIntent()`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#getCaller()>
pub fn ComponentActivity::caller(
  self : ComponentActivity,
) -> @AndroidApp.ComponentCaller? raise @JniRuntime.JniError {
  self.as_activity().caller()
}

///|
/// Changes the intent returned by `#getIntent`, and ComponentCaller returned by `#getCaller`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setIntent(android.content.Intent,%20android.app.ComponentCaller)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidApp.IsComponentCaller] ComponentActivity::set_intent_component_caller(
  self : ComponentActivity,
  new_intent : T0?,
  new_caller : T1?,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().set_intent_component_caller(new_intent, new_caller)
}

///|
/// Sets the `android.content.LocusId` for this activity.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setLocusContext(android.content.LocusId,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsLocusId, T1 : @AndroidOs.IsBundle] ComponentActivity::set_locus_context(
  self : ComponentActivity,
  locus_id : T0?,
  bundle : T1?,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().set_locus_context(locus_id, bundle)
}

///|
/// Return the application that owns this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getApplication()>
pub fn ComponentActivity::application(
  self : ComponentActivity,
) -> @AndroidApp.Application? {
  self.as_activity().application()
}

///|
/// Whether this is a child `Activity` of an `ActivityGroup`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isChild()>
pub fn ComponentActivity::is_child(self : ComponentActivity) -> Bool {
  self.as_activity().is_child()
}

///|
/// Returns the parent `Activity` if this is a child `Activity` of an `ActivityGroup`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getParent()>
pub fn ComponentActivity::parent(
  self : ComponentActivity,
) -> @AndroidApp.Activity? {
  self.as_activity().parent()
}

///|
/// Retrieve the window manager for showing custom windows.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getWindowManager()>
pub fn ComponentActivity::window_manager(
  self : ComponentActivity,
) -> @AndroidView.WindowManager {
  self.as_activity().window_manager()
}

///|
/// Retrieve the current `android.view.Window` for the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getWindow()>
pub fn ComponentActivity::window(
  self : ComponentActivity,
) -> @AndroidView.Window {
  self.as_activity().window()
}

///|
/// Return the LoaderManager for this activity, creating it if needed.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getLoaderManager()>
pub fn ComponentActivity::loader_manager(
  self : ComponentActivity,
) -> @AndroidApp.LoaderManager? {
  self.as_activity().loader_manager()
}

///|
/// Calls `android.view.Window#getCurrentFocus` on the Window of this Activity to return the currently focused view.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getCurrentFocus()>
pub fn ComponentActivity::current_focus(
  self : ComponentActivity,
) -> @AndroidView.View? {
  self.as_activity().current_focus()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#attachBaseContext(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] ComponentActivity::attach_base_context(
  self : ComponentActivity,
  new_base : T,
) -> Unit {
  self.as_activity().attach_base_context(new_base)
}

///|
/// Register an `Application.ActivityLifecycleCallbacks` instance that receives lifecycle callbacks for only this Activity.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#registerActivityLifecycleCallbacks(android.app.Application.ActivityLifecycleCallbacks)>
pub fn[T : @AndroidApp.IsApplication_ActivityLifecycleCallbacks] ComponentActivity::register_activity_lifecycle_callbacks(
  self : ComponentActivity,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().register_activity_lifecycle_callbacks(callback)
}

///|
/// Unregister an `Application.ActivityLifecycleCallbacks` previously registered with `#registerActivityLifecycleCallbacks`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#unregisterActivityLifecycleCallbacks(android.app.Application.ActivityLifecycleCallbacks)>
pub fn[T : @AndroidApp.IsApplication_ActivityLifecycleCallbacks] ComponentActivity::unregister_activity_lifecycle_callbacks(
  self : ComponentActivity,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().unregister_activity_lifecycle_callbacks(callback)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#registerComponentCallbacks(android.content.ComponentCallbacks)>
pub fn[T : @AndroidContent.IsComponentCallbacks] ComponentActivity::register_component_callbacks(
  self : ComponentActivity,
  callback : T,
) -> Unit {
  self.as_activity().register_component_callbacks(callback)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#unregisterComponentCallbacks(android.content.ComponentCallbacks)>
pub fn[T : @AndroidContent.IsComponentCallbacks] ComponentActivity::unregister_component_callbacks(
  self : ComponentActivity,
  callback : T,
) -> Unit {
  self.as_activity().unregister_component_callbacks(callback)
}

///|
/// Get the interface that activity use to talk to the splash screen.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#getSplashScreen()>
pub fn ComponentActivity::splash_screen(
  self : ComponentActivity,
) -> @AndroidWindow.SplashScreen raise @JniRuntime.JniError {
  self.as_activity().splash_screen()
}

///|
/// Same as `#onCreate(android.os.Bundle)` but called for those activities created with the attribute `android.R.attr#persistableMode` set to persistAcrossReboots.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreate(android.os.Bundle,%20android.os.PersistableBundle)>
pub fn[T0 : @AndroidOs.IsBundle, T1 : @AndroidOs.IsPersistableBundle] ComponentActivity::on_create_persistable_bundle(
  self : ComponentActivity,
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
pub fn[T : @AndroidOs.IsBundle] ComponentActivity::on_restore_instance_state(
  self : ComponentActivity,
  saved_instance_state : T,
) -> Unit {
  self.as_activity().on_restore_instance_state(saved_instance_state)
}

///|
/// This is the same as `#onRestoreInstanceState(Bundle)` but is called for activities created with the attribute `android.R.attr#persistableMode` set to persistAcrossReboots.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onRestoreInstanceState(android.os.Bundle,%20android.os.PersistableBundle)>
pub fn[T0 : @AndroidOs.IsBundle, T1 : @AndroidOs.IsPersistableBundle] ComponentActivity::on_restore_instance_state_persistable_bundle(
  self : ComponentActivity,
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
/// Called when activity start-up is complete (after `#onStart` and `#onRestoreInstanceState` have been called).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPostCreate(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ComponentActivity::on_post_create(
  self : ComponentActivity,
  saved_instance_state : T?,
) -> Unit {
  self.as_activity().on_post_create(saved_instance_state)
}

///|
/// This is the same as `#onPostCreate(Bundle)` but is called for activities created with the attribute `android.R.attr#persistableMode` set to persistAcrossReboots.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPostCreate(android.os.Bundle,%20android.os.PersistableBundle)>
pub fn[T0 : @AndroidOs.IsBundle, T1 : @AndroidOs.IsPersistableBundle] ComponentActivity::on_post_create_persistable_bundle(
  self : ComponentActivity,
  saved_instance_state : T0?,
  persistent_state : T1?,
) -> Unit {
  self
  .as_activity()
  .on_post_create_persistable_bundle(saved_instance_state, persistent_state)
}

///|
/// Called after `#onCreate` &mdash; or after `#onRestart` when the activity had been stopped, but is now again being displayed to the user.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onStart()>
pub fn ComponentActivity::on_start(self : ComponentActivity) -> Unit {
  self.as_activity().on_start()
}

///|
/// Called after `#onStop` when the current activity is being re-displayed to the user (the user has navigated back to it).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onRestart()>
pub fn ComponentActivity::on_restart(self : ComponentActivity) -> Unit {
  self.as_activity().on_restart()
}

///|
/// Called when an `#onResume` is coming up, prior to other pre-resume callbacks such as `#onNewIntent` and `#onActivityResult`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onStateNotSaved()>
pub fn ComponentActivity::on_state_not_saved(self : ComponentActivity) -> Unit {
  self.as_activity().on_state_not_saved()
}

///|
/// Called after `#onRestoreInstanceState`, `#onRestart`, or `#onPause`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onResume()>
pub fn ComponentActivity::on_resume(self : ComponentActivity) -> Unit {
  self.as_activity().on_resume()
}

///|
/// Called when activity resume is complete (after `#onResume` has been called).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPostResume()>
pub fn ComponentActivity::on_post_resume(self : ComponentActivity) -> Unit {
  self.as_activity().on_post_resume()
}

///|
/// Called when activity gets or loses the top resumed position in the system.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onTopResumedActivityChanged(boolean)>
pub fn ComponentActivity::on_top_resumed_activity_changed(
  self : ComponentActivity,
  is_top_resumed_activity : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().on_top_resumed_activity_changed(is_top_resumed_activity)
}

///|
/// Check whether this activity is running as part of a voice interaction with the user.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isVoiceInteraction()>
pub fn ComponentActivity::is_voice_interaction(
  self : ComponentActivity,
) -> Bool {
  self.as_activity().is_voice_interaction()
}

///|
/// Like `#isVoiceInteraction`, but only returns `true` if this is also the root of a voice interaction.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isVoiceInteractionRoot()>
pub fn ComponentActivity::is_voice_interaction_root(
  self : ComponentActivity,
) -> Bool {
  self.as_activity().is_voice_interaction_root()
}

///|
/// Retrieve the active `VoiceInteractor` that the user is going through to interact with this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getVoiceInteractor()>
pub fn ComponentActivity::voice_interactor(
  self : ComponentActivity,
) -> @AndroidApp.VoiceInteractor? {
  self.as_activity().voice_interactor()
}

///|
/// Queries whether the currently enabled voice interaction service supports returning a voice interactor for use by the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isLocalVoiceInteractionSupported()>
pub fn ComponentActivity::is_local_voice_interaction_supported(
  self : ComponentActivity,
) -> Bool {
  self.as_activity().is_local_voice_interaction_supported()
}

///|
/// Starts a local voice interaction session.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startLocalVoiceInteraction(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ComponentActivity::start_local_voice_interaction(
  self : ComponentActivity,
  private_options : T,
) -> Unit {
  self.as_activity().start_local_voice_interaction(private_options)
}

///|
/// Callback to indicate that `#startLocalVoiceInteraction(Bundle)` has resulted in a voice interaction session being started.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onLocalVoiceInteractionStarted()>
pub fn ComponentActivity::on_local_voice_interaction_started(
  self : ComponentActivity,
) -> Unit {
  self.as_activity().on_local_voice_interaction_started()
}

///|
/// Callback to indicate that the local voice interaction has stopped either because it was requested through a call to `#stopLocalVoiceInteraction()` or because it was canceled by the
/// Docs: <https://developer.android.com/reference/android/app/Activity#onLocalVoiceInteractionStopped()>
pub fn ComponentActivity::on_local_voice_interaction_stopped(
  self : ComponentActivity,
) -> Unit {
  self.as_activity().on_local_voice_interaction_stopped()
}

///|
/// Request to terminate the current voice interaction that was previously started using `#startLocalVoiceInteraction(Bundle)`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#stopLocalVoiceInteraction()>
pub fn ComponentActivity::stop_local_voice_interaction(
  self : ComponentActivity,
) -> Unit {
  self.as_activity().stop_local_voice_interaction()
}

///|
/// Same as `#onNewIntent(Intent)`, but with an extra parameter for the ComponentCaller instance associated with the app that sent the intent.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onNewIntent(android.content.Intent,%20android.app.ComponentCaller)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidApp.IsComponentCaller] ComponentActivity::on_new_intent_component_caller(
  self : ComponentActivity,
  intent : T0,
  caller : T1,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().on_new_intent_component_caller(intent, caller)
}

///|
/// This is the same as `#onSaveInstanceState` but is called for activities created with the attribute `android.R.attr#persistableMode` set to persistAcrossReboots.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onSaveInstanceState(android.os.Bundle,%20android.os.PersistableBundle)>
pub fn[T0 : @AndroidOs.IsBundle, T1 : @AndroidOs.IsPersistableBundle] ComponentActivity::on_save_instance_state_persistable_bundle(
  self : ComponentActivity,
  out_state : T0,
  out_persistent_state : T1,
) -> Unit {
  self
  .as_activity()
  .on_save_instance_state_persistable_bundle(out_state, out_persistent_state)
}

///|
/// Called as part of the activity lifecycle when the user no longer actively interacts with the activity, but it is still visible on screen.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPause()>
pub fn ComponentActivity::on_pause(self : ComponentActivity) -> Unit {
  self.as_activity().on_pause()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateThumbnail(android.graphics.Bitmap,%20android.graphics.Canvas)>
pub fn[T0 : @AndroidGraphics.IsBitmap, T1 : @AndroidGraphics.IsCanvas] ComponentActivity::on_create_thumbnail(
  self : ComponentActivity,
  out_bitmap : T0,
  canvas : T1,
) -> Bool {
  self.as_activity().on_create_thumbnail(out_bitmap, canvas)
}

///|
/// Generate a new description for this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateDescription()>
pub fn ComponentActivity::on_create_description(
  self : ComponentActivity,
) -> @JavaLang.CharSequence? {
  self.as_activity().on_create_description()
}

///|
/// This is called when the user is requesting an assist, to build a full `Intent#ACTION_ASSIST` Intent with all of the context of the current application.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onProvideAssistData(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ComponentActivity::on_provide_assist_data(
  self : ComponentActivity,
  data : T,
) -> Unit {
  self.as_activity().on_provide_assist_data(data)
}

///|
/// This is called when the user is requesting an assist, to provide references to content related to the current activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onProvideAssistContent(android.app.assist.AssistContent)>
pub fn[T : @AndroidAppAssist.IsAssistContent] ComponentActivity::on_provide_assist_content(
  self : ComponentActivity,
  out_content : T,
) -> Unit {
  self.as_activity().on_provide_assist_content(out_content)
}

///|
/// Returns the list of direct actions supported by the app.
/// signature: (Landroid/os/CancellationSignal;Ljava/util/function/Consumer<Ljava/util/List<Landroid/app/DirectAction;>;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onGetDirectActions(android.os.CancellationSignal,%20java.util.function.Consumer)>
pub fn[T0 : @AndroidOs.IsCancellationSignal, T1 : @JavaUtilFunction.IsConsumer] ComponentActivity::on_get_direct_actions(
  self : ComponentActivity,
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
] ComponentActivity::on_perform_direct_action(
  self : ComponentActivity,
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
pub fn ComponentActivity::request_show_keyboard_shortcuts(
  self : ComponentActivity,
) -> Unit {
  self.as_activity().request_show_keyboard_shortcuts()
}

///|
/// Dismiss the Keyboard Shortcuts screen.
/// Docs: <https://developer.android.com/reference/android/app/Activity#dismissKeyboardShortcutsHelper()>
pub fn ComponentActivity::dismiss_keyboard_shortcuts_helper(
  self : ComponentActivity,
) -> Unit {
  self.as_activity().dismiss_keyboard_shortcuts_helper()
}

///|
/// signature: (Ljava/util/List<Landroid/view/KeyboardShortcutGroup;>;Landroid/view/Menu;I)V
/// Docs: <https://developer.android.com/reference/android/app/Activity#onProvideKeyboardShortcuts(java.util.List,%20android.view.Menu,%20int)>
pub fn[T0 : @JavaUtil.IsList, T1 : @AndroidView.IsMenu] ComponentActivity::on_provide_keyboard_shortcuts(
  self : ComponentActivity,
  data : T0,
  menu : T1,
  device_id : Int32,
) -> Unit {
  self.as_activity().on_provide_keyboard_shortcuts(data, menu, device_id)
}

///|
/// Ask to have the current assistant shown to the user.
/// Docs: <https://developer.android.com/reference/android/app/Activity#showAssist(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ComponentActivity::show_assist(
  self : ComponentActivity,
  args_ : T,
) -> Bool {
  self.as_activity().show_assist(args_)
}

///|
/// Called when you are no longer visible to the user.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onStop()>
pub fn ComponentActivity::on_stop(self : ComponentActivity) -> Unit {
  self.as_activity().on_stop()
}

///|
/// Perform any final cleanup before an activity is destroyed.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onDestroy()>
pub fn ComponentActivity::on_destroy(self : ComponentActivity) -> Unit {
  self.as_activity().on_destroy()
}

///|
/// Returns true if the activity is currently in multi-window mode.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isInMultiWindowMode()>
pub fn ComponentActivity::is_in_multi_window_mode(
  self : ComponentActivity,
) -> Bool {
  self.as_activity().is_in_multi_window_mode()
}

///|
/// Returns true if the activity is currently in picture-in-picture mode.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isInPictureInPictureMode()>
pub fn ComponentActivity::is_in_picture_in_picture_mode(
  self : ComponentActivity,
) -> Bool {
  self.as_activity().is_in_picture_in_picture_mode()
}

///|
/// Puts the activity in picture-in-picture mode if possible in the current system state.
/// Docs: <https://developer.android.com/reference/android/app/Activity#enterPictureInPictureMode()>
pub fn ComponentActivity::enter_picture_in_picture_mode(
  self : ComponentActivity,
) -> Unit {
  self.as_activity().enter_picture_in_picture_mode()
}

///|
/// Puts the activity in picture-in-picture mode if possible in the current system state.
/// Docs: <https://developer.android.com/reference/android/app/Activity#enterPictureInPictureMode(android.app.PictureInPictureParams)>
pub fn[T : @AndroidApp.IsPictureInPictureParams] ComponentActivity::enter_picture_in_picture_mode_picture_in_picture_params(
  self : ComponentActivity,
  params : T,
) -> Bool {
  self
  .as_activity()
  .enter_picture_in_picture_mode_picture_in_picture_params(params)
}

///|
/// Updates the properties of the picture-in-picture activity, or sets it to be used later when `#enterPictureInPictureMode()` is called.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setPictureInPictureParams(android.app.PictureInPictureParams)>
pub fn[T : @AndroidApp.IsPictureInPictureParams] ComponentActivity::set_picture_in_picture_params(
  self : ComponentActivity,
  params : T,
) -> Unit {
  self.as_activity().set_picture_in_picture_params(params)
}

///|
/// Return the number of actions that will be displayed in the picture-in-picture UI when the user interacts with the activity currently in picture-in-picture mode.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getMaxNumPictureInPictureActions()>
pub fn ComponentActivity::max_num_picture_in_picture_actions(
  self : ComponentActivity,
) -> Int32 {
  self.as_activity().max_num_picture_in_picture_actions()
}

///|
/// This method is called by the system in various cases where picture in picture mode should be entered if supported.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPictureInPictureRequested()>
pub fn ComponentActivity::on_picture_in_picture_requested(
  self : ComponentActivity,
) -> Bool raise @JniRuntime.JniError {
  self.as_activity().on_picture_in_picture_requested()
}

///|
/// Request to put the activity into fullscreen.
/// signature: (ILandroid/os/OutcomeReceiver<Ljava/lang/Void;Ljava/lang/Throwable;>;)V
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#requestFullscreenMode(int,%20android.os.OutcomeReceiver)>
pub fn[T : @AndroidOs.IsOutcomeReceiver] ComponentActivity::request_fullscreen_mode(
  self : ComponentActivity,
  request : Int32,
  approval_callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().request_fullscreen_mode(request, approval_callback)
}

///|
/// Specifies a preference to dock big overlays like the expanded picture-in-picture on TV (see `PictureInPictureParams.Builder#setExpandedAspectRatio`).
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setShouldDockBigOverlays(boolean)>
pub fn ComponentActivity::set_should_dock_big_overlays(
  self : ComponentActivity,
  should_dock_big_overlays : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().set_should_dock_big_overlays(should_dock_big_overlays)
}

///|
/// Returns whether big overlays should be docked next to the activity as set by `#setShouldDockBigOverlays`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#shouldDockBigOverlays()>
pub fn ComponentActivity::should_dock_big_overlays(
  self : ComponentActivity,
) -> Bool raise @JniRuntime.JniError {
  self.as_activity().should_dock_big_overlays()
}

///|
/// If this activity is being destroyed because it can not handle a configuration parameter being changed (and thus its `#onConfigurationChanged(Configuration)` method is not being called),
/// Docs: <https://developer.android.com/reference/android/app/Activity#getChangingConfigurations()>
pub fn ComponentActivity::changing_configurations(
  self : ComponentActivity,
) -> Int32 {
  self.as_activity().changing_configurations()
}

///|
/// Retrieve the non-configuration instance data that was previously returned by `#onRetainNonConfigurationInstance()`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getLastNonConfigurationInstance()>
pub fn ComponentActivity::last_non_configuration_instance(
  self : ComponentActivity,
) -> @JavaLang.Object? {
  self.as_activity().last_non_configuration_instance()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onLowMemory()>
pub fn ComponentActivity::on_low_memory(self : ComponentActivity) -> Unit {
  self.as_activity().on_low_memory()
}

///|
/// Return the FragmentManager for interacting with fragments associated with this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getFragmentManager()>
pub fn ComponentActivity::fragment_manager(
  self : ComponentActivity,
) -> @AndroidApp.FragmentManager? {
  self.as_activity().fragment_manager()
}

///|
/// Called when a Fragment is being attached to this activity, immediately after the call to its `Fragment#onAttach Fragment.onAttach()` method and before `Fragment#onCreate Fragment.onCreate()`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onAttachFragment(android.app.Fragment)>
pub fn[T : @AndroidApp.IsFragment] ComponentActivity::on_attach_fragment(
  self : ComponentActivity,
  fragment : T,
) -> Unit {
  self.as_activity().on_attach_fragment(fragment)
}

///|
/// Wrapper around `ContentResolver#query(android.net.Uri , String[], String, String[], String)` that gives the resulting `Cursor` to call `#startManagingCursor` so that the activity will
/// Docs: <https://developer.android.com/reference/android/app/Activity#managedQuery(android.net.Uri,%20java.lang.String[],%20java.lang.String,%20java.lang.String[],%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] ComponentActivity::managed_query(
  self : ComponentActivity,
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
pub fn[T : @AndroidDatabase.IsCursor] ComponentActivity::start_managing_cursor(
  self : ComponentActivity,
  c : T,
) -> Unit {
  self.as_activity().start_managing_cursor(c)
}

///|
/// Given a Cursor that was previously given to `#startManagingCursor`, stop the activity's management of that cursor.
/// Docs: <https://developer.android.com/reference/android/app/Activity#stopManagingCursor(android.database.Cursor)>
pub fn[T : @AndroidDatabase.IsCursor] ComponentActivity::stop_managing_cursor(
  self : ComponentActivity,
  c : T,
) -> Unit {
  self.as_activity().stop_managing_cursor(c)
}

///|
/// Finds a view that was identified by the `android:id` XML attribute that was processed in `#onCreate`.
/// signature: <T:Landroid/view/View;>(I)TT;
/// Docs: <https://developer.android.com/reference/android/app/Activity#findViewById(int)>
pub fn ComponentActivity::find_view_by_id(
  self : ComponentActivity,
  id : Int32,
) -> @AndroidView.View? {
  self.as_activity().find_view_by_id(id)
}

///|
/// Finds a view that was identified by the `android:id` XML attribute that was processed in `#onCreate`, or throws an IllegalArgumentException if the ID is invalid, or there is no matching
/// signature: <T:Landroid/view/View;>(I)TT;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#requireViewById(int)>
pub fn ComponentActivity::require_view_by_id(
  self : ComponentActivity,
  id : Int32,
) -> @AndroidView.View raise @JniRuntime.JniError {
  self.as_activity().require_view_by_id(id)
}

///|
/// Retrieve a reference to this activity's ActionBar.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getActionBar()>
pub fn ComponentActivity::action_bar(
  self : ComponentActivity,
) -> @AndroidApp.ActionBar? {
  self.as_activity().action_bar()
}

///|
/// Set a `android.widget.Toolbar Toolbar` to act as the `ActionBar` for this Activity window.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setActionBar(android.widget.Toolbar)>
pub fn[T : @AndroidWidget.IsToolbar] ComponentActivity::set_action_bar(
  self : ComponentActivity,
  toolbar : T?,
) -> Unit {
  self.as_activity().set_action_bar(toolbar)
}

///|
/// Retrieve the `TransitionManager` responsible for default transitions in this window.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getContentTransitionManager()>
pub fn ComponentActivity::content_transition_manager(
  self : ComponentActivity,
) -> @AndroidTransition.TransitionManager? {
  self.as_activity().content_transition_manager()
}

///|
/// Set the `TransitionManager` to use for default transitions in this window.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setContentTransitionManager(android.transition.TransitionManager)>
pub fn[T : @AndroidTransition.IsTransitionManager] ComponentActivity::set_content_transition_manager(
  self : ComponentActivity,
  tm : T,
) -> Unit {
  self.as_activity().set_content_transition_manager(tm)
}

///|
/// Retrieve the `Scene` representing this window's current content.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getContentScene()>
pub fn ComponentActivity::content_scene(
  self : ComponentActivity,
) -> @AndroidTransition.Scene? {
  self.as_activity().content_scene()
}

///|
/// Sets whether this activity is finished when touched outside its window's bounds.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setFinishOnTouchOutside(boolean)>
pub fn ComponentActivity::set_finish_on_touch_outside(
  self : ComponentActivity,
  finish : Bool,
) -> Unit {
  self.as_activity().set_finish_on_touch_outside(finish)
}

///|
/// Select the default key handling for this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setDefaultKeyMode(int)>
pub fn ComponentActivity::set_default_key_mode(
  self : ComponentActivity,
  mode : Int32,
) -> Unit {
  self.as_activity().set_default_key_mode(mode)
}

///|
/// Called when a key was pressed down and not handled by any of the views inside of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onKeyDown(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ComponentActivity::on_key_down(
  self : ComponentActivity,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_activity().on_key_down(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyLongPress(int, KeyEvent)` KeyEvent.Callback.onKeyLongPress()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onKeyLongPress(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ComponentActivity::on_key_long_press(
  self : ComponentActivity,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_activity().on_key_long_press(key_code, event)
}

///|
/// Called when a key was released and not handled by any of the views inside of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onKeyUp(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ComponentActivity::on_key_up(
  self : ComponentActivity,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_activity().on_key_up(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyMultiple(int, int, KeyEvent)` KeyEvent.Callback.onKeyMultiple()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onKeyMultiple(int,%20int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ComponentActivity::on_key_multiple(
  self : ComponentActivity,
  key_code : Int32,
  repeat_count : Int32,
  event : T,
) -> Bool {
  self.as_activity().on_key_multiple(key_code, repeat_count, event)
}

///|
/// Called when a key shortcut event is not handled by any of the views in the Activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onKeyShortcut(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ComponentActivity::on_key_shortcut(
  self : ComponentActivity,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_activity().on_key_shortcut(key_code, event)
}

///|
/// Called when a touch screen event was not handled by any of the views inside of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ComponentActivity::on_touch_event(
  self : ComponentActivity,
  event : T,
) -> Bool {
  self.as_activity().on_touch_event(event)
}

///|
/// Called when the trackball was moved and not handled by any of the views inside of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ComponentActivity::on_trackball_event(
  self : ComponentActivity,
  event : T,
) -> Bool {
  self.as_activity().on_trackball_event(event)
}

///|
/// Called when a generic motion event was not handled by any of the views inside of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ComponentActivity::on_generic_motion_event(
  self : ComponentActivity,
  event : T,
) -> Bool {
  self.as_activity().on_generic_motion_event(event)
}

///|
/// Called whenever a key, touch, or trackball event is dispatched to the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onUserInteraction()>
pub fn ComponentActivity::on_user_interaction(self : ComponentActivity) -> Unit {
  self.as_activity().on_user_interaction()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onWindowAttributesChanged(android.view.WindowManager.LayoutParams)>
pub fn[T : @AndroidView.IsWindowManager_LayoutParams] ComponentActivity::on_window_attributes_changed(
  self : ComponentActivity,
  params : T,
) -> Unit {
  self.as_activity().on_window_attributes_changed(params)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onContentChanged()>
pub fn ComponentActivity::on_content_changed(self : ComponentActivity) -> Unit {
  self.as_activity().on_content_changed()
}

///|
/// Called when the current `Window` of the activity gains or loses focus.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onWindowFocusChanged(boolean)>
pub fn ComponentActivity::on_window_focus_changed(
  self : ComponentActivity,
  has_focus : Bool,
) -> Unit {
  self.as_activity().on_window_focus_changed(has_focus)
}

///|
/// Called when the main window associated with the activity has been attached to the window manager.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onAttachedToWindow()>
pub fn ComponentActivity::on_attached_to_window(
  self : ComponentActivity,
) -> Unit {
  self.as_activity().on_attached_to_window()
}

///|
/// Called when the main window associated with the activity has been detached from the window manager.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onDetachedFromWindow()>
pub fn ComponentActivity::on_detached_from_window(
  self : ComponentActivity,
) -> Unit {
  self.as_activity().on_detached_from_window()
}

///|
/// Returns true if this activity's main window currently has window focus.
/// Docs: <https://developer.android.com/reference/android/app/Activity#hasWindowFocus()>
pub fn ComponentActivity::has_window_focus(self : ComponentActivity) -> Bool {
  self.as_activity().has_window_focus()
}

///|
/// Called to process touch screen events.
/// Docs: <https://developer.android.com/reference/android/app/Activity#dispatchTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ComponentActivity::dispatch_touch_event(
  self : ComponentActivity,
  ev : T,
) -> Bool {
  self.as_activity().dispatch_touch_event(ev)
}

///|
/// Called to process trackball events.
/// Docs: <https://developer.android.com/reference/android/app/Activity#dispatchTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ComponentActivity::dispatch_trackball_event(
  self : ComponentActivity,
  ev : T,
) -> Bool {
  self.as_activity().dispatch_trackball_event(ev)
}

///|
/// Called to process generic motion events.
/// Docs: <https://developer.android.com/reference/android/app/Activity#dispatchGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ComponentActivity::dispatch_generic_motion_event(
  self : ComponentActivity,
  ev : T,
) -> Bool {
  self.as_activity().dispatch_generic_motion_event(ev)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#dispatchPopulateAccessibilityEvent(android.view.accessibility.AccessibilityEvent)>
pub fn[T : @AndroidViewAccessibility.IsAccessibilityEvent] ComponentActivity::dispatch_populate_accessibility_event(
  self : ComponentActivity,
  event : T,
) -> Bool {
  self.as_activity().dispatch_populate_accessibility_event(event)
}

///|
/// Default implementation of `android.view.Window.Callback#onCreatePanelView` for activities.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreatePanelView(int)>
pub fn ComponentActivity::on_create_panel_view(
  self : ComponentActivity,
  feature_id : Int32,
) -> @AndroidView.View? {
  self.as_activity().on_create_panel_view(feature_id)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onMenuOpened(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] ComponentActivity::on_menu_opened(
  self : ComponentActivity,
  feature_id : Int32,
  menu : T,
) -> Bool {
  self.as_activity().on_menu_opened(feature_id, menu)
}

///|
/// Declare that the options menu has changed, so should be recreated.
/// Docs: <https://developer.android.com/reference/android/app/Activity#invalidateOptionsMenu()>
pub fn ComponentActivity::invalidate_options_menu(
  self : ComponentActivity,
) -> Unit {
  self.as_activity().invalidate_options_menu()
}

///|
/// Initialize the contents of the Activity's standard options menu.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] ComponentActivity::on_create_options_menu(
  self : ComponentActivity,
  menu : T,
) -> Bool {
  self.as_activity().on_create_options_menu(menu)
}

///|
/// Prepare the Screen's standard options menu to be displayed.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPrepareOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] ComponentActivity::on_prepare_options_menu(
  self : ComponentActivity,
  menu : T,
) -> Bool {
  self.as_activity().on_prepare_options_menu(menu)
}

///|
/// This hook is called whenever an item in your options menu is selected.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onOptionsItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] ComponentActivity::on_options_item_selected(
  self : ComponentActivity,
  item : T,
) -> Bool {
  self.as_activity().on_options_item_selected(item)
}

///|
/// This method is called whenever the user chooses to navigate Up within your application's activity hierarchy from the action bar.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onNavigateUp()>
pub fn ComponentActivity::on_navigate_up(self : ComponentActivity) -> Bool {
  self.as_activity().on_navigate_up()
}

///|
/// This is called when a child activity of this one attempts to navigate up.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onNavigateUpFromChild(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ComponentActivity::on_navigate_up_from_child(
  self : ComponentActivity,
  child : T,
) -> Bool {
  self.as_activity().on_navigate_up_from_child(child)
}

///|
/// Define the synthetic task stack that will be generated during Up navigation from a different task.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateNavigateUpTaskStack(android.app.TaskStackBuilder)>
pub fn[T : @AndroidApp.IsTaskStackBuilder] ComponentActivity::on_create_navigate_up_task_stack(
  self : ComponentActivity,
  builder : T,
) -> Unit {
  self.as_activity().on_create_navigate_up_task_stack(builder)
}

///|
/// Prepare the synthetic task stack that will be generated during Up navigation from a different task.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPrepareNavigateUpTaskStack(android.app.TaskStackBuilder)>
pub fn[T : @AndroidApp.IsTaskStackBuilder] ComponentActivity::on_prepare_navigate_up_task_stack(
  self : ComponentActivity,
  builder : T,
) -> Unit {
  self.as_activity().on_prepare_navigate_up_task_stack(builder)
}

///|
/// This hook is called whenever the options menu is being closed (either by the user canceling the menu with the back/menu button, or when an item is selected).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onOptionsMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] ComponentActivity::on_options_menu_closed(
  self : ComponentActivity,
  menu : T,
) -> Unit {
  self.as_activity().on_options_menu_closed(menu)
}

///|
/// Programmatically opens the options menu.
/// Docs: <https://developer.android.com/reference/android/app/Activity#openOptionsMenu()>
pub fn ComponentActivity::open_options_menu(self : ComponentActivity) -> Unit {
  self.as_activity().open_options_menu()
}

///|
/// Progammatically closes the options menu.
/// Docs: <https://developer.android.com/reference/android/app/Activity#closeOptionsMenu()>
pub fn ComponentActivity::close_options_menu(self : ComponentActivity) -> Unit {
  self.as_activity().close_options_menu()
}

///|
/// Called when a context menu for the `view` is about to be shown.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateContextMenu(android.view.ContextMenu,%20android.view.View,%20android.view.ContextMenu.ContextMenuInfo)>
pub fn[
  T0 : @AndroidView.IsContextMenu,
  T1 : @AndroidView.IsView,
  T2 : @AndroidView.IsContextMenu_ContextMenuInfo,
] ComponentActivity::on_create_context_menu(
  self : ComponentActivity,
  menu : T0,
  v : T1,
  menu_info : T2,
) -> Unit {
  self.as_activity().on_create_context_menu(menu, v, menu_info)
}

///|
/// Registers a context menu to be shown for the given view (multiple views can show the context menu).
/// Docs: <https://developer.android.com/reference/android/app/Activity#registerForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] ComponentActivity::register_for_context_menu(
  self : ComponentActivity,
  view : T,
) -> Unit {
  self.as_activity().register_for_context_menu(view)
}

///|
/// Prevents a context menu to be shown for the given view.
/// Docs: <https://developer.android.com/reference/android/app/Activity#unregisterForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] ComponentActivity::unregister_for_context_menu(
  self : ComponentActivity,
  view : T,
) -> Unit {
  self.as_activity().unregister_for_context_menu(view)
}

///|
/// Programmatically opens the context menu for a particular `view`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#openContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] ComponentActivity::open_context_menu(
  self : ComponentActivity,
  view : T,
) -> Unit {
  self.as_activity().open_context_menu(view)
}

///|
/// Programmatically closes the most recently opened context menu, if showing.
/// Docs: <https://developer.android.com/reference/android/app/Activity#closeContextMenu()>
pub fn ComponentActivity::close_context_menu(self : ComponentActivity) -> Unit {
  self.as_activity().close_context_menu()
}

///|
/// This hook is called whenever an item in a context menu is selected.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onContextItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] ComponentActivity::on_context_item_selected(
  self : ComponentActivity,
  item : T,
) -> Bool {
  self.as_activity().on_context_item_selected(item)
}

///|
/// This hook is called whenever the context menu is being closed (either by the user canceling the menu with the back/menu button, or when an item is selected).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onContextMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] ComponentActivity::on_context_menu_closed(
  self : ComponentActivity,
  menu : T,
) -> Unit {
  self.as_activity().on_context_menu_closed(menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateDialog(int)>
pub fn ComponentActivity::on_create_dialog(
  self : ComponentActivity,
  id : Int32,
) -> @AndroidApp.Dialog? {
  self.as_activity().on_create_dialog(id)
}

///|
/// Callback for creating dialogs that are managed (saved and restored) for you by the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateDialog(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ComponentActivity::on_create_dialog_bundle(
  self : ComponentActivity,
  id : Int32,
  args_ : T,
) -> @AndroidApp.Dialog? {
  self.as_activity().on_create_dialog_bundle(id, args_)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPrepareDialog(int,%20android.app.Dialog)>
pub fn[T : @AndroidApp.IsDialog] ComponentActivity::on_prepare_dialog(
  self : ComponentActivity,
  id : Int32,
  dialog : T,
) -> Unit {
  self.as_activity().on_prepare_dialog(id, dialog)
}

///|
/// Provides an opportunity to prepare a managed dialog before it is being shown.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPrepareDialog(int,%20android.app.Dialog,%20android.os.Bundle)>
pub fn[T1 : @AndroidApp.IsDialog, T2 : @AndroidOs.IsBundle] ComponentActivity::on_prepare_dialog_bundle(
  self : ComponentActivity,
  id : Int32,
  dialog : T1,
  args_ : T2,
) -> Unit {
  self.as_activity().on_prepare_dialog_bundle(id, dialog, args_)
}

///|
/// Simple version of `#showDialog(int, Bundle)` that does not take any arguments.
/// Docs: <https://developer.android.com/reference/android/app/Activity#showDialog(int)>
pub fn ComponentActivity::show_dialog(
  self : ComponentActivity,
  id : Int32,
) -> Unit {
  self.as_activity().show_dialog(id)
}

///|
/// Show a dialog managed by this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#showDialog(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ComponentActivity::show_dialog_bundle(
  self : ComponentActivity,
  id : Int32,
  args_ : T,
) -> Bool {
  self.as_activity().show_dialog_bundle(id, args_)
}

///|
/// Dismiss a dialog that was previously shown via `#showDialog(int)`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#dismissDialog(int)>
pub fn ComponentActivity::dismiss_dialog(
  self : ComponentActivity,
  id : Int32,
) -> Unit {
  self.as_activity().dismiss_dialog(id)
}

///|
/// Removes any internal references to a dialog managed by this Activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#removeDialog(int)>
pub fn ComponentActivity::remove_dialog(
  self : ComponentActivity,
  id : Int32,
) -> Unit {
  self.as_activity().remove_dialog(id)
}

///|
/// This hook is called when the user signals the desire to start a search.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onSearchRequested(android.view.SearchEvent)>
pub fn[T : @AndroidView.IsSearchEvent] ComponentActivity::on_search_requested_search_event(
  self : ComponentActivity,
  search_event : T?,
) -> Bool {
  self.as_activity().on_search_requested_search_event(search_event)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onSearchRequested()>
pub fn ComponentActivity::on_search_requested(self : ComponentActivity) -> Bool {
  self.as_activity().on_search_requested()
}

///|
/// During the onSearchRequested() callbacks, this function will return the `SearchEvent` that triggered the callback, if it exists.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getSearchEvent()>
pub fn ComponentActivity::search_event(
  self : ComponentActivity,
) -> @AndroidView.SearchEvent? {
  self.as_activity().search_event()
}

///|
/// This hook is called to launch the search UI.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startSearch(java.lang.String,%20boolean,%20android.os.Bundle,%20boolean)>
pub fn[T : @AndroidOs.IsBundle] ComponentActivity::start_search(
  self : ComponentActivity,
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
pub fn[T : @AndroidOs.IsBundle] ComponentActivity::trigger_search(
  self : ComponentActivity,
  query : String,
  app_search_data : T?,
) -> Unit {
  self.as_activity().trigger_search(query, app_search_data)
}

///|
/// Request that key events come to this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#takeKeyEvents(boolean)>
pub fn ComponentActivity::take_key_events(
  self : ComponentActivity,
  get : Bool,
) -> Unit {
  self.as_activity().take_key_events(get)
}

///|
/// Enable extended window features.
/// Docs: <https://developer.android.com/reference/android/app/Activity#requestWindowFeature(int)>
pub fn ComponentActivity::request_window_feature(
  self : ComponentActivity,
  feature_id : Int32,
) -> Bool {
  self.as_activity().request_window_feature(feature_id)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableResource`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setFeatureDrawableResource(int,%20int)>
pub fn ComponentActivity::set_feature_drawable_resource(
  self : ComponentActivity,
  feature_id : Int32,
  res_id : Int32,
) -> Unit {
  self.as_activity().set_feature_drawable_resource(feature_id, res_id)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableUri`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setFeatureDrawableUri(int,%20android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] ComponentActivity::set_feature_drawable_uri(
  self : ComponentActivity,
  feature_id : Int32,
  uri : T,
) -> Unit {
  self.as_activity().set_feature_drawable_uri(feature_id, uri)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawable(int, Drawable)`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setFeatureDrawable(int,%20android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ComponentActivity::set_feature_drawable(
  self : ComponentActivity,
  feature_id : Int32,
  drawable : T,
) -> Unit {
  self.as_activity().set_feature_drawable(feature_id, drawable)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableAlpha`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setFeatureDrawableAlpha(int,%20int)>
pub fn ComponentActivity::set_feature_drawable_alpha(
  self : ComponentActivity,
  feature_id : Int32,
  alpha : Int32,
) -> Unit {
  self.as_activity().set_feature_drawable_alpha(feature_id, alpha)
}

///|
/// Convenience for calling `android.view.Window#getLayoutInflater`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getLayoutInflater()>
pub fn ComponentActivity::layout_inflater(
  self : ComponentActivity,
) -> @AndroidView.LayoutInflater {
  self.as_activity().layout_inflater()
}

///|
/// Returns a `MenuInflater` with this context.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getMenuInflater()>
pub fn ComponentActivity::menu_inflater(
  self : ComponentActivity,
) -> @AndroidView.MenuInflater {
  self.as_activity().menu_inflater()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#setTheme(int)>
pub fn ComponentActivity::set_theme(
  self : ComponentActivity,
  resid : Int32,
) -> Unit {
  self.as_activity().set_theme(resid)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onApplyThemeResource(android.content.res.Resources.Theme,%20int,%20boolean)>
pub fn[T : @AndroidContentRes.IsResources_Theme] ComponentActivity::on_apply_theme_resource(
  self : ComponentActivity,
  theme : T,
  resid : Int32,
  first : Bool,
) -> Unit {
  self.as_activity().on_apply_theme_resource(theme, resid, first)
}

///|
/// Requests permissions to be granted to this application.
/// Docs: <https://developer.android.com/reference/android/app/Activity#requestPermissions(java.lang.String[],%20int)>
pub fn ComponentActivity::request_permissions(
  self : ComponentActivity,
  permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
  request_code : Int32,
) -> Unit {
  self.as_activity().request_permissions(permissions, request_code)
}

///|
/// Requests permissions to be granted to this application.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#requestPermissions(java.lang.String[],%20int,%20int)>
pub fn ComponentActivity::request_permissions_int(
  self : ComponentActivity,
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
pub fn ComponentActivity::on_request_permissions_result_int(
  self : ComponentActivity,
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
pub fn ComponentActivity::should_show_request_permission_rationale(
  self : ComponentActivity,
  permission : String,
) -> Bool {
  self.as_activity().should_show_request_permission_rationale(permission)
}

///|
/// Gets whether you should show UI with rationale before requesting a permission.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#shouldShowRequestPermissionRationale(java.lang.String,%20int)>
pub fn ComponentActivity::should_show_request_permission_rationale_int(
  self : ComponentActivity,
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
pub fn ComponentActivity::is_activity_transition_running(
  self : ComponentActivity,
) -> Bool {
  self.as_activity().is_activity_transition_running()
}

///|
/// Same as `#startActivity(Intent, Bundle)` with no options specified.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivity(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ComponentActivity::start_activity(
  self : ComponentActivity,
  intent : T,
) -> Unit {
  self.as_activity().start_activity(intent)
}

///|
/// Launch a new activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivity(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] ComponentActivity::start_activity_bundle(
  self : ComponentActivity,
  intent : T0,
  options : T1?,
) -> Unit {
  self.as_activity().start_activity_bundle(intent, options)
}

///|
/// Same as `#startActivities(Intent[], Bundle)` with no options specified.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivities(android.content.Intent[])>
pub fn ComponentActivity::start_activities(
  self : ComponentActivity,
  intents : @JniRuntime.JObjectArray[@AndroidContent.Intent],
) -> Unit {
  self.as_activity().start_activities(intents)
}

///|
/// Launch a new activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivities(android.content.Intent[],%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ComponentActivity::start_activities_bundle(
  self : ComponentActivity,
  intents : @JniRuntime.JObjectArray[@AndroidContent.Intent],
  options : T?,
) -> Unit {
  self.as_activity().start_activities_bundle(intents, options)
}

///|
/// Same as calling `#startIntentSender(IntentSender, Intent, int, int, int, Bundle)` with no options.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startIntentSender(android.content.IntentSender,%20android.content.Intent,%20int,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsIntentSender, T1 : @AndroidContent.IsIntent] ComponentActivity::start_intent_sender(
  self : ComponentActivity,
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
] ComponentActivity::start_intent_sender_bundle(
  self : ComponentActivity,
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
pub fn[T : @AndroidContent.IsIntent] ComponentActivity::start_activity_if_needed(
  self : ComponentActivity,
  intent : T,
  request_code : Int32,
) -> Bool {
  self.as_activity().start_activity_if_needed(intent, request_code)
}

///|
/// A special variation to launch an activity only if a new activity instance is needed to handle the given Intent.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivityIfNeeded(android.content.Intent,%20int,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] ComponentActivity::start_activity_if_needed_bundle(
  self : ComponentActivity,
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
pub fn[T : @AndroidContent.IsIntent] ComponentActivity::start_next_matching_activity(
  self : ComponentActivity,
  intent : T,
) -> Bool {
  self.as_activity().start_next_matching_activity(intent)
}

///|
/// Special version of starting an activity, for use when you are replacing other activity components.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startNextMatchingActivity(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] ComponentActivity::start_next_matching_activity_bundle(
  self : ComponentActivity,
  intent : T0,
  options : T1?,
) -> Bool {
  self.as_activity().start_next_matching_activity_bundle(intent, options)
}

///|
/// Same as calling `#startActivityFromChild(Activity, Intent, int, Bundle)` with no options.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivityFromChild(android.app.Activity,%20android.content.Intent,%20int)>
pub fn[T0 : @AndroidApp.IsActivity, T1 : @AndroidContent.IsIntent] ComponentActivity::start_activity_from_child(
  self : ComponentActivity,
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
] ComponentActivity::start_activity_from_child_bundle(
  self : ComponentActivity,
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
pub fn[T0 : @AndroidApp.IsFragment, T1 : @AndroidContent.IsIntent] ComponentActivity::start_activity_from_fragment(
  self : ComponentActivity,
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
] ComponentActivity::start_activity_from_fragment_bundle(
  self : ComponentActivity,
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
] ComponentActivity::start_intent_sender_from_child(
  self : ComponentActivity,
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
] ComponentActivity::start_intent_sender_from_child_bundle(
  self : ComponentActivity,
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
pub fn ComponentActivity::override_activity_transition(
  self : ComponentActivity,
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
pub fn ComponentActivity::override_activity_transition_int(
  self : ComponentActivity,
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
pub fn ComponentActivity::clear_override_activity_transition(
  self : ComponentActivity,
  override_type : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().clear_override_activity_transition(override_type)
}

///|
/// Call immediately after one of the flavors of `#startActivity(Intent)` or `#finish` to specify an explicit transition animation to perform next.
/// Docs: <https://developer.android.com/reference/android/app/Activity#overridePendingTransition(int,%20int)>
pub fn ComponentActivity::override_pending_transition(
  self : ComponentActivity,
  enter_anim : Int32,
  exit_anim : Int32,
) -> Unit {
  self.as_activity().override_pending_transition(enter_anim, exit_anim)
}

///|
/// Call immediately after one of the flavors of `#startActivity(Intent)` or `#finish` to specify an explicit transition animation to perform next.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#overridePendingTransition(int,%20int,%20int)>
pub fn ComponentActivity::override_pending_transition_int(
  self : ComponentActivity,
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
pub fn ComponentActivity::set_result(
  self : ComponentActivity,
  result_code : Int32,
) -> Unit {
  self.as_activity().set_result(result_code)
}

///|
/// Call this to set the result that your activity will return to its caller.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setResult(int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ComponentActivity::set_result_intent(
  self : ComponentActivity,
  result_code : Int32,
  data : T,
) -> Unit {
  self.as_activity().set_result_intent(result_code, data)
}

///|
/// Return information about who launched this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getReferrer()>
pub fn ComponentActivity::referrer(
  self : ComponentActivity,
) -> @AndroidNet.Uri? {
  self.as_activity().referrer()
}

///|
/// Override to generate the desired referrer for the content currently being shown by the app.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onProvideReferrer()>
pub fn ComponentActivity::on_provide_referrer(
  self : ComponentActivity,
) -> @AndroidNet.Uri? {
  self.as_activity().on_provide_referrer()
}

///|
/// Return the name of the package that invoked this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getCallingPackage()>
pub fn ComponentActivity::calling_package(self : ComponentActivity) -> String? {
  self.as_activity().calling_package()
}

///|
/// Return the name of the activity that invoked this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getCallingActivity()>
pub fn ComponentActivity::calling_activity(
  self : ComponentActivity,
) -> @AndroidContent.ComponentName? {
  self.as_activity().calling_activity()
}

///|
/// Returns the uid of the app that initially launched this activity.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#getLaunchedFromUid()>
pub fn ComponentActivity::launched_from_uid(
  self : ComponentActivity,
) -> Int32 raise @JniRuntime.JniError {
  self.as_activity().launched_from_uid()
}

///|
/// Returns the package name of the app that initially launched this activity.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#getLaunchedFromPackage()>
pub fn ComponentActivity::launched_from_package(
  self : ComponentActivity,
) -> String? raise @JniRuntime.JniError {
  self.as_activity().launched_from_package()
}

///|
/// Returns the ComponentCaller instance of the app that initially launched this activity.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#getInitialCaller()>
pub fn ComponentActivity::initial_caller(
  self : ComponentActivity,
) -> @AndroidApp.ComponentCaller raise @JniRuntime.JniError {
  self.as_activity().initial_caller()
}

///|
/// Returns the ComponentCaller instance of the app that re-launched this activity with a new intent via `#onNewIntent` or `#onActivityResult`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#getCurrentCaller()>
pub fn ComponentActivity::current_caller(
  self : ComponentActivity,
) -> @AndroidApp.ComponentCaller raise @JniRuntime.JniError {
  self.as_activity().current_caller()
}

///|
/// Control whether this activity's main window is visible.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setVisible(boolean)>
pub fn ComponentActivity::set_visible(
  self : ComponentActivity,
  visible : Bool,
) -> Unit {
  self.as_activity().set_visible(visible)
}

///|
/// Check to see whether this activity is in the process of finishing, either because you called `#finish` on it or someone else has requested that it finished.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isFinishing()>
pub fn ComponentActivity::is_finishing(self : ComponentActivity) -> Bool {
  self.as_activity().is_finishing()
}

///|
/// Returns true if the final `#onDestroy()` call has been made on the Activity, so this instance is now dead.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isDestroyed()>
pub fn ComponentActivity::is_destroyed(self : ComponentActivity) -> Bool {
  self.as_activity().is_destroyed()
}

///|
/// Check to see whether this activity is in the process of being destroyed in order to be recreated with a new configuration.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isChangingConfigurations()>
pub fn ComponentActivity::is_changing_configurations(
  self : ComponentActivity,
) -> Bool {
  self.as_activity().is_changing_configurations()
}

///|
/// Cause this Activity to be recreated with a new instance.
/// Docs: <https://developer.android.com/reference/android/app/Activity#recreate()>
pub fn ComponentActivity::recreate(self : ComponentActivity) -> Unit {
  self.as_activity().recreate()
}

///|
/// Call this when your activity is done and should be closed.
/// Docs: <https://developer.android.com/reference/android/app/Activity#finish()>
pub fn ComponentActivity::finish(self : ComponentActivity) -> Unit {
  self.as_activity().finish()
}

///|
/// Finish this activity as well as all activities immediately below it in the current task that have the same affinity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#finishAffinity()>
pub fn ComponentActivity::finish_affinity(self : ComponentActivity) -> Unit {
  self.as_activity().finish_affinity()
}

///|
/// This is called when a child activity of this one calls its `#finish` method.
/// Docs: <https://developer.android.com/reference/android/app/Activity#finishFromChild(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ComponentActivity::finish_from_child(
  self : ComponentActivity,
  child : T,
) -> Unit {
  self.as_activity().finish_from_child(child)
}

///|
/// Reverses the Activity Scene entry Transition and triggers the calling Activity to reverse its exit Transition.
/// Docs: <https://developer.android.com/reference/android/app/Activity#finishAfterTransition()>
pub fn ComponentActivity::finish_after_transition(
  self : ComponentActivity,
) -> Unit {
  self.as_activity().finish_after_transition()
}

///|
/// Force finish another activity that you had previously started with `#startActivityForResult`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#finishActivity(int)>
pub fn ComponentActivity::finish_activity(
  self : ComponentActivity,
  request_code : Int32,
) -> Unit {
  self.as_activity().finish_activity(request_code)
}

///|
/// This is called when a child activity of this one calls its finishActivity().
/// Docs: <https://developer.android.com/reference/android/app/Activity#finishActivityFromChild(android.app.Activity,%20int)>
pub fn[T : @AndroidApp.IsActivity] ComponentActivity::finish_activity_from_child(
  self : ComponentActivity,
  child : T,
  request_code : Int32,
) -> Unit {
  self.as_activity().finish_activity_from_child(child, request_code)
}

///|
/// Call this when your activity is done and should be closed and the task should be completely removed as a part of finishing the root activity of the task.
/// Docs: <https://developer.android.com/reference/android/app/Activity#finishAndRemoveTask()>
pub fn ComponentActivity::finish_and_remove_task(
  self : ComponentActivity,
) -> Unit {
  self.as_activity().finish_and_remove_task()
}

///|
/// Ask that the local app instance of this activity be released to free up its memory.
/// Docs: <https://developer.android.com/reference/android/app/Activity#releaseInstance()>
pub fn ComponentActivity::release_instance(self : ComponentActivity) -> Bool {
  self.as_activity().release_instance()
}

///|
/// Same as `#onActivityResult(int, int, Intent)`, but with an extra parameter for the ComponentCaller instance associated with the app that sent the result.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onActivityResult(int,%20int,%20android.content.Intent,%20android.app.ComponentCaller)>
pub fn[T2 : @AndroidContent.IsIntent, T3 : @AndroidApp.IsComponentCaller] ComponentActivity::on_activity_result_component_caller(
  self : ComponentActivity,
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
pub fn[T : @AndroidContent.IsIntent] ComponentActivity::on_activity_reenter(
  self : ComponentActivity,
  result_code : Int32,
  data : T,
) -> Unit {
  self.as_activity().on_activity_reenter(result_code, data)
}

///|
/// Create a new PendingIntent object which you can hand to others for them to use to send result data back to your `#onActivityResult` callback.
/// Docs: <https://developer.android.com/reference/android/app/Activity#createPendingResult(int,%20android.content.Intent,%20int)>
pub fn[T : @AndroidContent.IsIntent] ComponentActivity::create_pending_result(
  self : ComponentActivity,
  request_code : Int32,
  data : T,
  flags : Int32,
) -> @AndroidApp.PendingIntent? {
  self.as_activity().create_pending_result(request_code, data, flags)
}

///|
/// Change the desired orientation of this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setRequestedOrientation(int)>
pub fn ComponentActivity::set_requested_orientation(
  self : ComponentActivity,
  requested_orientation : Int32,
) -> Unit {
  self.as_activity().set_requested_orientation(requested_orientation)
}

///|
/// Return the current requested orientation of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getRequestedOrientation()>
pub fn ComponentActivity::requested_orientation(
  self : ComponentActivity,
) -> Int32 {
  self.as_activity().requested_orientation()
}

///|
/// Return the identifier of the task this activity is in.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getTaskId()>
pub fn ComponentActivity::task_id(self : ComponentActivity) -> Int32 {
  self.as_activity().task_id()
}

///|
/// Return whether this activity is the root of a task.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isTaskRoot()>
pub fn ComponentActivity::is_task_root(self : ComponentActivity) -> Bool {
  self.as_activity().is_task_root()
}

///|
/// Move the task containing this activity to the back of the activity stack.
/// Docs: <https://developer.android.com/reference/android/app/Activity#moveTaskToBack(boolean)>
pub fn ComponentActivity::move_task_to_back(
  self : ComponentActivity,
  non_root : Bool,
) -> Bool {
  self.as_activity().move_task_to_back(non_root)
}

///|
/// Returns class name for this activity with the package prefix removed.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getLocalClassName()>
pub fn ComponentActivity::local_class_name(self : ComponentActivity) -> String {
  self.as_activity().local_class_name()
}

///|
/// Returns the complete component name of this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getComponentName()>
pub fn ComponentActivity::component_name(
  self : ComponentActivity,
) -> @AndroidContent.ComponentName? {
  self.as_activity().component_name()
}

///|
/// Retrieve a `SharedPreferences` object for accessing preferences that are private to this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getPreferences(int)>
pub fn ComponentActivity::get_preferences(
  self : ComponentActivity,
  mode : Int32,
) -> @AndroidContent.SharedPreferences? {
  self.as_activity().get_preferences(mode)
}

///|
/// Indicates whether this activity is launched from a bubble.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#isLaunchedFromBubble()>
pub fn ComponentActivity::is_launched_from_bubble(
  self : ComponentActivity,
) -> Bool raise @JniRuntime.JniError {
  self.as_activity().is_launched_from_bubble()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#getSystemService(java.lang.String)>
pub fn ComponentActivity::get_system_service(
  self : ComponentActivity,
  name : String,
) -> @JavaLang.Object? {
  self.as_activity().get_system_service(name)
}

///|
/// Change the title associated with this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ComponentActivity::set_title(
  self : ComponentActivity,
  title : T,
) -> Unit {
  self.as_activity().set_title(title)
}

///|
/// Change the title associated with this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setTitle(int)>
pub fn ComponentActivity::set_title_int(
  self : ComponentActivity,
  title_id : Int32,
) -> Unit {
  self.as_activity().set_title_int(title_id)
}

///|
/// Change the color of the title associated with this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setTitleColor(int)>
pub fn ComponentActivity::set_title_color(
  self : ComponentActivity,
  text_color : Int32,
) -> Unit {
  self.as_activity().set_title_color(text_color)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#getTitle()>
pub fn ComponentActivity::title(
  self : ComponentActivity,
) -> @JavaLang.CharSequence? {
  self.as_activity().title()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#getTitleColor()>
pub fn ComponentActivity::title_color(self : ComponentActivity) -> Int32 {
  self.as_activity().title_color()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onTitleChanged(java.lang.CharSequence,%20int)>
pub fn[T : @JavaLang.ToCharSequence] ComponentActivity::on_title_changed(
  self : ComponentActivity,
  title : T,
  color : Int32,
) -> Unit {
  self.as_activity().on_title_changed(title, color)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onChildTitleChanged(android.app.Activity,%20java.lang.CharSequence)>
pub fn[T0 : @AndroidApp.IsActivity, T1 : @JavaLang.ToCharSequence] ComponentActivity::on_child_title_changed(
  self : ComponentActivity,
  child_activity : T0,
  title : T1,
) -> Unit {
  self.as_activity().on_child_title_changed(child_activity, title)
}

///|
/// Sets information describing the task with this activity for presentation inside the Recents System UI.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setTaskDescription(android.app.ActivityManager.TaskDescription)>
pub fn[T : @AndroidApp.IsActivityManager_TaskDescription] ComponentActivity::set_task_description(
  self : ComponentActivity,
  task_description : T,
) -> Unit {
  self.as_activity().set_task_description(task_description)
}

///|
/// Sets the visibility of the progress bar in the title.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setProgressBarVisibility(boolean)>
pub fn ComponentActivity::set_progress_bar_visibility(
  self : ComponentActivity,
  visible : Bool,
) -> Unit {
  self.as_activity().set_progress_bar_visibility(visible)
}

///|
/// Sets the visibility of the indeterminate progress bar in the title.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setProgressBarIndeterminateVisibility(boolean)>
pub fn ComponentActivity::set_progress_bar_indeterminate_visibility(
  self : ComponentActivity,
  visible : Bool,
) -> Unit {
  self.as_activity().set_progress_bar_indeterminate_visibility(visible)
}

///|
/// Sets whether the horizontal progress bar in the title should be indeterminate (the circular is always indeterminate).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setProgressBarIndeterminate(boolean)>
pub fn ComponentActivity::set_progress_bar_indeterminate(
  self : ComponentActivity,
  indeterminate : Bool,
) -> Unit {
  self.as_activity().set_progress_bar_indeterminate(indeterminate)
}

///|
/// Sets the progress for the progress bars in the title.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setProgress(int)>
pub fn ComponentActivity::set_progress(
  self : ComponentActivity,
  progress : Int32,
) -> Unit {
  self.as_activity().set_progress(progress)
}

///|
/// Sets the secondary progress for the progress bar in the title.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setSecondaryProgress(int)>
pub fn ComponentActivity::set_secondary_progress(
  self : ComponentActivity,
  secondary_progress : Int32,
) -> Unit {
  self.as_activity().set_secondary_progress(secondary_progress)
}

///|
/// Suggests an audio stream whose volume should be changed by the hardware volume controls.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setVolumeControlStream(int)>
pub fn ComponentActivity::set_volume_control_stream(
  self : ComponentActivity,
  stream_type : Int32,
) -> Unit {
  self.as_activity().set_volume_control_stream(stream_type)
}

///|
/// Gets the suggested audio stream whose volume should be changed by the hardware volume controls.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getVolumeControlStream()>
pub fn ComponentActivity::volume_control_stream(
  self : ComponentActivity,
) -> Int32 {
  self.as_activity().volume_control_stream()
}

///|
/// Sets a `MediaController` to send media keys and volume changes to.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setMediaController(android.media.session.MediaController)>
pub fn[T : @AndroidMediaSession.IsMediaController] ComponentActivity::set_media_controller(
  self : ComponentActivity,
  controller : T,
) -> Unit {
  self.as_activity().set_media_controller(controller)
}

///|
/// Gets the controller which should be receiving media key and volume events while this activity is in the foreground.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getMediaController()>
pub fn ComponentActivity::media_controller(
  self : ComponentActivity,
) -> @AndroidMediaSession.MediaController? {
  self.as_activity().media_controller()
}

///|
/// Runs the specified action on the UI thread.
/// Docs: <https://developer.android.com/reference/android/app/Activity#runOnUiThread(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] ComponentActivity::run_on_ui_thread(
  self : ComponentActivity,
  action : T,
) -> Unit {
  self.as_activity().run_on_ui_thread(action)
}

///|
/// Standard implementation of `android.view.LayoutInflater.Factory#onCreateView` used when inflating with the LayoutInflater returned by `#getSystemService`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateView(java.lang.String,%20android.content.Context,%20android.util.AttributeSet)>
pub fn[T1 : @AndroidContent.IsContext, T2 : @AndroidUtil.IsAttributeSet] ComponentActivity::on_create_view(
  self : ComponentActivity,
  name : String,
  context : T1,
  attrs : T2,
) -> @AndroidView.View? {
  self.as_activity().on_create_view(name, context, attrs)
}

///|
/// Standard implementation of `android.view.LayoutInflater.Factory2#onCreateView(View, String, Context, AttributeSet)` used when inflating with the LayoutInflater returned by `#getSystemService`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateView(android.view.View,%20java.lang.String,%20android.content.Context,%20android.util.AttributeSet)>
pub fn[
  T0 : @AndroidView.IsView,
  T2 : @AndroidContent.IsContext,
  T3 : @AndroidUtil.IsAttributeSet,
] ComponentActivity::on_create_view_view_string_context_attribute_set(
  self : ComponentActivity,
  parent : T0?,
  name : String,
  context : T2,
  attrs : T3,
) -> @AndroidView.View? {
  self
  .as_activity()
  .on_create_view_view_string_context_attribute_set(
    parent, name, context, attrs,
  )
}

///|
/// Print the Activity's state into the given stream.
/// Docs: <https://developer.android.com/reference/android/app/Activity#dump(java.lang.String,%20java.io.FileDescriptor,%20java.io.PrintWriter,%20java.lang.String[])>
pub fn[T1 : @JavaIo.IsFileDescriptor, T2 : @JavaIo.IsPrintWriter] ComponentActivity::dump(
  self : ComponentActivity,
  prefix : String,
  fd : T1?,
  writer : T2,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  self.as_activity().dump(prefix, fd, writer, args_)
}

///|
/// Bit indicating that this activity is "immersive" and should not be interrupted by notifications if possible.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isImmersive()>
pub fn ComponentActivity::is_immersive(self : ComponentActivity) -> Bool {
  self.as_activity().is_immersive()
}

///|
/// Convert an activity, which particularly with `android.R.attr#windowIsTranslucent` or `android.R.attr#windowIsFloating` attribute, to a fullscreen opaque activity, or convert it from
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setTranslucent(boolean)>
pub fn ComponentActivity::set_translucent(
  self : ComponentActivity,
  translucent : Bool,
) -> Bool raise @JniRuntime.JniError {
  self.as_activity().set_translucent(translucent)
}

///|
/// Activities that want to remain visible behind a translucent activity above them must call this method anytime between the start of `#onResume()` and the return from `#onPause()`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#requestVisibleBehind(boolean)>
pub fn ComponentActivity::request_visible_behind(
  self : ComponentActivity,
  visible : Bool,
) -> Bool {
  self.as_activity().request_visible_behind(visible)
}

///|
/// Called when a translucent activity over this activity is becoming opaque or another activity is being launched.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onVisibleBehindCanceled()>
pub fn ComponentActivity::on_visible_behind_canceled(
  self : ComponentActivity,
) -> Unit {
  self.as_activity().on_visible_behind_canceled()
}

///|
/// Activities cannot draw during the period that their windows are animating in.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onEnterAnimationComplete()>
pub fn ComponentActivity::on_enter_animation_complete(
  self : ComponentActivity,
) -> Unit {
  self.as_activity().on_enter_animation_complete()
}

///|
/// Adjust the current immersive mode setting.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setImmersive(boolean)>
pub fn ComponentActivity::set_immersive(
  self : ComponentActivity,
  i : Bool,
) -> Unit {
  self.as_activity().set_immersive(i)
}

///|
/// Enable or disable virtual reality (VR) mode for this Activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setVrModeEnabled(boolean,%20android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] ComponentActivity::set_vr_mode_enabled(
  self : ComponentActivity,
  enabled : Bool,
  requested_component : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().set_vr_mode_enabled(enabled, requested_component)
}

///|
/// Start an action mode of the default type `ActionMode#TYPE_PRIMARY`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActionMode(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] ComponentActivity::start_action_mode(
  self : ComponentActivity,
  callback : T,
) -> @AndroidView.ActionMode? {
  self.as_activity().start_action_mode(callback)
}

///|
/// Start an action mode of the given type.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActionMode(android.view.ActionMode.Callback,%20int)>
pub fn[T : @AndroidView.IsActionMode_Callback] ComponentActivity::start_action_mode_int(
  self : ComponentActivity,
  callback : T,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  self.as_activity().start_action_mode_int(callback, type_)
}

///|
/// Give the Activity a chance to control the UI for an action mode requested by the system.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onWindowStartingActionMode(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] ComponentActivity::on_window_starting_action_mode(
  self : ComponentActivity,
  callback : T,
) -> @AndroidView.ActionMode? {
  self.as_activity().on_window_starting_action_mode(callback)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onWindowStartingActionMode(android.view.ActionMode.Callback,%20int)>
pub fn[T : @AndroidView.IsActionMode_Callback] ComponentActivity::on_window_starting_action_mode_int(
  self : ComponentActivity,
  callback : T,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  self.as_activity().on_window_starting_action_mode_int(callback, type_)
}

///|
/// Notifies the Activity that an action mode has been started.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onActionModeStarted(android.view.ActionMode)>
pub fn[T : @AndroidView.IsActionMode] ComponentActivity::on_action_mode_started(
  self : ComponentActivity,
  mode : T,
) -> Unit {
  self.as_activity().on_action_mode_started(mode)
}

///|
/// Notifies the activity that an action mode has finished.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onActionModeFinished(android.view.ActionMode)>
pub fn[T : @AndroidView.IsActionMode] ComponentActivity::on_action_mode_finished(
  self : ComponentActivity,
  mode : T,
) -> Unit {
  self.as_activity().on_action_mode_finished(mode)
}

///|
/// Returns true if the app should recreate the task when navigating 'up' from this activity by using targetIntent.
/// Docs: <https://developer.android.com/reference/android/app/Activity#shouldUpRecreateTask(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ComponentActivity::should_up_recreate_task(
  self : ComponentActivity,
  target_intent : T,
) -> Bool {
  self.as_activity().should_up_recreate_task(target_intent)
}

///|
/// Navigate from this activity to the activity specified by upIntent, finishing this activity in the process.
/// Docs: <https://developer.android.com/reference/android/app/Activity#navigateUpTo(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ComponentActivity::navigate_up_to(
  self : ComponentActivity,
  up_intent : T,
) -> Bool {
  self.as_activity().navigate_up_to(up_intent)
}

///|
/// This is called when a child activity of this one calls its `#navigateUpTo` method.
/// Docs: <https://developer.android.com/reference/android/app/Activity#navigateUpToFromChild(android.app.Activity,%20android.content.Intent)>
pub fn[T0 : @AndroidApp.IsActivity, T1 : @AndroidContent.IsIntent] ComponentActivity::navigate_up_to_from_child(
  self : ComponentActivity,
  child : T0,
  up_intent : T1,
) -> Bool {
  self.as_activity().navigate_up_to_from_child(child, up_intent)
}

///|
/// Obtain an `Intent` that will launch an explicit target activity specified by this activity's logical parent.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getParentActivityIntent()>
pub fn ComponentActivity::parent_activity_intent(
  self : ComponentActivity,
) -> @AndroidContent.Intent? {
  self.as_activity().parent_activity_intent()
}

///|
/// When `android.app.ActivityOptions#makeSceneTransitionAnimation(Activity,` android.view.View, String)} was used to start an Activity, callback will be called to handle shared elements
/// Docs: <https://developer.android.com/reference/android/app/Activity#setEnterSharedElementCallback(android.app.SharedElementCallback)>
pub fn[T : @AndroidApp.IsSharedElementCallback] ComponentActivity::set_enter_shared_element_callback(
  self : ComponentActivity,
  callback : T,
) -> Unit {
  self.as_activity().set_enter_shared_element_callback(callback)
}

///|
/// When `android.app.ActivityOptions#makeSceneTransitionAnimation(Activity,` android.view.View, String)} was used to start an Activity, callback will be called to handle shared elements
/// Docs: <https://developer.android.com/reference/android/app/Activity#setExitSharedElementCallback(android.app.SharedElementCallback)>
pub fn[T : @AndroidApp.IsSharedElementCallback] ComponentActivity::set_exit_shared_element_callback(
  self : ComponentActivity,
  callback : T,
) -> Unit {
  self.as_activity().set_exit_shared_element_callback(callback)
}

///|
/// Postpone the entering activity transition when Activity was started with `android.app.ActivityOptions#makeSceneTransitionAnimation(Activity,` android.util.Pair[])}.
/// Docs: <https://developer.android.com/reference/android/app/Activity#postponeEnterTransition()>
pub fn ComponentActivity::postpone_enter_transition(
  self : ComponentActivity,
) -> Unit {
  self.as_activity().postpone_enter_transition()
}

///|
/// Begin postponed transitions after `#postponeEnterTransition()` was called.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startPostponedEnterTransition()>
pub fn ComponentActivity::start_postponed_enter_transition(
  self : ComponentActivity,
) -> Unit {
  self.as_activity().start_postponed_enter_transition()
}

///|
/// Create `DragAndDropPermissions` object bound to this activity and controlling the access permissions for content URIs associated with the `DragEvent`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#requestDragAndDropPermissions(android.view.DragEvent)>
pub fn[T : @AndroidView.IsDragEvent] ComponentActivity::request_drag_and_drop_permissions(
  self : ComponentActivity,
  event : T,
) -> @AndroidView.DragAndDropPermissions? {
  self.as_activity().request_drag_and_drop_permissions(event)
}

///|
/// Request to put this activity in a mode where the user is locked to a restricted set of applications.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startLockTask()>
pub fn ComponentActivity::start_lock_task(self : ComponentActivity) -> Unit {
  self.as_activity().start_lock_task()
}

///|
/// Stop the current task from being locked.
/// Docs: <https://developer.android.com/reference/android/app/Activity#stopLockTask()>
pub fn ComponentActivity::stop_lock_task(self : ComponentActivity) -> Unit {
  self.as_activity().stop_lock_task()
}

///|
/// Shows the user the system defined message for telling the user how to exit lock task mode.
/// Docs: <https://developer.android.com/reference/android/app/Activity#showLockTaskEscapeMessage()>
pub fn ComponentActivity::show_lock_task_escape_message(
  self : ComponentActivity,
) -> Unit {
  self.as_activity().show_lock_task_escape_message()
}

///|
/// If set to false, this indicates to the system that it should never take a screenshot of the activity to be used as a representation in recents screen.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setRecentsScreenshotEnabled(boolean)>
pub fn ComponentActivity::set_recents_screenshot_enabled(
  self : ComponentActivity,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().set_recents_screenshot_enabled(enabled)
}

///|
/// Specifies whether an `Activity` should be shown on top of the lock screen whenever the lockscreen is up and the activity is resumed.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setShowWhenLocked(boolean)>
pub fn ComponentActivity::set_show_when_locked(
  self : ComponentActivity,
  show_when_locked : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().set_show_when_locked(show_when_locked)
}

///|
/// Specifies whether this `Activity` should be shown on top of the lock screen whenever the lockscreen is up and this activity has another activity behind it with the showWhenLock attribute
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setInheritShowWhenLocked(boolean)>
pub fn ComponentActivity::set_inherit_show_when_locked(
  self : ComponentActivity,
  inherit_show_when_locked : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().set_inherit_show_when_locked(inherit_show_when_locked)
}

///|
/// Specifies whether the screen should be turned on when the `Activity` is resumed.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setTurnScreenOn(boolean)>
pub fn ComponentActivity::set_turn_screen_on(
  self : ComponentActivity,
  turn_screen_on : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().set_turn_screen_on(turn_screen_on)
}

///|
/// Specifies whether the activities below this one in the task can also start other activities or finish the task.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setAllowCrossUidActivitySwitchFromBelow(boolean)>
pub fn ComponentActivity::set_allow_cross_uid_activity_switch_from_below(
  self : ComponentActivity,
  allowed : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().set_allow_cross_uid_activity_switch_from_below(allowed)
}

///|
/// Returns the `OnBackInvokedDispatcher` instance associated with the window that this activity is attached to.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#getOnBackInvokedDispatcher()>
pub fn ComponentActivity::on_back_invoked_dispatcher(
  self : ComponentActivity,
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
] ComponentActivity::register_screen_capture_callback(
  self : ComponentActivity,
  executor : T0,
  callback : T1,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().register_screen_capture_callback(executor, callback)
}

///|
/// Unregisters a screen capture callback for this surface.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#unregisterScreenCaptureCallback(android.app.Activity.ScreenCaptureCallback)>
pub fn[T : @AndroidApp.IsActivity_ScreenCaptureCallback] ComponentActivity::unregister_screen_capture_callback(
  self : ComponentActivity,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().unregister_screen_capture_callback(callback)
}

///|
/// Called when pointer capture is enabled or disabled for the current window.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onPointerCaptureChanged(boolean)>
pub fn ComponentActivity::on_pointer_capture_changed(
  self : ComponentActivity,
  has_capture : Bool,
) -> Unit {
  self.as_window_callback().on_pointer_capture_changed(has_capture)
}

///|
/// Call to set an "override configuration" on this context -- this is a configuration that replies one or more values of the standard configuration that is applied to the context.
/// Docs: <https://developer.android.com/reference/android/view/ContextThemeWrapper#applyOverrideConfiguration(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] ComponentActivity::apply_override_configuration(
  self : ComponentActivity,
  override_configuration : T,
) -> Unit {
  self
  .as_context_theme_wrapper()
  .apply_override_configuration(override_configuration)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ContextThemeWrapper#getAssets()>
pub fn ComponentActivity::assets(
  self : ComponentActivity,
) -> @AndroidContentRes.AssetManager {
  self.as_context_theme_wrapper().assets()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ContextThemeWrapper#getResources()>
pub fn ComponentActivity::resources(
  self : ComponentActivity,
) -> @AndroidContentRes.Resources {
  self.as_context_theme_wrapper().resources()
}

///|
/// Set the configure the current theme.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ContextThemeWrapper#setTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] ComponentActivity::set_theme_theme(
  self : ComponentActivity,
  theme : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_theme_wrapper().set_theme_theme(theme)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ContextThemeWrapper#getTheme()>
pub fn ComponentActivity::theme(
  self : ComponentActivity,
) -> @AndroidContentRes.Resources_Theme {
  self.as_context_theme_wrapper().theme()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getBaseContext()>
pub fn ComponentActivity::base_context(
  self : ComponentActivity,
) -> @AndroidContent.Context? {
  self.as_context_wrapper().base_context()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getContentResolver()>
pub fn ComponentActivity::content_resolver(
  self : ComponentActivity,
) -> @AndroidContent.ContentResolver {
  self.as_context_wrapper().content_resolver()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getMainLooper()>
pub fn ComponentActivity::main_looper(
  self : ComponentActivity,
) -> @AndroidOs.Looper {
  self.as_context_wrapper().main_looper()
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getMainExecutor()>
pub fn ComponentActivity::main_executor(
  self : ComponentActivity,
) -> @JavaUtilConcurrent.Executor? raise @JniRuntime.JniError {
  self.as_context_wrapper().main_executor()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getApplicationContext()>
pub fn ComponentActivity::application_context(
  self : ComponentActivity,
) -> @AndroidContent.Context {
  self.as_context_wrapper().application_context()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getClassLoader()>
pub fn ComponentActivity::class_loader(
  self : ComponentActivity,
) -> @JavaLang.ClassLoader {
  self.as_context_wrapper().class_loader()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getPackageName()>
pub fn ComponentActivity::package_name(self : ComponentActivity) -> String {
  self.as_context_wrapper().package_name()
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getOpPackageName()>
pub fn ComponentActivity::op_package_name(
  self : ComponentActivity,
) -> String? raise @JniRuntime.JniError {
  self.as_context_wrapper().op_package_name()
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getAttributionTag()>
pub fn ComponentActivity::attribution_tag(
  self : ComponentActivity,
) -> String? raise @JniRuntime.JniError {
  self.as_context_wrapper().attribution_tag()
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getParams()>
pub fn ComponentActivity::params(
  self : ComponentActivity,
) -> @AndroidContent.ContextParams? raise @JniRuntime.JniError {
  self.as_context_wrapper().params()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getPackageResourcePath()>
pub fn ComponentActivity::package_resource_path(
  self : ComponentActivity,
) -> String? {
  self.as_context_wrapper().package_resource_path()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getPackageCodePath()>
pub fn ComponentActivity::package_code_path(
  self : ComponentActivity,
) -> String? {
  self.as_context_wrapper().package_code_path()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getSharedPreferences(java.lang.String,%20int)>
pub fn ComponentActivity::get_shared_preferences(
  self : ComponentActivity,
  name : String,
  mode : Int32,
) -> @AndroidContent.SharedPreferences {
  self.as_context_wrapper().get_shared_preferences(name, mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#moveSharedPreferencesFrom(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] ComponentActivity::move_shared_preferences_from(
  self : ComponentActivity,
  source_context : T,
  name : String,
) -> Bool {
  self.as_context_wrapper().move_shared_preferences_from(source_context, name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#deleteSharedPreferences(java.lang.String)>
pub fn ComponentActivity::delete_shared_preferences(
  self : ComponentActivity,
  name : String,
) -> Bool {
  self.as_context_wrapper().delete_shared_preferences(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#openFileInput(java.lang.String)>
pub fn ComponentActivity::open_file_input(
  self : ComponentActivity,
  name : String,
) -> @JavaIo.FileInputStream? raise @JniRuntime.JniError {
  self.as_context_wrapper().open_file_input(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#openFileOutput(java.lang.String,%20int)>
pub fn ComponentActivity::open_file_output(
  self : ComponentActivity,
  name : String,
  mode : Int32,
) -> @JavaIo.FileOutputStream? raise @JniRuntime.JniError {
  self.as_context_wrapper().open_file_output(name, mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#deleteFile(java.lang.String)>
pub fn ComponentActivity::delete_file(
  self : ComponentActivity,
  name : String,
) -> Bool {
  self.as_context_wrapper().delete_file(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getFileStreamPath(java.lang.String)>
pub fn ComponentActivity::get_file_stream_path(
  self : ComponentActivity,
  name : String,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_file_stream_path(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#fileList()>
pub fn ComponentActivity::file_list(
  self : ComponentActivity,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_context_wrapper().file_list()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDataDir()>
pub fn ComponentActivity::data_dir(self : ComponentActivity) -> @JavaIo.File? {
  self.as_context_wrapper().data_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getFilesDir()>
pub fn ComponentActivity::files_dir(self : ComponentActivity) -> @JavaIo.File {
  self.as_context_wrapper().files_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getNoBackupFilesDir()>
pub fn ComponentActivity::no_backup_files_dir(
  self : ComponentActivity,
) -> @JavaIo.File? {
  self.as_context_wrapper().no_backup_files_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalFilesDir(java.lang.String)>
pub fn ComponentActivity::get_external_files_dir(
  self : ComponentActivity,
  type_ : String?,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_external_files_dir(type_)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalFilesDirs(java.lang.String)>
pub fn ComponentActivity::get_external_files_dirs(
  self : ComponentActivity,
  type_ : String,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().get_external_files_dirs(type_)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getObbDir()>
pub fn ComponentActivity::obb_dir(self : ComponentActivity) -> @JavaIo.File? {
  self.as_context_wrapper().obb_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getObbDirs()>
pub fn ComponentActivity::obb_dirs(
  self : ComponentActivity,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().obb_dirs()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getCacheDir()>
pub fn ComponentActivity::cache_dir(self : ComponentActivity) -> @JavaIo.File {
  self.as_context_wrapper().cache_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getCodeCacheDir()>
pub fn ComponentActivity::code_cache_dir(
  self : ComponentActivity,
) -> @JavaIo.File? {
  self.as_context_wrapper().code_cache_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalCacheDir()>
pub fn ComponentActivity::external_cache_dir(
  self : ComponentActivity,
) -> @JavaIo.File? {
  self.as_context_wrapper().external_cache_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalCacheDirs()>
pub fn ComponentActivity::external_cache_dirs(
  self : ComponentActivity,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().external_cache_dirs()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalMediaDirs()>
pub fn ComponentActivity::external_media_dirs(
  self : ComponentActivity,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().external_media_dirs()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDir(java.lang.String,%20int)>
pub fn ComponentActivity::get_dir(
  self : ComponentActivity,
  name : String,
  mode : Int32,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_dir(name, mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#moveDatabaseFrom(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] ComponentActivity::move_database_from(
  self : ComponentActivity,
  source_context : T,
  name : String,
) -> Bool {
  self.as_context_wrapper().move_database_from(source_context, name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#deleteDatabase(java.lang.String)>
pub fn ComponentActivity::delete_database(
  self : ComponentActivity,
  name : String,
) -> Bool {
  self.as_context_wrapper().delete_database(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDatabasePath(java.lang.String)>
pub fn ComponentActivity::get_database_path(
  self : ComponentActivity,
  name : String,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_database_path(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#databaseList()>
pub fn ComponentActivity::database_list(
  self : ComponentActivity,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_context_wrapper().database_list()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getWallpaper()>
pub fn ComponentActivity::wallpaper(
  self : ComponentActivity,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_context_wrapper().wallpaper()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#peekWallpaper()>
pub fn ComponentActivity::peek_wallpaper(
  self : ComponentActivity,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_context_wrapper().peek_wallpaper()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getWallpaperDesiredMinimumWidth()>
pub fn ComponentActivity::wallpaper_desired_minimum_width(
  self : ComponentActivity,
) -> Int32 {
  self.as_context_wrapper().wallpaper_desired_minimum_width()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getWallpaperDesiredMinimumHeight()>
pub fn ComponentActivity::wallpaper_desired_minimum_height(
  self : ComponentActivity,
) -> Int32 {
  self.as_context_wrapper().wallpaper_desired_minimum_height()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#setWallpaper(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] ComponentActivity::set_wallpaper(
  self : ComponentActivity,
  bitmap : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().set_wallpaper(bitmap)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#setWallpaper(java.io.InputStream)>
pub fn[T : @JavaIo.IsInputStream] ComponentActivity::set_wallpaper_input_stream(
  self : ComponentActivity,
  data : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().set_wallpaper_input_stream(data)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#clearWallpaper()>
pub fn ComponentActivity::clear_wallpaper(
  self : ComponentActivity,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().clear_wallpaper()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcast(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ComponentActivity::send_broadcast(
  self : ComponentActivity,
  intent : T,
) -> Unit {
  self.as_context_wrapper().send_broadcast(intent)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcast(android.content.Intent,%20java.lang.String)>
pub fn[T : @AndroidContent.IsIntent] ComponentActivity::send_broadcast_string(
  self : ComponentActivity,
  intent : T,
  receiver_permission : String?,
) -> Unit {
  self.as_context_wrapper().send_broadcast_string(intent, receiver_permission)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcast(android.content.Intent,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] ComponentActivity::send_broadcast_string_bundle(
  self : ComponentActivity,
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
pub fn[T : @AndroidContent.IsIntent] ComponentActivity::send_ordered_broadcast(
  self : ComponentActivity,
  intent : T,
  receiver_permission : String?,
) -> Unit {
  self.as_context_wrapper().send_ordered_broadcast(intent, receiver_permission)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] ComponentActivity::send_ordered_broadcast_bundle(
  self : ComponentActivity,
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
] ComponentActivity::send_ordered_broadcast_broadcast_receiver_handler_int_string_bundle(
  self : ComponentActivity,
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
] ComponentActivity::send_ordered_broadcast_bundle_broadcast_receiver_handler_int_string_bundle(
  self : ComponentActivity,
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
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] ComponentActivity::send_broadcast_as_user(
  self : ComponentActivity,
  intent : T0,
  user : T1,
) -> Unit {
  self.as_context_wrapper().send_broadcast_as_user(intent, user)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcastAsUser(android.content.Intent,%20android.os.UserHandle,%20java.lang.String)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] ComponentActivity::send_broadcast_as_user_string(
  self : ComponentActivity,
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
] ComponentActivity::send_ordered_broadcast_as_user(
  self : ComponentActivity,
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
] ComponentActivity::send_ordered_broadcast_string_broadcast_receiver_handler_int_string_bundle(
  self : ComponentActivity,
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
] ComponentActivity::send_ordered_broadcast_int_string_string_broadcast_receiver_handler_string_bundle_bundle(
  self : ComponentActivity,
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
pub fn[T : @AndroidContent.IsIntent] ComponentActivity::send_sticky_broadcast(
  self : ComponentActivity,
  intent : T,
) -> Unit {
  self.as_context_wrapper().send_sticky_broadcast(intent)
}

///|
/// Perform a `#sendBroadcast(Intent)` that is "sticky," meaning the Intent you are sending stays around after the broadcast is complete, so that others can quickly retrieve that data through
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyBroadcast(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] ComponentActivity::send_sticky_broadcast_bundle(
  self : ComponentActivity,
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
] ComponentActivity::send_sticky_ordered_broadcast(
  self : ComponentActivity,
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
pub fn[T : @AndroidContent.IsIntent] ComponentActivity::remove_sticky_broadcast(
  self : ComponentActivity,
  intent : T,
) -> Unit {
  self.as_context_wrapper().remove_sticky_broadcast(intent)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyBroadcastAsUser(android.content.Intent,%20android.os.UserHandle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] ComponentActivity::send_sticky_broadcast_as_user(
  self : ComponentActivity,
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
] ComponentActivity::send_sticky_ordered_broadcast_as_user(
  self : ComponentActivity,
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
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] ComponentActivity::remove_sticky_broadcast_as_user(
  self : ComponentActivity,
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
] ComponentActivity::register_receiver(
  self : ComponentActivity,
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
] ComponentActivity::register_receiver_int(
  self : ComponentActivity,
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
] ComponentActivity::register_receiver_string_handler(
  self : ComponentActivity,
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
] ComponentActivity::register_receiver_string_handler_int(
  self : ComponentActivity,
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
pub fn[T : @AndroidContent.IsBroadcastReceiver] ComponentActivity::unregister_receiver(
  self : ComponentActivity,
  receiver : T,
) -> Unit {
  self.as_context_wrapper().unregister_receiver(receiver)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startService(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ComponentActivity::start_service(
  self : ComponentActivity,
  service : T,
) -> @AndroidContent.ComponentName? {
  self.as_context_wrapper().start_service(service)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startForegroundService(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ComponentActivity::start_foreground_service(
  self : ComponentActivity,
  service : T,
) -> @AndroidContent.ComponentName? {
  self.as_context_wrapper().start_foreground_service(service)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#stopService(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ComponentActivity::stop_service(
  self : ComponentActivity,
  name : T,
) -> Bool {
  self.as_context_wrapper().stop_service(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindService(android.content.Intent,%20android.content.ServiceConnection,%20int)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidContent.IsServiceConnection] ComponentActivity::bind_service(
  self : ComponentActivity,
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
] ComponentActivity::bind_service_bind_service_flags(
  self : ComponentActivity,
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
] ComponentActivity::bind_service_int_executor_service_connection(
  self : ComponentActivity,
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
] ComponentActivity::bind_service_bind_service_flags_executor_service_connection(
  self : ComponentActivity,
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
] ComponentActivity::bind_isolated_service(
  self : ComponentActivity,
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
] ComponentActivity::bind_service_as_user(
  self : ComponentActivity,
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
] ComponentActivity::bind_service_as_user_bind_service_flags_user_handle(
  self : ComponentActivity,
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
pub fn[T : @AndroidContent.IsServiceConnection] ComponentActivity::update_service_group(
  self : ComponentActivity,
  conn : T,
  group : Int32,
  importance : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().update_service_group(conn, group, importance)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#unbindService(android.content.ServiceConnection)>
pub fn[T : @AndroidContent.IsServiceConnection] ComponentActivity::unbind_service(
  self : ComponentActivity,
  conn : T,
) -> Unit {
  self.as_context_wrapper().unbind_service(conn)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startInstrumentation(android.content.ComponentName,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsComponentName, T2 : @AndroidOs.IsBundle] ComponentActivity::start_instrumentation(
  self : ComponentActivity,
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
pub fn[T : @JavaLang.IsClass] ComponentActivity::get_system_service_name(
  self : ComponentActivity,
  service_class : T,
) -> String? {
  self.as_context_wrapper().get_system_service_name(service_class)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkPermission(java.lang.String,%20int,%20int)>
pub fn ComponentActivity::check_permission(
  self : ComponentActivity,
  permission : String,
  pid : Int32,
  uid : Int32,
) -> Int32 {
  self.as_context_wrapper().check_permission(permission, pid, uid)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingPermission(java.lang.String)>
pub fn ComponentActivity::check_calling_permission(
  self : ComponentActivity,
  permission : String,
) -> Int32 {
  self.as_context_wrapper().check_calling_permission(permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingOrSelfPermission(java.lang.String)>
pub fn ComponentActivity::check_calling_or_self_permission(
  self : ComponentActivity,
  permission : String,
) -> Int32 {
  self.as_context_wrapper().check_calling_or_self_permission(permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkSelfPermission(java.lang.String)>
pub fn ComponentActivity::check_self_permission(
  self : ComponentActivity,
  permission : String,
) -> Int32 {
  self.as_context_wrapper().check_self_permission(permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforcePermission(java.lang.String,%20int,%20int,%20java.lang.String)>
pub fn ComponentActivity::enforce_permission(
  self : ComponentActivity,
  permission : String,
  pid : Int32,
  uid : Int32,
  message : String?,
) -> Unit {
  self.as_context_wrapper().enforce_permission(permission, pid, uid, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingPermission(java.lang.String,%20java.lang.String)>
pub fn ComponentActivity::enforce_calling_permission(
  self : ComponentActivity,
  permission : String,
  message : String?,
) -> Unit {
  self.as_context_wrapper().enforce_calling_permission(permission, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingOrSelfPermission(java.lang.String,%20java.lang.String)>
pub fn ComponentActivity::enforce_calling_or_self_permission(
  self : ComponentActivity,
  permission : String,
  message : String?,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_calling_or_self_permission(permission, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#grantUriPermission(java.lang.String,%20android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] ComponentActivity::grant_uri_permission(
  self : ComponentActivity,
  to_package : String,
  uri : T,
  mode_flags : Int32,
) -> Unit {
  self.as_context_wrapper().grant_uri_permission(to_package, uri, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#revokeUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] ComponentActivity::revoke_uri_permission(
  self : ComponentActivity,
  uri : T,
  mode_flags : Int32,
) -> Unit {
  self.as_context_wrapper().revoke_uri_permission(uri, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#revokeUriPermission(java.lang.String,%20android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] ComponentActivity::revoke_uri_permission_string_uri_int(
  self : ComponentActivity,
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
pub fn[T : @AndroidNet.IsUri] ComponentActivity::check_uri_permission(
  self : ComponentActivity,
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
pub fn[T : @AndroidNet.IsUri] ComponentActivity::check_content_uri_permission_full(
  self : ComponentActivity,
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
pub fn[T : @JavaUtil.IsList] ComponentActivity::check_uri_permissions(
  self : ComponentActivity,
  uris : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_context_wrapper().check_uri_permissions(uris, pid, uid, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] ComponentActivity::check_calling_uri_permission(
  self : ComponentActivity,
  uri : T,
  mode_flags : Int32,
) -> Int32 {
  self.as_context_wrapper().check_calling_uri_permission(uri, mode_flags)
}

///|
/// signature: (Ljava/util/List<Landroid/net/Uri;>;I)[I
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingUriPermissions(java.util.List,%20int)>
pub fn[T : @JavaUtil.IsList] ComponentActivity::check_calling_uri_permissions(
  self : ComponentActivity,
  uris : T,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_context_wrapper().check_calling_uri_permissions(uris, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingOrSelfUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] ComponentActivity::check_calling_or_self_uri_permission(
  self : ComponentActivity,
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
pub fn[T : @JavaUtil.IsList] ComponentActivity::check_calling_or_self_uri_permissions(
  self : ComponentActivity,
  uris : T,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .check_calling_or_self_uri_permissions(uris, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkUriPermission(android.net.Uri,%20java.lang.String,%20java.lang.String,%20int,%20int,%20int)>
pub fn[T : @AndroidNet.IsUri] ComponentActivity::check_uri_permission_string_string_int_int_int(
  self : ComponentActivity,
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
pub fn[T : @AndroidNet.IsUri] ComponentActivity::enforce_uri_permission(
  self : ComponentActivity,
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
pub fn[T : @AndroidNet.IsUri] ComponentActivity::enforce_calling_uri_permission(
  self : ComponentActivity,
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
pub fn[T : @AndroidNet.IsUri] ComponentActivity::enforce_calling_or_self_uri_permission(
  self : ComponentActivity,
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
pub fn[T : @AndroidNet.IsUri] ComponentActivity::enforce_uri_permission_string_string_int_int_int_string(
  self : ComponentActivity,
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
pub fn[T : @JavaUtil.IsCollection] ComponentActivity::revoke_self_permissions_on_kill(
  self : ComponentActivity,
  permissions : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().revoke_self_permissions_on_kill(permissions)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createPackageContext(java.lang.String,%20int)>
pub fn ComponentActivity::create_package_context(
  self : ComponentActivity,
  package_name : String,
  flags : Int32,
) -> @AndroidContent.Context? raise @JniRuntime.JniError {
  self.as_context_wrapper().create_package_context(package_name, flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createContextForSplit(java.lang.String)>
pub fn ComponentActivity::create_context_for_split(
  self : ComponentActivity,
  split_name : String,
) -> @AndroidContent.Context? raise @JniRuntime.JniError {
  self.as_context_wrapper().create_context_for_split(split_name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createConfigurationContext(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] ComponentActivity::create_configuration_context(
  self : ComponentActivity,
  override_configuration : T,
) -> @AndroidContent.Context? {
  self.as_context_wrapper().create_configuration_context(override_configuration)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createDeviceContext(int)>
pub fn ComponentActivity::create_device_context(
  self : ComponentActivity,
  device_id : Int32,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_device_context(device_id)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createWindowContext(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ComponentActivity::create_window_context(
  self : ComponentActivity,
  type_ : Int32,
  options : T?,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_window_context(type_, options)
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createContext(android.content.ContextParams)>
pub fn[T : @AndroidContent.IsContextParams] ComponentActivity::create_context(
  self : ComponentActivity,
  context_params : T,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_context(context_params)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createAttributionContext(java.lang.String)>
pub fn ComponentActivity::create_attribution_context(
  self : ComponentActivity,
  attribution_tag : String?,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_attribution_context(attribution_tag)
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getAttributionSource()>
pub fn ComponentActivity::attribution_source(
  self : ComponentActivity,
) -> @AndroidContent.AttributionSource raise @JniRuntime.JniError {
  self.as_context_wrapper().attribution_source()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#isRestricted()>
pub fn ComponentActivity::is_restricted(self : ComponentActivity) -> Bool {
  self.as_context_wrapper().is_restricted()
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDeviceId()>
pub fn ComponentActivity::device_id(
  self : ComponentActivity,
) -> Int32 raise @JniRuntime.JniError {
  self.as_context_wrapper().device_id()
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerDeviceIdChangeListener(java.util.concurrent.Executor,%20java.util.function.IntConsumer)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : @JavaUtilFunction.IsIntConsumer,
] ComponentActivity::register_device_id_change_listener(
  self : ComponentActivity,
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
pub fn[T : @JavaUtilFunction.IsIntConsumer] ComponentActivity::unregister_device_id_change_listener(
  self : ComponentActivity,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().unregister_device_id_change_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createDeviceProtectedStorageContext()>
pub fn ComponentActivity::create_device_protected_storage_context(
  self : ComponentActivity,
) -> @AndroidContent.Context? {
  self.as_context_wrapper().create_device_protected_storage_context()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#isDeviceProtectedStorage()>
pub fn ComponentActivity::is_device_protected_storage(
  self : ComponentActivity,
) -> Bool {
  self.as_context_wrapper().is_device_protected_storage()
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#isUiContext()>
pub fn ComponentActivity::is_ui_context(
  self : ComponentActivity,
) -> Bool raise @JniRuntime.JniError {
  self.as_context_wrapper().is_ui_context()
}

///|
/// Return a localized, styled CharSequence from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/android/content/Context#getText(int)>
pub fn ComponentActivity::get_text(
  self : ComponentActivity,
  res_id : Int32,
) -> @JavaLang.CharSequence {
  self.as_context().get_text(res_id)
}

///|
/// Returns a localized string from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/android/content/Context#getString(int)>
pub fn ComponentActivity::get_string(
  self : ComponentActivity,
  res_id : Int32,
) -> String {
  self.as_context().get_string(res_id)
}

///|
/// Returns a localized formatted string from the application's package's default string table, substituting the format arguments as defined in `java.util.Formatter` and `java.lang.String#format`.
/// Docs: <https://developer.android.com/reference/android/content/Context#getString(int,%20java.lang.Object[])>
pub fn ComponentActivity::get_string_array_object(
  self : ComponentActivity,
  res_id : Int32,
  format_args : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> String {
  self.as_context().get_string_array_object(res_id, format_args)
}

///|
/// Returns a color associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getColor(int)>
pub fn ComponentActivity::get_color(
  self : ComponentActivity,
  id : Int32,
) -> Int32 {
  self.as_context().get_color(id)
}

///|
/// Returns a drawable object associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getDrawable(int)>
pub fn ComponentActivity::get_drawable(
  self : ComponentActivity,
  id : Int32,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_context().get_drawable(id)
}

///|
/// Returns a color state list associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getColorStateList(int)>
pub fn ComponentActivity::get_color_state_list(
  self : ComponentActivity,
  id : Int32,
) -> @AndroidContentRes.ColorStateList {
  self.as_context().get_color_state_list(id)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(int[])>
pub fn ComponentActivity::obtain_styled_attributes(
  self : ComponentActivity,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  self.as_context().obtain_styled_attributes(attrs)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(int,%20int[])>
pub fn ComponentActivity::obtain_styled_attributes_int_array_int(
  self : ComponentActivity,
  resid : Int32,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  self.as_context().obtain_styled_attributes_int_array_int(resid, attrs)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(android.util.AttributeSet,%20int[])>
pub fn[T : @AndroidUtil.IsAttributeSet] ComponentActivity::obtain_styled_attributes_attribute_set_array_int(
  self : ComponentActivity,
  set : T?,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  self.as_context().obtain_styled_attributes_attribute_set_array_int(set, attrs)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(android.util.AttributeSet,%20int[],%20int,%20int)>
pub fn[T : @AndroidUtil.IsAttributeSet] ComponentActivity::obtain_styled_attributes_attribute_set_array_int_int_int(
  self : ComponentActivity,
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
pub fn[T : @AndroidContent.IsIntent] ComponentActivity::send_broadcast_with_multiple_permissions(
  self : ComponentActivity,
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
] ComponentActivity::bind_isolated_service_bind_service_flags_string_executor_service_connection(
  self : ComponentActivity,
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
pub fn[T : @JniRuntime.JavaObject] ComponentActivity::get_system_service_class(
  self : ComponentActivity,
  service_class : @JavaLang.Class[T],
) -> T? {
  self.as_context().get_system_service_class(service_class)
}

///|
/// Triggers the asynchronous revocation of a runtime permission.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#revokeSelfPermissionOnKill(java.lang.String)>
pub fn ComponentActivity::revoke_self_permission_on_kill(
  self : ComponentActivity,
  perm_name : String,
) -> Unit raise @JniRuntime.JniError {
  self.as_context().revoke_self_permission_on_kill(perm_name)
}
