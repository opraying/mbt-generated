///|
/// An activity that displays a list of items by binding to a data source such as an array or Cursor, and exposes event handlers when the user selects an item.
/// Docs: <https://developer.android.com/reference/android/app/ListActivity>
/// java: android.app.ListActivity
pub struct ListActivity(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ListActivity with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ListActivity with fn from_jobject(obj) {
  ListActivity(obj)
}

///|
pub impl @JniRuntime.JavaObject for ListActivity with fn static_class_name() {
  Some(b"android/app/ListActivity")
}

///|
pub impl Eq for ListActivity with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ListActivity with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ListActivity with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ListActivity with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ListActivity with Eq::{equal, not_equal}

///|
pub extend ListActivity with Hash::{hash_combine, hash}

///|
pub extend ListActivity with Show::{output, to_string}

///|
pub impl @debug.Debug for ListActivity with fn to_repr(self) {
  @debug.Repr::opaque_("ListActivity", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ListActivity with @debug.Debug::{to_repr}

///|
pub(open) trait IsListActivity {
  fn as_list_activity(Self) -> ListActivity
}

///|
pub impl IsListActivity for ListActivity with fn as_list_activity(self) {
  self
}

///|
pub extend ListActivity with IsListActivity::{as_list_activity}

///|
pub impl IsActivity for ListActivity with fn as_activity(self) {
  Activity::from_jobject(self.0)
}

///|
pub extend ListActivity with IsActivity::{as_activity}

///|
pub impl @AndroidContent.IsComponentCallbacks for ListActivity with fn as_component_callbacks(
  self,
) {
  @AndroidContent.ComponentCallbacks::from_jobject(self.0)
}

///|
pub extend ListActivity with @AndroidContent.IsComponentCallbacks::{
  as_component_callbacks,
}

///|
pub impl @AndroidContent.IsComponentCallbacks2 for ListActivity with fn as_component_callbacks2(
  self,
) {
  @AndroidContent.ComponentCallbacks2::from_jobject(self.0)
}

///|
pub extend ListActivity with @AndroidContent.IsComponentCallbacks2::{
  as_component_callbacks2,
}

///|
pub impl @AndroidContent.IsContext for ListActivity with fn as_context(self) {
  @AndroidContent.Context::from_jobject(self.0)
}

///|
pub extend ListActivity with @AndroidContent.IsContext::{as_context}

///|
pub impl @AndroidContent.IsContextWrapper for ListActivity with fn as_context_wrapper(
  self,
) {
  @AndroidContent.ContextWrapper::from_jobject(self.0)
}

///|
pub extend ListActivity with @AndroidContent.IsContextWrapper::{
  as_context_wrapper,
}

///|
pub impl @AndroidView.IsContextThemeWrapper for ListActivity with fn as_context_theme_wrapper(
  self,
) {
  @AndroidView.ContextThemeWrapper::from_jobject(self.0)
}

///|
pub extend ListActivity with @AndroidView.IsContextThemeWrapper::{
  as_context_theme_wrapper,
}

///|
pub impl @AndroidView.IsKeyEvent_Callback for ListActivity with fn as_key_event_callback(
  self,
) {
  @AndroidView.KeyEvent_Callback::from_jobject(self.0)
}

///|
pub extend ListActivity with @AndroidView.IsKeyEvent_Callback::{
  as_key_event_callback,
}

///|
pub impl @AndroidView.IsLayoutInflater_Factory for ListActivity with fn as_layout_inflater_factory(
  self,
) {
  @AndroidView.LayoutInflater_Factory::from_jobject(self.0)
}

///|
pub extend ListActivity with @AndroidView.IsLayoutInflater_Factory::{
  as_layout_inflater_factory,
}

///|
pub impl @AndroidView.IsLayoutInflater_Factory2 for ListActivity with fn as_layout_inflater_factory2(
  self,
) {
  @AndroidView.LayoutInflater_Factory2::from_jobject(self.0)
}

///|
pub extend ListActivity with @AndroidView.IsLayoutInflater_Factory2::{
  as_layout_inflater_factory2,
}

///|
pub impl @AndroidView.IsView_OnCreateContextMenuListener for ListActivity with fn as_view_on_create_context_menu_listener(
  self,
) {
  @AndroidView.View_OnCreateContextMenuListener::from_jobject(self.0)
}

///|
pub extend ListActivity with @AndroidView.IsView_OnCreateContextMenuListener::{
  as_view_on_create_context_menu_listener,
}

///|
pub impl @AndroidView.IsWindow_Callback for ListActivity with fn as_window_callback(
  self,
) {
  @AndroidView.Window_Callback::from_jobject(self.0)
}

///|
pub extend ListActivity with @AndroidView.IsWindow_Callback::{
  as_window_callback,
}

///|
pub impl @JavaLang.IsObject for ListActivity with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ListActivity with @JavaLang.IsObject::{as_object}

///|
let m_list_activity__list_adapter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ListActivity", b"getListAdapter", b"()Landroid/widget/ListAdapter;",
  false,
)

///|
/// Get the ListAdapter associated with this activity's ListView.
/// Docs: <https://developer.android.com/reference/android/app/ListActivity#getListAdapter()>
pub fn ListActivity::list_adapter(
  self : ListActivity,
) -> @AndroidWidget.ListAdapter? {
  let value = m_list_activity__list_adapter.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidWidget.ListAdapter::from_jobject(obj))
  }
}

///|
let m_list_activity__list_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ListActivity", b"getListView", b"()Landroid/widget/ListView;", false,
)

///|
/// Get the activity's list view widget.
/// Docs: <https://developer.android.com/reference/android/app/ListActivity#getListView()>
pub fn ListActivity::list_view(self : ListActivity) -> @AndroidWidget.ListView? {
  let value = m_list_activity__list_view.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidWidget.ListView::from_jobject(obj))
  }
}

///|
let m_list_activity__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ListActivity", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ListActivity#ListActivity()>
pub fn ListActivity::new() -> ListActivity {
  let made = m_list_activity__new.invoke_new_0()
  match made {
    Some(obj) => ListActivity::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ListActivity::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_list_activity__on_content_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ListActivity", b"onContentChanged", b"()V", false,
)

///|
/// Updates the screen state (current list and other views) when the content changes.
/// Docs: <https://developer.android.com/reference/android/app/ListActivity#onContentChanged()>
pub fn ListActivity::on_content_changed(self : ListActivity) -> Unit {
  m_list_activity__on_content_changed.invoke_void_0(self.0)
}

///|
let m_list_activity__on_destroy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ListActivity", b"onDestroy", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ListActivity#onDestroy()>
pub fn ListActivity::on_destroy(self : ListActivity) -> Unit {
  m_list_activity__on_destroy.invoke_void_0(self.0)
}

///|
let m_list_activity__on_list_item_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ListActivity", b"onListItemClick", b"(Landroid/widget/ListView;Landroid/view/View;IJ)V",
  false,
)

///|
/// This method will be called when an item in the list is selected.
/// Docs: <https://developer.android.com/reference/android/app/ListActivity#onListItemClick(android.widget.ListView,%20android.view.View,%20int,%20long)>
pub fn[T0 : @AndroidWidget.IsListView, T1 : @AndroidView.IsView] ListActivity::on_list_item_click(
  self : ListActivity,
  l : T0,
  v : T1,
  position : Int32,
  id : Int64,
) -> Unit {
  let args = m_list_activity__on_list_item_click.borrow_args(4)
  let held0 = l.as_list_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = v.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, position)
  args.set_i64(3, id)
  m_list_activity__on_list_item_click.invoke_void(self.0, args)
  m_list_activity__on_list_item_click.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_list_activity__on_restore_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ListActivity", b"onRestoreInstanceState", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Ensures the list view has been created before Activity restores all of the view states.
/// Docs: <https://developer.android.com/reference/android/app/ListActivity#onRestoreInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ListActivity::on_restore_instance_state(
  self : ListActivity,
  state : T,
) -> Unit {
  m_list_activity__on_restore_instance_state.invoke_void_obj(
    self.0,
    state.as_bundle().as_jobject(),
  )
}

///|
let m_list_activity__selected_item_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ListActivity", b"getSelectedItemId", b"()J", false,
)

///|
/// Get the cursor row ID of the currently selected list item.
/// Docs: <https://developer.android.com/reference/android/app/ListActivity#getSelectedItemId()>
pub fn ListActivity::selected_item_id(self : ListActivity) -> Int64 {
  let value = m_list_activity__selected_item_id.invoke_i64_0(self.0)
  value
}

///|
let m_list_activity__selected_item_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ListActivity", b"getSelectedItemPosition", b"()I", false,
)

///|
/// Get the position of the currently selected list item.
/// Docs: <https://developer.android.com/reference/android/app/ListActivity#getSelectedItemPosition()>
pub fn ListActivity::selected_item_position(self : ListActivity) -> Int32 {
  let value = m_list_activity__selected_item_position.invoke_i32_0(self.0)
  value
}

///|
let m_list_activity__set_list_adapter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ListActivity", b"setListAdapter", b"(Landroid/widget/ListAdapter;)V",
  false,
)

///|
/// Provide the cursor for the list view.
/// Docs: <https://developer.android.com/reference/android/app/ListActivity#setListAdapter(android.widget.ListAdapter)>
pub fn[T : @AndroidWidget.IsListAdapter] ListActivity::set_list_adapter(
  self : ListActivity,
  adapter : T,
) -> Unit {
  m_list_activity__set_list_adapter.invoke_void_obj(
    self.0,
    adapter.as_list_adapter().as_jobject(),
  )
}

///|
let m_list_activity__set_selection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ListActivity", b"setSelection", b"(I)V", false,
)

///|
/// Set the currently selected list item to the specified position with the adapter's data
/// Docs: <https://developer.android.com/reference/android/app/ListActivity#setSelection(int)>
pub fn ListActivity::set_selection(
  self : ListActivity,
  position : Int32,
) -> Unit {
  m_list_activity__set_selection.invoke_void_i32(self.0, position)
}

///|
pub fn[T : @JniRuntime.JavaObject] ListActivity::cast(obj : T) -> ListActivity? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the intent that started this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getIntent()>
pub fn ListActivity::intent(self : ListActivity) -> @AndroidContent.Intent? {
  self.as_activity().intent()
}

///|
/// Changes the intent returned by `#getIntent`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setIntent(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ListActivity::set_intent(
  self : ListActivity,
  new_intent : T,
) -> Unit {
  self.as_activity().set_intent(new_intent)
}

///|
/// Returns the ComponentCaller instance of the app that launched this activity with the intent from `#getIntent()`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#getCaller()>
pub fn ListActivity::caller(
  self : ListActivity,
) -> ComponentCaller? raise @JniRuntime.JniError {
  self.as_activity().caller()
}

///|
/// Changes the intent returned by `#getIntent`, and ComponentCaller returned by `#getCaller`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setIntent(android.content.Intent,%20android.app.ComponentCaller)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : IsComponentCaller] ListActivity::set_intent_component_caller(
  self : ListActivity,
  new_intent : T0?,
  new_caller : T1?,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().set_intent_component_caller(new_intent, new_caller)
}

///|
/// Sets the `android.content.LocusId` for this activity.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setLocusContext(android.content.LocusId,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsLocusId, T1 : @AndroidOs.IsBundle] ListActivity::set_locus_context(
  self : ListActivity,
  locus_id : T0?,
  bundle : T1?,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().set_locus_context(locus_id, bundle)
}

///|
/// Return the application that owns this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getApplication()>
pub fn ListActivity::application(self : ListActivity) -> Application? {
  self.as_activity().application()
}

///|
/// Whether this is a child `Activity` of an `ActivityGroup`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isChild()>
pub fn ListActivity::is_child(self : ListActivity) -> Bool {
  self.as_activity().is_child()
}

///|
/// Returns the parent `Activity` if this is a child `Activity` of an `ActivityGroup`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getParent()>
pub fn ListActivity::parent(self : ListActivity) -> Activity? {
  self.as_activity().parent()
}

///|
/// Retrieve the window manager for showing custom windows.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getWindowManager()>
pub fn ListActivity::window_manager(
  self : ListActivity,
) -> @AndroidView.WindowManager {
  self.as_activity().window_manager()
}

///|
/// Retrieve the current `android.view.Window` for the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getWindow()>
pub fn ListActivity::window(self : ListActivity) -> @AndroidView.Window {
  self.as_activity().window()
}

///|
/// Return the LoaderManager for this activity, creating it if needed.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getLoaderManager()>
pub fn ListActivity::loader_manager(self : ListActivity) -> LoaderManager? {
  self.as_activity().loader_manager()
}

///|
/// Calls `android.view.Window#getCurrentFocus` on the Window of this Activity to return the currently focused view.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getCurrentFocus()>
pub fn ListActivity::current_focus(self : ListActivity) -> @AndroidView.View? {
  self.as_activity().current_focus()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#attachBaseContext(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] ListActivity::attach_base_context(
  self : ListActivity,
  new_base : T,
) -> Unit {
  self.as_activity().attach_base_context(new_base)
}

///|
/// Register an `Application.ActivityLifecycleCallbacks` instance that receives lifecycle callbacks for only this Activity.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#registerActivityLifecycleCallbacks(android.app.Application.ActivityLifecycleCallbacks)>
pub fn[T : IsApplication_ActivityLifecycleCallbacks] ListActivity::register_activity_lifecycle_callbacks(
  self : ListActivity,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().register_activity_lifecycle_callbacks(callback)
}

///|
/// Unregister an `Application.ActivityLifecycleCallbacks` previously registered with `#registerActivityLifecycleCallbacks`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#unregisterActivityLifecycleCallbacks(android.app.Application.ActivityLifecycleCallbacks)>
pub fn[T : IsApplication_ActivityLifecycleCallbacks] ListActivity::unregister_activity_lifecycle_callbacks(
  self : ListActivity,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().unregister_activity_lifecycle_callbacks(callback)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#registerComponentCallbacks(android.content.ComponentCallbacks)>
pub fn[T : @AndroidContent.IsComponentCallbacks] ListActivity::register_component_callbacks(
  self : ListActivity,
  callback : T,
) -> Unit {
  self.as_activity().register_component_callbacks(callback)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#unregisterComponentCallbacks(android.content.ComponentCallbacks)>
pub fn[T : @AndroidContent.IsComponentCallbacks] ListActivity::unregister_component_callbacks(
  self : ListActivity,
  callback : T,
) -> Unit {
  self.as_activity().unregister_component_callbacks(callback)
}

///|
/// Called when the activity is starting.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreate(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ListActivity::on_create(
  self : ListActivity,
  saved_instance_state : T?,
) -> Unit {
  self.as_activity().on_create(saved_instance_state)
}

///|
/// Get the interface that activity use to talk to the splash screen.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#getSplashScreen()>
pub fn ListActivity::splash_screen(
  self : ListActivity,
) -> @AndroidWindow.SplashScreen raise @JniRuntime.JniError {
  self.as_activity().splash_screen()
}

///|
/// Same as `#onCreate(android.os.Bundle)` but called for those activities created with the attribute `android.R.attr#persistableMode` set to persistAcrossReboots.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreate(android.os.Bundle,%20android.os.PersistableBundle)>
pub fn[T0 : @AndroidOs.IsBundle, T1 : @AndroidOs.IsPersistableBundle] ListActivity::on_create_persistable_bundle(
  self : ListActivity,
  saved_instance_state : T0?,
  persistent_state : T1?,
) -> Unit {
  self
  .as_activity()
  .on_create_persistable_bundle(saved_instance_state, persistent_state)
}

///|
/// This is the same as `#onRestoreInstanceState(Bundle)` but is called for activities created with the attribute `android.R.attr#persistableMode` set to persistAcrossReboots.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onRestoreInstanceState(android.os.Bundle,%20android.os.PersistableBundle)>
pub fn[T0 : @AndroidOs.IsBundle, T1 : @AndroidOs.IsPersistableBundle] ListActivity::on_restore_instance_state_persistable_bundle(
  self : ListActivity,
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
pub fn[T : @AndroidOs.IsBundle] ListActivity::on_post_create(
  self : ListActivity,
  saved_instance_state : T?,
) -> Unit {
  self.as_activity().on_post_create(saved_instance_state)
}

///|
/// This is the same as `#onPostCreate(Bundle)` but is called for activities created with the attribute `android.R.attr#persistableMode` set to persistAcrossReboots.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPostCreate(android.os.Bundle,%20android.os.PersistableBundle)>
pub fn[T0 : @AndroidOs.IsBundle, T1 : @AndroidOs.IsPersistableBundle] ListActivity::on_post_create_persistable_bundle(
  self : ListActivity,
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
pub fn ListActivity::on_start(self : ListActivity) -> Unit {
  self.as_activity().on_start()
}

///|
/// Called after `#onStop` when the current activity is being re-displayed to the user (the user has navigated back to it).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onRestart()>
pub fn ListActivity::on_restart(self : ListActivity) -> Unit {
  self.as_activity().on_restart()
}

///|
/// Called when an `#onResume` is coming up, prior to other pre-resume callbacks such as `#onNewIntent` and `#onActivityResult`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onStateNotSaved()>
pub fn ListActivity::on_state_not_saved(self : ListActivity) -> Unit {
  self.as_activity().on_state_not_saved()
}

///|
/// Called after `#onRestoreInstanceState`, `#onRestart`, or `#onPause`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onResume()>
pub fn ListActivity::on_resume(self : ListActivity) -> Unit {
  self.as_activity().on_resume()
}

///|
/// Called when activity resume is complete (after `#onResume` has been called).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPostResume()>
pub fn ListActivity::on_post_resume(self : ListActivity) -> Unit {
  self.as_activity().on_post_resume()
}

///|
/// Called when activity gets or loses the top resumed position in the system.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onTopResumedActivityChanged(boolean)>
pub fn ListActivity::on_top_resumed_activity_changed(
  self : ListActivity,
  is_top_resumed_activity : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().on_top_resumed_activity_changed(is_top_resumed_activity)
}

///|
/// Check whether this activity is running as part of a voice interaction with the user.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isVoiceInteraction()>
pub fn ListActivity::is_voice_interaction(self : ListActivity) -> Bool {
  self.as_activity().is_voice_interaction()
}

///|
/// Like `#isVoiceInteraction`, but only returns `true` if this is also the root of a voice interaction.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isVoiceInteractionRoot()>
pub fn ListActivity::is_voice_interaction_root(self : ListActivity) -> Bool {
  self.as_activity().is_voice_interaction_root()
}

///|
/// Retrieve the active `VoiceInteractor` that the user is going through to interact with this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getVoiceInteractor()>
pub fn ListActivity::voice_interactor(self : ListActivity) -> VoiceInteractor? {
  self.as_activity().voice_interactor()
}

///|
/// Queries whether the currently enabled voice interaction service supports returning a voice interactor for use by the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isLocalVoiceInteractionSupported()>
pub fn ListActivity::is_local_voice_interaction_supported(
  self : ListActivity,
) -> Bool {
  self.as_activity().is_local_voice_interaction_supported()
}

///|
/// Starts a local voice interaction session.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startLocalVoiceInteraction(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ListActivity::start_local_voice_interaction(
  self : ListActivity,
  private_options : T,
) -> Unit {
  self.as_activity().start_local_voice_interaction(private_options)
}

///|
/// Callback to indicate that `#startLocalVoiceInteraction(Bundle)` has resulted in a voice interaction session being started.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onLocalVoiceInteractionStarted()>
pub fn ListActivity::on_local_voice_interaction_started(
  self : ListActivity,
) -> Unit {
  self.as_activity().on_local_voice_interaction_started()
}

///|
/// Callback to indicate that the local voice interaction has stopped either because it was requested through a call to `#stopLocalVoiceInteraction()` or because it was canceled by the
/// Docs: <https://developer.android.com/reference/android/app/Activity#onLocalVoiceInteractionStopped()>
pub fn ListActivity::on_local_voice_interaction_stopped(
  self : ListActivity,
) -> Unit {
  self.as_activity().on_local_voice_interaction_stopped()
}

///|
/// Request to terminate the current voice interaction that was previously started using `#startLocalVoiceInteraction(Bundle)`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#stopLocalVoiceInteraction()>
pub fn ListActivity::stop_local_voice_interaction(self : ListActivity) -> Unit {
  self.as_activity().stop_local_voice_interaction()
}

///|
/// This is called for activities that set launchMode to "singleTop" in their package, or if a client used the `Intent#FLAG_ACTIVITY_SINGLE_TOP` flag when calling `#startActivity`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onNewIntent(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ListActivity::on_new_intent(
  self : ListActivity,
  intent : T,
) -> Unit {
  self.as_activity().on_new_intent(intent)
}

///|
/// Same as `#onNewIntent(Intent)`, but with an extra parameter for the ComponentCaller instance associated with the app that sent the intent.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onNewIntent(android.content.Intent,%20android.app.ComponentCaller)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : IsComponentCaller] ListActivity::on_new_intent_component_caller(
  self : ListActivity,
  intent : T0,
  caller : T1,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().on_new_intent_component_caller(intent, caller)
}

///|
/// Called to retrieve per-instance state from an activity before being killed so that the state can be restored in `#onCreate` or `#onRestoreInstanceState` (the `Bundle` populated by this
/// Docs: <https://developer.android.com/reference/android/app/Activity#onSaveInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ListActivity::on_save_instance_state(
  self : ListActivity,
  out_state : T,
) -> Unit {
  self.as_activity().on_save_instance_state(out_state)
}

///|
/// This is the same as `#onSaveInstanceState` but is called for activities created with the attribute `android.R.attr#persistableMode` set to persistAcrossReboots.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onSaveInstanceState(android.os.Bundle,%20android.os.PersistableBundle)>
pub fn[T0 : @AndroidOs.IsBundle, T1 : @AndroidOs.IsPersistableBundle] ListActivity::on_save_instance_state_persistable_bundle(
  self : ListActivity,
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
pub fn ListActivity::on_pause(self : ListActivity) -> Unit {
  self.as_activity().on_pause()
}

///|
/// Called as part of the activity lifecycle when an activity is about to go into the background as the result of user choice.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onUserLeaveHint()>
pub fn ListActivity::on_user_leave_hint(self : ListActivity) -> Unit {
  self.as_activity().on_user_leave_hint()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateThumbnail(android.graphics.Bitmap,%20android.graphics.Canvas)>
pub fn[T0 : @AndroidGraphics.IsBitmap, T1 : @AndroidGraphics.IsCanvas] ListActivity::on_create_thumbnail(
  self : ListActivity,
  out_bitmap : T0,
  canvas : T1,
) -> Bool {
  self.as_activity().on_create_thumbnail(out_bitmap, canvas)
}

///|
/// Generate a new description for this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateDescription()>
pub fn ListActivity::on_create_description(
  self : ListActivity,
) -> @JavaLang.CharSequence? {
  self.as_activity().on_create_description()
}

///|
/// This is called when the user is requesting an assist, to build a full `Intent#ACTION_ASSIST` Intent with all of the context of the current application.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onProvideAssistData(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ListActivity::on_provide_assist_data(
  self : ListActivity,
  data : T,
) -> Unit {
  self.as_activity().on_provide_assist_data(data)
}

///|
/// This is called when the user is requesting an assist, to provide references to content related to the current activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onProvideAssistContent(android.app.assist.AssistContent)>
pub fn[T : @AndroidAppAssist.IsAssistContent] ListActivity::on_provide_assist_content(
  self : ListActivity,
  out_content : T,
) -> Unit {
  self.as_activity().on_provide_assist_content(out_content)
}

///|
/// Returns the list of direct actions supported by the app.
/// signature: (Landroid/os/CancellationSignal;Ljava/util/function/Consumer<Ljava/util/List<Landroid/app/DirectAction;>;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onGetDirectActions(android.os.CancellationSignal,%20java.util.function.Consumer)>
pub fn[T0 : @AndroidOs.IsCancellationSignal, T1 : @JavaUtilFunction.IsConsumer] ListActivity::on_get_direct_actions(
  self : ListActivity,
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
] ListActivity::on_perform_direct_action(
  self : ListActivity,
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
pub fn ListActivity::request_show_keyboard_shortcuts(
  self : ListActivity,
) -> Unit {
  self.as_activity().request_show_keyboard_shortcuts()
}

///|
/// Dismiss the Keyboard Shortcuts screen.
/// Docs: <https://developer.android.com/reference/android/app/Activity#dismissKeyboardShortcutsHelper()>
pub fn ListActivity::dismiss_keyboard_shortcuts_helper(
  self : ListActivity,
) -> Unit {
  self.as_activity().dismiss_keyboard_shortcuts_helper()
}

///|
/// signature: (Ljava/util/List<Landroid/view/KeyboardShortcutGroup;>;Landroid/view/Menu;I)V
/// Docs: <https://developer.android.com/reference/android/app/Activity#onProvideKeyboardShortcuts(java.util.List,%20android.view.Menu,%20int)>
pub fn[T0 : @JavaUtil.IsList, T1 : @AndroidView.IsMenu] ListActivity::on_provide_keyboard_shortcuts(
  self : ListActivity,
  data : T0,
  menu : T1,
  device_id : Int32,
) -> Unit {
  self.as_activity().on_provide_keyboard_shortcuts(data, menu, device_id)
}

///|
/// Ask to have the current assistant shown to the user.
/// Docs: <https://developer.android.com/reference/android/app/Activity#showAssist(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ListActivity::show_assist(
  self : ListActivity,
  args_ : T,
) -> Bool {
  self.as_activity().show_assist(args_)
}

///|
/// Called when you are no longer visible to the user.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onStop()>
pub fn ListActivity::on_stop(self : ListActivity) -> Unit {
  self.as_activity().on_stop()
}

///|
/// Report to the system that your app is now fully drawn, for diagnostic and optimization purposes.
/// Docs: <https://developer.android.com/reference/android/app/Activity#reportFullyDrawn()>
pub fn ListActivity::report_fully_drawn(self : ListActivity) -> Unit {
  self.as_activity().report_fully_drawn()
}

///|
/// Called by the system when the activity changes from fullscreen mode to multi-window mode and visa-versa.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onMultiWindowModeChanged(boolean,%20android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] ListActivity::on_multi_window_mode_changed_configuration(
  self : ListActivity,
  is_in_multi_window_mode : Bool,
  new_config : T,
) -> Unit {
  self
  .as_activity()
  .on_multi_window_mode_changed_configuration(
    is_in_multi_window_mode, new_config,
  )
}

///|
/// Called by the system when the activity changes from fullscreen mode to multi-window mode and visa-versa.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onMultiWindowModeChanged(boolean)>
pub fn ListActivity::on_multi_window_mode_changed(
  self : ListActivity,
  is_in_multi_window_mode : Bool,
) -> Unit {
  self.as_activity().on_multi_window_mode_changed(is_in_multi_window_mode)
}

///|
/// Returns true if the activity is currently in multi-window mode.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isInMultiWindowMode()>
pub fn ListActivity::is_in_multi_window_mode(self : ListActivity) -> Bool {
  self.as_activity().is_in_multi_window_mode()
}

///|
/// Called by the system when the activity changes to and from picture-in-picture mode.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPictureInPictureModeChanged(boolean,%20android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] ListActivity::on_picture_in_picture_mode_changed_configuration(
  self : ListActivity,
  is_in_picture_in_picture_mode : Bool,
  new_config : T,
) -> Unit {
  self
  .as_activity()
  .on_picture_in_picture_mode_changed_configuration(
    is_in_picture_in_picture_mode, new_config,
  )
}

///|
/// Called by the system when the activity is in PiP and has state changes.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPictureInPictureUiStateChanged(android.app.PictureInPictureUiState)>
pub fn[T : IsPictureInPictureUiState] ListActivity::on_picture_in_picture_ui_state_changed(
  self : ListActivity,
  pip_state : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().on_picture_in_picture_ui_state_changed(pip_state)
}

///|
/// Called by the system when the activity changes to and from picture-in-picture mode.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPictureInPictureModeChanged(boolean)>
pub fn ListActivity::on_picture_in_picture_mode_changed(
  self : ListActivity,
  is_in_picture_in_picture_mode : Bool,
) -> Unit {
  self
  .as_activity()
  .on_picture_in_picture_mode_changed(is_in_picture_in_picture_mode)
}

///|
/// Returns true if the activity is currently in picture-in-picture mode.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isInPictureInPictureMode()>
pub fn ListActivity::is_in_picture_in_picture_mode(self : ListActivity) -> Bool {
  self.as_activity().is_in_picture_in_picture_mode()
}

///|
/// Puts the activity in picture-in-picture mode if possible in the current system state.
/// Docs: <https://developer.android.com/reference/android/app/Activity#enterPictureInPictureMode()>
pub fn ListActivity::enter_picture_in_picture_mode(self : ListActivity) -> Unit {
  self.as_activity().enter_picture_in_picture_mode()
}

///|
/// Puts the activity in picture-in-picture mode if possible in the current system state.
/// Docs: <https://developer.android.com/reference/android/app/Activity#enterPictureInPictureMode(android.app.PictureInPictureParams)>
pub fn[T : IsPictureInPictureParams] ListActivity::enter_picture_in_picture_mode_picture_in_picture_params(
  self : ListActivity,
  params : T,
) -> Bool {
  self
  .as_activity()
  .enter_picture_in_picture_mode_picture_in_picture_params(params)
}

///|
/// Updates the properties of the picture-in-picture activity, or sets it to be used later when `#enterPictureInPictureMode()` is called.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setPictureInPictureParams(android.app.PictureInPictureParams)>
pub fn[T : IsPictureInPictureParams] ListActivity::set_picture_in_picture_params(
  self : ListActivity,
  params : T,
) -> Unit {
  self.as_activity().set_picture_in_picture_params(params)
}

///|
/// Return the number of actions that will be displayed in the picture-in-picture UI when the user interacts with the activity currently in picture-in-picture mode.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getMaxNumPictureInPictureActions()>
pub fn ListActivity::max_num_picture_in_picture_actions(
  self : ListActivity,
) -> Int32 {
  self.as_activity().max_num_picture_in_picture_actions()
}

///|
/// This method is called by the system in various cases where picture in picture mode should be entered if supported.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPictureInPictureRequested()>
pub fn ListActivity::on_picture_in_picture_requested(
  self : ListActivity,
) -> Bool raise @JniRuntime.JniError {
  self.as_activity().on_picture_in_picture_requested()
}

///|
/// Request to put the activity into fullscreen.
/// signature: (ILandroid/os/OutcomeReceiver<Ljava/lang/Void;Ljava/lang/Throwable;>;)V
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#requestFullscreenMode(int,%20android.os.OutcomeReceiver)>
pub fn[T : @AndroidOs.IsOutcomeReceiver] ListActivity::request_fullscreen_mode(
  self : ListActivity,
  request : Int32,
  approval_callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().request_fullscreen_mode(request, approval_callback)
}

///|
/// Specifies a preference to dock big overlays like the expanded picture-in-picture on TV (see `PictureInPictureParams.Builder#setExpandedAspectRatio`).
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setShouldDockBigOverlays(boolean)>
pub fn ListActivity::set_should_dock_big_overlays(
  self : ListActivity,
  should_dock_big_overlays : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().set_should_dock_big_overlays(should_dock_big_overlays)
}

///|
/// Returns whether big overlays should be docked next to the activity as set by `#setShouldDockBigOverlays`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#shouldDockBigOverlays()>
pub fn ListActivity::should_dock_big_overlays(
  self : ListActivity,
) -> Bool raise @JniRuntime.JniError {
  self.as_activity().should_dock_big_overlays()
}

///|
/// Called by the system when the device configuration changes while your activity is running.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] ListActivity::on_configuration_changed(
  self : ListActivity,
  new_config : T,
) -> Unit {
  self.as_activity().on_configuration_changed(new_config)
}

///|
/// If this activity is being destroyed because it can not handle a configuration parameter being changed (and thus its `#onConfigurationChanged(Configuration)` method is not being called),
/// Docs: <https://developer.android.com/reference/android/app/Activity#getChangingConfigurations()>
pub fn ListActivity::changing_configurations(self : ListActivity) -> Int32 {
  self.as_activity().changing_configurations()
}

///|
/// Retrieve the non-configuration instance data that was previously returned by `#onRetainNonConfigurationInstance()`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getLastNonConfigurationInstance()>
pub fn ListActivity::last_non_configuration_instance(
  self : ListActivity,
) -> @JavaLang.Object? {
  self.as_activity().last_non_configuration_instance()
}

///|
/// Called by the system, as part of destroying an activity due to a configuration change, when it is known that a new instance will immediately be created for the new configuration.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onRetainNonConfigurationInstance()>
pub fn ListActivity::on_retain_non_configuration_instance(
  self : ListActivity,
) -> @JavaLang.Object? {
  self.as_activity().on_retain_non_configuration_instance()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onLowMemory()>
pub fn ListActivity::on_low_memory(self : ListActivity) -> Unit {
  self.as_activity().on_low_memory()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onTrimMemory(int)>
pub fn ListActivity::on_trim_memory(self : ListActivity, level : Int32) -> Unit {
  self.as_activity().on_trim_memory(level)
}

///|
/// Return the FragmentManager for interacting with fragments associated with this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getFragmentManager()>
pub fn ListActivity::fragment_manager(self : ListActivity) -> FragmentManager? {
  self.as_activity().fragment_manager()
}

///|
/// Called when a Fragment is being attached to this activity, immediately after the call to its `Fragment#onAttach Fragment.onAttach()` method and before `Fragment#onCreate Fragment.onCreate()`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onAttachFragment(android.app.Fragment)>
pub fn[T : IsFragment] ListActivity::on_attach_fragment(
  self : ListActivity,
  fragment : T,
) -> Unit {
  self.as_activity().on_attach_fragment(fragment)
}

///|
/// Wrapper around `ContentResolver#query(android.net.Uri , String[], String, String[], String)` that gives the resulting `Cursor` to call `#startManagingCursor` so that the activity will
/// Docs: <https://developer.android.com/reference/android/app/Activity#managedQuery(android.net.Uri,%20java.lang.String[],%20java.lang.String,%20java.lang.String[],%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] ListActivity::managed_query(
  self : ListActivity,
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
pub fn[T : @AndroidDatabase.IsCursor] ListActivity::start_managing_cursor(
  self : ListActivity,
  c : T,
) -> Unit {
  self.as_activity().start_managing_cursor(c)
}

///|
/// Given a Cursor that was previously given to `#startManagingCursor`, stop the activity's management of that cursor.
/// Docs: <https://developer.android.com/reference/android/app/Activity#stopManagingCursor(android.database.Cursor)>
pub fn[T : @AndroidDatabase.IsCursor] ListActivity::stop_managing_cursor(
  self : ListActivity,
  c : T,
) -> Unit {
  self.as_activity().stop_managing_cursor(c)
}

///|
/// Finds a view that was identified by the `android:id` XML attribute that was processed in `#onCreate`.
/// signature: <T:Landroid/view/View;>(I)TT;
/// Docs: <https://developer.android.com/reference/android/app/Activity#findViewById(int)>
pub fn ListActivity::find_view_by_id(
  self : ListActivity,
  id : Int32,
) -> @AndroidView.View? {
  self.as_activity().find_view_by_id(id)
}

///|
/// Finds a view that was identified by the `android:id` XML attribute that was processed in `#onCreate`, or throws an IllegalArgumentException if the ID is invalid, or there is no matching
/// signature: <T:Landroid/view/View;>(I)TT;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#requireViewById(int)>
pub fn ListActivity::require_view_by_id(
  self : ListActivity,
  id : Int32,
) -> @AndroidView.View raise @JniRuntime.JniError {
  self.as_activity().require_view_by_id(id)
}

///|
/// Retrieve a reference to this activity's ActionBar.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getActionBar()>
pub fn ListActivity::action_bar(self : ListActivity) -> ActionBar? {
  self.as_activity().action_bar()
}

///|
/// Set a `android.widget.Toolbar Toolbar` to act as the `ActionBar` for this Activity window.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setActionBar(android.widget.Toolbar)>
pub fn[T : @AndroidWidget.IsToolbar] ListActivity::set_action_bar(
  self : ListActivity,
  toolbar : T?,
) -> Unit {
  self.as_activity().set_action_bar(toolbar)
}

///|
/// Set the activity content from a layout resource.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setContentView(int)>
pub fn ListActivity::set_content_view_int(
  self : ListActivity,
  layout_res_id : Int32,
) -> Unit {
  self.as_activity().set_content_view_int(layout_res_id)
}

///|
/// Set the activity content to an explicit view.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setContentView(android.view.View)>
pub fn[T : @AndroidView.IsView] ListActivity::set_content_view(
  self : ListActivity,
  view : T,
) -> Unit {
  self.as_activity().set_content_view(view)
}

///|
/// Set the activity content to an explicit view.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setContentView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] ListActivity::set_content_view_layout_params(
  self : ListActivity,
  view : T0,
  params : T1,
) -> Unit {
  self.as_activity().set_content_view_layout_params(view, params)
}

///|
/// Add an additional content view to the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#addContentView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] ListActivity::add_content_view(
  self : ListActivity,
  view : T0,
  params : T1,
) -> Unit {
  self.as_activity().add_content_view(view, params)
}

///|
/// Retrieve the `TransitionManager` responsible for default transitions in this window.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getContentTransitionManager()>
pub fn ListActivity::content_transition_manager(
  self : ListActivity,
) -> @AndroidTransition.TransitionManager? {
  self.as_activity().content_transition_manager()
}

///|
/// Set the `TransitionManager` to use for default transitions in this window.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setContentTransitionManager(android.transition.TransitionManager)>
pub fn[T : @AndroidTransition.IsTransitionManager] ListActivity::set_content_transition_manager(
  self : ListActivity,
  tm : T,
) -> Unit {
  self.as_activity().set_content_transition_manager(tm)
}

///|
/// Retrieve the `Scene` representing this window's current content.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getContentScene()>
pub fn ListActivity::content_scene(
  self : ListActivity,
) -> @AndroidTransition.Scene? {
  self.as_activity().content_scene()
}

///|
/// Sets whether this activity is finished when touched outside its window's bounds.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setFinishOnTouchOutside(boolean)>
pub fn ListActivity::set_finish_on_touch_outside(
  self : ListActivity,
  finish : Bool,
) -> Unit {
  self.as_activity().set_finish_on_touch_outside(finish)
}

///|
/// Select the default key handling for this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setDefaultKeyMode(int)>
pub fn ListActivity::set_default_key_mode(
  self : ListActivity,
  mode : Int32,
) -> Unit {
  self.as_activity().set_default_key_mode(mode)
}

///|
/// Called when a key was pressed down and not handled by any of the views inside of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onKeyDown(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ListActivity::on_key_down(
  self : ListActivity,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_activity().on_key_down(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyLongPress(int, KeyEvent)` KeyEvent.Callback.onKeyLongPress()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onKeyLongPress(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ListActivity::on_key_long_press(
  self : ListActivity,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_activity().on_key_long_press(key_code, event)
}

///|
/// Called when a key was released and not handled by any of the views inside of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onKeyUp(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ListActivity::on_key_up(
  self : ListActivity,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_activity().on_key_up(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyMultiple(int, int, KeyEvent)` KeyEvent.Callback.onKeyMultiple()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onKeyMultiple(int,%20int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ListActivity::on_key_multiple(
  self : ListActivity,
  key_code : Int32,
  repeat_count : Int32,
  event : T,
) -> Bool {
  self.as_activity().on_key_multiple(key_code, repeat_count, event)
}

///|
/// Called when the activity has detected the user's press of the back key.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onBackPressed()>
pub fn ListActivity::on_back_pressed(self : ListActivity) -> Unit {
  self.as_activity().on_back_pressed()
}

///|
/// Called when a key shortcut event is not handled by any of the views in the Activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onKeyShortcut(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ListActivity::on_key_shortcut(
  self : ListActivity,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_activity().on_key_shortcut(key_code, event)
}

///|
/// Called when a touch screen event was not handled by any of the views inside of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ListActivity::on_touch_event(
  self : ListActivity,
  event : T,
) -> Bool {
  self.as_activity().on_touch_event(event)
}

///|
/// Called when the trackball was moved and not handled by any of the views inside of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ListActivity::on_trackball_event(
  self : ListActivity,
  event : T,
) -> Bool {
  self.as_activity().on_trackball_event(event)
}

///|
/// Called when a generic motion event was not handled by any of the views inside of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ListActivity::on_generic_motion_event(
  self : ListActivity,
  event : T,
) -> Bool {
  self.as_activity().on_generic_motion_event(event)
}

///|
/// Called whenever a key, touch, or trackball event is dispatched to the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onUserInteraction()>
pub fn ListActivity::on_user_interaction(self : ListActivity) -> Unit {
  self.as_activity().on_user_interaction()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onWindowAttributesChanged(android.view.WindowManager.LayoutParams)>
pub fn[T : @AndroidView.IsWindowManager_LayoutParams] ListActivity::on_window_attributes_changed(
  self : ListActivity,
  params : T,
) -> Unit {
  self.as_activity().on_window_attributes_changed(params)
}

///|
/// Called when the current `Window` of the activity gains or loses focus.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onWindowFocusChanged(boolean)>
pub fn ListActivity::on_window_focus_changed(
  self : ListActivity,
  has_focus : Bool,
) -> Unit {
  self.as_activity().on_window_focus_changed(has_focus)
}

///|
/// Called when the main window associated with the activity has been attached to the window manager.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onAttachedToWindow()>
pub fn ListActivity::on_attached_to_window(self : ListActivity) -> Unit {
  self.as_activity().on_attached_to_window()
}

///|
/// Called when the main window associated with the activity has been detached from the window manager.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onDetachedFromWindow()>
pub fn ListActivity::on_detached_from_window(self : ListActivity) -> Unit {
  self.as_activity().on_detached_from_window()
}

///|
/// Returns true if this activity's main window currently has window focus.
/// Docs: <https://developer.android.com/reference/android/app/Activity#hasWindowFocus()>
pub fn ListActivity::has_window_focus(self : ListActivity) -> Bool {
  self.as_activity().has_window_focus()
}

///|
/// Called to process key events.
/// Docs: <https://developer.android.com/reference/android/app/Activity#dispatchKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ListActivity::dispatch_key_event(
  self : ListActivity,
  event : T,
) -> Bool {
  self.as_activity().dispatch_key_event(event)
}

///|
/// Called to process a key shortcut event.
/// Docs: <https://developer.android.com/reference/android/app/Activity#dispatchKeyShortcutEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ListActivity::dispatch_key_shortcut_event(
  self : ListActivity,
  event : T,
) -> Bool {
  self.as_activity().dispatch_key_shortcut_event(event)
}

///|
/// Called to process touch screen events.
/// Docs: <https://developer.android.com/reference/android/app/Activity#dispatchTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ListActivity::dispatch_touch_event(
  self : ListActivity,
  ev : T,
) -> Bool {
  self.as_activity().dispatch_touch_event(ev)
}

///|
/// Called to process trackball events.
/// Docs: <https://developer.android.com/reference/android/app/Activity#dispatchTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ListActivity::dispatch_trackball_event(
  self : ListActivity,
  ev : T,
) -> Bool {
  self.as_activity().dispatch_trackball_event(ev)
}

///|
/// Called to process generic motion events.
/// Docs: <https://developer.android.com/reference/android/app/Activity#dispatchGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ListActivity::dispatch_generic_motion_event(
  self : ListActivity,
  ev : T,
) -> Bool {
  self.as_activity().dispatch_generic_motion_event(ev)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#dispatchPopulateAccessibilityEvent(android.view.accessibility.AccessibilityEvent)>
pub fn[T : @AndroidViewAccessibility.IsAccessibilityEvent] ListActivity::dispatch_populate_accessibility_event(
  self : ListActivity,
  event : T,
) -> Bool {
  self.as_activity().dispatch_populate_accessibility_event(event)
}

///|
/// Default implementation of `android.view.Window.Callback#onCreatePanelView` for activities.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreatePanelView(int)>
pub fn ListActivity::on_create_panel_view(
  self : ListActivity,
  feature_id : Int32,
) -> @AndroidView.View? {
  self.as_activity().on_create_panel_view(feature_id)
}

///|
/// Default implementation of `android.view.Window.Callback#onCreatePanelMenu` for activities.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreatePanelMenu(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] ListActivity::on_create_panel_menu(
  self : ListActivity,
  feature_id : Int32,
  menu : T,
) -> Bool {
  self.as_activity().on_create_panel_menu(feature_id, menu)
}

///|
/// Default implementation of `android.view.Window.Callback#onPreparePanel` for activities.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPreparePanel(int,%20android.view.View,%20android.view.Menu)>
pub fn[T1 : @AndroidView.IsView, T2 : @AndroidView.IsMenu] ListActivity::on_prepare_panel(
  self : ListActivity,
  feature_id : Int32,
  view : T1?,
  menu : T2,
) -> Bool {
  self.as_activity().on_prepare_panel(feature_id, view, menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onMenuOpened(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] ListActivity::on_menu_opened(
  self : ListActivity,
  feature_id : Int32,
  menu : T,
) -> Bool {
  self.as_activity().on_menu_opened(feature_id, menu)
}

///|
/// Default implementation of `android.view.Window.Callback#onMenuItemSelected` for activities.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onMenuItemSelected(int,%20android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] ListActivity::on_menu_item_selected(
  self : ListActivity,
  feature_id : Int32,
  item : T,
) -> Bool {
  self.as_activity().on_menu_item_selected(feature_id, item)
}

///|
/// Default implementation of `android.view.Window.Callback#onPanelClosed(int, Menu)` for activities.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPanelClosed(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] ListActivity::on_panel_closed(
  self : ListActivity,
  feature_id : Int32,
  menu : T,
) -> Unit {
  self.as_activity().on_panel_closed(feature_id, menu)
}

///|
/// Declare that the options menu has changed, so should be recreated.
/// Docs: <https://developer.android.com/reference/android/app/Activity#invalidateOptionsMenu()>
pub fn ListActivity::invalidate_options_menu(self : ListActivity) -> Unit {
  self.as_activity().invalidate_options_menu()
}

///|
/// Initialize the contents of the Activity's standard options menu.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] ListActivity::on_create_options_menu(
  self : ListActivity,
  menu : T,
) -> Bool {
  self.as_activity().on_create_options_menu(menu)
}

///|
/// Prepare the Screen's standard options menu to be displayed.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPrepareOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] ListActivity::on_prepare_options_menu(
  self : ListActivity,
  menu : T,
) -> Bool {
  self.as_activity().on_prepare_options_menu(menu)
}

///|
/// This hook is called whenever an item in your options menu is selected.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onOptionsItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] ListActivity::on_options_item_selected(
  self : ListActivity,
  item : T,
) -> Bool {
  self.as_activity().on_options_item_selected(item)
}

///|
/// This method is called whenever the user chooses to navigate Up within your application's activity hierarchy from the action bar.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onNavigateUp()>
pub fn ListActivity::on_navigate_up(self : ListActivity) -> Bool {
  self.as_activity().on_navigate_up()
}

///|
/// This is called when a child activity of this one attempts to navigate up.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onNavigateUpFromChild(android.app.Activity)>
pub fn[T : IsActivity] ListActivity::on_navigate_up_from_child(
  self : ListActivity,
  child : T,
) -> Bool {
  self.as_activity().on_navigate_up_from_child(child)
}

///|
/// Define the synthetic task stack that will be generated during Up navigation from a different task.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateNavigateUpTaskStack(android.app.TaskStackBuilder)>
pub fn[T : IsTaskStackBuilder] ListActivity::on_create_navigate_up_task_stack(
  self : ListActivity,
  builder : T,
) -> Unit {
  self.as_activity().on_create_navigate_up_task_stack(builder)
}

///|
/// Prepare the synthetic task stack that will be generated during Up navigation from a different task.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPrepareNavigateUpTaskStack(android.app.TaskStackBuilder)>
pub fn[T : IsTaskStackBuilder] ListActivity::on_prepare_navigate_up_task_stack(
  self : ListActivity,
  builder : T,
) -> Unit {
  self.as_activity().on_prepare_navigate_up_task_stack(builder)
}

///|
/// This hook is called whenever the options menu is being closed (either by the user canceling the menu with the back/menu button, or when an item is selected).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onOptionsMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] ListActivity::on_options_menu_closed(
  self : ListActivity,
  menu : T,
) -> Unit {
  self.as_activity().on_options_menu_closed(menu)
}

///|
/// Programmatically opens the options menu.
/// Docs: <https://developer.android.com/reference/android/app/Activity#openOptionsMenu()>
pub fn ListActivity::open_options_menu(self : ListActivity) -> Unit {
  self.as_activity().open_options_menu()
}

///|
/// Progammatically closes the options menu.
/// Docs: <https://developer.android.com/reference/android/app/Activity#closeOptionsMenu()>
pub fn ListActivity::close_options_menu(self : ListActivity) -> Unit {
  self.as_activity().close_options_menu()
}

///|
/// Called when a context menu for the `view` is about to be shown.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateContextMenu(android.view.ContextMenu,%20android.view.View,%20android.view.ContextMenu.ContextMenuInfo)>
pub fn[
  T0 : @AndroidView.IsContextMenu,
  T1 : @AndroidView.IsView,
  T2 : @AndroidView.IsContextMenu_ContextMenuInfo,
] ListActivity::on_create_context_menu(
  self : ListActivity,
  menu : T0,
  v : T1,
  menu_info : T2,
) -> Unit {
  self.as_activity().on_create_context_menu(menu, v, menu_info)
}

///|
/// Registers a context menu to be shown for the given view (multiple views can show the context menu).
/// Docs: <https://developer.android.com/reference/android/app/Activity#registerForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] ListActivity::register_for_context_menu(
  self : ListActivity,
  view : T,
) -> Unit {
  self.as_activity().register_for_context_menu(view)
}

///|
/// Prevents a context menu to be shown for the given view.
/// Docs: <https://developer.android.com/reference/android/app/Activity#unregisterForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] ListActivity::unregister_for_context_menu(
  self : ListActivity,
  view : T,
) -> Unit {
  self.as_activity().unregister_for_context_menu(view)
}

///|
/// Programmatically opens the context menu for a particular `view`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#openContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] ListActivity::open_context_menu(
  self : ListActivity,
  view : T,
) -> Unit {
  self.as_activity().open_context_menu(view)
}

///|
/// Programmatically closes the most recently opened context menu, if showing.
/// Docs: <https://developer.android.com/reference/android/app/Activity#closeContextMenu()>
pub fn ListActivity::close_context_menu(self : ListActivity) -> Unit {
  self.as_activity().close_context_menu()
}

///|
/// This hook is called whenever an item in a context menu is selected.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onContextItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] ListActivity::on_context_item_selected(
  self : ListActivity,
  item : T,
) -> Bool {
  self.as_activity().on_context_item_selected(item)
}

///|
/// This hook is called whenever the context menu is being closed (either by the user canceling the menu with the back/menu button, or when an item is selected).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onContextMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] ListActivity::on_context_menu_closed(
  self : ListActivity,
  menu : T,
) -> Unit {
  self.as_activity().on_context_menu_closed(menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateDialog(int)>
pub fn ListActivity::on_create_dialog(
  self : ListActivity,
  id : Int32,
) -> Dialog? {
  self.as_activity().on_create_dialog(id)
}

///|
/// Callback for creating dialogs that are managed (saved and restored) for you by the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateDialog(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ListActivity::on_create_dialog_bundle(
  self : ListActivity,
  id : Int32,
  args_ : T,
) -> Dialog? {
  self.as_activity().on_create_dialog_bundle(id, args_)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPrepareDialog(int,%20android.app.Dialog)>
pub fn[T : IsDialog] ListActivity::on_prepare_dialog(
  self : ListActivity,
  id : Int32,
  dialog : T,
) -> Unit {
  self.as_activity().on_prepare_dialog(id, dialog)
}

///|
/// Provides an opportunity to prepare a managed dialog before it is being shown.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPrepareDialog(int,%20android.app.Dialog,%20android.os.Bundle)>
pub fn[T1 : IsDialog, T2 : @AndroidOs.IsBundle] ListActivity::on_prepare_dialog_bundle(
  self : ListActivity,
  id : Int32,
  dialog : T1,
  args_ : T2,
) -> Unit {
  self.as_activity().on_prepare_dialog_bundle(id, dialog, args_)
}

///|
/// Simple version of `#showDialog(int, Bundle)` that does not take any arguments.
/// Docs: <https://developer.android.com/reference/android/app/Activity#showDialog(int)>
pub fn ListActivity::show_dialog(self : ListActivity, id : Int32) -> Unit {
  self.as_activity().show_dialog(id)
}

///|
/// Show a dialog managed by this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#showDialog(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ListActivity::show_dialog_bundle(
  self : ListActivity,
  id : Int32,
  args_ : T,
) -> Bool {
  self.as_activity().show_dialog_bundle(id, args_)
}

///|
/// Dismiss a dialog that was previously shown via `#showDialog(int)`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#dismissDialog(int)>
pub fn ListActivity::dismiss_dialog(self : ListActivity, id : Int32) -> Unit {
  self.as_activity().dismiss_dialog(id)
}

///|
/// Removes any internal references to a dialog managed by this Activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#removeDialog(int)>
pub fn ListActivity::remove_dialog(self : ListActivity, id : Int32) -> Unit {
  self.as_activity().remove_dialog(id)
}

///|
/// This hook is called when the user signals the desire to start a search.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onSearchRequested(android.view.SearchEvent)>
pub fn[T : @AndroidView.IsSearchEvent] ListActivity::on_search_requested_search_event(
  self : ListActivity,
  search_event : T?,
) -> Bool {
  self.as_activity().on_search_requested_search_event(search_event)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onSearchRequested()>
pub fn ListActivity::on_search_requested(self : ListActivity) -> Bool {
  self.as_activity().on_search_requested()
}

///|
/// During the onSearchRequested() callbacks, this function will return the `SearchEvent` that triggered the callback, if it exists.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getSearchEvent()>
pub fn ListActivity::search_event(
  self : ListActivity,
) -> @AndroidView.SearchEvent? {
  self.as_activity().search_event()
}

///|
/// This hook is called to launch the search UI.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startSearch(java.lang.String,%20boolean,%20android.os.Bundle,%20boolean)>
pub fn[T : @AndroidOs.IsBundle] ListActivity::start_search(
  self : ListActivity,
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
pub fn[T : @AndroidOs.IsBundle] ListActivity::trigger_search(
  self : ListActivity,
  query : String,
  app_search_data : T?,
) -> Unit {
  self.as_activity().trigger_search(query, app_search_data)
}

///|
/// Request that key events come to this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#takeKeyEvents(boolean)>
pub fn ListActivity::take_key_events(self : ListActivity, get : Bool) -> Unit {
  self.as_activity().take_key_events(get)
}

///|
/// Enable extended window features.
/// Docs: <https://developer.android.com/reference/android/app/Activity#requestWindowFeature(int)>
pub fn ListActivity::request_window_feature(
  self : ListActivity,
  feature_id : Int32,
) -> Bool {
  self.as_activity().request_window_feature(feature_id)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableResource`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setFeatureDrawableResource(int,%20int)>
pub fn ListActivity::set_feature_drawable_resource(
  self : ListActivity,
  feature_id : Int32,
  res_id : Int32,
) -> Unit {
  self.as_activity().set_feature_drawable_resource(feature_id, res_id)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableUri`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setFeatureDrawableUri(int,%20android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] ListActivity::set_feature_drawable_uri(
  self : ListActivity,
  feature_id : Int32,
  uri : T,
) -> Unit {
  self.as_activity().set_feature_drawable_uri(feature_id, uri)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawable(int, Drawable)`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setFeatureDrawable(int,%20android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ListActivity::set_feature_drawable(
  self : ListActivity,
  feature_id : Int32,
  drawable : T,
) -> Unit {
  self.as_activity().set_feature_drawable(feature_id, drawable)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableAlpha`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setFeatureDrawableAlpha(int,%20int)>
pub fn ListActivity::set_feature_drawable_alpha(
  self : ListActivity,
  feature_id : Int32,
  alpha : Int32,
) -> Unit {
  self.as_activity().set_feature_drawable_alpha(feature_id, alpha)
}

///|
/// Convenience for calling `android.view.Window#getLayoutInflater`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getLayoutInflater()>
pub fn ListActivity::layout_inflater(
  self : ListActivity,
) -> @AndroidView.LayoutInflater {
  self.as_activity().layout_inflater()
}

///|
/// Returns a `MenuInflater` with this context.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getMenuInflater()>
pub fn ListActivity::menu_inflater(
  self : ListActivity,
) -> @AndroidView.MenuInflater {
  self.as_activity().menu_inflater()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#setTheme(int)>
pub fn ListActivity::set_theme(self : ListActivity, resid : Int32) -> Unit {
  self.as_activity().set_theme(resid)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onApplyThemeResource(android.content.res.Resources.Theme,%20int,%20boolean)>
pub fn[T : @AndroidContentRes.IsResources_Theme] ListActivity::on_apply_theme_resource(
  self : ListActivity,
  theme : T,
  resid : Int32,
  first : Bool,
) -> Unit {
  self.as_activity().on_apply_theme_resource(theme, resid, first)
}

///|
/// Requests permissions to be granted to this application.
/// Docs: <https://developer.android.com/reference/android/app/Activity#requestPermissions(java.lang.String[],%20int)>
pub fn ListActivity::request_permissions(
  self : ListActivity,
  permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
  request_code : Int32,
) -> Unit {
  self.as_activity().request_permissions(permissions, request_code)
}

///|
/// Requests permissions to be granted to this application.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#requestPermissions(java.lang.String[],%20int,%20int)>
pub fn ListActivity::request_permissions_int(
  self : ListActivity,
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
/// Docs: <https://developer.android.com/reference/android/app/Activity#onRequestPermissionsResult(int,%20java.lang.String[],%20int[])>
pub fn ListActivity::on_request_permissions_result(
  self : ListActivity,
  request_code : Int32,
  permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
  grant_results : @JniRuntime.JIntArray,
) -> Unit {
  self
  .as_activity()
  .on_request_permissions_result(request_code, permissions, grant_results)
}

///|
/// Callback for the result from requesting permissions.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onRequestPermissionsResult(int,%20java.lang.String[],%20int[],%20int)>
pub fn ListActivity::on_request_permissions_result_int(
  self : ListActivity,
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
pub fn ListActivity::should_show_request_permission_rationale(
  self : ListActivity,
  permission : String,
) -> Bool {
  self.as_activity().should_show_request_permission_rationale(permission)
}

///|
/// Gets whether you should show UI with rationale before requesting a permission.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#shouldShowRequestPermissionRationale(java.lang.String,%20int)>
pub fn ListActivity::should_show_request_permission_rationale_int(
  self : ListActivity,
  permission : String,
  device_id : Int32,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_activity()
  .should_show_request_permission_rationale_int(permission, device_id)
}

///|
/// Same as calling `#startActivityForResult(Intent, int, Bundle)` with no options.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivityForResult(android.content.Intent,%20int)>
pub fn[T : @AndroidContent.IsIntent] ListActivity::start_activity_for_result(
  self : ListActivity,
  intent : T,
  request_code : Int32,
) -> Unit {
  self.as_activity().start_activity_for_result(intent, request_code)
}

///|
/// Launch an activity for which you would like a result when it finished.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivityForResult(android.content.Intent,%20int,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] ListActivity::start_activity_for_result_bundle(
  self : ListActivity,
  intent : T0,
  request_code : Int32,
  options : T2?,
) -> Unit {
  self
  .as_activity()
  .start_activity_for_result_bundle(intent, request_code, options)
}

///|
/// Returns whether there are any activity transitions currently running on this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isActivityTransitionRunning()>
pub fn ListActivity::is_activity_transition_running(
  self : ListActivity,
) -> Bool {
  self.as_activity().is_activity_transition_running()
}

///|
/// Same as calling `#startIntentSenderForResult(IntentSender, int,` Intent, int, int, int, Bundle)} with no options.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startIntentSenderForResult(android.content.IntentSender,%20int,%20android.content.Intent,%20int,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsIntentSender, T2 : @AndroidContent.IsIntent] ListActivity::start_intent_sender_for_result(
  self : ListActivity,
  intent : T0,
  request_code : Int32,
  fill_in_intent : T2?,
  flags_mask : Int32,
  flags_values : Int32,
  extra_flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_activity()
  .start_intent_sender_for_result(
    intent, request_code, fill_in_intent, flags_mask, flags_values, extra_flags,
  )
}

///|
/// Like `#startActivityForResult(Intent, int)`, but allowing you to use a IntentSender to describe the activity to be started.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startIntentSenderForResult(android.content.IntentSender,%20int,%20android.content.Intent,%20int,%20int,%20int,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntentSender,
  T2 : @AndroidContent.IsIntent,
  T6 : @AndroidOs.IsBundle,
] ListActivity::start_intent_sender_for_result_bundle(
  self : ListActivity,
  intent : T0,
  request_code : Int32,
  fill_in_intent : T2?,
  flags_mask : Int32,
  flags_values : Int32,
  extra_flags : Int32,
  options : T6?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_activity()
  .start_intent_sender_for_result_bundle(
    intent, request_code, fill_in_intent, flags_mask, flags_values, extra_flags,
    options,
  )
}

///|
/// Same as `#startActivity(Intent, Bundle)` with no options specified.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivity(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ListActivity::start_activity(
  self : ListActivity,
  intent : T,
) -> Unit {
  self.as_activity().start_activity(intent)
}

///|
/// Launch a new activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivity(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] ListActivity::start_activity_bundle(
  self : ListActivity,
  intent : T0,
  options : T1?,
) -> Unit {
  self.as_activity().start_activity_bundle(intent, options)
}

///|
/// Same as `#startActivities(Intent[], Bundle)` with no options specified.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivities(android.content.Intent[])>
pub fn ListActivity::start_activities(
  self : ListActivity,
  intents : @JniRuntime.JObjectArray[@AndroidContent.Intent],
) -> Unit {
  self.as_activity().start_activities(intents)
}

///|
/// Launch a new activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivities(android.content.Intent[],%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ListActivity::start_activities_bundle(
  self : ListActivity,
  intents : @JniRuntime.JObjectArray[@AndroidContent.Intent],
  options : T?,
) -> Unit {
  self.as_activity().start_activities_bundle(intents, options)
}

///|
/// Same as calling `#startIntentSender(IntentSender, Intent, int, int, int, Bundle)` with no options.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startIntentSender(android.content.IntentSender,%20android.content.Intent,%20int,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsIntentSender, T1 : @AndroidContent.IsIntent] ListActivity::start_intent_sender(
  self : ListActivity,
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
] ListActivity::start_intent_sender_bundle(
  self : ListActivity,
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
pub fn[T : @AndroidContent.IsIntent] ListActivity::start_activity_if_needed(
  self : ListActivity,
  intent : T,
  request_code : Int32,
) -> Bool {
  self.as_activity().start_activity_if_needed(intent, request_code)
}

///|
/// A special variation to launch an activity only if a new activity instance is needed to handle the given Intent.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivityIfNeeded(android.content.Intent,%20int,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] ListActivity::start_activity_if_needed_bundle(
  self : ListActivity,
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
pub fn[T : @AndroidContent.IsIntent] ListActivity::start_next_matching_activity(
  self : ListActivity,
  intent : T,
) -> Bool {
  self.as_activity().start_next_matching_activity(intent)
}

///|
/// Special version of starting an activity, for use when you are replacing other activity components.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startNextMatchingActivity(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] ListActivity::start_next_matching_activity_bundle(
  self : ListActivity,
  intent : T0,
  options : T1?,
) -> Bool {
  self.as_activity().start_next_matching_activity_bundle(intent, options)
}

///|
/// Same as calling `#startActivityFromChild(Activity, Intent, int, Bundle)` with no options.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivityFromChild(android.app.Activity,%20android.content.Intent,%20int)>
pub fn[T0 : IsActivity, T1 : @AndroidContent.IsIntent] ListActivity::start_activity_from_child(
  self : ListActivity,
  child : T0,
  intent : T1,
  request_code : Int32,
) -> Unit {
  self.as_activity().start_activity_from_child(child, intent, request_code)
}

///|
/// This is called when a child activity of this one calls its `#startActivity` or `#startActivityForResult` method.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivityFromChild(android.app.Activity,%20android.content.Intent,%20int,%20android.os.Bundle)>
pub fn[T0 : IsActivity, T1 : @AndroidContent.IsIntent, T3 : @AndroidOs.IsBundle] ListActivity::start_activity_from_child_bundle(
  self : ListActivity,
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
pub fn[T0 : IsFragment, T1 : @AndroidContent.IsIntent] ListActivity::start_activity_from_fragment(
  self : ListActivity,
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
pub fn[T0 : IsFragment, T1 : @AndroidContent.IsIntent, T3 : @AndroidOs.IsBundle] ListActivity::start_activity_from_fragment_bundle(
  self : ListActivity,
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
  T0 : IsActivity,
  T1 : @AndroidContent.IsIntentSender,
  T3 : @AndroidContent.IsIntent,
] ListActivity::start_intent_sender_from_child(
  self : ListActivity,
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
  T0 : IsActivity,
  T1 : @AndroidContent.IsIntentSender,
  T3 : @AndroidContent.IsIntent,
  T7 : @AndroidOs.IsBundle,
] ListActivity::start_intent_sender_from_child_bundle(
  self : ListActivity,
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
pub fn ListActivity::override_activity_transition(
  self : ListActivity,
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
pub fn ListActivity::override_activity_transition_int(
  self : ListActivity,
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
pub fn ListActivity::clear_override_activity_transition(
  self : ListActivity,
  override_type : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().clear_override_activity_transition(override_type)
}

///|
/// Call immediately after one of the flavors of `#startActivity(Intent)` or `#finish` to specify an explicit transition animation to perform next.
/// Docs: <https://developer.android.com/reference/android/app/Activity#overridePendingTransition(int,%20int)>
pub fn ListActivity::override_pending_transition(
  self : ListActivity,
  enter_anim : Int32,
  exit_anim : Int32,
) -> Unit {
  self.as_activity().override_pending_transition(enter_anim, exit_anim)
}

///|
/// Call immediately after one of the flavors of `#startActivity(Intent)` or `#finish` to specify an explicit transition animation to perform next.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#overridePendingTransition(int,%20int,%20int)>
pub fn ListActivity::override_pending_transition_int(
  self : ListActivity,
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
pub fn ListActivity::set_result(
  self : ListActivity,
  result_code : Int32,
) -> Unit {
  self.as_activity().set_result(result_code)
}

///|
/// Call this to set the result that your activity will return to its caller.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setResult(int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ListActivity::set_result_intent(
  self : ListActivity,
  result_code : Int32,
  data : T,
) -> Unit {
  self.as_activity().set_result_intent(result_code, data)
}

///|
/// Return information about who launched this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getReferrer()>
pub fn ListActivity::referrer(self : ListActivity) -> @AndroidNet.Uri? {
  self.as_activity().referrer()
}

///|
/// Override to generate the desired referrer for the content currently being shown by the app.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onProvideReferrer()>
pub fn ListActivity::on_provide_referrer(
  self : ListActivity,
) -> @AndroidNet.Uri? {
  self.as_activity().on_provide_referrer()
}

///|
/// Return the name of the package that invoked this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getCallingPackage()>
pub fn ListActivity::calling_package(self : ListActivity) -> String? {
  self.as_activity().calling_package()
}

///|
/// Return the name of the activity that invoked this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getCallingActivity()>
pub fn ListActivity::calling_activity(
  self : ListActivity,
) -> @AndroidContent.ComponentName? {
  self.as_activity().calling_activity()
}

///|
/// Returns the uid of the app that initially launched this activity.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#getLaunchedFromUid()>
pub fn ListActivity::launched_from_uid(
  self : ListActivity,
) -> Int32 raise @JniRuntime.JniError {
  self.as_activity().launched_from_uid()
}

///|
/// Returns the package name of the app that initially launched this activity.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#getLaunchedFromPackage()>
pub fn ListActivity::launched_from_package(
  self : ListActivity,
) -> String? raise @JniRuntime.JniError {
  self.as_activity().launched_from_package()
}

///|
/// Returns the ComponentCaller instance of the app that initially launched this activity.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#getInitialCaller()>
pub fn ListActivity::initial_caller(
  self : ListActivity,
) -> ComponentCaller raise @JniRuntime.JniError {
  self.as_activity().initial_caller()
}

///|
/// Returns the ComponentCaller instance of the app that re-launched this activity with a new intent via `#onNewIntent` or `#onActivityResult`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#getCurrentCaller()>
pub fn ListActivity::current_caller(
  self : ListActivity,
) -> ComponentCaller raise @JniRuntime.JniError {
  self.as_activity().current_caller()
}

///|
/// Control whether this activity's main window is visible.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setVisible(boolean)>
pub fn ListActivity::set_visible(self : ListActivity, visible : Bool) -> Unit {
  self.as_activity().set_visible(visible)
}

///|
/// Check to see whether this activity is in the process of finishing, either because you called `#finish` on it or someone else has requested that it finished.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isFinishing()>
pub fn ListActivity::is_finishing(self : ListActivity) -> Bool {
  self.as_activity().is_finishing()
}

///|
/// Returns true if the final `#onDestroy()` call has been made on the Activity, so this instance is now dead.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isDestroyed()>
pub fn ListActivity::is_destroyed(self : ListActivity) -> Bool {
  self.as_activity().is_destroyed()
}

///|
/// Check to see whether this activity is in the process of being destroyed in order to be recreated with a new configuration.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isChangingConfigurations()>
pub fn ListActivity::is_changing_configurations(self : ListActivity) -> Bool {
  self.as_activity().is_changing_configurations()
}

///|
/// Cause this Activity to be recreated with a new instance.
/// Docs: <https://developer.android.com/reference/android/app/Activity#recreate()>
pub fn ListActivity::recreate(self : ListActivity) -> Unit {
  self.as_activity().recreate()
}

///|
/// Call this when your activity is done and should be closed.
/// Docs: <https://developer.android.com/reference/android/app/Activity#finish()>
pub fn ListActivity::finish(self : ListActivity) -> Unit {
  self.as_activity().finish()
}

///|
/// Finish this activity as well as all activities immediately below it in the current task that have the same affinity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#finishAffinity()>
pub fn ListActivity::finish_affinity(self : ListActivity) -> Unit {
  self.as_activity().finish_affinity()
}

///|
/// This is called when a child activity of this one calls its `#finish` method.
/// Docs: <https://developer.android.com/reference/android/app/Activity#finishFromChild(android.app.Activity)>
pub fn[T : IsActivity] ListActivity::finish_from_child(
  self : ListActivity,
  child : T,
) -> Unit {
  self.as_activity().finish_from_child(child)
}

///|
/// Reverses the Activity Scene entry Transition and triggers the calling Activity to reverse its exit Transition.
/// Docs: <https://developer.android.com/reference/android/app/Activity#finishAfterTransition()>
pub fn ListActivity::finish_after_transition(self : ListActivity) -> Unit {
  self.as_activity().finish_after_transition()
}

///|
/// Force finish another activity that you had previously started with `#startActivityForResult`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#finishActivity(int)>
pub fn ListActivity::finish_activity(
  self : ListActivity,
  request_code : Int32,
) -> Unit {
  self.as_activity().finish_activity(request_code)
}

///|
/// This is called when a child activity of this one calls its finishActivity().
/// Docs: <https://developer.android.com/reference/android/app/Activity#finishActivityFromChild(android.app.Activity,%20int)>
pub fn[T : IsActivity] ListActivity::finish_activity_from_child(
  self : ListActivity,
  child : T,
  request_code : Int32,
) -> Unit {
  self.as_activity().finish_activity_from_child(child, request_code)
}

///|
/// Call this when your activity is done and should be closed and the task should be completely removed as a part of finishing the root activity of the task.
/// Docs: <https://developer.android.com/reference/android/app/Activity#finishAndRemoveTask()>
pub fn ListActivity::finish_and_remove_task(self : ListActivity) -> Unit {
  self.as_activity().finish_and_remove_task()
}

///|
/// Ask that the local app instance of this activity be released to free up its memory.
/// Docs: <https://developer.android.com/reference/android/app/Activity#releaseInstance()>
pub fn ListActivity::release_instance(self : ListActivity) -> Bool {
  self.as_activity().release_instance()
}

///|
/// Called when an activity you launched exits, giving you the requestCode you started it with, the resultCode it returned, and any additional data from it.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onActivityResult(int,%20int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ListActivity::on_activity_result(
  self : ListActivity,
  request_code : Int32,
  result_code : Int32,
  data : T,
) -> Unit {
  self.as_activity().on_activity_result(request_code, result_code, data)
}

///|
/// Same as `#onActivityResult(int, int, Intent)`, but with an extra parameter for the ComponentCaller instance associated with the app that sent the result.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onActivityResult(int,%20int,%20android.content.Intent,%20android.app.ComponentCaller)>
pub fn[T2 : @AndroidContent.IsIntent, T3 : IsComponentCaller] ListActivity::on_activity_result_component_caller(
  self : ListActivity,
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
pub fn[T : @AndroidContent.IsIntent] ListActivity::on_activity_reenter(
  self : ListActivity,
  result_code : Int32,
  data : T,
) -> Unit {
  self.as_activity().on_activity_reenter(result_code, data)
}

///|
/// Create a new PendingIntent object which you can hand to others for them to use to send result data back to your `#onActivityResult` callback.
/// Docs: <https://developer.android.com/reference/android/app/Activity#createPendingResult(int,%20android.content.Intent,%20int)>
pub fn[T : @AndroidContent.IsIntent] ListActivity::create_pending_result(
  self : ListActivity,
  request_code : Int32,
  data : T,
  flags : Int32,
) -> PendingIntent? {
  self.as_activity().create_pending_result(request_code, data, flags)
}

///|
/// Change the desired orientation of this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setRequestedOrientation(int)>
pub fn ListActivity::set_requested_orientation(
  self : ListActivity,
  requested_orientation : Int32,
) -> Unit {
  self.as_activity().set_requested_orientation(requested_orientation)
}

///|
/// Return the current requested orientation of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getRequestedOrientation()>
pub fn ListActivity::requested_orientation(self : ListActivity) -> Int32 {
  self.as_activity().requested_orientation()
}

///|
/// Return the identifier of the task this activity is in.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getTaskId()>
pub fn ListActivity::task_id(self : ListActivity) -> Int32 {
  self.as_activity().task_id()
}

///|
/// Return whether this activity is the root of a task.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isTaskRoot()>
pub fn ListActivity::is_task_root(self : ListActivity) -> Bool {
  self.as_activity().is_task_root()
}

///|
/// Move the task containing this activity to the back of the activity stack.
/// Docs: <https://developer.android.com/reference/android/app/Activity#moveTaskToBack(boolean)>
pub fn ListActivity::move_task_to_back(
  self : ListActivity,
  non_root : Bool,
) -> Bool {
  self.as_activity().move_task_to_back(non_root)
}

///|
/// Returns class name for this activity with the package prefix removed.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getLocalClassName()>
pub fn ListActivity::local_class_name(self : ListActivity) -> String {
  self.as_activity().local_class_name()
}

///|
/// Returns the complete component name of this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getComponentName()>
pub fn ListActivity::component_name(
  self : ListActivity,
) -> @AndroidContent.ComponentName? {
  self.as_activity().component_name()
}

///|
/// Retrieve a `SharedPreferences` object for accessing preferences that are private to this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getPreferences(int)>
pub fn ListActivity::get_preferences(
  self : ListActivity,
  mode : Int32,
) -> @AndroidContent.SharedPreferences? {
  self.as_activity().get_preferences(mode)
}

///|
/// Indicates whether this activity is launched from a bubble.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#isLaunchedFromBubble()>
pub fn ListActivity::is_launched_from_bubble(
  self : ListActivity,
) -> Bool raise @JniRuntime.JniError {
  self.as_activity().is_launched_from_bubble()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#getSystemService(java.lang.String)>
pub fn ListActivity::get_system_service(
  self : ListActivity,
  name : String,
) -> @JavaLang.Object? {
  self.as_activity().get_system_service(name)
}

///|
/// Change the title associated with this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ListActivity::set_title(
  self : ListActivity,
  title : T,
) -> Unit {
  self.as_activity().set_title(title)
}

///|
/// Change the title associated with this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setTitle(int)>
pub fn ListActivity::set_title_int(
  self : ListActivity,
  title_id : Int32,
) -> Unit {
  self.as_activity().set_title_int(title_id)
}

///|
/// Change the color of the title associated with this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setTitleColor(int)>
pub fn ListActivity::set_title_color(
  self : ListActivity,
  text_color : Int32,
) -> Unit {
  self.as_activity().set_title_color(text_color)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#getTitle()>
pub fn ListActivity::title(self : ListActivity) -> @JavaLang.CharSequence? {
  self.as_activity().title()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#getTitleColor()>
pub fn ListActivity::title_color(self : ListActivity) -> Int32 {
  self.as_activity().title_color()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onTitleChanged(java.lang.CharSequence,%20int)>
pub fn[T : @JavaLang.ToCharSequence] ListActivity::on_title_changed(
  self : ListActivity,
  title : T,
  color : Int32,
) -> Unit {
  self.as_activity().on_title_changed(title, color)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onChildTitleChanged(android.app.Activity,%20java.lang.CharSequence)>
pub fn[T0 : IsActivity, T1 : @JavaLang.ToCharSequence] ListActivity::on_child_title_changed(
  self : ListActivity,
  child_activity : T0,
  title : T1,
) -> Unit {
  self.as_activity().on_child_title_changed(child_activity, title)
}

///|
/// Sets information describing the task with this activity for presentation inside the Recents System UI.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setTaskDescription(android.app.ActivityManager.TaskDescription)>
pub fn[T : IsActivityManager_TaskDescription] ListActivity::set_task_description(
  self : ListActivity,
  task_description : T,
) -> Unit {
  self.as_activity().set_task_description(task_description)
}

///|
/// Sets the visibility of the progress bar in the title.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setProgressBarVisibility(boolean)>
pub fn ListActivity::set_progress_bar_visibility(
  self : ListActivity,
  visible : Bool,
) -> Unit {
  self.as_activity().set_progress_bar_visibility(visible)
}

///|
/// Sets the visibility of the indeterminate progress bar in the title.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setProgressBarIndeterminateVisibility(boolean)>
pub fn ListActivity::set_progress_bar_indeterminate_visibility(
  self : ListActivity,
  visible : Bool,
) -> Unit {
  self.as_activity().set_progress_bar_indeterminate_visibility(visible)
}

///|
/// Sets whether the horizontal progress bar in the title should be indeterminate (the circular is always indeterminate).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setProgressBarIndeterminate(boolean)>
pub fn ListActivity::set_progress_bar_indeterminate(
  self : ListActivity,
  indeterminate : Bool,
) -> Unit {
  self.as_activity().set_progress_bar_indeterminate(indeterminate)
}

///|
/// Sets the progress for the progress bars in the title.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setProgress(int)>
pub fn ListActivity::set_progress(
  self : ListActivity,
  progress : Int32,
) -> Unit {
  self.as_activity().set_progress(progress)
}

///|
/// Sets the secondary progress for the progress bar in the title.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setSecondaryProgress(int)>
pub fn ListActivity::set_secondary_progress(
  self : ListActivity,
  secondary_progress : Int32,
) -> Unit {
  self.as_activity().set_secondary_progress(secondary_progress)
}

///|
/// Suggests an audio stream whose volume should be changed by the hardware volume controls.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setVolumeControlStream(int)>
pub fn ListActivity::set_volume_control_stream(
  self : ListActivity,
  stream_type : Int32,
) -> Unit {
  self.as_activity().set_volume_control_stream(stream_type)
}

///|
/// Gets the suggested audio stream whose volume should be changed by the hardware volume controls.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getVolumeControlStream()>
pub fn ListActivity::volume_control_stream(self : ListActivity) -> Int32 {
  self.as_activity().volume_control_stream()
}

///|
/// Sets a `MediaController` to send media keys and volume changes to.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setMediaController(android.media.session.MediaController)>
pub fn[T : @AndroidMediaSession.IsMediaController] ListActivity::set_media_controller(
  self : ListActivity,
  controller : T,
) -> Unit {
  self.as_activity().set_media_controller(controller)
}

///|
/// Gets the controller which should be receiving media key and volume events while this activity is in the foreground.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getMediaController()>
pub fn ListActivity::media_controller(
  self : ListActivity,
) -> @AndroidMediaSession.MediaController? {
  self.as_activity().media_controller()
}

///|
/// Runs the specified action on the UI thread.
/// Docs: <https://developer.android.com/reference/android/app/Activity#runOnUiThread(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] ListActivity::run_on_ui_thread(
  self : ListActivity,
  action : T,
) -> Unit {
  self.as_activity().run_on_ui_thread(action)
}

///|
/// Standard implementation of `android.view.LayoutInflater.Factory#onCreateView` used when inflating with the LayoutInflater returned by `#getSystemService`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateView(java.lang.String,%20android.content.Context,%20android.util.AttributeSet)>
pub fn[T1 : @AndroidContent.IsContext, T2 : @AndroidUtil.IsAttributeSet] ListActivity::on_create_view(
  self : ListActivity,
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
] ListActivity::on_create_view_view_string_context_attribute_set(
  self : ListActivity,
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
pub fn[T1 : @JavaIo.IsFileDescriptor, T2 : @JavaIo.IsPrintWriter] ListActivity::dump(
  self : ListActivity,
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
pub fn ListActivity::is_immersive(self : ListActivity) -> Bool {
  self.as_activity().is_immersive()
}

///|
/// Convert an activity, which particularly with `android.R.attr#windowIsTranslucent` or `android.R.attr#windowIsFloating` attribute, to a fullscreen opaque activity, or convert it from
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setTranslucent(boolean)>
pub fn ListActivity::set_translucent(
  self : ListActivity,
  translucent : Bool,
) -> Bool raise @JniRuntime.JniError {
  self.as_activity().set_translucent(translucent)
}

///|
/// Activities that want to remain visible behind a translucent activity above them must call this method anytime between the start of `#onResume()` and the return from `#onPause()`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#requestVisibleBehind(boolean)>
pub fn ListActivity::request_visible_behind(
  self : ListActivity,
  visible : Bool,
) -> Bool {
  self.as_activity().request_visible_behind(visible)
}

///|
/// Called when a translucent activity over this activity is becoming opaque or another activity is being launched.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onVisibleBehindCanceled()>
pub fn ListActivity::on_visible_behind_canceled(self : ListActivity) -> Unit {
  self.as_activity().on_visible_behind_canceled()
}

///|
/// Activities cannot draw during the period that their windows are animating in.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onEnterAnimationComplete()>
pub fn ListActivity::on_enter_animation_complete(self : ListActivity) -> Unit {
  self.as_activity().on_enter_animation_complete()
}

///|
/// Adjust the current immersive mode setting.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setImmersive(boolean)>
pub fn ListActivity::set_immersive(self : ListActivity, i : Bool) -> Unit {
  self.as_activity().set_immersive(i)
}

///|
/// Enable or disable virtual reality (VR) mode for this Activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setVrModeEnabled(boolean,%20android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] ListActivity::set_vr_mode_enabled(
  self : ListActivity,
  enabled : Bool,
  requested_component : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().set_vr_mode_enabled(enabled, requested_component)
}

///|
/// Start an action mode of the default type `ActionMode#TYPE_PRIMARY`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActionMode(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] ListActivity::start_action_mode(
  self : ListActivity,
  callback : T,
) -> @AndroidView.ActionMode? {
  self.as_activity().start_action_mode(callback)
}

///|
/// Start an action mode of the given type.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActionMode(android.view.ActionMode.Callback,%20int)>
pub fn[T : @AndroidView.IsActionMode_Callback] ListActivity::start_action_mode_int(
  self : ListActivity,
  callback : T,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  self.as_activity().start_action_mode_int(callback, type_)
}

///|
/// Give the Activity a chance to control the UI for an action mode requested by the system.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onWindowStartingActionMode(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] ListActivity::on_window_starting_action_mode(
  self : ListActivity,
  callback : T,
) -> @AndroidView.ActionMode? {
  self.as_activity().on_window_starting_action_mode(callback)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onWindowStartingActionMode(android.view.ActionMode.Callback,%20int)>
pub fn[T : @AndroidView.IsActionMode_Callback] ListActivity::on_window_starting_action_mode_int(
  self : ListActivity,
  callback : T,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  self.as_activity().on_window_starting_action_mode_int(callback, type_)
}

///|
/// Notifies the Activity that an action mode has been started.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onActionModeStarted(android.view.ActionMode)>
pub fn[T : @AndroidView.IsActionMode] ListActivity::on_action_mode_started(
  self : ListActivity,
  mode : T,
) -> Unit {
  self.as_activity().on_action_mode_started(mode)
}

///|
/// Notifies the activity that an action mode has finished.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onActionModeFinished(android.view.ActionMode)>
pub fn[T : @AndroidView.IsActionMode] ListActivity::on_action_mode_finished(
  self : ListActivity,
  mode : T,
) -> Unit {
  self.as_activity().on_action_mode_finished(mode)
}

///|
/// Returns true if the app should recreate the task when navigating 'up' from this activity by using targetIntent.
/// Docs: <https://developer.android.com/reference/android/app/Activity#shouldUpRecreateTask(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ListActivity::should_up_recreate_task(
  self : ListActivity,
  target_intent : T,
) -> Bool {
  self.as_activity().should_up_recreate_task(target_intent)
}

///|
/// Navigate from this activity to the activity specified by upIntent, finishing this activity in the process.
/// Docs: <https://developer.android.com/reference/android/app/Activity#navigateUpTo(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ListActivity::navigate_up_to(
  self : ListActivity,
  up_intent : T,
) -> Bool {
  self.as_activity().navigate_up_to(up_intent)
}

///|
/// This is called when a child activity of this one calls its `#navigateUpTo` method.
/// Docs: <https://developer.android.com/reference/android/app/Activity#navigateUpToFromChild(android.app.Activity,%20android.content.Intent)>
pub fn[T0 : IsActivity, T1 : @AndroidContent.IsIntent] ListActivity::navigate_up_to_from_child(
  self : ListActivity,
  child : T0,
  up_intent : T1,
) -> Bool {
  self.as_activity().navigate_up_to_from_child(child, up_intent)
}

///|
/// Obtain an `Intent` that will launch an explicit target activity specified by this activity's logical parent.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getParentActivityIntent()>
pub fn ListActivity::parent_activity_intent(
  self : ListActivity,
) -> @AndroidContent.Intent? {
  self.as_activity().parent_activity_intent()
}

///|
/// When `android.app.ActivityOptions#makeSceneTransitionAnimation(Activity,` android.view.View, String)} was used to start an Activity, callback will be called to handle shared elements
/// Docs: <https://developer.android.com/reference/android/app/Activity#setEnterSharedElementCallback(android.app.SharedElementCallback)>
pub fn[T : IsSharedElementCallback] ListActivity::set_enter_shared_element_callback(
  self : ListActivity,
  callback : T,
) -> Unit {
  self.as_activity().set_enter_shared_element_callback(callback)
}

///|
/// When `android.app.ActivityOptions#makeSceneTransitionAnimation(Activity,` android.view.View, String)} was used to start an Activity, callback will be called to handle shared elements
/// Docs: <https://developer.android.com/reference/android/app/Activity#setExitSharedElementCallback(android.app.SharedElementCallback)>
pub fn[T : IsSharedElementCallback] ListActivity::set_exit_shared_element_callback(
  self : ListActivity,
  callback : T,
) -> Unit {
  self.as_activity().set_exit_shared_element_callback(callback)
}

///|
/// Postpone the entering activity transition when Activity was started with `android.app.ActivityOptions#makeSceneTransitionAnimation(Activity,` android.util.Pair[])}.
/// Docs: <https://developer.android.com/reference/android/app/Activity#postponeEnterTransition()>
pub fn ListActivity::postpone_enter_transition(self : ListActivity) -> Unit {
  self.as_activity().postpone_enter_transition()
}

///|
/// Begin postponed transitions after `#postponeEnterTransition()` was called.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startPostponedEnterTransition()>
pub fn ListActivity::start_postponed_enter_transition(
  self : ListActivity,
) -> Unit {
  self.as_activity().start_postponed_enter_transition()
}

///|
/// Create `DragAndDropPermissions` object bound to this activity and controlling the access permissions for content URIs associated with the `DragEvent`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#requestDragAndDropPermissions(android.view.DragEvent)>
pub fn[T : @AndroidView.IsDragEvent] ListActivity::request_drag_and_drop_permissions(
  self : ListActivity,
  event : T,
) -> @AndroidView.DragAndDropPermissions? {
  self.as_activity().request_drag_and_drop_permissions(event)
}

///|
/// Request to put this activity in a mode where the user is locked to a restricted set of applications.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startLockTask()>
pub fn ListActivity::start_lock_task(self : ListActivity) -> Unit {
  self.as_activity().start_lock_task()
}

///|
/// Stop the current task from being locked.
/// Docs: <https://developer.android.com/reference/android/app/Activity#stopLockTask()>
pub fn ListActivity::stop_lock_task(self : ListActivity) -> Unit {
  self.as_activity().stop_lock_task()
}

///|
/// Shows the user the system defined message for telling the user how to exit lock task mode.
/// Docs: <https://developer.android.com/reference/android/app/Activity#showLockTaskEscapeMessage()>
pub fn ListActivity::show_lock_task_escape_message(self : ListActivity) -> Unit {
  self.as_activity().show_lock_task_escape_message()
}

///|
/// If set to false, this indicates to the system that it should never take a screenshot of the activity to be used as a representation in recents screen.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setRecentsScreenshotEnabled(boolean)>
pub fn ListActivity::set_recents_screenshot_enabled(
  self : ListActivity,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().set_recents_screenshot_enabled(enabled)
}

///|
/// Specifies whether an `Activity` should be shown on top of the lock screen whenever the lockscreen is up and the activity is resumed.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setShowWhenLocked(boolean)>
pub fn ListActivity::set_show_when_locked(
  self : ListActivity,
  show_when_locked : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().set_show_when_locked(show_when_locked)
}

///|
/// Specifies whether this `Activity` should be shown on top of the lock screen whenever the lockscreen is up and this activity has another activity behind it with the showWhenLock attribute
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setInheritShowWhenLocked(boolean)>
pub fn ListActivity::set_inherit_show_when_locked(
  self : ListActivity,
  inherit_show_when_locked : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().set_inherit_show_when_locked(inherit_show_when_locked)
}

///|
/// Specifies whether the screen should be turned on when the `Activity` is resumed.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setTurnScreenOn(boolean)>
pub fn ListActivity::set_turn_screen_on(
  self : ListActivity,
  turn_screen_on : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().set_turn_screen_on(turn_screen_on)
}

///|
/// Specifies whether the activities below this one in the task can also start other activities or finish the task.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setAllowCrossUidActivitySwitchFromBelow(boolean)>
pub fn ListActivity::set_allow_cross_uid_activity_switch_from_below(
  self : ListActivity,
  allowed : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().set_allow_cross_uid_activity_switch_from_below(allowed)
}

///|
/// Returns the `OnBackInvokedDispatcher` instance associated with the window that this activity is attached to.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#getOnBackInvokedDispatcher()>
pub fn ListActivity::on_back_invoked_dispatcher(
  self : ListActivity,
) -> @AndroidWindow.OnBackInvokedDispatcher raise @JniRuntime.JniError {
  self.as_activity().on_back_invoked_dispatcher()
}

///|
/// Registers a screen capture callback for this activity.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#registerScreenCaptureCallback(java.util.concurrent.Executor,%20android.app.Activity.ScreenCaptureCallback)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : IsActivity_ScreenCaptureCallback,
] ListActivity::register_screen_capture_callback(
  self : ListActivity,
  executor : T0,
  callback : T1,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().register_screen_capture_callback(executor, callback)
}

///|
/// Unregisters a screen capture callback for this surface.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#unregisterScreenCaptureCallback(android.app.Activity.ScreenCaptureCallback)>
pub fn[T : IsActivity_ScreenCaptureCallback] ListActivity::unregister_screen_capture_callback(
  self : ListActivity,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().unregister_screen_capture_callback(callback)
}

///|
/// Called when pointer capture is enabled or disabled for the current window.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onPointerCaptureChanged(boolean)>
pub fn ListActivity::on_pointer_capture_changed(
  self : ListActivity,
  has_capture : Bool,
) -> Unit {
  self.as_window_callback().on_pointer_capture_changed(has_capture)
}

///|
/// Call to set an "override configuration" on this context -- this is a configuration that replies one or more values of the standard configuration that is applied to the context.
/// Docs: <https://developer.android.com/reference/android/view/ContextThemeWrapper#applyOverrideConfiguration(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] ListActivity::apply_override_configuration(
  self : ListActivity,
  override_configuration : T,
) -> Unit {
  self
  .as_context_theme_wrapper()
  .apply_override_configuration(override_configuration)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ContextThemeWrapper#getAssets()>
pub fn ListActivity::assets(
  self : ListActivity,
) -> @AndroidContentRes.AssetManager {
  self.as_context_theme_wrapper().assets()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ContextThemeWrapper#getResources()>
pub fn ListActivity::resources(
  self : ListActivity,
) -> @AndroidContentRes.Resources {
  self.as_context_theme_wrapper().resources()
}

///|
/// Set the configure the current theme.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ContextThemeWrapper#setTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] ListActivity::set_theme_theme(
  self : ListActivity,
  theme : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_theme_wrapper().set_theme_theme(theme)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ContextThemeWrapper#getTheme()>
pub fn ListActivity::theme(
  self : ListActivity,
) -> @AndroidContentRes.Resources_Theme {
  self.as_context_theme_wrapper().theme()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getBaseContext()>
pub fn ListActivity::base_context(
  self : ListActivity,
) -> @AndroidContent.Context? {
  self.as_context_wrapper().base_context()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getContentResolver()>
pub fn ListActivity::content_resolver(
  self : ListActivity,
) -> @AndroidContent.ContentResolver {
  self.as_context_wrapper().content_resolver()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getMainLooper()>
pub fn ListActivity::main_looper(self : ListActivity) -> @AndroidOs.Looper {
  self.as_context_wrapper().main_looper()
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getMainExecutor()>
pub fn ListActivity::main_executor(
  self : ListActivity,
) -> @JavaUtilConcurrent.Executor? raise @JniRuntime.JniError {
  self.as_context_wrapper().main_executor()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getApplicationContext()>
pub fn ListActivity::application_context(
  self : ListActivity,
) -> @AndroidContent.Context {
  self.as_context_wrapper().application_context()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getClassLoader()>
pub fn ListActivity::class_loader(self : ListActivity) -> @JavaLang.ClassLoader {
  self.as_context_wrapper().class_loader()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getPackageName()>
pub fn ListActivity::package_name(self : ListActivity) -> String {
  self.as_context_wrapper().package_name()
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getOpPackageName()>
pub fn ListActivity::op_package_name(
  self : ListActivity,
) -> String? raise @JniRuntime.JniError {
  self.as_context_wrapper().op_package_name()
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getAttributionTag()>
pub fn ListActivity::attribution_tag(
  self : ListActivity,
) -> String? raise @JniRuntime.JniError {
  self.as_context_wrapper().attribution_tag()
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getParams()>
pub fn ListActivity::params(
  self : ListActivity,
) -> @AndroidContent.ContextParams? raise @JniRuntime.JniError {
  self.as_context_wrapper().params()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getPackageResourcePath()>
pub fn ListActivity::package_resource_path(self : ListActivity) -> String? {
  self.as_context_wrapper().package_resource_path()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getPackageCodePath()>
pub fn ListActivity::package_code_path(self : ListActivity) -> String? {
  self.as_context_wrapper().package_code_path()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getSharedPreferences(java.lang.String,%20int)>
pub fn ListActivity::get_shared_preferences(
  self : ListActivity,
  name : String,
  mode : Int32,
) -> @AndroidContent.SharedPreferences {
  self.as_context_wrapper().get_shared_preferences(name, mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#moveSharedPreferencesFrom(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] ListActivity::move_shared_preferences_from(
  self : ListActivity,
  source_context : T,
  name : String,
) -> Bool {
  self.as_context_wrapper().move_shared_preferences_from(source_context, name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#deleteSharedPreferences(java.lang.String)>
pub fn ListActivity::delete_shared_preferences(
  self : ListActivity,
  name : String,
) -> Bool {
  self.as_context_wrapper().delete_shared_preferences(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#openFileInput(java.lang.String)>
pub fn ListActivity::open_file_input(
  self : ListActivity,
  name : String,
) -> @JavaIo.FileInputStream? raise @JniRuntime.JniError {
  self.as_context_wrapper().open_file_input(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#openFileOutput(java.lang.String,%20int)>
pub fn ListActivity::open_file_output(
  self : ListActivity,
  name : String,
  mode : Int32,
) -> @JavaIo.FileOutputStream? raise @JniRuntime.JniError {
  self.as_context_wrapper().open_file_output(name, mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#deleteFile(java.lang.String)>
pub fn ListActivity::delete_file(self : ListActivity, name : String) -> Bool {
  self.as_context_wrapper().delete_file(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getFileStreamPath(java.lang.String)>
pub fn ListActivity::get_file_stream_path(
  self : ListActivity,
  name : String,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_file_stream_path(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#fileList()>
pub fn ListActivity::file_list(
  self : ListActivity,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_context_wrapper().file_list()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDataDir()>
pub fn ListActivity::data_dir(self : ListActivity) -> @JavaIo.File? {
  self.as_context_wrapper().data_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getFilesDir()>
pub fn ListActivity::files_dir(self : ListActivity) -> @JavaIo.File {
  self.as_context_wrapper().files_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getNoBackupFilesDir()>
pub fn ListActivity::no_backup_files_dir(self : ListActivity) -> @JavaIo.File? {
  self.as_context_wrapper().no_backup_files_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalFilesDir(java.lang.String)>
pub fn ListActivity::get_external_files_dir(
  self : ListActivity,
  type_ : String?,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_external_files_dir(type_)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalFilesDirs(java.lang.String)>
pub fn ListActivity::get_external_files_dirs(
  self : ListActivity,
  type_ : String,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().get_external_files_dirs(type_)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getObbDir()>
pub fn ListActivity::obb_dir(self : ListActivity) -> @JavaIo.File? {
  self.as_context_wrapper().obb_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getObbDirs()>
pub fn ListActivity::obb_dirs(
  self : ListActivity,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().obb_dirs()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getCacheDir()>
pub fn ListActivity::cache_dir(self : ListActivity) -> @JavaIo.File {
  self.as_context_wrapper().cache_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getCodeCacheDir()>
pub fn ListActivity::code_cache_dir(self : ListActivity) -> @JavaIo.File? {
  self.as_context_wrapper().code_cache_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalCacheDir()>
pub fn ListActivity::external_cache_dir(self : ListActivity) -> @JavaIo.File? {
  self.as_context_wrapper().external_cache_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalCacheDirs()>
pub fn ListActivity::external_cache_dirs(
  self : ListActivity,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().external_cache_dirs()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalMediaDirs()>
pub fn ListActivity::external_media_dirs(
  self : ListActivity,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().external_media_dirs()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDir(java.lang.String,%20int)>
pub fn ListActivity::get_dir(
  self : ListActivity,
  name : String,
  mode : Int32,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_dir(name, mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#moveDatabaseFrom(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] ListActivity::move_database_from(
  self : ListActivity,
  source_context : T,
  name : String,
) -> Bool {
  self.as_context_wrapper().move_database_from(source_context, name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#deleteDatabase(java.lang.String)>
pub fn ListActivity::delete_database(
  self : ListActivity,
  name : String,
) -> Bool {
  self.as_context_wrapper().delete_database(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDatabasePath(java.lang.String)>
pub fn ListActivity::get_database_path(
  self : ListActivity,
  name : String,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_database_path(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#databaseList()>
pub fn ListActivity::database_list(
  self : ListActivity,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_context_wrapper().database_list()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getWallpaper()>
pub fn ListActivity::wallpaper(
  self : ListActivity,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_context_wrapper().wallpaper()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#peekWallpaper()>
pub fn ListActivity::peek_wallpaper(
  self : ListActivity,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_context_wrapper().peek_wallpaper()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getWallpaperDesiredMinimumWidth()>
pub fn ListActivity::wallpaper_desired_minimum_width(
  self : ListActivity,
) -> Int32 {
  self.as_context_wrapper().wallpaper_desired_minimum_width()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getWallpaperDesiredMinimumHeight()>
pub fn ListActivity::wallpaper_desired_minimum_height(
  self : ListActivity,
) -> Int32 {
  self.as_context_wrapper().wallpaper_desired_minimum_height()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#setWallpaper(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] ListActivity::set_wallpaper(
  self : ListActivity,
  bitmap : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().set_wallpaper(bitmap)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#setWallpaper(java.io.InputStream)>
pub fn[T : @JavaIo.IsInputStream] ListActivity::set_wallpaper_input_stream(
  self : ListActivity,
  data : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().set_wallpaper_input_stream(data)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#clearWallpaper()>
pub fn ListActivity::clear_wallpaper(
  self : ListActivity,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().clear_wallpaper()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcast(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ListActivity::send_broadcast(
  self : ListActivity,
  intent : T,
) -> Unit {
  self.as_context_wrapper().send_broadcast(intent)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcast(android.content.Intent,%20java.lang.String)>
pub fn[T : @AndroidContent.IsIntent] ListActivity::send_broadcast_string(
  self : ListActivity,
  intent : T,
  receiver_permission : String?,
) -> Unit {
  self.as_context_wrapper().send_broadcast_string(intent, receiver_permission)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcast(android.content.Intent,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] ListActivity::send_broadcast_string_bundle(
  self : ListActivity,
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
pub fn[T : @AndroidContent.IsIntent] ListActivity::send_ordered_broadcast(
  self : ListActivity,
  intent : T,
  receiver_permission : String?,
) -> Unit {
  self.as_context_wrapper().send_ordered_broadcast(intent, receiver_permission)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] ListActivity::send_ordered_broadcast_bundle(
  self : ListActivity,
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
] ListActivity::send_ordered_broadcast_broadcast_receiver_handler_int_string_bundle(
  self : ListActivity,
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
] ListActivity::send_ordered_broadcast_bundle_broadcast_receiver_handler_int_string_bundle(
  self : ListActivity,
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
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] ListActivity::send_broadcast_as_user(
  self : ListActivity,
  intent : T0,
  user : T1,
) -> Unit {
  self.as_context_wrapper().send_broadcast_as_user(intent, user)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcastAsUser(android.content.Intent,%20android.os.UserHandle,%20java.lang.String)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] ListActivity::send_broadcast_as_user_string(
  self : ListActivity,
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
] ListActivity::send_ordered_broadcast_as_user(
  self : ListActivity,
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
] ListActivity::send_ordered_broadcast_string_broadcast_receiver_handler_int_string_bundle(
  self : ListActivity,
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
] ListActivity::send_ordered_broadcast_int_string_string_broadcast_receiver_handler_string_bundle_bundle(
  self : ListActivity,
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
pub fn[T : @AndroidContent.IsIntent] ListActivity::send_sticky_broadcast(
  self : ListActivity,
  intent : T,
) -> Unit {
  self.as_context_wrapper().send_sticky_broadcast(intent)
}

///|
/// Perform a `#sendBroadcast(Intent)` that is "sticky," meaning the Intent you are sending stays around after the broadcast is complete, so that others can quickly retrieve that data through
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyBroadcast(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] ListActivity::send_sticky_broadcast_bundle(
  self : ListActivity,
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
] ListActivity::send_sticky_ordered_broadcast(
  self : ListActivity,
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
pub fn[T : @AndroidContent.IsIntent] ListActivity::remove_sticky_broadcast(
  self : ListActivity,
  intent : T,
) -> Unit {
  self.as_context_wrapper().remove_sticky_broadcast(intent)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyBroadcastAsUser(android.content.Intent,%20android.os.UserHandle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] ListActivity::send_sticky_broadcast_as_user(
  self : ListActivity,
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
] ListActivity::send_sticky_ordered_broadcast_as_user(
  self : ListActivity,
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
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] ListActivity::remove_sticky_broadcast_as_user(
  self : ListActivity,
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
] ListActivity::register_receiver(
  self : ListActivity,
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
] ListActivity::register_receiver_int(
  self : ListActivity,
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
] ListActivity::register_receiver_string_handler(
  self : ListActivity,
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
] ListActivity::register_receiver_string_handler_int(
  self : ListActivity,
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
pub fn[T : @AndroidContent.IsBroadcastReceiver] ListActivity::unregister_receiver(
  self : ListActivity,
  receiver : T,
) -> Unit {
  self.as_context_wrapper().unregister_receiver(receiver)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startService(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ListActivity::start_service(
  self : ListActivity,
  service : T,
) -> @AndroidContent.ComponentName? {
  self.as_context_wrapper().start_service(service)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startForegroundService(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ListActivity::start_foreground_service(
  self : ListActivity,
  service : T,
) -> @AndroidContent.ComponentName? {
  self.as_context_wrapper().start_foreground_service(service)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#stopService(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ListActivity::stop_service(
  self : ListActivity,
  name : T,
) -> Bool {
  self.as_context_wrapper().stop_service(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindService(android.content.Intent,%20android.content.ServiceConnection,%20int)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidContent.IsServiceConnection] ListActivity::bind_service(
  self : ListActivity,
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
] ListActivity::bind_service_bind_service_flags(
  self : ListActivity,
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
] ListActivity::bind_service_int_executor_service_connection(
  self : ListActivity,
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
] ListActivity::bind_service_bind_service_flags_executor_service_connection(
  self : ListActivity,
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
] ListActivity::bind_isolated_service(
  self : ListActivity,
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
] ListActivity::bind_service_as_user(
  self : ListActivity,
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
] ListActivity::bind_service_as_user_bind_service_flags_user_handle(
  self : ListActivity,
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
pub fn[T : @AndroidContent.IsServiceConnection] ListActivity::update_service_group(
  self : ListActivity,
  conn : T,
  group : Int32,
  importance : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().update_service_group(conn, group, importance)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#unbindService(android.content.ServiceConnection)>
pub fn[T : @AndroidContent.IsServiceConnection] ListActivity::unbind_service(
  self : ListActivity,
  conn : T,
) -> Unit {
  self.as_context_wrapper().unbind_service(conn)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startInstrumentation(android.content.ComponentName,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsComponentName, T2 : @AndroidOs.IsBundle] ListActivity::start_instrumentation(
  self : ListActivity,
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
pub fn[T : @JavaLang.IsClass] ListActivity::get_system_service_name(
  self : ListActivity,
  service_class : T,
) -> String? {
  self.as_context_wrapper().get_system_service_name(service_class)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkPermission(java.lang.String,%20int,%20int)>
pub fn ListActivity::check_permission(
  self : ListActivity,
  permission : String,
  pid : Int32,
  uid : Int32,
) -> Int32 {
  self.as_context_wrapper().check_permission(permission, pid, uid)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingPermission(java.lang.String)>
pub fn ListActivity::check_calling_permission(
  self : ListActivity,
  permission : String,
) -> Int32 {
  self.as_context_wrapper().check_calling_permission(permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingOrSelfPermission(java.lang.String)>
pub fn ListActivity::check_calling_or_self_permission(
  self : ListActivity,
  permission : String,
) -> Int32 {
  self.as_context_wrapper().check_calling_or_self_permission(permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkSelfPermission(java.lang.String)>
pub fn ListActivity::check_self_permission(
  self : ListActivity,
  permission : String,
) -> Int32 {
  self.as_context_wrapper().check_self_permission(permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforcePermission(java.lang.String,%20int,%20int,%20java.lang.String)>
pub fn ListActivity::enforce_permission(
  self : ListActivity,
  permission : String,
  pid : Int32,
  uid : Int32,
  message : String?,
) -> Unit {
  self.as_context_wrapper().enforce_permission(permission, pid, uid, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingPermission(java.lang.String,%20java.lang.String)>
pub fn ListActivity::enforce_calling_permission(
  self : ListActivity,
  permission : String,
  message : String?,
) -> Unit {
  self.as_context_wrapper().enforce_calling_permission(permission, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingOrSelfPermission(java.lang.String,%20java.lang.String)>
pub fn ListActivity::enforce_calling_or_self_permission(
  self : ListActivity,
  permission : String,
  message : String?,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_calling_or_self_permission(permission, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#grantUriPermission(java.lang.String,%20android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] ListActivity::grant_uri_permission(
  self : ListActivity,
  to_package : String,
  uri : T,
  mode_flags : Int32,
) -> Unit {
  self.as_context_wrapper().grant_uri_permission(to_package, uri, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#revokeUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] ListActivity::revoke_uri_permission(
  self : ListActivity,
  uri : T,
  mode_flags : Int32,
) -> Unit {
  self.as_context_wrapper().revoke_uri_permission(uri, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#revokeUriPermission(java.lang.String,%20android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] ListActivity::revoke_uri_permission_string_uri_int(
  self : ListActivity,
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
pub fn[T : @AndroidNet.IsUri] ListActivity::check_uri_permission(
  self : ListActivity,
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
pub fn[T : @AndroidNet.IsUri] ListActivity::check_content_uri_permission_full(
  self : ListActivity,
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
pub fn[T : @JavaUtil.IsList] ListActivity::check_uri_permissions(
  self : ListActivity,
  uris : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_context_wrapper().check_uri_permissions(uris, pid, uid, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] ListActivity::check_calling_uri_permission(
  self : ListActivity,
  uri : T,
  mode_flags : Int32,
) -> Int32 {
  self.as_context_wrapper().check_calling_uri_permission(uri, mode_flags)
}

///|
/// signature: (Ljava/util/List<Landroid/net/Uri;>;I)[I
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingUriPermissions(java.util.List,%20int)>
pub fn[T : @JavaUtil.IsList] ListActivity::check_calling_uri_permissions(
  self : ListActivity,
  uris : T,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_context_wrapper().check_calling_uri_permissions(uris, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingOrSelfUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] ListActivity::check_calling_or_self_uri_permission(
  self : ListActivity,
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
pub fn[T : @JavaUtil.IsList] ListActivity::check_calling_or_self_uri_permissions(
  self : ListActivity,
  uris : T,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .check_calling_or_self_uri_permissions(uris, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkUriPermission(android.net.Uri,%20java.lang.String,%20java.lang.String,%20int,%20int,%20int)>
pub fn[T : @AndroidNet.IsUri] ListActivity::check_uri_permission_string_string_int_int_int(
  self : ListActivity,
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
pub fn[T : @AndroidNet.IsUri] ListActivity::enforce_uri_permission(
  self : ListActivity,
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
pub fn[T : @AndroidNet.IsUri] ListActivity::enforce_calling_uri_permission(
  self : ListActivity,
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
pub fn[T : @AndroidNet.IsUri] ListActivity::enforce_calling_or_self_uri_permission(
  self : ListActivity,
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
pub fn[T : @AndroidNet.IsUri] ListActivity::enforce_uri_permission_string_string_int_int_int_string(
  self : ListActivity,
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
pub fn[T : @JavaUtil.IsCollection] ListActivity::revoke_self_permissions_on_kill(
  self : ListActivity,
  permissions : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().revoke_self_permissions_on_kill(permissions)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createPackageContext(java.lang.String,%20int)>
pub fn ListActivity::create_package_context(
  self : ListActivity,
  package_name : String,
  flags : Int32,
) -> @AndroidContent.Context? raise @JniRuntime.JniError {
  self.as_context_wrapper().create_package_context(package_name, flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createContextForSplit(java.lang.String)>
pub fn ListActivity::create_context_for_split(
  self : ListActivity,
  split_name : String,
) -> @AndroidContent.Context? raise @JniRuntime.JniError {
  self.as_context_wrapper().create_context_for_split(split_name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createConfigurationContext(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] ListActivity::create_configuration_context(
  self : ListActivity,
  override_configuration : T,
) -> @AndroidContent.Context? {
  self.as_context_wrapper().create_configuration_context(override_configuration)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createDeviceContext(int)>
pub fn ListActivity::create_device_context(
  self : ListActivity,
  device_id : Int32,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_device_context(device_id)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createWindowContext(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ListActivity::create_window_context(
  self : ListActivity,
  type_ : Int32,
  options : T?,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_window_context(type_, options)
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createContext(android.content.ContextParams)>
pub fn[T : @AndroidContent.IsContextParams] ListActivity::create_context(
  self : ListActivity,
  context_params : T,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_context(context_params)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createAttributionContext(java.lang.String)>
pub fn ListActivity::create_attribution_context(
  self : ListActivity,
  attribution_tag : String?,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_attribution_context(attribution_tag)
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getAttributionSource()>
pub fn ListActivity::attribution_source(
  self : ListActivity,
) -> @AndroidContent.AttributionSource raise @JniRuntime.JniError {
  self.as_context_wrapper().attribution_source()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#isRestricted()>
pub fn ListActivity::is_restricted(self : ListActivity) -> Bool {
  self.as_context_wrapper().is_restricted()
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDeviceId()>
pub fn ListActivity::device_id(
  self : ListActivity,
) -> Int32 raise @JniRuntime.JniError {
  self.as_context_wrapper().device_id()
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerDeviceIdChangeListener(java.util.concurrent.Executor,%20java.util.function.IntConsumer)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : @JavaUtilFunction.IsIntConsumer,
] ListActivity::register_device_id_change_listener(
  self : ListActivity,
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
pub fn[T : @JavaUtilFunction.IsIntConsumer] ListActivity::unregister_device_id_change_listener(
  self : ListActivity,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().unregister_device_id_change_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createDeviceProtectedStorageContext()>
pub fn ListActivity::create_device_protected_storage_context(
  self : ListActivity,
) -> @AndroidContent.Context? {
  self.as_context_wrapper().create_device_protected_storage_context()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#isDeviceProtectedStorage()>
pub fn ListActivity::is_device_protected_storage(self : ListActivity) -> Bool {
  self.as_context_wrapper().is_device_protected_storage()
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#isUiContext()>
pub fn ListActivity::is_ui_context(
  self : ListActivity,
) -> Bool raise @JniRuntime.JniError {
  self.as_context_wrapper().is_ui_context()
}

///|
/// Return a localized, styled CharSequence from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/android/content/Context#getText(int)>
pub fn ListActivity::get_text(
  self : ListActivity,
  res_id : Int32,
) -> @JavaLang.CharSequence {
  self.as_context().get_text(res_id)
}

///|
/// Returns a localized string from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/android/content/Context#getString(int)>
pub fn ListActivity::get_string(self : ListActivity, res_id : Int32) -> String {
  self.as_context().get_string(res_id)
}

///|
/// Returns a localized formatted string from the application's package's default string table, substituting the format arguments as defined in `java.util.Formatter` and `java.lang.String#format`.
/// Docs: <https://developer.android.com/reference/android/content/Context#getString(int,%20java.lang.Object[])>
pub fn ListActivity::get_string_array_object(
  self : ListActivity,
  res_id : Int32,
  format_args : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> String {
  self.as_context().get_string_array_object(res_id, format_args)
}

///|
/// Returns a color associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getColor(int)>
pub fn ListActivity::get_color(self : ListActivity, id : Int32) -> Int32 {
  self.as_context().get_color(id)
}

///|
/// Returns a drawable object associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getDrawable(int)>
pub fn ListActivity::get_drawable(
  self : ListActivity,
  id : Int32,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_context().get_drawable(id)
}

///|
/// Returns a color state list associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getColorStateList(int)>
pub fn ListActivity::get_color_state_list(
  self : ListActivity,
  id : Int32,
) -> @AndroidContentRes.ColorStateList {
  self.as_context().get_color_state_list(id)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(int[])>
pub fn ListActivity::obtain_styled_attributes(
  self : ListActivity,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  self.as_context().obtain_styled_attributes(attrs)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(int,%20int[])>
pub fn ListActivity::obtain_styled_attributes_int_array_int(
  self : ListActivity,
  resid : Int32,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  self.as_context().obtain_styled_attributes_int_array_int(resid, attrs)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(android.util.AttributeSet,%20int[])>
pub fn[T : @AndroidUtil.IsAttributeSet] ListActivity::obtain_styled_attributes_attribute_set_array_int(
  self : ListActivity,
  set : T?,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  self.as_context().obtain_styled_attributes_attribute_set_array_int(set, attrs)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(android.util.AttributeSet,%20int[],%20int,%20int)>
pub fn[T : @AndroidUtil.IsAttributeSet] ListActivity::obtain_styled_attributes_attribute_set_array_int_int_int(
  self : ListActivity,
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
pub fn[T : @AndroidContent.IsIntent] ListActivity::send_broadcast_with_multiple_permissions(
  self : ListActivity,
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
] ListActivity::bind_isolated_service_bind_service_flags_string_executor_service_connection(
  self : ListActivity,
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
pub fn[T : @JniRuntime.JavaObject] ListActivity::get_system_service_class(
  self : ListActivity,
  service_class : @JavaLang.Class[T],
) -> T? {
  self.as_context().get_system_service_class(service_class)
}

///|
/// Triggers the asynchronous revocation of a runtime permission.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#revokeSelfPermissionOnKill(java.lang.String)>
pub fn ListActivity::revoke_self_permission_on_kill(
  self : ListActivity,
  perm_name : String,
) -> Unit raise @JniRuntime.JniError {
  self.as_context().revoke_self_permission_on_kill(perm_name)
}
