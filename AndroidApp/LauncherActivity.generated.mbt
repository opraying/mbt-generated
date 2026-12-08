///|
/// Displays a list of all activities which can be performed for a given intent.
/// Docs: <https://developer.android.com/reference/android/app/LauncherActivity>
/// java: android.app.LauncherActivity
pub struct LauncherActivity(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LauncherActivity with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LauncherActivity with fn from_jobject(obj) {
  LauncherActivity(obj)
}

///|
pub impl @JniRuntime.JavaObject for LauncherActivity with fn static_class_name() {
  Some(b"android/app/LauncherActivity")
}

///|
pub impl Eq for LauncherActivity with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LauncherActivity with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LauncherActivity with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LauncherActivity with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LauncherActivity with Eq::{equal, not_equal}

///|
pub extend LauncherActivity with Hash::{hash_combine, hash}

///|
pub extend LauncherActivity with Show::{output, to_string}

///|
pub impl @debug.Debug for LauncherActivity with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LauncherActivity",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LauncherActivity with @debug.Debug::{to_repr}

///|
pub(open) trait IsLauncherActivity {
  fn as_launcher_activity(Self) -> LauncherActivity
}

///|
pub impl IsLauncherActivity for LauncherActivity with fn as_launcher_activity(
  self,
) {
  self
}

///|
pub extend LauncherActivity with IsLauncherActivity::{as_launcher_activity}

///|
pub impl IsActivity for LauncherActivity with fn as_activity(self) {
  Activity::from_jobject(self.0)
}

///|
pub extend LauncherActivity with IsActivity::{as_activity}

///|
pub impl IsListActivity for LauncherActivity with fn as_list_activity(self) {
  ListActivity::from_jobject(self.0)
}

///|
pub extend LauncherActivity with IsListActivity::{as_list_activity}

///|
pub impl @AndroidContent.IsComponentCallbacks for LauncherActivity with fn as_component_callbacks(
  self,
) {
  @AndroidContent.ComponentCallbacks::from_jobject(self.0)
}

///|
pub extend LauncherActivity with @AndroidContent.IsComponentCallbacks::{
  as_component_callbacks,
}

///|
pub impl @AndroidContent.IsComponentCallbacks2 for LauncherActivity with fn as_component_callbacks2(
  self,
) {
  @AndroidContent.ComponentCallbacks2::from_jobject(self.0)
}

///|
pub extend LauncherActivity with @AndroidContent.IsComponentCallbacks2::{
  as_component_callbacks2,
}

///|
pub impl @AndroidContent.IsContext for LauncherActivity with fn as_context(self) {
  @AndroidContent.Context::from_jobject(self.0)
}

///|
pub extend LauncherActivity with @AndroidContent.IsContext::{as_context}

///|
pub impl @AndroidContent.IsContextWrapper for LauncherActivity with fn as_context_wrapper(
  self,
) {
  @AndroidContent.ContextWrapper::from_jobject(self.0)
}

///|
pub extend LauncherActivity with @AndroidContent.IsContextWrapper::{
  as_context_wrapper,
}

///|
pub impl @AndroidView.IsContextThemeWrapper for LauncherActivity with fn as_context_theme_wrapper(
  self,
) {
  @AndroidView.ContextThemeWrapper::from_jobject(self.0)
}

///|
pub extend LauncherActivity with @AndroidView.IsContextThemeWrapper::{
  as_context_theme_wrapper,
}

///|
pub impl @AndroidView.IsKeyEvent_Callback for LauncherActivity with fn as_key_event_callback(
  self,
) {
  @AndroidView.KeyEvent_Callback::from_jobject(self.0)
}

///|
pub extend LauncherActivity with @AndroidView.IsKeyEvent_Callback::{
  as_key_event_callback,
}

///|
pub impl @AndroidView.IsLayoutInflater_Factory for LauncherActivity with fn as_layout_inflater_factory(
  self,
) {
  @AndroidView.LayoutInflater_Factory::from_jobject(self.0)
}

///|
pub extend LauncherActivity with @AndroidView.IsLayoutInflater_Factory::{
  as_layout_inflater_factory,
}

///|
pub impl @AndroidView.IsLayoutInflater_Factory2 for LauncherActivity with fn as_layout_inflater_factory2(
  self,
) {
  @AndroidView.LayoutInflater_Factory2::from_jobject(self.0)
}

///|
pub extend LauncherActivity with @AndroidView.IsLayoutInflater_Factory2::{
  as_layout_inflater_factory2,
}

///|
pub impl @AndroidView.IsView_OnCreateContextMenuListener for LauncherActivity with fn as_view_on_create_context_menu_listener(
  self,
) {
  @AndroidView.View_OnCreateContextMenuListener::from_jobject(self.0)
}

///|
pub extend LauncherActivity with @AndroidView.IsView_OnCreateContextMenuListener::{
  as_view_on_create_context_menu_listener,
}

///|
pub impl @AndroidView.IsWindow_Callback for LauncherActivity with fn as_window_callback(
  self,
) {
  @AndroidView.Window_Callback::from_jobject(self.0)
}

///|
pub extend LauncherActivity with @AndroidView.IsWindow_Callback::{
  as_window_callback,
}

///|
pub impl @JavaLang.IsObject for LauncherActivity with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LauncherActivity with @JavaLang.IsObject::{as_object}

///|
let m_launcher_activity__intent_for_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LauncherActivity", b"intentForPosition", b"(I)Landroid/content/Intent;",
  false,
)

///|
/// Return the actual Intent for a specific position in our `android.widget.ListView`.
/// Docs: <https://developer.android.com/reference/android/app/LauncherActivity#intentForPosition(int)>
pub fn LauncherActivity::intent_for_position(
  self : LauncherActivity,
  position : Int32,
) -> @AndroidContent.Intent? {
  let value = m_launcher_activity__intent_for_position.invoke_obj_i32(
    self.0,
    position,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

///|
let m_launcher_activity__item_for_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LauncherActivity", b"itemForPosition", b"(I)Landroid/app/LauncherActivity$ListItem;",
  false,
)

///|
/// Return the `ListItem` for a specific position in our `android.widget.ListView`.
/// Docs: <https://developer.android.com/reference/android/app/LauncherActivity#itemForPosition(int)>
pub fn LauncherActivity::item_for_position(
  self : LauncherActivity,
  position : Int32,
) -> LauncherActivity_ListItem? {
  let value = m_launcher_activity__item_for_position.invoke_obj_i32(
    self.0,
    position,
  )
  match value {
    None => None
    Some(obj) => Some(LauncherActivity_ListItem::from_jobject(obj))
  }
}

///|
let m_launcher_activity__make_list_items : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LauncherActivity", b"makeListItems", b"()Ljava/util/List;", false,
)

///|
/// Perform the query to determine which results to show and return a list of them.
/// signature: ()Ljava/util/List<Landroid/app/LauncherActivity$ListItem;>;
/// Docs: <https://developer.android.com/reference/android/app/LauncherActivity#makeListItems()>
pub fn LauncherActivity::make_list_items(
  self : LauncherActivity,
) -> @JavaUtil.List[LauncherActivity_ListItem]? {
  let value = m_launcher_activity__make_list_items.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_launcher_activity__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LauncherActivity", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/LauncherActivity#LauncherActivity()>
pub fn LauncherActivity::new() -> LauncherActivity {
  let made = m_launcher_activity__new.invoke_new_0()
  match made {
    Some(obj) => LauncherActivity::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LauncherActivity::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_launcher_activity__on_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LauncherActivity", b"onCreate", b"(Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/LauncherActivity#onCreate(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] LauncherActivity::on_create(
  self : LauncherActivity,
  icicle : T,
) -> Unit {
  m_launcher_activity__on_create.invoke_void_obj(
    self.0,
    icicle.as_bundle().as_jobject(),
  )
}

///|
let m_launcher_activity__on_list_item_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LauncherActivity", b"onListItemClick", b"(Landroid/widget/ListView;Landroid/view/View;IJ)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/LauncherActivity#onListItemClick(android.widget.ListView,%20android.view.View,%20int,%20long)>
pub fn[T0 : @AndroidWidget.IsListView, T1 : @AndroidView.IsView] LauncherActivity::on_list_item_click(
  self : LauncherActivity,
  l : T0,
  v : T1,
  position : Int32,
  id : Int64,
) -> Unit {
  let args = m_launcher_activity__on_list_item_click.borrow_args(4)
  let held0 = l.as_list_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = v.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, position)
  args.set_i64(3, id)
  m_launcher_activity__on_list_item_click.invoke_void(self.0, args)
  m_launcher_activity__on_list_item_click.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_launcher_activity__on_query_package_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LauncherActivity", b"onQueryPackageManager", b"(Landroid/content/Intent;)Ljava/util/List;",
  false,
)

///|
/// Perform query on package manager for list items.
/// signature: (Landroid/content/Intent;)Ljava/util/List<Landroid/content/pm/ResolveInfo;>;
/// Docs: <https://developer.android.com/reference/android/app/LauncherActivity#onQueryPackageManager(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] LauncherActivity::on_query_package_manager(
  self : LauncherActivity,
  query_intent : T,
) -> @JavaUtil.List[@AndroidContentPm.ResolveInfo]? {
  let value = m_launcher_activity__on_query_package_manager.invoke_obj_obj(
    self.0,
    query_intent.as_intent().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_launcher_activity__on_set_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LauncherActivity", b"onSetContentView", b"()V", false,
)

///|
/// Override to call setContentView() with your own content view to customize the list layout.
/// Docs: <https://developer.android.com/reference/android/app/LauncherActivity#onSetContentView()>
pub fn LauncherActivity::on_set_content_view(self : LauncherActivity) -> Unit {
  m_launcher_activity__on_set_content_view.invoke_void_0(self.0)
}

///|
let m_launcher_activity__set_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LauncherActivity", b"setTitle", b"(Ljava/lang/CharSequence;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/LauncherActivity#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] LauncherActivity::set_title(
  self : LauncherActivity,
  title : T,
) -> Unit {
  m_launcher_activity__set_title.invoke_void_obj(
    self.0,
    title.to_char_sequence(),
  )
}

///|
let m_launcher_activity__set_title_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LauncherActivity", b"setTitle", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/LauncherActivity#setTitle(int)>
pub fn LauncherActivity::set_title_int(
  self : LauncherActivity,
  title_id : Int32,
) -> Unit {
  m_launcher_activity__set_title_int.invoke_void_i32(self.0, title_id)
}

///|
let m_launcher_activity__target_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LauncherActivity", b"getTargetIntent", b"()Landroid/content/Intent;",
  false,
)

///|
/// Get the base intent to use when running `PackageManager#queryIntentActivities(Intent, int)`.
/// Docs: <https://developer.android.com/reference/android/app/LauncherActivity#getTargetIntent()>
pub fn LauncherActivity::target_intent(
  self : LauncherActivity,
) -> @AndroidContent.Intent? {
  let value = m_launcher_activity__target_intent.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LauncherActivity::cast(
  obj : T,
) -> LauncherActivity? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Ensures the list view has been created before Activity restores all of the view states.
/// Docs: <https://developer.android.com/reference/android/app/ListActivity#onRestoreInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] LauncherActivity::on_restore_instance_state(
  self : LauncherActivity,
  state : T,
) -> Unit {
  self.as_list_activity().on_restore_instance_state(state)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/ListActivity#onDestroy()>
pub fn LauncherActivity::on_destroy(self : LauncherActivity) -> Unit {
  self.as_list_activity().on_destroy()
}

///|
/// Updates the screen state (current list and other views) when the content changes.
/// Docs: <https://developer.android.com/reference/android/app/ListActivity#onContentChanged()>
pub fn LauncherActivity::on_content_changed(self : LauncherActivity) -> Unit {
  self.as_list_activity().on_content_changed()
}

///|
/// Provide the cursor for the list view.
/// Docs: <https://developer.android.com/reference/android/app/ListActivity#setListAdapter(android.widget.ListAdapter)>
pub fn[T : @AndroidWidget.IsListAdapter] LauncherActivity::set_list_adapter(
  self : LauncherActivity,
  adapter : T,
) -> Unit {
  self.as_list_activity().set_list_adapter(adapter)
}

///|
/// Set the currently selected list item to the specified position with the adapter's data
/// Docs: <https://developer.android.com/reference/android/app/ListActivity#setSelection(int)>
pub fn LauncherActivity::set_selection(
  self : LauncherActivity,
  position : Int32,
) -> Unit {
  self.as_list_activity().set_selection(position)
}

///|
/// Get the position of the currently selected list item.
/// Docs: <https://developer.android.com/reference/android/app/ListActivity#getSelectedItemPosition()>
pub fn LauncherActivity::selected_item_position(
  self : LauncherActivity,
) -> Int32 {
  self.as_list_activity().selected_item_position()
}

///|
/// Get the cursor row ID of the currently selected list item.
/// Docs: <https://developer.android.com/reference/android/app/ListActivity#getSelectedItemId()>
pub fn LauncherActivity::selected_item_id(self : LauncherActivity) -> Int64 {
  self.as_list_activity().selected_item_id()
}

///|
/// Get the activity's list view widget.
/// Docs: <https://developer.android.com/reference/android/app/ListActivity#getListView()>
pub fn LauncherActivity::list_view(
  self : LauncherActivity,
) -> @AndroidWidget.ListView? {
  self.as_list_activity().list_view()
}

///|
/// Get the ListAdapter associated with this activity's ListView.
/// Docs: <https://developer.android.com/reference/android/app/ListActivity#getListAdapter()>
pub fn LauncherActivity::list_adapter(
  self : LauncherActivity,
) -> @AndroidWidget.ListAdapter? {
  self.as_list_activity().list_adapter()
}

///|
/// Returns the intent that started this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getIntent()>
pub fn LauncherActivity::intent(
  self : LauncherActivity,
) -> @AndroidContent.Intent? {
  self.as_activity().intent()
}

///|
/// Changes the intent returned by `#getIntent`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setIntent(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] LauncherActivity::set_intent(
  self : LauncherActivity,
  new_intent : T,
) -> Unit {
  self.as_activity().set_intent(new_intent)
}

///|
/// Returns the ComponentCaller instance of the app that launched this activity with the intent from `#getIntent()`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#getCaller()>
pub fn LauncherActivity::caller(
  self : LauncherActivity,
) -> ComponentCaller? raise @JniRuntime.JniError {
  self.as_activity().caller()
}

///|
/// Changes the intent returned by `#getIntent`, and ComponentCaller returned by `#getCaller`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setIntent(android.content.Intent,%20android.app.ComponentCaller)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : IsComponentCaller] LauncherActivity::set_intent_component_caller(
  self : LauncherActivity,
  new_intent : T0?,
  new_caller : T1?,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().set_intent_component_caller(new_intent, new_caller)
}

///|
/// Sets the `android.content.LocusId` for this activity.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setLocusContext(android.content.LocusId,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsLocusId, T1 : @AndroidOs.IsBundle] LauncherActivity::set_locus_context(
  self : LauncherActivity,
  locus_id : T0?,
  bundle : T1?,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().set_locus_context(locus_id, bundle)
}

///|
/// Return the application that owns this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getApplication()>
pub fn LauncherActivity::application(self : LauncherActivity) -> Application? {
  self.as_activity().application()
}

///|
/// Whether this is a child `Activity` of an `ActivityGroup`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isChild()>
pub fn LauncherActivity::is_child(self : LauncherActivity) -> Bool {
  self.as_activity().is_child()
}

///|
/// Returns the parent `Activity` if this is a child `Activity` of an `ActivityGroup`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getParent()>
pub fn LauncherActivity::parent(self : LauncherActivity) -> Activity? {
  self.as_activity().parent()
}

///|
/// Retrieve the window manager for showing custom windows.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getWindowManager()>
pub fn LauncherActivity::window_manager(
  self : LauncherActivity,
) -> @AndroidView.WindowManager {
  self.as_activity().window_manager()
}

///|
/// Retrieve the current `android.view.Window` for the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getWindow()>
pub fn LauncherActivity::window(self : LauncherActivity) -> @AndroidView.Window {
  self.as_activity().window()
}

///|
/// Return the LoaderManager for this activity, creating it if needed.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getLoaderManager()>
pub fn LauncherActivity::loader_manager(
  self : LauncherActivity,
) -> LoaderManager? {
  self.as_activity().loader_manager()
}

///|
/// Calls `android.view.Window#getCurrentFocus` on the Window of this Activity to return the currently focused view.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getCurrentFocus()>
pub fn LauncherActivity::current_focus(
  self : LauncherActivity,
) -> @AndroidView.View? {
  self.as_activity().current_focus()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#attachBaseContext(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] LauncherActivity::attach_base_context(
  self : LauncherActivity,
  new_base : T,
) -> Unit {
  self.as_activity().attach_base_context(new_base)
}

///|
/// Register an `Application.ActivityLifecycleCallbacks` instance that receives lifecycle callbacks for only this Activity.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#registerActivityLifecycleCallbacks(android.app.Application.ActivityLifecycleCallbacks)>
pub fn[T : IsApplication_ActivityLifecycleCallbacks] LauncherActivity::register_activity_lifecycle_callbacks(
  self : LauncherActivity,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().register_activity_lifecycle_callbacks(callback)
}

///|
/// Unregister an `Application.ActivityLifecycleCallbacks` previously registered with `#registerActivityLifecycleCallbacks`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#unregisterActivityLifecycleCallbacks(android.app.Application.ActivityLifecycleCallbacks)>
pub fn[T : IsApplication_ActivityLifecycleCallbacks] LauncherActivity::unregister_activity_lifecycle_callbacks(
  self : LauncherActivity,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().unregister_activity_lifecycle_callbacks(callback)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#registerComponentCallbacks(android.content.ComponentCallbacks)>
pub fn[T : @AndroidContent.IsComponentCallbacks] LauncherActivity::register_component_callbacks(
  self : LauncherActivity,
  callback : T,
) -> Unit {
  self.as_activity().register_component_callbacks(callback)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#unregisterComponentCallbacks(android.content.ComponentCallbacks)>
pub fn[T : @AndroidContent.IsComponentCallbacks] LauncherActivity::unregister_component_callbacks(
  self : LauncherActivity,
  callback : T,
) -> Unit {
  self.as_activity().unregister_component_callbacks(callback)
}

///|
/// Get the interface that activity use to talk to the splash screen.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#getSplashScreen()>
pub fn LauncherActivity::splash_screen(
  self : LauncherActivity,
) -> @AndroidWindow.SplashScreen raise @JniRuntime.JniError {
  self.as_activity().splash_screen()
}

///|
/// Same as `#onCreate(android.os.Bundle)` but called for those activities created with the attribute `android.R.attr#persistableMode` set to persistAcrossReboots.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreate(android.os.Bundle,%20android.os.PersistableBundle)>
pub fn[T0 : @AndroidOs.IsBundle, T1 : @AndroidOs.IsPersistableBundle] LauncherActivity::on_create_persistable_bundle(
  self : LauncherActivity,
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
pub fn[T0 : @AndroidOs.IsBundle, T1 : @AndroidOs.IsPersistableBundle] LauncherActivity::on_restore_instance_state_persistable_bundle(
  self : LauncherActivity,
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
pub fn[T : @AndroidOs.IsBundle] LauncherActivity::on_post_create(
  self : LauncherActivity,
  saved_instance_state : T?,
) -> Unit {
  self.as_activity().on_post_create(saved_instance_state)
}

///|
/// This is the same as `#onPostCreate(Bundle)` but is called for activities created with the attribute `android.R.attr#persistableMode` set to persistAcrossReboots.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPostCreate(android.os.Bundle,%20android.os.PersistableBundle)>
pub fn[T0 : @AndroidOs.IsBundle, T1 : @AndroidOs.IsPersistableBundle] LauncherActivity::on_post_create_persistable_bundle(
  self : LauncherActivity,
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
pub fn LauncherActivity::on_start(self : LauncherActivity) -> Unit {
  self.as_activity().on_start()
}

///|
/// Called after `#onStop` when the current activity is being re-displayed to the user (the user has navigated back to it).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onRestart()>
pub fn LauncherActivity::on_restart(self : LauncherActivity) -> Unit {
  self.as_activity().on_restart()
}

///|
/// Called when an `#onResume` is coming up, prior to other pre-resume callbacks such as `#onNewIntent` and `#onActivityResult`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onStateNotSaved()>
pub fn LauncherActivity::on_state_not_saved(self : LauncherActivity) -> Unit {
  self.as_activity().on_state_not_saved()
}

///|
/// Called after `#onRestoreInstanceState`, `#onRestart`, or `#onPause`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onResume()>
pub fn LauncherActivity::on_resume(self : LauncherActivity) -> Unit {
  self.as_activity().on_resume()
}

///|
/// Called when activity resume is complete (after `#onResume` has been called).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPostResume()>
pub fn LauncherActivity::on_post_resume(self : LauncherActivity) -> Unit {
  self.as_activity().on_post_resume()
}

///|
/// Called when activity gets or loses the top resumed position in the system.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onTopResumedActivityChanged(boolean)>
pub fn LauncherActivity::on_top_resumed_activity_changed(
  self : LauncherActivity,
  is_top_resumed_activity : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().on_top_resumed_activity_changed(is_top_resumed_activity)
}

///|
/// Check whether this activity is running as part of a voice interaction with the user.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isVoiceInteraction()>
pub fn LauncherActivity::is_voice_interaction(self : LauncherActivity) -> Bool {
  self.as_activity().is_voice_interaction()
}

///|
/// Like `#isVoiceInteraction`, but only returns `true` if this is also the root of a voice interaction.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isVoiceInteractionRoot()>
pub fn LauncherActivity::is_voice_interaction_root(
  self : LauncherActivity,
) -> Bool {
  self.as_activity().is_voice_interaction_root()
}

///|
/// Retrieve the active `VoiceInteractor` that the user is going through to interact with this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getVoiceInteractor()>
pub fn LauncherActivity::voice_interactor(
  self : LauncherActivity,
) -> VoiceInteractor? {
  self.as_activity().voice_interactor()
}

///|
/// Queries whether the currently enabled voice interaction service supports returning a voice interactor for use by the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isLocalVoiceInteractionSupported()>
pub fn LauncherActivity::is_local_voice_interaction_supported(
  self : LauncherActivity,
) -> Bool {
  self.as_activity().is_local_voice_interaction_supported()
}

///|
/// Starts a local voice interaction session.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startLocalVoiceInteraction(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] LauncherActivity::start_local_voice_interaction(
  self : LauncherActivity,
  private_options : T,
) -> Unit {
  self.as_activity().start_local_voice_interaction(private_options)
}

///|
/// Callback to indicate that `#startLocalVoiceInteraction(Bundle)` has resulted in a voice interaction session being started.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onLocalVoiceInteractionStarted()>
pub fn LauncherActivity::on_local_voice_interaction_started(
  self : LauncherActivity,
) -> Unit {
  self.as_activity().on_local_voice_interaction_started()
}

///|
/// Callback to indicate that the local voice interaction has stopped either because it was requested through a call to `#stopLocalVoiceInteraction()` or because it was canceled by the
/// Docs: <https://developer.android.com/reference/android/app/Activity#onLocalVoiceInteractionStopped()>
pub fn LauncherActivity::on_local_voice_interaction_stopped(
  self : LauncherActivity,
) -> Unit {
  self.as_activity().on_local_voice_interaction_stopped()
}

///|
/// Request to terminate the current voice interaction that was previously started using `#startLocalVoiceInteraction(Bundle)`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#stopLocalVoiceInteraction()>
pub fn LauncherActivity::stop_local_voice_interaction(
  self : LauncherActivity,
) -> Unit {
  self.as_activity().stop_local_voice_interaction()
}

///|
/// This is called for activities that set launchMode to "singleTop" in their package, or if a client used the `Intent#FLAG_ACTIVITY_SINGLE_TOP` flag when calling `#startActivity`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onNewIntent(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] LauncherActivity::on_new_intent(
  self : LauncherActivity,
  intent : T,
) -> Unit {
  self.as_activity().on_new_intent(intent)
}

///|
/// Same as `#onNewIntent(Intent)`, but with an extra parameter for the ComponentCaller instance associated with the app that sent the intent.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onNewIntent(android.content.Intent,%20android.app.ComponentCaller)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : IsComponentCaller] LauncherActivity::on_new_intent_component_caller(
  self : LauncherActivity,
  intent : T0,
  caller : T1,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().on_new_intent_component_caller(intent, caller)
}

///|
/// Called to retrieve per-instance state from an activity before being killed so that the state can be restored in `#onCreate` or `#onRestoreInstanceState` (the `Bundle` populated by this
/// Docs: <https://developer.android.com/reference/android/app/Activity#onSaveInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] LauncherActivity::on_save_instance_state(
  self : LauncherActivity,
  out_state : T,
) -> Unit {
  self.as_activity().on_save_instance_state(out_state)
}

///|
/// This is the same as `#onSaveInstanceState` but is called for activities created with the attribute `android.R.attr#persistableMode` set to persistAcrossReboots.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onSaveInstanceState(android.os.Bundle,%20android.os.PersistableBundle)>
pub fn[T0 : @AndroidOs.IsBundle, T1 : @AndroidOs.IsPersistableBundle] LauncherActivity::on_save_instance_state_persistable_bundle(
  self : LauncherActivity,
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
pub fn LauncherActivity::on_pause(self : LauncherActivity) -> Unit {
  self.as_activity().on_pause()
}

///|
/// Called as part of the activity lifecycle when an activity is about to go into the background as the result of user choice.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onUserLeaveHint()>
pub fn LauncherActivity::on_user_leave_hint(self : LauncherActivity) -> Unit {
  self.as_activity().on_user_leave_hint()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateThumbnail(android.graphics.Bitmap,%20android.graphics.Canvas)>
pub fn[T0 : @AndroidGraphics.IsBitmap, T1 : @AndroidGraphics.IsCanvas] LauncherActivity::on_create_thumbnail(
  self : LauncherActivity,
  out_bitmap : T0,
  canvas : T1,
) -> Bool {
  self.as_activity().on_create_thumbnail(out_bitmap, canvas)
}

///|
/// Generate a new description for this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateDescription()>
pub fn LauncherActivity::on_create_description(
  self : LauncherActivity,
) -> @JavaLang.CharSequence? {
  self.as_activity().on_create_description()
}

///|
/// This is called when the user is requesting an assist, to build a full `Intent#ACTION_ASSIST` Intent with all of the context of the current application.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onProvideAssistData(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] LauncherActivity::on_provide_assist_data(
  self : LauncherActivity,
  data : T,
) -> Unit {
  self.as_activity().on_provide_assist_data(data)
}

///|
/// This is called when the user is requesting an assist, to provide references to content related to the current activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onProvideAssistContent(android.app.assist.AssistContent)>
pub fn[T : @AndroidAppAssist.IsAssistContent] LauncherActivity::on_provide_assist_content(
  self : LauncherActivity,
  out_content : T,
) -> Unit {
  self.as_activity().on_provide_assist_content(out_content)
}

///|
/// Returns the list of direct actions supported by the app.
/// signature: (Landroid/os/CancellationSignal;Ljava/util/function/Consumer<Ljava/util/List<Landroid/app/DirectAction;>;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onGetDirectActions(android.os.CancellationSignal,%20java.util.function.Consumer)>
pub fn[T0 : @AndroidOs.IsCancellationSignal, T1 : @JavaUtilFunction.IsConsumer] LauncherActivity::on_get_direct_actions(
  self : LauncherActivity,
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
] LauncherActivity::on_perform_direct_action(
  self : LauncherActivity,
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
pub fn LauncherActivity::request_show_keyboard_shortcuts(
  self : LauncherActivity,
) -> Unit {
  self.as_activity().request_show_keyboard_shortcuts()
}

///|
/// Dismiss the Keyboard Shortcuts screen.
/// Docs: <https://developer.android.com/reference/android/app/Activity#dismissKeyboardShortcutsHelper()>
pub fn LauncherActivity::dismiss_keyboard_shortcuts_helper(
  self : LauncherActivity,
) -> Unit {
  self.as_activity().dismiss_keyboard_shortcuts_helper()
}

///|
/// signature: (Ljava/util/List<Landroid/view/KeyboardShortcutGroup;>;Landroid/view/Menu;I)V
/// Docs: <https://developer.android.com/reference/android/app/Activity#onProvideKeyboardShortcuts(java.util.List,%20android.view.Menu,%20int)>
pub fn[T0 : @JavaUtil.IsList, T1 : @AndroidView.IsMenu] LauncherActivity::on_provide_keyboard_shortcuts(
  self : LauncherActivity,
  data : T0,
  menu : T1,
  device_id : Int32,
) -> Unit {
  self.as_activity().on_provide_keyboard_shortcuts(data, menu, device_id)
}

///|
/// Ask to have the current assistant shown to the user.
/// Docs: <https://developer.android.com/reference/android/app/Activity#showAssist(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] LauncherActivity::show_assist(
  self : LauncherActivity,
  args_ : T,
) -> Bool {
  self.as_activity().show_assist(args_)
}

///|
/// Called when you are no longer visible to the user.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onStop()>
pub fn LauncherActivity::on_stop(self : LauncherActivity) -> Unit {
  self.as_activity().on_stop()
}

///|
/// Report to the system that your app is now fully drawn, for diagnostic and optimization purposes.
/// Docs: <https://developer.android.com/reference/android/app/Activity#reportFullyDrawn()>
pub fn LauncherActivity::report_fully_drawn(self : LauncherActivity) -> Unit {
  self.as_activity().report_fully_drawn()
}

///|
/// Called by the system when the activity changes from fullscreen mode to multi-window mode and visa-versa.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onMultiWindowModeChanged(boolean,%20android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] LauncherActivity::on_multi_window_mode_changed_configuration(
  self : LauncherActivity,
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
pub fn LauncherActivity::on_multi_window_mode_changed(
  self : LauncherActivity,
  is_in_multi_window_mode : Bool,
) -> Unit {
  self.as_activity().on_multi_window_mode_changed(is_in_multi_window_mode)
}

///|
/// Returns true if the activity is currently in multi-window mode.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isInMultiWindowMode()>
pub fn LauncherActivity::is_in_multi_window_mode(
  self : LauncherActivity,
) -> Bool {
  self.as_activity().is_in_multi_window_mode()
}

///|
/// Called by the system when the activity changes to and from picture-in-picture mode.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPictureInPictureModeChanged(boolean,%20android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] LauncherActivity::on_picture_in_picture_mode_changed_configuration(
  self : LauncherActivity,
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
pub fn[T : IsPictureInPictureUiState] LauncherActivity::on_picture_in_picture_ui_state_changed(
  self : LauncherActivity,
  pip_state : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().on_picture_in_picture_ui_state_changed(pip_state)
}

///|
/// Called by the system when the activity changes to and from picture-in-picture mode.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPictureInPictureModeChanged(boolean)>
pub fn LauncherActivity::on_picture_in_picture_mode_changed(
  self : LauncherActivity,
  is_in_picture_in_picture_mode : Bool,
) -> Unit {
  self
  .as_activity()
  .on_picture_in_picture_mode_changed(is_in_picture_in_picture_mode)
}

///|
/// Returns true if the activity is currently in picture-in-picture mode.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isInPictureInPictureMode()>
pub fn LauncherActivity::is_in_picture_in_picture_mode(
  self : LauncherActivity,
) -> Bool {
  self.as_activity().is_in_picture_in_picture_mode()
}

///|
/// Puts the activity in picture-in-picture mode if possible in the current system state.
/// Docs: <https://developer.android.com/reference/android/app/Activity#enterPictureInPictureMode()>
pub fn LauncherActivity::enter_picture_in_picture_mode(
  self : LauncherActivity,
) -> Unit {
  self.as_activity().enter_picture_in_picture_mode()
}

///|
/// Puts the activity in picture-in-picture mode if possible in the current system state.
/// Docs: <https://developer.android.com/reference/android/app/Activity#enterPictureInPictureMode(android.app.PictureInPictureParams)>
pub fn[T : IsPictureInPictureParams] LauncherActivity::enter_picture_in_picture_mode_picture_in_picture_params(
  self : LauncherActivity,
  params : T,
) -> Bool {
  self
  .as_activity()
  .enter_picture_in_picture_mode_picture_in_picture_params(params)
}

///|
/// Updates the properties of the picture-in-picture activity, or sets it to be used later when `#enterPictureInPictureMode()` is called.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setPictureInPictureParams(android.app.PictureInPictureParams)>
pub fn[T : IsPictureInPictureParams] LauncherActivity::set_picture_in_picture_params(
  self : LauncherActivity,
  params : T,
) -> Unit {
  self.as_activity().set_picture_in_picture_params(params)
}

///|
/// Return the number of actions that will be displayed in the picture-in-picture UI when the user interacts with the activity currently in picture-in-picture mode.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getMaxNumPictureInPictureActions()>
pub fn LauncherActivity::max_num_picture_in_picture_actions(
  self : LauncherActivity,
) -> Int32 {
  self.as_activity().max_num_picture_in_picture_actions()
}

///|
/// This method is called by the system in various cases where picture in picture mode should be entered if supported.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPictureInPictureRequested()>
pub fn LauncherActivity::on_picture_in_picture_requested(
  self : LauncherActivity,
) -> Bool raise @JniRuntime.JniError {
  self.as_activity().on_picture_in_picture_requested()
}

///|
/// Request to put the activity into fullscreen.
/// signature: (ILandroid/os/OutcomeReceiver<Ljava/lang/Void;Ljava/lang/Throwable;>;)V
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#requestFullscreenMode(int,%20android.os.OutcomeReceiver)>
pub fn[T : @AndroidOs.IsOutcomeReceiver] LauncherActivity::request_fullscreen_mode(
  self : LauncherActivity,
  request : Int32,
  approval_callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().request_fullscreen_mode(request, approval_callback)
}

///|
/// Specifies a preference to dock big overlays like the expanded picture-in-picture on TV (see `PictureInPictureParams.Builder#setExpandedAspectRatio`).
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setShouldDockBigOverlays(boolean)>
pub fn LauncherActivity::set_should_dock_big_overlays(
  self : LauncherActivity,
  should_dock_big_overlays : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().set_should_dock_big_overlays(should_dock_big_overlays)
}

///|
/// Returns whether big overlays should be docked next to the activity as set by `#setShouldDockBigOverlays`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#shouldDockBigOverlays()>
pub fn LauncherActivity::should_dock_big_overlays(
  self : LauncherActivity,
) -> Bool raise @JniRuntime.JniError {
  self.as_activity().should_dock_big_overlays()
}

///|
/// Called by the system when the device configuration changes while your activity is running.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] LauncherActivity::on_configuration_changed(
  self : LauncherActivity,
  new_config : T,
) -> Unit {
  self.as_activity().on_configuration_changed(new_config)
}

///|
/// If this activity is being destroyed because it can not handle a configuration parameter being changed (and thus its `#onConfigurationChanged(Configuration)` method is not being called),
/// Docs: <https://developer.android.com/reference/android/app/Activity#getChangingConfigurations()>
pub fn LauncherActivity::changing_configurations(
  self : LauncherActivity,
) -> Int32 {
  self.as_activity().changing_configurations()
}

///|
/// Retrieve the non-configuration instance data that was previously returned by `#onRetainNonConfigurationInstance()`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getLastNonConfigurationInstance()>
pub fn LauncherActivity::last_non_configuration_instance(
  self : LauncherActivity,
) -> @JavaLang.Object? {
  self.as_activity().last_non_configuration_instance()
}

///|
/// Called by the system, as part of destroying an activity due to a configuration change, when it is known that a new instance will immediately be created for the new configuration.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onRetainNonConfigurationInstance()>
pub fn LauncherActivity::on_retain_non_configuration_instance(
  self : LauncherActivity,
) -> @JavaLang.Object? {
  self.as_activity().on_retain_non_configuration_instance()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onLowMemory()>
pub fn LauncherActivity::on_low_memory(self : LauncherActivity) -> Unit {
  self.as_activity().on_low_memory()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onTrimMemory(int)>
pub fn LauncherActivity::on_trim_memory(
  self : LauncherActivity,
  level : Int32,
) -> Unit {
  self.as_activity().on_trim_memory(level)
}

///|
/// Return the FragmentManager for interacting with fragments associated with this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getFragmentManager()>
pub fn LauncherActivity::fragment_manager(
  self : LauncherActivity,
) -> FragmentManager? {
  self.as_activity().fragment_manager()
}

///|
/// Called when a Fragment is being attached to this activity, immediately after the call to its `Fragment#onAttach Fragment.onAttach()` method and before `Fragment#onCreate Fragment.onCreate()`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onAttachFragment(android.app.Fragment)>
pub fn[T : IsFragment] LauncherActivity::on_attach_fragment(
  self : LauncherActivity,
  fragment : T,
) -> Unit {
  self.as_activity().on_attach_fragment(fragment)
}

///|
/// Wrapper around `ContentResolver#query(android.net.Uri , String[], String, String[], String)` that gives the resulting `Cursor` to call `#startManagingCursor` so that the activity will
/// Docs: <https://developer.android.com/reference/android/app/Activity#managedQuery(android.net.Uri,%20java.lang.String[],%20java.lang.String,%20java.lang.String[],%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] LauncherActivity::managed_query(
  self : LauncherActivity,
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
pub fn[T : @AndroidDatabase.IsCursor] LauncherActivity::start_managing_cursor(
  self : LauncherActivity,
  c : T,
) -> Unit {
  self.as_activity().start_managing_cursor(c)
}

///|
/// Given a Cursor that was previously given to `#startManagingCursor`, stop the activity's management of that cursor.
/// Docs: <https://developer.android.com/reference/android/app/Activity#stopManagingCursor(android.database.Cursor)>
pub fn[T : @AndroidDatabase.IsCursor] LauncherActivity::stop_managing_cursor(
  self : LauncherActivity,
  c : T,
) -> Unit {
  self.as_activity().stop_managing_cursor(c)
}

///|
/// Finds a view that was identified by the `android:id` XML attribute that was processed in `#onCreate`.
/// signature: <T:Landroid/view/View;>(I)TT;
/// Docs: <https://developer.android.com/reference/android/app/Activity#findViewById(int)>
pub fn LauncherActivity::find_view_by_id(
  self : LauncherActivity,
  id : Int32,
) -> @AndroidView.View? {
  self.as_activity().find_view_by_id(id)
}

///|
/// Finds a view that was identified by the `android:id` XML attribute that was processed in `#onCreate`, or throws an IllegalArgumentException if the ID is invalid, or there is no matching
/// signature: <T:Landroid/view/View;>(I)TT;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#requireViewById(int)>
pub fn LauncherActivity::require_view_by_id(
  self : LauncherActivity,
  id : Int32,
) -> @AndroidView.View raise @JniRuntime.JniError {
  self.as_activity().require_view_by_id(id)
}

///|
/// Retrieve a reference to this activity's ActionBar.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getActionBar()>
pub fn LauncherActivity::action_bar(self : LauncherActivity) -> ActionBar? {
  self.as_activity().action_bar()
}

///|
/// Set a `android.widget.Toolbar Toolbar` to act as the `ActionBar` for this Activity window.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setActionBar(android.widget.Toolbar)>
pub fn[T : @AndroidWidget.IsToolbar] LauncherActivity::set_action_bar(
  self : LauncherActivity,
  toolbar : T?,
) -> Unit {
  self.as_activity().set_action_bar(toolbar)
}

///|
/// Set the activity content from a layout resource.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setContentView(int)>
pub fn LauncherActivity::set_content_view_int(
  self : LauncherActivity,
  layout_res_id : Int32,
) -> Unit {
  self.as_activity().set_content_view_int(layout_res_id)
}

///|
/// Set the activity content to an explicit view.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setContentView(android.view.View)>
pub fn[T : @AndroidView.IsView] LauncherActivity::set_content_view(
  self : LauncherActivity,
  view : T,
) -> Unit {
  self.as_activity().set_content_view(view)
}

///|
/// Set the activity content to an explicit view.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setContentView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] LauncherActivity::set_content_view_layout_params(
  self : LauncherActivity,
  view : T0,
  params : T1,
) -> Unit {
  self.as_activity().set_content_view_layout_params(view, params)
}

///|
/// Add an additional content view to the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#addContentView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] LauncherActivity::add_content_view(
  self : LauncherActivity,
  view : T0,
  params : T1,
) -> Unit {
  self.as_activity().add_content_view(view, params)
}

///|
/// Retrieve the `TransitionManager` responsible for default transitions in this window.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getContentTransitionManager()>
pub fn LauncherActivity::content_transition_manager(
  self : LauncherActivity,
) -> @AndroidTransition.TransitionManager? {
  self.as_activity().content_transition_manager()
}

///|
/// Set the `TransitionManager` to use for default transitions in this window.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setContentTransitionManager(android.transition.TransitionManager)>
pub fn[T : @AndroidTransition.IsTransitionManager] LauncherActivity::set_content_transition_manager(
  self : LauncherActivity,
  tm : T,
) -> Unit {
  self.as_activity().set_content_transition_manager(tm)
}

///|
/// Retrieve the `Scene` representing this window's current content.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getContentScene()>
pub fn LauncherActivity::content_scene(
  self : LauncherActivity,
) -> @AndroidTransition.Scene? {
  self.as_activity().content_scene()
}

///|
/// Sets whether this activity is finished when touched outside its window's bounds.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setFinishOnTouchOutside(boolean)>
pub fn LauncherActivity::set_finish_on_touch_outside(
  self : LauncherActivity,
  finish : Bool,
) -> Unit {
  self.as_activity().set_finish_on_touch_outside(finish)
}

///|
/// Select the default key handling for this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setDefaultKeyMode(int)>
pub fn LauncherActivity::set_default_key_mode(
  self : LauncherActivity,
  mode : Int32,
) -> Unit {
  self.as_activity().set_default_key_mode(mode)
}

///|
/// Called when a key was pressed down and not handled by any of the views inside of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onKeyDown(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] LauncherActivity::on_key_down(
  self : LauncherActivity,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_activity().on_key_down(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyLongPress(int, KeyEvent)` KeyEvent.Callback.onKeyLongPress()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onKeyLongPress(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] LauncherActivity::on_key_long_press(
  self : LauncherActivity,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_activity().on_key_long_press(key_code, event)
}

///|
/// Called when a key was released and not handled by any of the views inside of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onKeyUp(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] LauncherActivity::on_key_up(
  self : LauncherActivity,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_activity().on_key_up(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyMultiple(int, int, KeyEvent)` KeyEvent.Callback.onKeyMultiple()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onKeyMultiple(int,%20int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] LauncherActivity::on_key_multiple(
  self : LauncherActivity,
  key_code : Int32,
  repeat_count : Int32,
  event : T,
) -> Bool {
  self.as_activity().on_key_multiple(key_code, repeat_count, event)
}

///|
/// Called when the activity has detected the user's press of the back key.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onBackPressed()>
pub fn LauncherActivity::on_back_pressed(self : LauncherActivity) -> Unit {
  self.as_activity().on_back_pressed()
}

///|
/// Called when a key shortcut event is not handled by any of the views in the Activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onKeyShortcut(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] LauncherActivity::on_key_shortcut(
  self : LauncherActivity,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_activity().on_key_shortcut(key_code, event)
}

///|
/// Called when a touch screen event was not handled by any of the views inside of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] LauncherActivity::on_touch_event(
  self : LauncherActivity,
  event : T,
) -> Bool {
  self.as_activity().on_touch_event(event)
}

///|
/// Called when the trackball was moved and not handled by any of the views inside of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] LauncherActivity::on_trackball_event(
  self : LauncherActivity,
  event : T,
) -> Bool {
  self.as_activity().on_trackball_event(event)
}

///|
/// Called when a generic motion event was not handled by any of the views inside of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] LauncherActivity::on_generic_motion_event(
  self : LauncherActivity,
  event : T,
) -> Bool {
  self.as_activity().on_generic_motion_event(event)
}

///|
/// Called whenever a key, touch, or trackball event is dispatched to the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onUserInteraction()>
pub fn LauncherActivity::on_user_interaction(self : LauncherActivity) -> Unit {
  self.as_activity().on_user_interaction()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onWindowAttributesChanged(android.view.WindowManager.LayoutParams)>
pub fn[T : @AndroidView.IsWindowManager_LayoutParams] LauncherActivity::on_window_attributes_changed(
  self : LauncherActivity,
  params : T,
) -> Unit {
  self.as_activity().on_window_attributes_changed(params)
}

///|
/// Called when the current `Window` of the activity gains or loses focus.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onWindowFocusChanged(boolean)>
pub fn LauncherActivity::on_window_focus_changed(
  self : LauncherActivity,
  has_focus : Bool,
) -> Unit {
  self.as_activity().on_window_focus_changed(has_focus)
}

///|
/// Called when the main window associated with the activity has been attached to the window manager.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onAttachedToWindow()>
pub fn LauncherActivity::on_attached_to_window(self : LauncherActivity) -> Unit {
  self.as_activity().on_attached_to_window()
}

///|
/// Called when the main window associated with the activity has been detached from the window manager.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onDetachedFromWindow()>
pub fn LauncherActivity::on_detached_from_window(
  self : LauncherActivity,
) -> Unit {
  self.as_activity().on_detached_from_window()
}

///|
/// Returns true if this activity's main window currently has window focus.
/// Docs: <https://developer.android.com/reference/android/app/Activity#hasWindowFocus()>
pub fn LauncherActivity::has_window_focus(self : LauncherActivity) -> Bool {
  self.as_activity().has_window_focus()
}

///|
/// Called to process key events.
/// Docs: <https://developer.android.com/reference/android/app/Activity#dispatchKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] LauncherActivity::dispatch_key_event(
  self : LauncherActivity,
  event : T,
) -> Bool {
  self.as_activity().dispatch_key_event(event)
}

///|
/// Called to process a key shortcut event.
/// Docs: <https://developer.android.com/reference/android/app/Activity#dispatchKeyShortcutEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] LauncherActivity::dispatch_key_shortcut_event(
  self : LauncherActivity,
  event : T,
) -> Bool {
  self.as_activity().dispatch_key_shortcut_event(event)
}

///|
/// Called to process touch screen events.
/// Docs: <https://developer.android.com/reference/android/app/Activity#dispatchTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] LauncherActivity::dispatch_touch_event(
  self : LauncherActivity,
  ev : T,
) -> Bool {
  self.as_activity().dispatch_touch_event(ev)
}

///|
/// Called to process trackball events.
/// Docs: <https://developer.android.com/reference/android/app/Activity#dispatchTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] LauncherActivity::dispatch_trackball_event(
  self : LauncherActivity,
  ev : T,
) -> Bool {
  self.as_activity().dispatch_trackball_event(ev)
}

///|
/// Called to process generic motion events.
/// Docs: <https://developer.android.com/reference/android/app/Activity#dispatchGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] LauncherActivity::dispatch_generic_motion_event(
  self : LauncherActivity,
  ev : T,
) -> Bool {
  self.as_activity().dispatch_generic_motion_event(ev)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#dispatchPopulateAccessibilityEvent(android.view.accessibility.AccessibilityEvent)>
pub fn[T : @AndroidViewAccessibility.IsAccessibilityEvent] LauncherActivity::dispatch_populate_accessibility_event(
  self : LauncherActivity,
  event : T,
) -> Bool {
  self.as_activity().dispatch_populate_accessibility_event(event)
}

///|
/// Default implementation of `android.view.Window.Callback#onCreatePanelView` for activities.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreatePanelView(int)>
pub fn LauncherActivity::on_create_panel_view(
  self : LauncherActivity,
  feature_id : Int32,
) -> @AndroidView.View? {
  self.as_activity().on_create_panel_view(feature_id)
}

///|
/// Default implementation of `android.view.Window.Callback#onCreatePanelMenu` for activities.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreatePanelMenu(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] LauncherActivity::on_create_panel_menu(
  self : LauncherActivity,
  feature_id : Int32,
  menu : T,
) -> Bool {
  self.as_activity().on_create_panel_menu(feature_id, menu)
}

///|
/// Default implementation of `android.view.Window.Callback#onPreparePanel` for activities.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPreparePanel(int,%20android.view.View,%20android.view.Menu)>
pub fn[T1 : @AndroidView.IsView, T2 : @AndroidView.IsMenu] LauncherActivity::on_prepare_panel(
  self : LauncherActivity,
  feature_id : Int32,
  view : T1?,
  menu : T2,
) -> Bool {
  self.as_activity().on_prepare_panel(feature_id, view, menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onMenuOpened(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] LauncherActivity::on_menu_opened(
  self : LauncherActivity,
  feature_id : Int32,
  menu : T,
) -> Bool {
  self.as_activity().on_menu_opened(feature_id, menu)
}

///|
/// Default implementation of `android.view.Window.Callback#onMenuItemSelected` for activities.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onMenuItemSelected(int,%20android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] LauncherActivity::on_menu_item_selected(
  self : LauncherActivity,
  feature_id : Int32,
  item : T,
) -> Bool {
  self.as_activity().on_menu_item_selected(feature_id, item)
}

///|
/// Default implementation of `android.view.Window.Callback#onPanelClosed(int, Menu)` for activities.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPanelClosed(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] LauncherActivity::on_panel_closed(
  self : LauncherActivity,
  feature_id : Int32,
  menu : T,
) -> Unit {
  self.as_activity().on_panel_closed(feature_id, menu)
}

///|
/// Declare that the options menu has changed, so should be recreated.
/// Docs: <https://developer.android.com/reference/android/app/Activity#invalidateOptionsMenu()>
pub fn LauncherActivity::invalidate_options_menu(
  self : LauncherActivity,
) -> Unit {
  self.as_activity().invalidate_options_menu()
}

///|
/// Initialize the contents of the Activity's standard options menu.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] LauncherActivity::on_create_options_menu(
  self : LauncherActivity,
  menu : T,
) -> Bool {
  self.as_activity().on_create_options_menu(menu)
}

///|
/// Prepare the Screen's standard options menu to be displayed.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPrepareOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] LauncherActivity::on_prepare_options_menu(
  self : LauncherActivity,
  menu : T,
) -> Bool {
  self.as_activity().on_prepare_options_menu(menu)
}

///|
/// This hook is called whenever an item in your options menu is selected.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onOptionsItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] LauncherActivity::on_options_item_selected(
  self : LauncherActivity,
  item : T,
) -> Bool {
  self.as_activity().on_options_item_selected(item)
}

///|
/// This method is called whenever the user chooses to navigate Up within your application's activity hierarchy from the action bar.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onNavigateUp()>
pub fn LauncherActivity::on_navigate_up(self : LauncherActivity) -> Bool {
  self.as_activity().on_navigate_up()
}

///|
/// This is called when a child activity of this one attempts to navigate up.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onNavigateUpFromChild(android.app.Activity)>
pub fn[T : IsActivity] LauncherActivity::on_navigate_up_from_child(
  self : LauncherActivity,
  child : T,
) -> Bool {
  self.as_activity().on_navigate_up_from_child(child)
}

///|
/// Define the synthetic task stack that will be generated during Up navigation from a different task.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateNavigateUpTaskStack(android.app.TaskStackBuilder)>
pub fn[T : IsTaskStackBuilder] LauncherActivity::on_create_navigate_up_task_stack(
  self : LauncherActivity,
  builder : T,
) -> Unit {
  self.as_activity().on_create_navigate_up_task_stack(builder)
}

///|
/// Prepare the synthetic task stack that will be generated during Up navigation from a different task.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPrepareNavigateUpTaskStack(android.app.TaskStackBuilder)>
pub fn[T : IsTaskStackBuilder] LauncherActivity::on_prepare_navigate_up_task_stack(
  self : LauncherActivity,
  builder : T,
) -> Unit {
  self.as_activity().on_prepare_navigate_up_task_stack(builder)
}

///|
/// This hook is called whenever the options menu is being closed (either by the user canceling the menu with the back/menu button, or when an item is selected).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onOptionsMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] LauncherActivity::on_options_menu_closed(
  self : LauncherActivity,
  menu : T,
) -> Unit {
  self.as_activity().on_options_menu_closed(menu)
}

///|
/// Programmatically opens the options menu.
/// Docs: <https://developer.android.com/reference/android/app/Activity#openOptionsMenu()>
pub fn LauncherActivity::open_options_menu(self : LauncherActivity) -> Unit {
  self.as_activity().open_options_menu()
}

///|
/// Progammatically closes the options menu.
/// Docs: <https://developer.android.com/reference/android/app/Activity#closeOptionsMenu()>
pub fn LauncherActivity::close_options_menu(self : LauncherActivity) -> Unit {
  self.as_activity().close_options_menu()
}

///|
/// Called when a context menu for the `view` is about to be shown.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateContextMenu(android.view.ContextMenu,%20android.view.View,%20android.view.ContextMenu.ContextMenuInfo)>
pub fn[
  T0 : @AndroidView.IsContextMenu,
  T1 : @AndroidView.IsView,
  T2 : @AndroidView.IsContextMenu_ContextMenuInfo,
] LauncherActivity::on_create_context_menu(
  self : LauncherActivity,
  menu : T0,
  v : T1,
  menu_info : T2,
) -> Unit {
  self.as_activity().on_create_context_menu(menu, v, menu_info)
}

///|
/// Registers a context menu to be shown for the given view (multiple views can show the context menu).
/// Docs: <https://developer.android.com/reference/android/app/Activity#registerForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] LauncherActivity::register_for_context_menu(
  self : LauncherActivity,
  view : T,
) -> Unit {
  self.as_activity().register_for_context_menu(view)
}

///|
/// Prevents a context menu to be shown for the given view.
/// Docs: <https://developer.android.com/reference/android/app/Activity#unregisterForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] LauncherActivity::unregister_for_context_menu(
  self : LauncherActivity,
  view : T,
) -> Unit {
  self.as_activity().unregister_for_context_menu(view)
}

///|
/// Programmatically opens the context menu for a particular `view`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#openContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] LauncherActivity::open_context_menu(
  self : LauncherActivity,
  view : T,
) -> Unit {
  self.as_activity().open_context_menu(view)
}

///|
/// Programmatically closes the most recently opened context menu, if showing.
/// Docs: <https://developer.android.com/reference/android/app/Activity#closeContextMenu()>
pub fn LauncherActivity::close_context_menu(self : LauncherActivity) -> Unit {
  self.as_activity().close_context_menu()
}

///|
/// This hook is called whenever an item in a context menu is selected.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onContextItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] LauncherActivity::on_context_item_selected(
  self : LauncherActivity,
  item : T,
) -> Bool {
  self.as_activity().on_context_item_selected(item)
}

///|
/// This hook is called whenever the context menu is being closed (either by the user canceling the menu with the back/menu button, or when an item is selected).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onContextMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] LauncherActivity::on_context_menu_closed(
  self : LauncherActivity,
  menu : T,
) -> Unit {
  self.as_activity().on_context_menu_closed(menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateDialog(int)>
pub fn LauncherActivity::on_create_dialog(
  self : LauncherActivity,
  id : Int32,
) -> Dialog? {
  self.as_activity().on_create_dialog(id)
}

///|
/// Callback for creating dialogs that are managed (saved and restored) for you by the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateDialog(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] LauncherActivity::on_create_dialog_bundle(
  self : LauncherActivity,
  id : Int32,
  args_ : T,
) -> Dialog? {
  self.as_activity().on_create_dialog_bundle(id, args_)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPrepareDialog(int,%20android.app.Dialog)>
pub fn[T : IsDialog] LauncherActivity::on_prepare_dialog(
  self : LauncherActivity,
  id : Int32,
  dialog : T,
) -> Unit {
  self.as_activity().on_prepare_dialog(id, dialog)
}

///|
/// Provides an opportunity to prepare a managed dialog before it is being shown.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPrepareDialog(int,%20android.app.Dialog,%20android.os.Bundle)>
pub fn[T1 : IsDialog, T2 : @AndroidOs.IsBundle] LauncherActivity::on_prepare_dialog_bundle(
  self : LauncherActivity,
  id : Int32,
  dialog : T1,
  args_ : T2,
) -> Unit {
  self.as_activity().on_prepare_dialog_bundle(id, dialog, args_)
}

///|
/// Simple version of `#showDialog(int, Bundle)` that does not take any arguments.
/// Docs: <https://developer.android.com/reference/android/app/Activity#showDialog(int)>
pub fn LauncherActivity::show_dialog(
  self : LauncherActivity,
  id : Int32,
) -> Unit {
  self.as_activity().show_dialog(id)
}

///|
/// Show a dialog managed by this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#showDialog(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] LauncherActivity::show_dialog_bundle(
  self : LauncherActivity,
  id : Int32,
  args_ : T,
) -> Bool {
  self.as_activity().show_dialog_bundle(id, args_)
}

///|
/// Dismiss a dialog that was previously shown via `#showDialog(int)`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#dismissDialog(int)>
pub fn LauncherActivity::dismiss_dialog(
  self : LauncherActivity,
  id : Int32,
) -> Unit {
  self.as_activity().dismiss_dialog(id)
}

///|
/// Removes any internal references to a dialog managed by this Activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#removeDialog(int)>
pub fn LauncherActivity::remove_dialog(
  self : LauncherActivity,
  id : Int32,
) -> Unit {
  self.as_activity().remove_dialog(id)
}

///|
/// This hook is called when the user signals the desire to start a search.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onSearchRequested(android.view.SearchEvent)>
pub fn[T : @AndroidView.IsSearchEvent] LauncherActivity::on_search_requested_search_event(
  self : LauncherActivity,
  search_event : T?,
) -> Bool {
  self.as_activity().on_search_requested_search_event(search_event)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onSearchRequested()>
pub fn LauncherActivity::on_search_requested(self : LauncherActivity) -> Bool {
  self.as_activity().on_search_requested()
}

///|
/// During the onSearchRequested() callbacks, this function will return the `SearchEvent` that triggered the callback, if it exists.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getSearchEvent()>
pub fn LauncherActivity::search_event(
  self : LauncherActivity,
) -> @AndroidView.SearchEvent? {
  self.as_activity().search_event()
}

///|
/// This hook is called to launch the search UI.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startSearch(java.lang.String,%20boolean,%20android.os.Bundle,%20boolean)>
pub fn[T : @AndroidOs.IsBundle] LauncherActivity::start_search(
  self : LauncherActivity,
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
pub fn[T : @AndroidOs.IsBundle] LauncherActivity::trigger_search(
  self : LauncherActivity,
  query : String,
  app_search_data : T?,
) -> Unit {
  self.as_activity().trigger_search(query, app_search_data)
}

///|
/// Request that key events come to this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#takeKeyEvents(boolean)>
pub fn LauncherActivity::take_key_events(
  self : LauncherActivity,
  get : Bool,
) -> Unit {
  self.as_activity().take_key_events(get)
}

///|
/// Enable extended window features.
/// Docs: <https://developer.android.com/reference/android/app/Activity#requestWindowFeature(int)>
pub fn LauncherActivity::request_window_feature(
  self : LauncherActivity,
  feature_id : Int32,
) -> Bool {
  self.as_activity().request_window_feature(feature_id)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableResource`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setFeatureDrawableResource(int,%20int)>
pub fn LauncherActivity::set_feature_drawable_resource(
  self : LauncherActivity,
  feature_id : Int32,
  res_id : Int32,
) -> Unit {
  self.as_activity().set_feature_drawable_resource(feature_id, res_id)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableUri`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setFeatureDrawableUri(int,%20android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] LauncherActivity::set_feature_drawable_uri(
  self : LauncherActivity,
  feature_id : Int32,
  uri : T,
) -> Unit {
  self.as_activity().set_feature_drawable_uri(feature_id, uri)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawable(int, Drawable)`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setFeatureDrawable(int,%20android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] LauncherActivity::set_feature_drawable(
  self : LauncherActivity,
  feature_id : Int32,
  drawable : T,
) -> Unit {
  self.as_activity().set_feature_drawable(feature_id, drawable)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableAlpha`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setFeatureDrawableAlpha(int,%20int)>
pub fn LauncherActivity::set_feature_drawable_alpha(
  self : LauncherActivity,
  feature_id : Int32,
  alpha : Int32,
) -> Unit {
  self.as_activity().set_feature_drawable_alpha(feature_id, alpha)
}

///|
/// Convenience for calling `android.view.Window#getLayoutInflater`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getLayoutInflater()>
pub fn LauncherActivity::layout_inflater(
  self : LauncherActivity,
) -> @AndroidView.LayoutInflater {
  self.as_activity().layout_inflater()
}

///|
/// Returns a `MenuInflater` with this context.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getMenuInflater()>
pub fn LauncherActivity::menu_inflater(
  self : LauncherActivity,
) -> @AndroidView.MenuInflater {
  self.as_activity().menu_inflater()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#setTheme(int)>
pub fn LauncherActivity::set_theme(
  self : LauncherActivity,
  resid : Int32,
) -> Unit {
  self.as_activity().set_theme(resid)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onApplyThemeResource(android.content.res.Resources.Theme,%20int,%20boolean)>
pub fn[T : @AndroidContentRes.IsResources_Theme] LauncherActivity::on_apply_theme_resource(
  self : LauncherActivity,
  theme : T,
  resid : Int32,
  first : Bool,
) -> Unit {
  self.as_activity().on_apply_theme_resource(theme, resid, first)
}

///|
/// Requests permissions to be granted to this application.
/// Docs: <https://developer.android.com/reference/android/app/Activity#requestPermissions(java.lang.String[],%20int)>
pub fn LauncherActivity::request_permissions(
  self : LauncherActivity,
  permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
  request_code : Int32,
) -> Unit {
  self.as_activity().request_permissions(permissions, request_code)
}

///|
/// Requests permissions to be granted to this application.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#requestPermissions(java.lang.String[],%20int,%20int)>
pub fn LauncherActivity::request_permissions_int(
  self : LauncherActivity,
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
pub fn LauncherActivity::on_request_permissions_result(
  self : LauncherActivity,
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
pub fn LauncherActivity::on_request_permissions_result_int(
  self : LauncherActivity,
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
pub fn LauncherActivity::should_show_request_permission_rationale(
  self : LauncherActivity,
  permission : String,
) -> Bool {
  self.as_activity().should_show_request_permission_rationale(permission)
}

///|
/// Gets whether you should show UI with rationale before requesting a permission.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#shouldShowRequestPermissionRationale(java.lang.String,%20int)>
pub fn LauncherActivity::should_show_request_permission_rationale_int(
  self : LauncherActivity,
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
pub fn[T : @AndroidContent.IsIntent] LauncherActivity::start_activity_for_result(
  self : LauncherActivity,
  intent : T,
  request_code : Int32,
) -> Unit {
  self.as_activity().start_activity_for_result(intent, request_code)
}

///|
/// Launch an activity for which you would like a result when it finished.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivityForResult(android.content.Intent,%20int,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] LauncherActivity::start_activity_for_result_bundle(
  self : LauncherActivity,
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
pub fn LauncherActivity::is_activity_transition_running(
  self : LauncherActivity,
) -> Bool {
  self.as_activity().is_activity_transition_running()
}

///|
/// Same as calling `#startIntentSenderForResult(IntentSender, int,` Intent, int, int, int, Bundle)} with no options.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startIntentSenderForResult(android.content.IntentSender,%20int,%20android.content.Intent,%20int,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsIntentSender, T2 : @AndroidContent.IsIntent] LauncherActivity::start_intent_sender_for_result(
  self : LauncherActivity,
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
] LauncherActivity::start_intent_sender_for_result_bundle(
  self : LauncherActivity,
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
pub fn[T : @AndroidContent.IsIntent] LauncherActivity::start_activity(
  self : LauncherActivity,
  intent : T,
) -> Unit {
  self.as_activity().start_activity(intent)
}

///|
/// Launch a new activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivity(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] LauncherActivity::start_activity_bundle(
  self : LauncherActivity,
  intent : T0,
  options : T1?,
) -> Unit {
  self.as_activity().start_activity_bundle(intent, options)
}

///|
/// Same as `#startActivities(Intent[], Bundle)` with no options specified.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivities(android.content.Intent[])>
pub fn LauncherActivity::start_activities(
  self : LauncherActivity,
  intents : @JniRuntime.JObjectArray[@AndroidContent.Intent],
) -> Unit {
  self.as_activity().start_activities(intents)
}

///|
/// Launch a new activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivities(android.content.Intent[],%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] LauncherActivity::start_activities_bundle(
  self : LauncherActivity,
  intents : @JniRuntime.JObjectArray[@AndroidContent.Intent],
  options : T?,
) -> Unit {
  self.as_activity().start_activities_bundle(intents, options)
}

///|
/// Same as calling `#startIntentSender(IntentSender, Intent, int, int, int, Bundle)` with no options.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startIntentSender(android.content.IntentSender,%20android.content.Intent,%20int,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsIntentSender, T1 : @AndroidContent.IsIntent] LauncherActivity::start_intent_sender(
  self : LauncherActivity,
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
] LauncherActivity::start_intent_sender_bundle(
  self : LauncherActivity,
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
pub fn[T : @AndroidContent.IsIntent] LauncherActivity::start_activity_if_needed(
  self : LauncherActivity,
  intent : T,
  request_code : Int32,
) -> Bool {
  self.as_activity().start_activity_if_needed(intent, request_code)
}

///|
/// A special variation to launch an activity only if a new activity instance is needed to handle the given Intent.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivityIfNeeded(android.content.Intent,%20int,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] LauncherActivity::start_activity_if_needed_bundle(
  self : LauncherActivity,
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
pub fn[T : @AndroidContent.IsIntent] LauncherActivity::start_next_matching_activity(
  self : LauncherActivity,
  intent : T,
) -> Bool {
  self.as_activity().start_next_matching_activity(intent)
}

///|
/// Special version of starting an activity, for use when you are replacing other activity components.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startNextMatchingActivity(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] LauncherActivity::start_next_matching_activity_bundle(
  self : LauncherActivity,
  intent : T0,
  options : T1?,
) -> Bool {
  self.as_activity().start_next_matching_activity_bundle(intent, options)
}

///|
/// Same as calling `#startActivityFromChild(Activity, Intent, int, Bundle)` with no options.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivityFromChild(android.app.Activity,%20android.content.Intent,%20int)>
pub fn[T0 : IsActivity, T1 : @AndroidContent.IsIntent] LauncherActivity::start_activity_from_child(
  self : LauncherActivity,
  child : T0,
  intent : T1,
  request_code : Int32,
) -> Unit {
  self.as_activity().start_activity_from_child(child, intent, request_code)
}

///|
/// This is called when a child activity of this one calls its `#startActivity` or `#startActivityForResult` method.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivityFromChild(android.app.Activity,%20android.content.Intent,%20int,%20android.os.Bundle)>
pub fn[T0 : IsActivity, T1 : @AndroidContent.IsIntent, T3 : @AndroidOs.IsBundle] LauncherActivity::start_activity_from_child_bundle(
  self : LauncherActivity,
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
pub fn[T0 : IsFragment, T1 : @AndroidContent.IsIntent] LauncherActivity::start_activity_from_fragment(
  self : LauncherActivity,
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
pub fn[T0 : IsFragment, T1 : @AndroidContent.IsIntent, T3 : @AndroidOs.IsBundle] LauncherActivity::start_activity_from_fragment_bundle(
  self : LauncherActivity,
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
] LauncherActivity::start_intent_sender_from_child(
  self : LauncherActivity,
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
] LauncherActivity::start_intent_sender_from_child_bundle(
  self : LauncherActivity,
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
pub fn LauncherActivity::override_activity_transition(
  self : LauncherActivity,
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
pub fn LauncherActivity::override_activity_transition_int(
  self : LauncherActivity,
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
pub fn LauncherActivity::clear_override_activity_transition(
  self : LauncherActivity,
  override_type : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().clear_override_activity_transition(override_type)
}

///|
/// Call immediately after one of the flavors of `#startActivity(Intent)` or `#finish` to specify an explicit transition animation to perform next.
/// Docs: <https://developer.android.com/reference/android/app/Activity#overridePendingTransition(int,%20int)>
pub fn LauncherActivity::override_pending_transition(
  self : LauncherActivity,
  enter_anim : Int32,
  exit_anim : Int32,
) -> Unit {
  self.as_activity().override_pending_transition(enter_anim, exit_anim)
}

///|
/// Call immediately after one of the flavors of `#startActivity(Intent)` or `#finish` to specify an explicit transition animation to perform next.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#overridePendingTransition(int,%20int,%20int)>
pub fn LauncherActivity::override_pending_transition_int(
  self : LauncherActivity,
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
pub fn LauncherActivity::set_result(
  self : LauncherActivity,
  result_code : Int32,
) -> Unit {
  self.as_activity().set_result(result_code)
}

///|
/// Call this to set the result that your activity will return to its caller.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setResult(int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] LauncherActivity::set_result_intent(
  self : LauncherActivity,
  result_code : Int32,
  data : T,
) -> Unit {
  self.as_activity().set_result_intent(result_code, data)
}

///|
/// Return information about who launched this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getReferrer()>
pub fn LauncherActivity::referrer(self : LauncherActivity) -> @AndroidNet.Uri? {
  self.as_activity().referrer()
}

///|
/// Override to generate the desired referrer for the content currently being shown by the app.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onProvideReferrer()>
pub fn LauncherActivity::on_provide_referrer(
  self : LauncherActivity,
) -> @AndroidNet.Uri? {
  self.as_activity().on_provide_referrer()
}

///|
/// Return the name of the package that invoked this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getCallingPackage()>
pub fn LauncherActivity::calling_package(self : LauncherActivity) -> String? {
  self.as_activity().calling_package()
}

///|
/// Return the name of the activity that invoked this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getCallingActivity()>
pub fn LauncherActivity::calling_activity(
  self : LauncherActivity,
) -> @AndroidContent.ComponentName? {
  self.as_activity().calling_activity()
}

///|
/// Returns the uid of the app that initially launched this activity.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#getLaunchedFromUid()>
pub fn LauncherActivity::launched_from_uid(
  self : LauncherActivity,
) -> Int32 raise @JniRuntime.JniError {
  self.as_activity().launched_from_uid()
}

///|
/// Returns the package name of the app that initially launched this activity.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#getLaunchedFromPackage()>
pub fn LauncherActivity::launched_from_package(
  self : LauncherActivity,
) -> String? raise @JniRuntime.JniError {
  self.as_activity().launched_from_package()
}

///|
/// Returns the ComponentCaller instance of the app that initially launched this activity.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#getInitialCaller()>
pub fn LauncherActivity::initial_caller(
  self : LauncherActivity,
) -> ComponentCaller raise @JniRuntime.JniError {
  self.as_activity().initial_caller()
}

///|
/// Returns the ComponentCaller instance of the app that re-launched this activity with a new intent via `#onNewIntent` or `#onActivityResult`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#getCurrentCaller()>
pub fn LauncherActivity::current_caller(
  self : LauncherActivity,
) -> ComponentCaller raise @JniRuntime.JniError {
  self.as_activity().current_caller()
}

///|
/// Control whether this activity's main window is visible.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setVisible(boolean)>
pub fn LauncherActivity::set_visible(
  self : LauncherActivity,
  visible : Bool,
) -> Unit {
  self.as_activity().set_visible(visible)
}

///|
/// Check to see whether this activity is in the process of finishing, either because you called `#finish` on it or someone else has requested that it finished.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isFinishing()>
pub fn LauncherActivity::is_finishing(self : LauncherActivity) -> Bool {
  self.as_activity().is_finishing()
}

///|
/// Returns true if the final `#onDestroy()` call has been made on the Activity, so this instance is now dead.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isDestroyed()>
pub fn LauncherActivity::is_destroyed(self : LauncherActivity) -> Bool {
  self.as_activity().is_destroyed()
}

///|
/// Check to see whether this activity is in the process of being destroyed in order to be recreated with a new configuration.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isChangingConfigurations()>
pub fn LauncherActivity::is_changing_configurations(
  self : LauncherActivity,
) -> Bool {
  self.as_activity().is_changing_configurations()
}

///|
/// Cause this Activity to be recreated with a new instance.
/// Docs: <https://developer.android.com/reference/android/app/Activity#recreate()>
pub fn LauncherActivity::recreate(self : LauncherActivity) -> Unit {
  self.as_activity().recreate()
}

///|
/// Call this when your activity is done and should be closed.
/// Docs: <https://developer.android.com/reference/android/app/Activity#finish()>
pub fn LauncherActivity::finish(self : LauncherActivity) -> Unit {
  self.as_activity().finish()
}

///|
/// Finish this activity as well as all activities immediately below it in the current task that have the same affinity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#finishAffinity()>
pub fn LauncherActivity::finish_affinity(self : LauncherActivity) -> Unit {
  self.as_activity().finish_affinity()
}

///|
/// This is called when a child activity of this one calls its `#finish` method.
/// Docs: <https://developer.android.com/reference/android/app/Activity#finishFromChild(android.app.Activity)>
pub fn[T : IsActivity] LauncherActivity::finish_from_child(
  self : LauncherActivity,
  child : T,
) -> Unit {
  self.as_activity().finish_from_child(child)
}

///|
/// Reverses the Activity Scene entry Transition and triggers the calling Activity to reverse its exit Transition.
/// Docs: <https://developer.android.com/reference/android/app/Activity#finishAfterTransition()>
pub fn LauncherActivity::finish_after_transition(
  self : LauncherActivity,
) -> Unit {
  self.as_activity().finish_after_transition()
}

///|
/// Force finish another activity that you had previously started with `#startActivityForResult`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#finishActivity(int)>
pub fn LauncherActivity::finish_activity(
  self : LauncherActivity,
  request_code : Int32,
) -> Unit {
  self.as_activity().finish_activity(request_code)
}

///|
/// This is called when a child activity of this one calls its finishActivity().
/// Docs: <https://developer.android.com/reference/android/app/Activity#finishActivityFromChild(android.app.Activity,%20int)>
pub fn[T : IsActivity] LauncherActivity::finish_activity_from_child(
  self : LauncherActivity,
  child : T,
  request_code : Int32,
) -> Unit {
  self.as_activity().finish_activity_from_child(child, request_code)
}

///|
/// Call this when your activity is done and should be closed and the task should be completely removed as a part of finishing the root activity of the task.
/// Docs: <https://developer.android.com/reference/android/app/Activity#finishAndRemoveTask()>
pub fn LauncherActivity::finish_and_remove_task(
  self : LauncherActivity,
) -> Unit {
  self.as_activity().finish_and_remove_task()
}

///|
/// Ask that the local app instance of this activity be released to free up its memory.
/// Docs: <https://developer.android.com/reference/android/app/Activity#releaseInstance()>
pub fn LauncherActivity::release_instance(self : LauncherActivity) -> Bool {
  self.as_activity().release_instance()
}

///|
/// Called when an activity you launched exits, giving you the requestCode you started it with, the resultCode it returned, and any additional data from it.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onActivityResult(int,%20int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] LauncherActivity::on_activity_result(
  self : LauncherActivity,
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
pub fn[T2 : @AndroidContent.IsIntent, T3 : IsComponentCaller] LauncherActivity::on_activity_result_component_caller(
  self : LauncherActivity,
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
pub fn[T : @AndroidContent.IsIntent] LauncherActivity::on_activity_reenter(
  self : LauncherActivity,
  result_code : Int32,
  data : T,
) -> Unit {
  self.as_activity().on_activity_reenter(result_code, data)
}

///|
/// Create a new PendingIntent object which you can hand to others for them to use to send result data back to your `#onActivityResult` callback.
/// Docs: <https://developer.android.com/reference/android/app/Activity#createPendingResult(int,%20android.content.Intent,%20int)>
pub fn[T : @AndroidContent.IsIntent] LauncherActivity::create_pending_result(
  self : LauncherActivity,
  request_code : Int32,
  data : T,
  flags : Int32,
) -> PendingIntent? {
  self.as_activity().create_pending_result(request_code, data, flags)
}

///|
/// Change the desired orientation of this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setRequestedOrientation(int)>
pub fn LauncherActivity::set_requested_orientation(
  self : LauncherActivity,
  requested_orientation : Int32,
) -> Unit {
  self.as_activity().set_requested_orientation(requested_orientation)
}

///|
/// Return the current requested orientation of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getRequestedOrientation()>
pub fn LauncherActivity::requested_orientation(
  self : LauncherActivity,
) -> Int32 {
  self.as_activity().requested_orientation()
}

///|
/// Return the identifier of the task this activity is in.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getTaskId()>
pub fn LauncherActivity::task_id(self : LauncherActivity) -> Int32 {
  self.as_activity().task_id()
}

///|
/// Return whether this activity is the root of a task.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isTaskRoot()>
pub fn LauncherActivity::is_task_root(self : LauncherActivity) -> Bool {
  self.as_activity().is_task_root()
}

///|
/// Move the task containing this activity to the back of the activity stack.
/// Docs: <https://developer.android.com/reference/android/app/Activity#moveTaskToBack(boolean)>
pub fn LauncherActivity::move_task_to_back(
  self : LauncherActivity,
  non_root : Bool,
) -> Bool {
  self.as_activity().move_task_to_back(non_root)
}

///|
/// Returns class name for this activity with the package prefix removed.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getLocalClassName()>
pub fn LauncherActivity::local_class_name(self : LauncherActivity) -> String {
  self.as_activity().local_class_name()
}

///|
/// Returns the complete component name of this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getComponentName()>
pub fn LauncherActivity::component_name(
  self : LauncherActivity,
) -> @AndroidContent.ComponentName? {
  self.as_activity().component_name()
}

///|
/// Retrieve a `SharedPreferences` object for accessing preferences that are private to this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getPreferences(int)>
pub fn LauncherActivity::get_preferences(
  self : LauncherActivity,
  mode : Int32,
) -> @AndroidContent.SharedPreferences? {
  self.as_activity().get_preferences(mode)
}

///|
/// Indicates whether this activity is launched from a bubble.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#isLaunchedFromBubble()>
pub fn LauncherActivity::is_launched_from_bubble(
  self : LauncherActivity,
) -> Bool raise @JniRuntime.JniError {
  self.as_activity().is_launched_from_bubble()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#getSystemService(java.lang.String)>
pub fn LauncherActivity::get_system_service(
  self : LauncherActivity,
  name : String,
) -> @JavaLang.Object? {
  self.as_activity().get_system_service(name)
}

///|
/// Change the color of the title associated with this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setTitleColor(int)>
pub fn LauncherActivity::set_title_color(
  self : LauncherActivity,
  text_color : Int32,
) -> Unit {
  self.as_activity().set_title_color(text_color)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#getTitle()>
pub fn LauncherActivity::title(
  self : LauncherActivity,
) -> @JavaLang.CharSequence? {
  self.as_activity().title()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#getTitleColor()>
pub fn LauncherActivity::title_color(self : LauncherActivity) -> Int32 {
  self.as_activity().title_color()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onTitleChanged(java.lang.CharSequence,%20int)>
pub fn[T : @JavaLang.ToCharSequence] LauncherActivity::on_title_changed(
  self : LauncherActivity,
  title : T,
  color : Int32,
) -> Unit {
  self.as_activity().on_title_changed(title, color)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onChildTitleChanged(android.app.Activity,%20java.lang.CharSequence)>
pub fn[T0 : IsActivity, T1 : @JavaLang.ToCharSequence] LauncherActivity::on_child_title_changed(
  self : LauncherActivity,
  child_activity : T0,
  title : T1,
) -> Unit {
  self.as_activity().on_child_title_changed(child_activity, title)
}

///|
/// Sets information describing the task with this activity for presentation inside the Recents System UI.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setTaskDescription(android.app.ActivityManager.TaskDescription)>
pub fn[T : IsActivityManager_TaskDescription] LauncherActivity::set_task_description(
  self : LauncherActivity,
  task_description : T,
) -> Unit {
  self.as_activity().set_task_description(task_description)
}

///|
/// Sets the visibility of the progress bar in the title.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setProgressBarVisibility(boolean)>
pub fn LauncherActivity::set_progress_bar_visibility(
  self : LauncherActivity,
  visible : Bool,
) -> Unit {
  self.as_activity().set_progress_bar_visibility(visible)
}

///|
/// Sets the visibility of the indeterminate progress bar in the title.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setProgressBarIndeterminateVisibility(boolean)>
pub fn LauncherActivity::set_progress_bar_indeterminate_visibility(
  self : LauncherActivity,
  visible : Bool,
) -> Unit {
  self.as_activity().set_progress_bar_indeterminate_visibility(visible)
}

///|
/// Sets whether the horizontal progress bar in the title should be indeterminate (the circular is always indeterminate).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setProgressBarIndeterminate(boolean)>
pub fn LauncherActivity::set_progress_bar_indeterminate(
  self : LauncherActivity,
  indeterminate : Bool,
) -> Unit {
  self.as_activity().set_progress_bar_indeterminate(indeterminate)
}

///|
/// Sets the progress for the progress bars in the title.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setProgress(int)>
pub fn LauncherActivity::set_progress(
  self : LauncherActivity,
  progress : Int32,
) -> Unit {
  self.as_activity().set_progress(progress)
}

///|
/// Sets the secondary progress for the progress bar in the title.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setSecondaryProgress(int)>
pub fn LauncherActivity::set_secondary_progress(
  self : LauncherActivity,
  secondary_progress : Int32,
) -> Unit {
  self.as_activity().set_secondary_progress(secondary_progress)
}

///|
/// Suggests an audio stream whose volume should be changed by the hardware volume controls.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setVolumeControlStream(int)>
pub fn LauncherActivity::set_volume_control_stream(
  self : LauncherActivity,
  stream_type : Int32,
) -> Unit {
  self.as_activity().set_volume_control_stream(stream_type)
}

///|
/// Gets the suggested audio stream whose volume should be changed by the hardware volume controls.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getVolumeControlStream()>
pub fn LauncherActivity::volume_control_stream(
  self : LauncherActivity,
) -> Int32 {
  self.as_activity().volume_control_stream()
}

///|
/// Sets a `MediaController` to send media keys and volume changes to.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setMediaController(android.media.session.MediaController)>
pub fn[T : @AndroidMediaSession.IsMediaController] LauncherActivity::set_media_controller(
  self : LauncherActivity,
  controller : T,
) -> Unit {
  self.as_activity().set_media_controller(controller)
}

///|
/// Gets the controller which should be receiving media key and volume events while this activity is in the foreground.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getMediaController()>
pub fn LauncherActivity::media_controller(
  self : LauncherActivity,
) -> @AndroidMediaSession.MediaController? {
  self.as_activity().media_controller()
}

///|
/// Runs the specified action on the UI thread.
/// Docs: <https://developer.android.com/reference/android/app/Activity#runOnUiThread(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] LauncherActivity::run_on_ui_thread(
  self : LauncherActivity,
  action : T,
) -> Unit {
  self.as_activity().run_on_ui_thread(action)
}

///|
/// Standard implementation of `android.view.LayoutInflater.Factory#onCreateView` used when inflating with the LayoutInflater returned by `#getSystemService`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateView(java.lang.String,%20android.content.Context,%20android.util.AttributeSet)>
pub fn[T1 : @AndroidContent.IsContext, T2 : @AndroidUtil.IsAttributeSet] LauncherActivity::on_create_view(
  self : LauncherActivity,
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
] LauncherActivity::on_create_view_view_string_context_attribute_set(
  self : LauncherActivity,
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
pub fn[T1 : @JavaIo.IsFileDescriptor, T2 : @JavaIo.IsPrintWriter] LauncherActivity::dump(
  self : LauncherActivity,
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
pub fn LauncherActivity::is_immersive(self : LauncherActivity) -> Bool {
  self.as_activity().is_immersive()
}

///|
/// Convert an activity, which particularly with `android.R.attr#windowIsTranslucent` or `android.R.attr#windowIsFloating` attribute, to a fullscreen opaque activity, or convert it from
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setTranslucent(boolean)>
pub fn LauncherActivity::set_translucent(
  self : LauncherActivity,
  translucent : Bool,
) -> Bool raise @JniRuntime.JniError {
  self.as_activity().set_translucent(translucent)
}

///|
/// Activities that want to remain visible behind a translucent activity above them must call this method anytime between the start of `#onResume()` and the return from `#onPause()`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#requestVisibleBehind(boolean)>
pub fn LauncherActivity::request_visible_behind(
  self : LauncherActivity,
  visible : Bool,
) -> Bool {
  self.as_activity().request_visible_behind(visible)
}

///|
/// Called when a translucent activity over this activity is becoming opaque or another activity is being launched.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onVisibleBehindCanceled()>
pub fn LauncherActivity::on_visible_behind_canceled(
  self : LauncherActivity,
) -> Unit {
  self.as_activity().on_visible_behind_canceled()
}

///|
/// Activities cannot draw during the period that their windows are animating in.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onEnterAnimationComplete()>
pub fn LauncherActivity::on_enter_animation_complete(
  self : LauncherActivity,
) -> Unit {
  self.as_activity().on_enter_animation_complete()
}

///|
/// Adjust the current immersive mode setting.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setImmersive(boolean)>
pub fn LauncherActivity::set_immersive(
  self : LauncherActivity,
  i : Bool,
) -> Unit {
  self.as_activity().set_immersive(i)
}

///|
/// Enable or disable virtual reality (VR) mode for this Activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setVrModeEnabled(boolean,%20android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] LauncherActivity::set_vr_mode_enabled(
  self : LauncherActivity,
  enabled : Bool,
  requested_component : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().set_vr_mode_enabled(enabled, requested_component)
}

///|
/// Start an action mode of the default type `ActionMode#TYPE_PRIMARY`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActionMode(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] LauncherActivity::start_action_mode(
  self : LauncherActivity,
  callback : T,
) -> @AndroidView.ActionMode? {
  self.as_activity().start_action_mode(callback)
}

///|
/// Start an action mode of the given type.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActionMode(android.view.ActionMode.Callback,%20int)>
pub fn[T : @AndroidView.IsActionMode_Callback] LauncherActivity::start_action_mode_int(
  self : LauncherActivity,
  callback : T,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  self.as_activity().start_action_mode_int(callback, type_)
}

///|
/// Give the Activity a chance to control the UI for an action mode requested by the system.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onWindowStartingActionMode(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] LauncherActivity::on_window_starting_action_mode(
  self : LauncherActivity,
  callback : T,
) -> @AndroidView.ActionMode? {
  self.as_activity().on_window_starting_action_mode(callback)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onWindowStartingActionMode(android.view.ActionMode.Callback,%20int)>
pub fn[T : @AndroidView.IsActionMode_Callback] LauncherActivity::on_window_starting_action_mode_int(
  self : LauncherActivity,
  callback : T,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  self.as_activity().on_window_starting_action_mode_int(callback, type_)
}

///|
/// Notifies the Activity that an action mode has been started.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onActionModeStarted(android.view.ActionMode)>
pub fn[T : @AndroidView.IsActionMode] LauncherActivity::on_action_mode_started(
  self : LauncherActivity,
  mode : T,
) -> Unit {
  self.as_activity().on_action_mode_started(mode)
}

///|
/// Notifies the activity that an action mode has finished.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onActionModeFinished(android.view.ActionMode)>
pub fn[T : @AndroidView.IsActionMode] LauncherActivity::on_action_mode_finished(
  self : LauncherActivity,
  mode : T,
) -> Unit {
  self.as_activity().on_action_mode_finished(mode)
}

///|
/// Returns true if the app should recreate the task when navigating 'up' from this activity by using targetIntent.
/// Docs: <https://developer.android.com/reference/android/app/Activity#shouldUpRecreateTask(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] LauncherActivity::should_up_recreate_task(
  self : LauncherActivity,
  target_intent : T,
) -> Bool {
  self.as_activity().should_up_recreate_task(target_intent)
}

///|
/// Navigate from this activity to the activity specified by upIntent, finishing this activity in the process.
/// Docs: <https://developer.android.com/reference/android/app/Activity#navigateUpTo(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] LauncherActivity::navigate_up_to(
  self : LauncherActivity,
  up_intent : T,
) -> Bool {
  self.as_activity().navigate_up_to(up_intent)
}

///|
/// This is called when a child activity of this one calls its `#navigateUpTo` method.
/// Docs: <https://developer.android.com/reference/android/app/Activity#navigateUpToFromChild(android.app.Activity,%20android.content.Intent)>
pub fn[T0 : IsActivity, T1 : @AndroidContent.IsIntent] LauncherActivity::navigate_up_to_from_child(
  self : LauncherActivity,
  child : T0,
  up_intent : T1,
) -> Bool {
  self.as_activity().navigate_up_to_from_child(child, up_intent)
}

///|
/// Obtain an `Intent` that will launch an explicit target activity specified by this activity's logical parent.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getParentActivityIntent()>
pub fn LauncherActivity::parent_activity_intent(
  self : LauncherActivity,
) -> @AndroidContent.Intent? {
  self.as_activity().parent_activity_intent()
}

///|
/// When `android.app.ActivityOptions#makeSceneTransitionAnimation(Activity,` android.view.View, String)} was used to start an Activity, callback will be called to handle shared elements
/// Docs: <https://developer.android.com/reference/android/app/Activity#setEnterSharedElementCallback(android.app.SharedElementCallback)>
pub fn[T : IsSharedElementCallback] LauncherActivity::set_enter_shared_element_callback(
  self : LauncherActivity,
  callback : T,
) -> Unit {
  self.as_activity().set_enter_shared_element_callback(callback)
}

///|
/// When `android.app.ActivityOptions#makeSceneTransitionAnimation(Activity,` android.view.View, String)} was used to start an Activity, callback will be called to handle shared elements
/// Docs: <https://developer.android.com/reference/android/app/Activity#setExitSharedElementCallback(android.app.SharedElementCallback)>
pub fn[T : IsSharedElementCallback] LauncherActivity::set_exit_shared_element_callback(
  self : LauncherActivity,
  callback : T,
) -> Unit {
  self.as_activity().set_exit_shared_element_callback(callback)
}

///|
/// Postpone the entering activity transition when Activity was started with `android.app.ActivityOptions#makeSceneTransitionAnimation(Activity,` android.util.Pair[])}.
/// Docs: <https://developer.android.com/reference/android/app/Activity#postponeEnterTransition()>
pub fn LauncherActivity::postpone_enter_transition(
  self : LauncherActivity,
) -> Unit {
  self.as_activity().postpone_enter_transition()
}

///|
/// Begin postponed transitions after `#postponeEnterTransition()` was called.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startPostponedEnterTransition()>
pub fn LauncherActivity::start_postponed_enter_transition(
  self : LauncherActivity,
) -> Unit {
  self.as_activity().start_postponed_enter_transition()
}

///|
/// Create `DragAndDropPermissions` object bound to this activity and controlling the access permissions for content URIs associated with the `DragEvent`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#requestDragAndDropPermissions(android.view.DragEvent)>
pub fn[T : @AndroidView.IsDragEvent] LauncherActivity::request_drag_and_drop_permissions(
  self : LauncherActivity,
  event : T,
) -> @AndroidView.DragAndDropPermissions? {
  self.as_activity().request_drag_and_drop_permissions(event)
}

///|
/// Request to put this activity in a mode where the user is locked to a restricted set of applications.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startLockTask()>
pub fn LauncherActivity::start_lock_task(self : LauncherActivity) -> Unit {
  self.as_activity().start_lock_task()
}

///|
/// Stop the current task from being locked.
/// Docs: <https://developer.android.com/reference/android/app/Activity#stopLockTask()>
pub fn LauncherActivity::stop_lock_task(self : LauncherActivity) -> Unit {
  self.as_activity().stop_lock_task()
}

///|
/// Shows the user the system defined message for telling the user how to exit lock task mode.
/// Docs: <https://developer.android.com/reference/android/app/Activity#showLockTaskEscapeMessage()>
pub fn LauncherActivity::show_lock_task_escape_message(
  self : LauncherActivity,
) -> Unit {
  self.as_activity().show_lock_task_escape_message()
}

///|
/// If set to false, this indicates to the system that it should never take a screenshot of the activity to be used as a representation in recents screen.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setRecentsScreenshotEnabled(boolean)>
pub fn LauncherActivity::set_recents_screenshot_enabled(
  self : LauncherActivity,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().set_recents_screenshot_enabled(enabled)
}

///|
/// Specifies whether an `Activity` should be shown on top of the lock screen whenever the lockscreen is up and the activity is resumed.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setShowWhenLocked(boolean)>
pub fn LauncherActivity::set_show_when_locked(
  self : LauncherActivity,
  show_when_locked : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().set_show_when_locked(show_when_locked)
}

///|
/// Specifies whether this `Activity` should be shown on top of the lock screen whenever the lockscreen is up and this activity has another activity behind it with the showWhenLock attribute
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setInheritShowWhenLocked(boolean)>
pub fn LauncherActivity::set_inherit_show_when_locked(
  self : LauncherActivity,
  inherit_show_when_locked : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().set_inherit_show_when_locked(inherit_show_when_locked)
}

///|
/// Specifies whether the screen should be turned on when the `Activity` is resumed.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setTurnScreenOn(boolean)>
pub fn LauncherActivity::set_turn_screen_on(
  self : LauncherActivity,
  turn_screen_on : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().set_turn_screen_on(turn_screen_on)
}

///|
/// Specifies whether the activities below this one in the task can also start other activities or finish the task.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setAllowCrossUidActivitySwitchFromBelow(boolean)>
pub fn LauncherActivity::set_allow_cross_uid_activity_switch_from_below(
  self : LauncherActivity,
  allowed : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().set_allow_cross_uid_activity_switch_from_below(allowed)
}

///|
/// Returns the `OnBackInvokedDispatcher` instance associated with the window that this activity is attached to.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#getOnBackInvokedDispatcher()>
pub fn LauncherActivity::on_back_invoked_dispatcher(
  self : LauncherActivity,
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
] LauncherActivity::register_screen_capture_callback(
  self : LauncherActivity,
  executor : T0,
  callback : T1,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().register_screen_capture_callback(executor, callback)
}

///|
/// Unregisters a screen capture callback for this surface.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#unregisterScreenCaptureCallback(android.app.Activity.ScreenCaptureCallback)>
pub fn[T : IsActivity_ScreenCaptureCallback] LauncherActivity::unregister_screen_capture_callback(
  self : LauncherActivity,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_activity().unregister_screen_capture_callback(callback)
}

///|
/// Called when pointer capture is enabled or disabled for the current window.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onPointerCaptureChanged(boolean)>
pub fn LauncherActivity::on_pointer_capture_changed(
  self : LauncherActivity,
  has_capture : Bool,
) -> Unit {
  self.as_window_callback().on_pointer_capture_changed(has_capture)
}

///|
/// Call to set an "override configuration" on this context -- this is a configuration that replies one or more values of the standard configuration that is applied to the context.
/// Docs: <https://developer.android.com/reference/android/view/ContextThemeWrapper#applyOverrideConfiguration(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] LauncherActivity::apply_override_configuration(
  self : LauncherActivity,
  override_configuration : T,
) -> Unit {
  self
  .as_context_theme_wrapper()
  .apply_override_configuration(override_configuration)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ContextThemeWrapper#getAssets()>
pub fn LauncherActivity::assets(
  self : LauncherActivity,
) -> @AndroidContentRes.AssetManager {
  self.as_context_theme_wrapper().assets()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ContextThemeWrapper#getResources()>
pub fn LauncherActivity::resources(
  self : LauncherActivity,
) -> @AndroidContentRes.Resources {
  self.as_context_theme_wrapper().resources()
}

///|
/// Set the configure the current theme.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ContextThemeWrapper#setTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] LauncherActivity::set_theme_theme(
  self : LauncherActivity,
  theme : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_theme_wrapper().set_theme_theme(theme)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ContextThemeWrapper#getTheme()>
pub fn LauncherActivity::theme(
  self : LauncherActivity,
) -> @AndroidContentRes.Resources_Theme {
  self.as_context_theme_wrapper().theme()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getBaseContext()>
pub fn LauncherActivity::base_context(
  self : LauncherActivity,
) -> @AndroidContent.Context? {
  self.as_context_wrapper().base_context()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getContentResolver()>
pub fn LauncherActivity::content_resolver(
  self : LauncherActivity,
) -> @AndroidContent.ContentResolver {
  self.as_context_wrapper().content_resolver()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getMainLooper()>
pub fn LauncherActivity::main_looper(
  self : LauncherActivity,
) -> @AndroidOs.Looper {
  self.as_context_wrapper().main_looper()
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getMainExecutor()>
pub fn LauncherActivity::main_executor(
  self : LauncherActivity,
) -> @JavaUtilConcurrent.Executor? raise @JniRuntime.JniError {
  self.as_context_wrapper().main_executor()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getApplicationContext()>
pub fn LauncherActivity::application_context(
  self : LauncherActivity,
) -> @AndroidContent.Context {
  self.as_context_wrapper().application_context()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getClassLoader()>
pub fn LauncherActivity::class_loader(
  self : LauncherActivity,
) -> @JavaLang.ClassLoader {
  self.as_context_wrapper().class_loader()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getPackageName()>
pub fn LauncherActivity::package_name(self : LauncherActivity) -> String {
  self.as_context_wrapper().package_name()
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getOpPackageName()>
pub fn LauncherActivity::op_package_name(
  self : LauncherActivity,
) -> String? raise @JniRuntime.JniError {
  self.as_context_wrapper().op_package_name()
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getAttributionTag()>
pub fn LauncherActivity::attribution_tag(
  self : LauncherActivity,
) -> String? raise @JniRuntime.JniError {
  self.as_context_wrapper().attribution_tag()
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getParams()>
pub fn LauncherActivity::params(
  self : LauncherActivity,
) -> @AndroidContent.ContextParams? raise @JniRuntime.JniError {
  self.as_context_wrapper().params()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getPackageResourcePath()>
pub fn LauncherActivity::package_resource_path(
  self : LauncherActivity,
) -> String? {
  self.as_context_wrapper().package_resource_path()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getPackageCodePath()>
pub fn LauncherActivity::package_code_path(self : LauncherActivity) -> String? {
  self.as_context_wrapper().package_code_path()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getSharedPreferences(java.lang.String,%20int)>
pub fn LauncherActivity::get_shared_preferences(
  self : LauncherActivity,
  name : String,
  mode : Int32,
) -> @AndroidContent.SharedPreferences {
  self.as_context_wrapper().get_shared_preferences(name, mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#moveSharedPreferencesFrom(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] LauncherActivity::move_shared_preferences_from(
  self : LauncherActivity,
  source_context : T,
  name : String,
) -> Bool {
  self.as_context_wrapper().move_shared_preferences_from(source_context, name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#deleteSharedPreferences(java.lang.String)>
pub fn LauncherActivity::delete_shared_preferences(
  self : LauncherActivity,
  name : String,
) -> Bool {
  self.as_context_wrapper().delete_shared_preferences(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#openFileInput(java.lang.String)>
pub fn LauncherActivity::open_file_input(
  self : LauncherActivity,
  name : String,
) -> @JavaIo.FileInputStream? raise @JniRuntime.JniError {
  self.as_context_wrapper().open_file_input(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#openFileOutput(java.lang.String,%20int)>
pub fn LauncherActivity::open_file_output(
  self : LauncherActivity,
  name : String,
  mode : Int32,
) -> @JavaIo.FileOutputStream? raise @JniRuntime.JniError {
  self.as_context_wrapper().open_file_output(name, mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#deleteFile(java.lang.String)>
pub fn LauncherActivity::delete_file(
  self : LauncherActivity,
  name : String,
) -> Bool {
  self.as_context_wrapper().delete_file(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getFileStreamPath(java.lang.String)>
pub fn LauncherActivity::get_file_stream_path(
  self : LauncherActivity,
  name : String,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_file_stream_path(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#fileList()>
pub fn LauncherActivity::file_list(
  self : LauncherActivity,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_context_wrapper().file_list()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDataDir()>
pub fn LauncherActivity::data_dir(self : LauncherActivity) -> @JavaIo.File? {
  self.as_context_wrapper().data_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getFilesDir()>
pub fn LauncherActivity::files_dir(self : LauncherActivity) -> @JavaIo.File {
  self.as_context_wrapper().files_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getNoBackupFilesDir()>
pub fn LauncherActivity::no_backup_files_dir(
  self : LauncherActivity,
) -> @JavaIo.File? {
  self.as_context_wrapper().no_backup_files_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalFilesDir(java.lang.String)>
pub fn LauncherActivity::get_external_files_dir(
  self : LauncherActivity,
  type_ : String?,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_external_files_dir(type_)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalFilesDirs(java.lang.String)>
pub fn LauncherActivity::get_external_files_dirs(
  self : LauncherActivity,
  type_ : String,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().get_external_files_dirs(type_)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getObbDir()>
pub fn LauncherActivity::obb_dir(self : LauncherActivity) -> @JavaIo.File? {
  self.as_context_wrapper().obb_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getObbDirs()>
pub fn LauncherActivity::obb_dirs(
  self : LauncherActivity,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().obb_dirs()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getCacheDir()>
pub fn LauncherActivity::cache_dir(self : LauncherActivity) -> @JavaIo.File {
  self.as_context_wrapper().cache_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getCodeCacheDir()>
pub fn LauncherActivity::code_cache_dir(
  self : LauncherActivity,
) -> @JavaIo.File? {
  self.as_context_wrapper().code_cache_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalCacheDir()>
pub fn LauncherActivity::external_cache_dir(
  self : LauncherActivity,
) -> @JavaIo.File? {
  self.as_context_wrapper().external_cache_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalCacheDirs()>
pub fn LauncherActivity::external_cache_dirs(
  self : LauncherActivity,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().external_cache_dirs()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalMediaDirs()>
pub fn LauncherActivity::external_media_dirs(
  self : LauncherActivity,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().external_media_dirs()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDir(java.lang.String,%20int)>
pub fn LauncherActivity::get_dir(
  self : LauncherActivity,
  name : String,
  mode : Int32,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_dir(name, mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#moveDatabaseFrom(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] LauncherActivity::move_database_from(
  self : LauncherActivity,
  source_context : T,
  name : String,
) -> Bool {
  self.as_context_wrapper().move_database_from(source_context, name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#deleteDatabase(java.lang.String)>
pub fn LauncherActivity::delete_database(
  self : LauncherActivity,
  name : String,
) -> Bool {
  self.as_context_wrapper().delete_database(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDatabasePath(java.lang.String)>
pub fn LauncherActivity::get_database_path(
  self : LauncherActivity,
  name : String,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_database_path(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#databaseList()>
pub fn LauncherActivity::database_list(
  self : LauncherActivity,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_context_wrapper().database_list()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getWallpaper()>
pub fn LauncherActivity::wallpaper(
  self : LauncherActivity,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_context_wrapper().wallpaper()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#peekWallpaper()>
pub fn LauncherActivity::peek_wallpaper(
  self : LauncherActivity,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_context_wrapper().peek_wallpaper()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getWallpaperDesiredMinimumWidth()>
pub fn LauncherActivity::wallpaper_desired_minimum_width(
  self : LauncherActivity,
) -> Int32 {
  self.as_context_wrapper().wallpaper_desired_minimum_width()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getWallpaperDesiredMinimumHeight()>
pub fn LauncherActivity::wallpaper_desired_minimum_height(
  self : LauncherActivity,
) -> Int32 {
  self.as_context_wrapper().wallpaper_desired_minimum_height()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#setWallpaper(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] LauncherActivity::set_wallpaper(
  self : LauncherActivity,
  bitmap : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().set_wallpaper(bitmap)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#setWallpaper(java.io.InputStream)>
pub fn[T : @JavaIo.IsInputStream] LauncherActivity::set_wallpaper_input_stream(
  self : LauncherActivity,
  data : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().set_wallpaper_input_stream(data)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#clearWallpaper()>
pub fn LauncherActivity::clear_wallpaper(
  self : LauncherActivity,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().clear_wallpaper()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcast(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] LauncherActivity::send_broadcast(
  self : LauncherActivity,
  intent : T,
) -> Unit {
  self.as_context_wrapper().send_broadcast(intent)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcast(android.content.Intent,%20java.lang.String)>
pub fn[T : @AndroidContent.IsIntent] LauncherActivity::send_broadcast_string(
  self : LauncherActivity,
  intent : T,
  receiver_permission : String?,
) -> Unit {
  self.as_context_wrapper().send_broadcast_string(intent, receiver_permission)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcast(android.content.Intent,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] LauncherActivity::send_broadcast_string_bundle(
  self : LauncherActivity,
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
pub fn[T : @AndroidContent.IsIntent] LauncherActivity::send_ordered_broadcast(
  self : LauncherActivity,
  intent : T,
  receiver_permission : String?,
) -> Unit {
  self.as_context_wrapper().send_ordered_broadcast(intent, receiver_permission)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] LauncherActivity::send_ordered_broadcast_bundle(
  self : LauncherActivity,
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
] LauncherActivity::send_ordered_broadcast_broadcast_receiver_handler_int_string_bundle(
  self : LauncherActivity,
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
] LauncherActivity::send_ordered_broadcast_bundle_broadcast_receiver_handler_int_string_bundle(
  self : LauncherActivity,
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
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] LauncherActivity::send_broadcast_as_user(
  self : LauncherActivity,
  intent : T0,
  user : T1,
) -> Unit {
  self.as_context_wrapper().send_broadcast_as_user(intent, user)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcastAsUser(android.content.Intent,%20android.os.UserHandle,%20java.lang.String)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] LauncherActivity::send_broadcast_as_user_string(
  self : LauncherActivity,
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
] LauncherActivity::send_ordered_broadcast_as_user(
  self : LauncherActivity,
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
] LauncherActivity::send_ordered_broadcast_string_broadcast_receiver_handler_int_string_bundle(
  self : LauncherActivity,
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
] LauncherActivity::send_ordered_broadcast_int_string_string_broadcast_receiver_handler_string_bundle_bundle(
  self : LauncherActivity,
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
pub fn[T : @AndroidContent.IsIntent] LauncherActivity::send_sticky_broadcast(
  self : LauncherActivity,
  intent : T,
) -> Unit {
  self.as_context_wrapper().send_sticky_broadcast(intent)
}

///|
/// Perform a `#sendBroadcast(Intent)` that is "sticky," meaning the Intent you are sending stays around after the broadcast is complete, so that others can quickly retrieve that data through
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyBroadcast(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] LauncherActivity::send_sticky_broadcast_bundle(
  self : LauncherActivity,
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
] LauncherActivity::send_sticky_ordered_broadcast(
  self : LauncherActivity,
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
pub fn[T : @AndroidContent.IsIntent] LauncherActivity::remove_sticky_broadcast(
  self : LauncherActivity,
  intent : T,
) -> Unit {
  self.as_context_wrapper().remove_sticky_broadcast(intent)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyBroadcastAsUser(android.content.Intent,%20android.os.UserHandle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] LauncherActivity::send_sticky_broadcast_as_user(
  self : LauncherActivity,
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
] LauncherActivity::send_sticky_ordered_broadcast_as_user(
  self : LauncherActivity,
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
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] LauncherActivity::remove_sticky_broadcast_as_user(
  self : LauncherActivity,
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
] LauncherActivity::register_receiver(
  self : LauncherActivity,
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
] LauncherActivity::register_receiver_int(
  self : LauncherActivity,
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
] LauncherActivity::register_receiver_string_handler(
  self : LauncherActivity,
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
] LauncherActivity::register_receiver_string_handler_int(
  self : LauncherActivity,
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
pub fn[T : @AndroidContent.IsBroadcastReceiver] LauncherActivity::unregister_receiver(
  self : LauncherActivity,
  receiver : T,
) -> Unit {
  self.as_context_wrapper().unregister_receiver(receiver)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startService(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] LauncherActivity::start_service(
  self : LauncherActivity,
  service : T,
) -> @AndroidContent.ComponentName? {
  self.as_context_wrapper().start_service(service)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startForegroundService(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] LauncherActivity::start_foreground_service(
  self : LauncherActivity,
  service : T,
) -> @AndroidContent.ComponentName? {
  self.as_context_wrapper().start_foreground_service(service)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#stopService(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] LauncherActivity::stop_service(
  self : LauncherActivity,
  name : T,
) -> Bool {
  self.as_context_wrapper().stop_service(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindService(android.content.Intent,%20android.content.ServiceConnection,%20int)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidContent.IsServiceConnection] LauncherActivity::bind_service(
  self : LauncherActivity,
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
] LauncherActivity::bind_service_bind_service_flags(
  self : LauncherActivity,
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
] LauncherActivity::bind_service_int_executor_service_connection(
  self : LauncherActivity,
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
] LauncherActivity::bind_service_bind_service_flags_executor_service_connection(
  self : LauncherActivity,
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
] LauncherActivity::bind_isolated_service(
  self : LauncherActivity,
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
] LauncherActivity::bind_service_as_user(
  self : LauncherActivity,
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
] LauncherActivity::bind_service_as_user_bind_service_flags_user_handle(
  self : LauncherActivity,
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
pub fn[T : @AndroidContent.IsServiceConnection] LauncherActivity::update_service_group(
  self : LauncherActivity,
  conn : T,
  group : Int32,
  importance : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().update_service_group(conn, group, importance)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#unbindService(android.content.ServiceConnection)>
pub fn[T : @AndroidContent.IsServiceConnection] LauncherActivity::unbind_service(
  self : LauncherActivity,
  conn : T,
) -> Unit {
  self.as_context_wrapper().unbind_service(conn)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startInstrumentation(android.content.ComponentName,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsComponentName, T2 : @AndroidOs.IsBundle] LauncherActivity::start_instrumentation(
  self : LauncherActivity,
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
pub fn[T : @JavaLang.IsClass] LauncherActivity::get_system_service_name(
  self : LauncherActivity,
  service_class : T,
) -> String? {
  self.as_context_wrapper().get_system_service_name(service_class)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkPermission(java.lang.String,%20int,%20int)>
pub fn LauncherActivity::check_permission(
  self : LauncherActivity,
  permission : String,
  pid : Int32,
  uid : Int32,
) -> Int32 {
  self.as_context_wrapper().check_permission(permission, pid, uid)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingPermission(java.lang.String)>
pub fn LauncherActivity::check_calling_permission(
  self : LauncherActivity,
  permission : String,
) -> Int32 {
  self.as_context_wrapper().check_calling_permission(permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingOrSelfPermission(java.lang.String)>
pub fn LauncherActivity::check_calling_or_self_permission(
  self : LauncherActivity,
  permission : String,
) -> Int32 {
  self.as_context_wrapper().check_calling_or_self_permission(permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkSelfPermission(java.lang.String)>
pub fn LauncherActivity::check_self_permission(
  self : LauncherActivity,
  permission : String,
) -> Int32 {
  self.as_context_wrapper().check_self_permission(permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforcePermission(java.lang.String,%20int,%20int,%20java.lang.String)>
pub fn LauncherActivity::enforce_permission(
  self : LauncherActivity,
  permission : String,
  pid : Int32,
  uid : Int32,
  message : String?,
) -> Unit {
  self.as_context_wrapper().enforce_permission(permission, pid, uid, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingPermission(java.lang.String,%20java.lang.String)>
pub fn LauncherActivity::enforce_calling_permission(
  self : LauncherActivity,
  permission : String,
  message : String?,
) -> Unit {
  self.as_context_wrapper().enforce_calling_permission(permission, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingOrSelfPermission(java.lang.String,%20java.lang.String)>
pub fn LauncherActivity::enforce_calling_or_self_permission(
  self : LauncherActivity,
  permission : String,
  message : String?,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_calling_or_self_permission(permission, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#grantUriPermission(java.lang.String,%20android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] LauncherActivity::grant_uri_permission(
  self : LauncherActivity,
  to_package : String,
  uri : T,
  mode_flags : Int32,
) -> Unit {
  self.as_context_wrapper().grant_uri_permission(to_package, uri, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#revokeUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] LauncherActivity::revoke_uri_permission(
  self : LauncherActivity,
  uri : T,
  mode_flags : Int32,
) -> Unit {
  self.as_context_wrapper().revoke_uri_permission(uri, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#revokeUriPermission(java.lang.String,%20android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] LauncherActivity::revoke_uri_permission_string_uri_int(
  self : LauncherActivity,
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
pub fn[T : @AndroidNet.IsUri] LauncherActivity::check_uri_permission(
  self : LauncherActivity,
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
pub fn[T : @AndroidNet.IsUri] LauncherActivity::check_content_uri_permission_full(
  self : LauncherActivity,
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
pub fn[T : @JavaUtil.IsList] LauncherActivity::check_uri_permissions(
  self : LauncherActivity,
  uris : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_context_wrapper().check_uri_permissions(uris, pid, uid, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] LauncherActivity::check_calling_uri_permission(
  self : LauncherActivity,
  uri : T,
  mode_flags : Int32,
) -> Int32 {
  self.as_context_wrapper().check_calling_uri_permission(uri, mode_flags)
}

///|
/// signature: (Ljava/util/List<Landroid/net/Uri;>;I)[I
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingUriPermissions(java.util.List,%20int)>
pub fn[T : @JavaUtil.IsList] LauncherActivity::check_calling_uri_permissions(
  self : LauncherActivity,
  uris : T,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_context_wrapper().check_calling_uri_permissions(uris, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingOrSelfUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] LauncherActivity::check_calling_or_self_uri_permission(
  self : LauncherActivity,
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
pub fn[T : @JavaUtil.IsList] LauncherActivity::check_calling_or_self_uri_permissions(
  self : LauncherActivity,
  uris : T,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .check_calling_or_self_uri_permissions(uris, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkUriPermission(android.net.Uri,%20java.lang.String,%20java.lang.String,%20int,%20int,%20int)>
pub fn[T : @AndroidNet.IsUri] LauncherActivity::check_uri_permission_string_string_int_int_int(
  self : LauncherActivity,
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
pub fn[T : @AndroidNet.IsUri] LauncherActivity::enforce_uri_permission(
  self : LauncherActivity,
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
pub fn[T : @AndroidNet.IsUri] LauncherActivity::enforce_calling_uri_permission(
  self : LauncherActivity,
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
pub fn[T : @AndroidNet.IsUri] LauncherActivity::enforce_calling_or_self_uri_permission(
  self : LauncherActivity,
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
pub fn[T : @AndroidNet.IsUri] LauncherActivity::enforce_uri_permission_string_string_int_int_int_string(
  self : LauncherActivity,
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
pub fn[T : @JavaUtil.IsCollection] LauncherActivity::revoke_self_permissions_on_kill(
  self : LauncherActivity,
  permissions : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().revoke_self_permissions_on_kill(permissions)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createPackageContext(java.lang.String,%20int)>
pub fn LauncherActivity::create_package_context(
  self : LauncherActivity,
  package_name : String,
  flags : Int32,
) -> @AndroidContent.Context? raise @JniRuntime.JniError {
  self.as_context_wrapper().create_package_context(package_name, flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createContextForSplit(java.lang.String)>
pub fn LauncherActivity::create_context_for_split(
  self : LauncherActivity,
  split_name : String,
) -> @AndroidContent.Context? raise @JniRuntime.JniError {
  self.as_context_wrapper().create_context_for_split(split_name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createConfigurationContext(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] LauncherActivity::create_configuration_context(
  self : LauncherActivity,
  override_configuration : T,
) -> @AndroidContent.Context? {
  self.as_context_wrapper().create_configuration_context(override_configuration)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createDeviceContext(int)>
pub fn LauncherActivity::create_device_context(
  self : LauncherActivity,
  device_id : Int32,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_device_context(device_id)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createWindowContext(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] LauncherActivity::create_window_context(
  self : LauncherActivity,
  type_ : Int32,
  options : T?,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_window_context(type_, options)
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createContext(android.content.ContextParams)>
pub fn[T : @AndroidContent.IsContextParams] LauncherActivity::create_context(
  self : LauncherActivity,
  context_params : T,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_context(context_params)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createAttributionContext(java.lang.String)>
pub fn LauncherActivity::create_attribution_context(
  self : LauncherActivity,
  attribution_tag : String?,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_attribution_context(attribution_tag)
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getAttributionSource()>
pub fn LauncherActivity::attribution_source(
  self : LauncherActivity,
) -> @AndroidContent.AttributionSource raise @JniRuntime.JniError {
  self.as_context_wrapper().attribution_source()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#isRestricted()>
pub fn LauncherActivity::is_restricted(self : LauncherActivity) -> Bool {
  self.as_context_wrapper().is_restricted()
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDeviceId()>
pub fn LauncherActivity::device_id(
  self : LauncherActivity,
) -> Int32 raise @JniRuntime.JniError {
  self.as_context_wrapper().device_id()
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerDeviceIdChangeListener(java.util.concurrent.Executor,%20java.util.function.IntConsumer)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : @JavaUtilFunction.IsIntConsumer,
] LauncherActivity::register_device_id_change_listener(
  self : LauncherActivity,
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
pub fn[T : @JavaUtilFunction.IsIntConsumer] LauncherActivity::unregister_device_id_change_listener(
  self : LauncherActivity,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().unregister_device_id_change_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createDeviceProtectedStorageContext()>
pub fn LauncherActivity::create_device_protected_storage_context(
  self : LauncherActivity,
) -> @AndroidContent.Context? {
  self.as_context_wrapper().create_device_protected_storage_context()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#isDeviceProtectedStorage()>
pub fn LauncherActivity::is_device_protected_storage(
  self : LauncherActivity,
) -> Bool {
  self.as_context_wrapper().is_device_protected_storage()
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#isUiContext()>
pub fn LauncherActivity::is_ui_context(
  self : LauncherActivity,
) -> Bool raise @JniRuntime.JniError {
  self.as_context_wrapper().is_ui_context()
}

///|
/// Return a localized, styled CharSequence from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/android/content/Context#getText(int)>
pub fn LauncherActivity::get_text(
  self : LauncherActivity,
  res_id : Int32,
) -> @JavaLang.CharSequence {
  self.as_context().get_text(res_id)
}

///|
/// Returns a localized string from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/android/content/Context#getString(int)>
pub fn LauncherActivity::get_string(
  self : LauncherActivity,
  res_id : Int32,
) -> String {
  self.as_context().get_string(res_id)
}

///|
/// Returns a localized formatted string from the application's package's default string table, substituting the format arguments as defined in `java.util.Formatter` and `java.lang.String#format`.
/// Docs: <https://developer.android.com/reference/android/content/Context#getString(int,%20java.lang.Object[])>
pub fn LauncherActivity::get_string_array_object(
  self : LauncherActivity,
  res_id : Int32,
  format_args : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> String {
  self.as_context().get_string_array_object(res_id, format_args)
}

///|
/// Returns a color associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getColor(int)>
pub fn LauncherActivity::get_color(
  self : LauncherActivity,
  id : Int32,
) -> Int32 {
  self.as_context().get_color(id)
}

///|
/// Returns a drawable object associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getDrawable(int)>
pub fn LauncherActivity::get_drawable(
  self : LauncherActivity,
  id : Int32,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_context().get_drawable(id)
}

///|
/// Returns a color state list associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getColorStateList(int)>
pub fn LauncherActivity::get_color_state_list(
  self : LauncherActivity,
  id : Int32,
) -> @AndroidContentRes.ColorStateList {
  self.as_context().get_color_state_list(id)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(int[])>
pub fn LauncherActivity::obtain_styled_attributes(
  self : LauncherActivity,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  self.as_context().obtain_styled_attributes(attrs)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(int,%20int[])>
pub fn LauncherActivity::obtain_styled_attributes_int_array_int(
  self : LauncherActivity,
  resid : Int32,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  self.as_context().obtain_styled_attributes_int_array_int(resid, attrs)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(android.util.AttributeSet,%20int[])>
pub fn[T : @AndroidUtil.IsAttributeSet] LauncherActivity::obtain_styled_attributes_attribute_set_array_int(
  self : LauncherActivity,
  set : T?,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  self.as_context().obtain_styled_attributes_attribute_set_array_int(set, attrs)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(android.util.AttributeSet,%20int[],%20int,%20int)>
pub fn[T : @AndroidUtil.IsAttributeSet] LauncherActivity::obtain_styled_attributes_attribute_set_array_int_int_int(
  self : LauncherActivity,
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
pub fn[T : @AndroidContent.IsIntent] LauncherActivity::send_broadcast_with_multiple_permissions(
  self : LauncherActivity,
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
] LauncherActivity::bind_isolated_service_bind_service_flags_string_executor_service_connection(
  self : LauncherActivity,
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
pub fn[T : @JniRuntime.JavaObject] LauncherActivity::get_system_service_class(
  self : LauncherActivity,
  service_class : @JavaLang.Class[T],
) -> T? {
  self.as_context().get_system_service_class(service_class)
}

///|
/// Triggers the asynchronous revocation of a runtime permission.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#revokeSelfPermissionOnKill(java.lang.String)>
pub fn LauncherActivity::revoke_self_permission_on_kill(
  self : LauncherActivity,
  perm_name : String,
) -> Unit raise @JniRuntime.JniError {
  self.as_context().revoke_self_permission_on_kill(perm_name)
}
