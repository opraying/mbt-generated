///|
/// Provides integration points with a `FragmentManager` for a fragment host.
/// Docs: <https://developer.android.com/reference/android/app/FragmentController>
/// java: android.app.FragmentController
pub struct FragmentController(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FragmentController with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FragmentController with fn from_jobject(obj) {
  FragmentController(obj)
}

///|
pub impl @JniRuntime.JavaObject for FragmentController with fn static_class_name() {
  Some(b"android/app/FragmentController")
}

///|
pub impl Eq for FragmentController with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FragmentController with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FragmentController with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FragmentController with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FragmentController with Eq::{equal, not_equal}

///|
pub extend FragmentController with Hash::{hash_combine, hash}

///|
pub extend FragmentController with Show::{output, to_string}

///|
pub impl @debug.Debug for FragmentController with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FragmentController",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FragmentController with @debug.Debug::{to_repr}

///|
pub(open) trait IsFragmentController {
  fn as_fragment_controller(Self) -> FragmentController
}

///|
pub impl IsFragmentController for FragmentController with fn as_fragment_controller(
  self,
) {
  self
}

///|
pub extend FragmentController with IsFragmentController::{
  as_fragment_controller,
}

///|
pub impl @JavaLang.IsObject for FragmentController with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FragmentController with @JavaLang.IsObject::{as_object}

///|
let m_fragment_controller__attach_host : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"attachHost", b"(Landroid/app/Fragment;)V",
  false,
)

///|
/// Attaches the host to the FragmentManager for this controller.
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#attachHost(android.app.Fragment)>
pub fn[T : IsFragment] FragmentController::attach_host(
  self : FragmentController,
  parent : T,
) -> Unit {
  m_fragment_controller__attach_host.invoke_void_obj(
    self.0,
    parent.as_fragment().as_jobject(),
  )
}

///|
let m_fragment_controller__create_controller : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"createController", b"(Landroid/app/FragmentHostCallback;)Landroid/app/FragmentController;",
  true,
)

///|
/// Returns a `FragmentController`.
/// signature: (Landroid/app/FragmentHostCallback<*>;)Landroid/app/FragmentController;
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#createController(android.app.FragmentHostCallback)>
pub fn[T : IsFragmentHostCallback] FragmentController::create_controller(
  callbacks : T,
) -> FragmentController? {
  let value = m_fragment_controller__create_controller.invoke_static_obj_obj(
    callbacks.as_fragment_host_callback().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(FragmentController::from_jobject(obj))
  }
}

///|
let m_fragment_controller__dispatch_activity_created : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"dispatchActivityCreated", b"()V", false,
)

///|
/// Moves all Fragments managed by the controller's FragmentManager into the activity created state.
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#dispatchActivityCreated()>
pub fn FragmentController::dispatch_activity_created(
  self : FragmentController,
) -> Unit {
  m_fragment_controller__dispatch_activity_created.invoke_void_0(self.0)
}

///|
let m_fragment_controller__dispatch_configuration_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"dispatchConfigurationChanged", b"(Landroid/content/res/Configuration;)V",
  false,
)

///|
/// Lets all Fragments managed by the controller's FragmentManager know a configuration change occurred.
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#dispatchConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] FragmentController::dispatch_configuration_changed(
  self : FragmentController,
  new_config : T,
) -> Unit {
  m_fragment_controller__dispatch_configuration_changed.invoke_void_obj(
    self.0,
    new_config.as_configuration().as_jobject(),
  )
}

///|
let m_fragment_controller__dispatch_context_item_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"dispatchContextItemSelected", b"(Landroid/view/MenuItem;)Z",
  false,
)

///|
/// Sends a context item selection event to the Fragments managed by the controller's FragmentManager.
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#dispatchContextItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] FragmentController::dispatch_context_item_selected(
  self : FragmentController,
  item : T,
) -> Bool {
  let value = m_fragment_controller__dispatch_context_item_selected.invoke_bool_obj(
    self.0,
    item.as_menu_item().as_jobject(),
  )
  value
}

///|
let m_fragment_controller__dispatch_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"dispatchCreate", b"()V", false,
)

///|
/// Moves all Fragments managed by the controller's FragmentManager into the create state.
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#dispatchCreate()>
pub fn FragmentController::dispatch_create(self : FragmentController) -> Unit {
  m_fragment_controller__dispatch_create.invoke_void_0(self.0)
}

///|
let m_fragment_controller__dispatch_create_options_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"dispatchCreateOptionsMenu", b"(Landroid/view/Menu;Landroid/view/MenuInflater;)Z",
  false,
)

///|
/// Lets all Fragments managed by the controller's FragmentManager know they should create an options menu.
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#dispatchCreateOptionsMenu(android.view.Menu,%20android.view.MenuInflater)>
pub fn[T0 : @AndroidView.IsMenu, T1 : @AndroidView.IsMenuInflater] FragmentController::dispatch_create_options_menu(
  self : FragmentController,
  menu : T0,
  inflater : T1,
) -> Bool {
  let args = m_fragment_controller__dispatch_create_options_menu.borrow_args(2)
  let held0 = menu.as_menu().as_jobject()
  args.set_obj(0, held0)
  let held1 = inflater.as_menu_inflater().as_jobject()
  args.set_obj(1, held1)
  let value = m_fragment_controller__dispatch_create_options_menu.invoke_bool(
    self.0,
    args,
  )
  m_fragment_controller__dispatch_create_options_menu.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_fragment_controller__dispatch_destroy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"dispatchDestroy", b"()V", false,
)

///|
/// Moves all Fragments managed by the controller's FragmentManager into the destroy state.
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#dispatchDestroy()>
pub fn FragmentController::dispatch_destroy(self : FragmentController) -> Unit {
  m_fragment_controller__dispatch_destroy.invoke_void_0(self.0)
}

///|
let m_fragment_controller__dispatch_destroy_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"dispatchDestroyView", b"()V", false,
)

///|
/// Moves all Fragments managed by the controller's FragmentManager into the destroy view state.
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#dispatchDestroyView()>
pub fn FragmentController::dispatch_destroy_view(
  self : FragmentController,
) -> Unit {
  m_fragment_controller__dispatch_destroy_view.invoke_void_0(self.0)
}

///|
let m_fragment_controller__dispatch_low_memory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"dispatchLowMemory", b"()V", false,
)

///|
/// Lets all Fragments managed by the controller's FragmentManager know the device is in a low memory condition.
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#dispatchLowMemory()>
pub fn FragmentController::dispatch_low_memory(
  self : FragmentController,
) -> Unit {
  m_fragment_controller__dispatch_low_memory.invoke_void_0(self.0)
}

///|
let m_fragment_controller__dispatch_multi_window_mode_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"dispatchMultiWindowModeChanged", b"(Z)V",
  false,
)

///|
/// Lets all Fragments managed by the controller's FragmentManager know the multi-window mode of the activity changed.
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#dispatchMultiWindowModeChanged(boolean)>
pub fn FragmentController::dispatch_multi_window_mode_changed(
  self : FragmentController,
  is_in_multi_window_mode : Bool,
) -> Unit {
  m_fragment_controller__dispatch_multi_window_mode_changed.invoke_void_bool(
    self.0,
    is_in_multi_window_mode,
  )
}

///|
let m_fragment_controller__dispatch_multi_window_mode_changed_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"dispatchMultiWindowModeChanged", b"(ZLandroid/content/res/Configuration;)V",
  false,
)

///|
/// Lets all Fragments managed by the controller's FragmentManager know the multi-window mode of the activity changed.
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#dispatchMultiWindowModeChanged(boolean,%20android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] FragmentController::dispatch_multi_window_mode_changed_configuration(
  self : FragmentController,
  is_in_multi_window_mode : Bool,
  new_config : T,
) -> Unit {
  let args = m_fragment_controller__dispatch_multi_window_mode_changed_configuration.borrow_args(
    2,
  )
  args.set_bool(0, is_in_multi_window_mode)
  let held1 = new_config.as_configuration().as_jobject()
  args.set_obj(1, held1)
  m_fragment_controller__dispatch_multi_window_mode_changed_configuration.invoke_void(
    self.0,
    args,
  )
  m_fragment_controller__dispatch_multi_window_mode_changed_configuration.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_fragment_controller__dispatch_options_item_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"dispatchOptionsItemSelected", b"(Landroid/view/MenuItem;)Z",
  false,
)

///|
/// Sends an option item selection event to the Fragments managed by the controller's FragmentManager.
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#dispatchOptionsItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] FragmentController::dispatch_options_item_selected(
  self : FragmentController,
  item : T,
) -> Bool {
  let value = m_fragment_controller__dispatch_options_item_selected.invoke_bool_obj(
    self.0,
    item.as_menu_item().as_jobject(),
  )
  value
}

///|
let m_fragment_controller__dispatch_options_menu_closed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"dispatchOptionsMenuClosed", b"(Landroid/view/Menu;)V",
  false,
)

///|
/// Lets all Fragments managed by the controller's FragmentManager know their options menu has closed.
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#dispatchOptionsMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] FragmentController::dispatch_options_menu_closed(
  self : FragmentController,
  menu : T,
) -> Unit {
  m_fragment_controller__dispatch_options_menu_closed.invoke_void_obj(
    self.0,
    menu.as_menu().as_jobject(),
  )
}

///|
let m_fragment_controller__dispatch_pause : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"dispatchPause", b"()V", false,
)

///|
/// Moves all Fragments managed by the controller's FragmentManager into the pause state.
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#dispatchPause()>
pub fn FragmentController::dispatch_pause(self : FragmentController) -> Unit {
  m_fragment_controller__dispatch_pause.invoke_void_0(self.0)
}

///|
let m_fragment_controller__dispatch_picture_in_picture_mode_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"dispatchPictureInPictureModeChanged", b"(Z)V",
  false,
)

///|
/// Lets all Fragments managed by the controller's FragmentManager know the picture-in-picture mode of the activity changed.
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#dispatchPictureInPictureModeChanged(boolean)>
pub fn FragmentController::dispatch_picture_in_picture_mode_changed(
  self : FragmentController,
  is_in_picture_in_picture_mode : Bool,
) -> Unit {
  m_fragment_controller__dispatch_picture_in_picture_mode_changed.invoke_void_bool(
    self.0,
    is_in_picture_in_picture_mode,
  )
}

///|
let m_fragment_controller__dispatch_picture_in_picture_mode_changed_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"dispatchPictureInPictureModeChanged", b"(ZLandroid/content/res/Configuration;)V",
  false,
)

///|
/// Lets all Fragments managed by the controller's FragmentManager know the picture-in-picture mode of the activity changed.
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#dispatchPictureInPictureModeChanged(boolean,%20android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] FragmentController::dispatch_picture_in_picture_mode_changed_configuration(
  self : FragmentController,
  is_in_picture_in_picture_mode : Bool,
  new_config : T,
) -> Unit {
  let args = m_fragment_controller__dispatch_picture_in_picture_mode_changed_configuration.borrow_args(
    2,
  )
  args.set_bool(0, is_in_picture_in_picture_mode)
  let held1 = new_config.as_configuration().as_jobject()
  args.set_obj(1, held1)
  m_fragment_controller__dispatch_picture_in_picture_mode_changed_configuration.invoke_void(
    self.0,
    args,
  )
  m_fragment_controller__dispatch_picture_in_picture_mode_changed_configuration.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_fragment_controller__dispatch_prepare_options_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"dispatchPrepareOptionsMenu", b"(Landroid/view/Menu;)Z",
  false,
)

///|
/// Lets all Fragments managed by the controller's FragmentManager know they should prepare their options menu for display.
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#dispatchPrepareOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] FragmentController::dispatch_prepare_options_menu(
  self : FragmentController,
  menu : T,
) -> Bool {
  let value = m_fragment_controller__dispatch_prepare_options_menu.invoke_bool_obj(
    self.0,
    menu.as_menu().as_jobject(),
  )
  value
}

///|
let m_fragment_controller__dispatch_resume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"dispatchResume", b"()V", false,
)

///|
/// Moves all Fragments managed by the controller's FragmentManager into the resume state.
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#dispatchResume()>
pub fn FragmentController::dispatch_resume(self : FragmentController) -> Unit {
  m_fragment_controller__dispatch_resume.invoke_void_0(self.0)
}

///|
let m_fragment_controller__dispatch_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"dispatchStart", b"()V", false,
)

///|
/// Moves all Fragments managed by the controller's FragmentManager into the start state.
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#dispatchStart()>
pub fn FragmentController::dispatch_start(self : FragmentController) -> Unit {
  m_fragment_controller__dispatch_start.invoke_void_0(self.0)
}

///|
let m_fragment_controller__dispatch_stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"dispatchStop", b"()V", false,
)

///|
/// Moves all Fragments managed by the controller's FragmentManager into the stop state.
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#dispatchStop()>
pub fn FragmentController::dispatch_stop(self : FragmentController) -> Unit {
  m_fragment_controller__dispatch_stop.invoke_void_0(self.0)
}

///|
let m_fragment_controller__dispatch_trim_memory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"dispatchTrimMemory", b"(I)V", false,
)

///|
/// Lets all Fragments managed by the controller's FragmentManager know they should trim their memory usage.
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#dispatchTrimMemory(int)>
pub fn FragmentController::dispatch_trim_memory(
  self : FragmentController,
  level : Int32,
) -> Unit {
  m_fragment_controller__dispatch_trim_memory.invoke_void_i32(self.0, level)
}

///|
let m_fragment_controller__do_loader_destroy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"doLoaderDestroy", b"()V", false,
)

///|
/// Destroys the loaders and, if their state is not being retained, removes them.
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#doLoaderDestroy()>
pub fn FragmentController::do_loader_destroy(self : FragmentController) -> Unit {
  m_fragment_controller__do_loader_destroy.invoke_void_0(self.0)
}

///|
let m_fragment_controller__do_loader_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"doLoaderStart", b"()V", false,
)

///|
/// Starts the loaders.
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#doLoaderStart()>
pub fn FragmentController::do_loader_start(self : FragmentController) -> Unit {
  m_fragment_controller__do_loader_start.invoke_void_0(self.0)
}

///|
let m_fragment_controller__do_loader_stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"doLoaderStop", b"(Z)V", false,
)

///|
/// Stops the loaders, optionally retaining their state.
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#doLoaderStop(boolean)>
pub fn FragmentController::do_loader_stop(
  self : FragmentController,
  retain : Bool,
) -> Unit {
  m_fragment_controller__do_loader_stop.invoke_void_bool(self.0, retain)
}

///|
let m_fragment_controller__dump_loaders : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"dumpLoaders", b"(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V",
  false,
)

///|
/// Dumps the current state of the loaders.
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#dumpLoaders(java.lang.String,%20java.io.FileDescriptor,%20java.io.PrintWriter,%20java.lang.String[])>
pub fn[T1 : @JavaIo.IsFileDescriptor, T2 : @JavaIo.IsPrintWriter] FragmentController::dump_loaders(
  self : FragmentController,
  prefix : String,
  fd : T1,
  writer : T2,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  let args = m_fragment_controller__dump_loaders.borrow_args(4)
  args.set_string(0, prefix)
  let held1 = fd.as_file_descriptor().as_jobject()
  args.set_obj(1, held1)
  let held2 = writer.as_print_writer().as_jobject()
  args.set_obj(2, held2)
  let held3 = args_.as_jobject()
  args.set_obj(3, held3)
  m_fragment_controller__dump_loaders.invoke_void(self.0, args)
  args.drop_locals()
  m_fragment_controller__dump_loaders.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_fragment_controller__exec_pending_actions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"execPendingActions", b"()Z", false,
)

///|
/// Execute any pending actions for the Fragments managed by the controller's FragmentManager.
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#execPendingActions()>
pub fn FragmentController::exec_pending_actions(
  self : FragmentController,
) -> Bool {
  let value = m_fragment_controller__exec_pending_actions.invoke_bool_0(self.0)
  value
}

///|
let m_fragment_controller__find_fragment_by_who : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"findFragmentByWho", b"(Ljava/lang/String;)Landroid/app/Fragment;",
  false,
)

///|
/// Returns a fragment with the given identifier.
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#findFragmentByWho(java.lang.String)>
pub fn FragmentController::find_fragment_by_who(
  self : FragmentController,
  who : String,
) -> Fragment? {
  let args = m_fragment_controller__find_fragment_by_who.borrow_args(1)
  args.set_string(0, who)
  let value = m_fragment_controller__find_fragment_by_who.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_fragment_controller__find_fragment_by_who.release_args()
  match value {
    None => None
    Some(obj) => Some(Fragment::from_jobject(obj))
  }
}

///|
let m_fragment_controller__fragment_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"getFragmentManager", b"()Landroid/app/FragmentManager;",
  false,
)

///|
/// Returns a `FragmentManager` for this controller.
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#getFragmentManager()>
pub fn FragmentController::fragment_manager(
  self : FragmentController,
) -> FragmentManager? {
  let value = m_fragment_controller__fragment_manager.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(FragmentManager::from_jobject(obj))
  }
}

///|
let m_fragment_controller__loader_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"getLoaderManager", b"()Landroid/app/LoaderManager;",
  false,
)

///|
/// Returns a `LoaderManager`.
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#getLoaderManager()>
pub fn FragmentController::loader_manager(
  self : FragmentController,
) -> LoaderManager? {
  let value = m_fragment_controller__loader_manager.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(LoaderManager::from_jobject(obj))
  }
}

///|
let m_fragment_controller__note_state_not_saved : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"noteStateNotSaved", b"()V", false,
)

///|
/// Marks the fragment state as unsaved.
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#noteStateNotSaved()>
pub fn FragmentController::note_state_not_saved(
  self : FragmentController,
) -> Unit {
  m_fragment_controller__note_state_not_saved.invoke_void_0(self.0)
}

///|
let m_fragment_controller__on_create_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"onCreateView", b"(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;",
  false,
)

///|
/// Instantiates a Fragment's view.
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#onCreateView(android.view.View,%20java.lang.String,%20android.content.Context,%20android.util.AttributeSet)>
pub fn[
  T0 : @AndroidView.IsView,
  T2 : @AndroidContent.IsContext,
  T3 : @AndroidUtil.IsAttributeSet,
] FragmentController::on_create_view(
  self : FragmentController,
  parent : T0,
  name : String,
  context : T2,
  attrs : T3,
) -> @AndroidView.View? {
  let args = m_fragment_controller__on_create_view.borrow_args(4)
  let held0 = parent.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  let held2 = context.as_context().as_jobject()
  args.set_obj(2, held2)
  let held3 = attrs.as_attribute_set().as_jobject()
  args.set_obj(3, held3)
  let value = m_fragment_controller__on_create_view.invoke_obj(self.0, args)
  args.drop_locals()
  m_fragment_controller__on_create_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_fragment_controller__report_loader_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"reportLoaderStart", b"()V", false,
)

///|
/// Lets the loaders know the host is ready to receive notifications.
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#reportLoaderStart()>
pub fn FragmentController::report_loader_start(
  self : FragmentController,
) -> Unit {
  m_fragment_controller__report_loader_start.invoke_void_0(self.0)
}

///|
let m_fragment_controller__restore_all_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"restoreAllState", b"(Landroid/os/Parcelable;Ljava/util/List;)V",
  false,
)

///|
/// Restores the saved state for all Fragments.
/// signature: (Landroid/os/Parcelable;Ljava/util/List<Landroid/app/Fragment;>;)V
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#restoreAllState(android.os.Parcelable,%20java.util.List)>
pub fn[T0 : @AndroidOs.IsParcelable, T1 : @JavaUtil.IsList] FragmentController::restore_all_state(
  self : FragmentController,
  state : T0,
  non_config_list : T1,
) -> Unit {
  m_fragment_controller__restore_all_state.invoke_void_obj_obj(
    self.0,
    state.as_parcelable().as_jobject(),
    non_config_list.as_list().as_jobject(),
  )
}

///|
let m_fragment_controller__restore_all_state_fragment_manager_non_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"restoreAllState", b"(Landroid/os/Parcelable;Landroid/app/FragmentManagerNonConfig;)V",
  false,
)

///|
/// Restores the saved state for all Fragments.
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#restoreAllState(android.os.Parcelable,%20android.app.FragmentManagerNonConfig)>
pub fn[T0 : @AndroidOs.IsParcelable, T1 : IsFragmentManagerNonConfig] FragmentController::restore_all_state_fragment_manager_non_config(
  self : FragmentController,
  state : T0,
  non_config : T1,
) -> Unit {
  m_fragment_controller__restore_all_state_fragment_manager_non_config.invoke_void_obj_obj(
    self.0,
    state.as_parcelable().as_jobject(),
    non_config.as_fragment_manager_non_config().as_jobject(),
  )
}

///|
let m_fragment_controller__restore_loader_non_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"restoreLoaderNonConfig", b"(Landroid/util/ArrayMap;)V",
  false,
)

///|
/// Restores the saved state for all LoaderManagers.
/// signature: (Landroid/util/ArrayMap<Ljava/lang/String;Landroid/app/LoaderManager;>;)V
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#restoreLoaderNonConfig(android.util.ArrayMap)>
pub fn[T : @AndroidUtil.IsArrayMap] FragmentController::restore_loader_non_config(
  self : FragmentController,
  loader_managers : T,
) -> Unit {
  m_fragment_controller__restore_loader_non_config.invoke_void_obj(
    self.0,
    loader_managers.as_array_map().as_jobject(),
  )
}

///|
let m_fragment_controller__retain_loader_non_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"retainLoaderNonConfig", b"()Landroid/util/ArrayMap;",
  false,
)

///|
/// Returns a list of LoaderManagers that have opted to retain their instance across configuration changes.
/// signature: ()Landroid/util/ArrayMap<Ljava/lang/String;Landroid/app/LoaderManager;>;
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#retainLoaderNonConfig()>
pub fn FragmentController::retain_loader_non_config(
  self : FragmentController,
) -> @AndroidUtil.ArrayMap[@JavaLang.JString, LoaderManager]? {
  let value = m_fragment_controller__retain_loader_non_config.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.ArrayMap::from_jobject(obj))
  }
}

///|
let m_fragment_controller__retain_nested_non_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"retainNestedNonConfig", b"()Landroid/app/FragmentManagerNonConfig;",
  false,
)

///|
/// Returns a nested tree of Fragments that have opted to retain their instance across configuration changes.
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#retainNestedNonConfig()>
pub fn FragmentController::retain_nested_non_config(
  self : FragmentController,
) -> FragmentManagerNonConfig? {
  let value = m_fragment_controller__retain_nested_non_config.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(FragmentManagerNonConfig::from_jobject(obj))
  }
}

///|
let m_fragment_controller__retain_non_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"retainNonConfig", b"()Ljava/util/List;", false,
)

///|
/// Returns a list of Fragments that have opted to retain their instance across configuration changes.
/// signature: ()Ljava/util/List<Landroid/app/Fragment;>;
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#retainNonConfig()>
pub fn FragmentController::retain_non_config(
  self : FragmentController,
) -> @JavaUtil.List[Fragment]? {
  let value = m_fragment_controller__retain_non_config.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_fragment_controller__save_all_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentController", b"saveAllState", b"()Landroid/os/Parcelable;",
  false,
)

///|
/// Saves the state for all Fragments.
/// Docs: <https://developer.android.com/reference/android/app/FragmentController#saveAllState()>
pub fn FragmentController::save_all_state(
  self : FragmentController,
) -> @AndroidOs.Parcelable? {
  let value = m_fragment_controller__save_all_state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] FragmentController::cast(
  obj : T,
) -> FragmentController? {
  @JniRuntime.cast(obj.as_jobject())
}
