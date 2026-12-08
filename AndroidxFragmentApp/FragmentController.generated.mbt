///|
/// Provides integration points with a `FragmentManager` for a fragment host.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController>
/// java: androidx.fragment.app.FragmentController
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
  Some(b"androidx/fragment/app/FragmentController")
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
let m_fragment_controller__active_fragments_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentController", b"getActiveFragmentsCount", b"()I",
  false,
)

///|
/// Returns the number of active fragments.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#getActiveFragmentsCount()>
pub fn FragmentController::active_fragments_count(
  self : FragmentController,
) -> Int32 {
  let value = m_fragment_controller__active_fragments_count.invoke_i32_0(self.0)
  value
}

///|
let m_fragment_controller__attach_host : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentController", b"attachHost", b"(Landroidx/fragment/app/Fragment;)V",
  false,
)

///|
/// Attaches the host to the FragmentManager for this controller.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#attachHost(androidx.fragment.app.Fragment)>
pub fn[T : IsFragment] FragmentController::attach_host(
  self : FragmentController,
  parent : T?,
) -> Unit {
  let held0 = match parent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fragment().as_jobject()
  }
  m_fragment_controller__attach_host.invoke_void_obj(self.0, held0)
}

///|
let m_fragment_controller__create_controller : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentController", b"createController", b"(Landroidx/fragment/app/FragmentHostCallback;)Landroidx/fragment/app/FragmentController;",
  true,
)

///|
/// Returns a `FragmentController`.
/// signature: (Landroidx/fragment/app/FragmentHostCallback<*>;)Landroidx/fragment/app/FragmentController;
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#createController(androidx.fragment.app.FragmentHostCallback)>
pub fn[T : IsFragmentHostCallback] FragmentController::create_controller(
  callbacks : T,
) -> FragmentController {
  let value = m_fragment_controller__create_controller.invoke_static_obj_obj(
    callbacks.as_fragment_host_callback().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      FragmentController::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => FragmentController::from_jobject(obj)
  }
}

///|
let m_fragment_controller__dispatch_activity_created : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentController", b"dispatchActivityCreated", b"()V",
  false,
)

///|
/// Moves all Fragments managed by the controller's FragmentManager into the activity created state.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#dispatchActivityCreated()>
pub fn FragmentController::dispatch_activity_created(
  self : FragmentController,
) -> Unit {
  m_fragment_controller__dispatch_activity_created.invoke_void_0(self.0)
}

///|
let m_fragment_controller__dispatch_configuration_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentController", b"dispatchConfigurationChanged", b"(Landroid/content/res/Configuration;)V",
  false,
)

///|
/// Lets all Fragments managed by the controller's FragmentManager know a configuration change occurred.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#dispatchConfigurationChanged(android.content.res.Configuration)>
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
  b"androidx/fragment/app/FragmentController", b"dispatchContextItemSelected", b"(Landroid/view/MenuItem;)Z",
  false,
)

///|
/// Sends a context item selection event to the Fragments managed by the controller's FragmentManager.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#dispatchContextItemSelected(android.view.MenuItem)>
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
  b"androidx/fragment/app/FragmentController", b"dispatchCreate", b"()V", false,
)

///|
/// Moves all Fragments managed by the controller's FragmentManager into the create state.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#dispatchCreate()>
pub fn FragmentController::dispatch_create(self : FragmentController) -> Unit {
  m_fragment_controller__dispatch_create.invoke_void_0(self.0)
}

///|
let m_fragment_controller__dispatch_create_options_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentController", b"dispatchCreateOptionsMenu", b"(Landroid/view/Menu;Landroid/view/MenuInflater;)Z",
  false,
)

///|
/// Lets all Fragments managed by the controller's FragmentManager know they should create an options menu.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#dispatchCreateOptionsMenu(android.view.Menu,%20android.view.MenuInflater)>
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
  b"androidx/fragment/app/FragmentController", b"dispatchDestroy", b"()V", false,
)

///|
/// Moves Fragments managed by the controller's FragmentManager into the destroy state.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#dispatchDestroy()>
pub fn FragmentController::dispatch_destroy(self : FragmentController) -> Unit {
  m_fragment_controller__dispatch_destroy.invoke_void_0(self.0)
}

///|
let m_fragment_controller__dispatch_destroy_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentController", b"dispatchDestroyView", b"()V", false,
)

///|
/// Moves all Fragments managed by the controller's FragmentManager into the destroy view state.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#dispatchDestroyView()>
pub fn FragmentController::dispatch_destroy_view(
  self : FragmentController,
) -> Unit {
  m_fragment_controller__dispatch_destroy_view.invoke_void_0(self.0)
}

///|
let m_fragment_controller__dispatch_low_memory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentController", b"dispatchLowMemory", b"()V", false,
)

///|
/// Lets all Fragments managed by the controller's FragmentManager know the device is in a low memory condition.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#dispatchLowMemory()>
pub fn FragmentController::dispatch_low_memory(
  self : FragmentController,
) -> Unit {
  m_fragment_controller__dispatch_low_memory.invoke_void_0(self.0)
}

///|
let m_fragment_controller__dispatch_multi_window_mode_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentController", b"dispatchMultiWindowModeChanged",
  b"(Z)V", false,
)

///|
/// Lets all Fragments managed by the controller's FragmentManager know the multi-window mode of the activity changed.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#dispatchMultiWindowModeChanged(boolean)>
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
let m_fragment_controller__dispatch_options_item_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentController", b"dispatchOptionsItemSelected", b"(Landroid/view/MenuItem;)Z",
  false,
)

///|
/// Sends an option item selection event to the Fragments managed by the controller's FragmentManager.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#dispatchOptionsItemSelected(android.view.MenuItem)>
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
  b"androidx/fragment/app/FragmentController", b"dispatchOptionsMenuClosed", b"(Landroid/view/Menu;)V",
  false,
)

///|
/// Lets all Fragments managed by the controller's FragmentManager know their options menu has closed.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#dispatchOptionsMenuClosed(android.view.Menu)>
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
  b"androidx/fragment/app/FragmentController", b"dispatchPause", b"()V", false,
)

///|
/// Moves all Fragments managed by the controller's FragmentManager into the pause state.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#dispatchPause()>
pub fn FragmentController::dispatch_pause(self : FragmentController) -> Unit {
  m_fragment_controller__dispatch_pause.invoke_void_0(self.0)
}

///|
let m_fragment_controller__dispatch_picture_in_picture_mode_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentController", b"dispatchPictureInPictureModeChanged",
  b"(Z)V", false,
)

///|
/// Lets all Fragments managed by the controller's FragmentManager know the picture-in-picture mode of the activity changed.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#dispatchPictureInPictureModeChanged(boolean)>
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
let m_fragment_controller__dispatch_prepare_options_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentController", b"dispatchPrepareOptionsMenu", b"(Landroid/view/Menu;)Z",
  false,
)

///|
/// Lets all Fragments managed by the controller's FragmentManager know they should prepare their options menu for display.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#dispatchPrepareOptionsMenu(android.view.Menu)>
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
let m_fragment_controller__dispatch_really_stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentController", b"dispatchReallyStop", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#dispatchReallyStop()>
pub fn FragmentController::dispatch_really_stop(
  self : FragmentController,
) -> Unit {
  m_fragment_controller__dispatch_really_stop.invoke_void_0(self.0)
}

///|
let m_fragment_controller__dispatch_resume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentController", b"dispatchResume", b"()V", false,
)

///|
/// Moves all Fragments managed by the controller's FragmentManager into the resume state.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#dispatchResume()>
pub fn FragmentController::dispatch_resume(self : FragmentController) -> Unit {
  m_fragment_controller__dispatch_resume.invoke_void_0(self.0)
}

///|
let m_fragment_controller__dispatch_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentController", b"dispatchStart", b"()V", false,
)

///|
/// Moves all Fragments managed by the controller's FragmentManager into the start state.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#dispatchStart()>
pub fn FragmentController::dispatch_start(self : FragmentController) -> Unit {
  m_fragment_controller__dispatch_start.invoke_void_0(self.0)
}

///|
let m_fragment_controller__dispatch_stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentController", b"dispatchStop", b"()V", false,
)

///|
/// Moves all Fragments managed by the controller's FragmentManager into the stop state.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#dispatchStop()>
pub fn FragmentController::dispatch_stop(self : FragmentController) -> Unit {
  m_fragment_controller__dispatch_stop.invoke_void_0(self.0)
}

///|
let m_fragment_controller__do_loader_destroy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentController", b"doLoaderDestroy", b"()V", false,
)

///|
/// Destroys the loaders and, if their state is not being retained, removes them.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#doLoaderDestroy()>
pub fn FragmentController::do_loader_destroy(self : FragmentController) -> Unit {
  m_fragment_controller__do_loader_destroy.invoke_void_0(self.0)
}

///|
let m_fragment_controller__do_loader_retain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentController", b"doLoaderRetain", b"()V", false,
)

///|
/// Retains the state of each of the loaders.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#doLoaderRetain()>
pub fn FragmentController::do_loader_retain(self : FragmentController) -> Unit {
  m_fragment_controller__do_loader_retain.invoke_void_0(self.0)
}

///|
let m_fragment_controller__do_loader_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentController", b"doLoaderStart", b"()V", false,
)

///|
/// Starts the loaders.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#doLoaderStart()>
pub fn FragmentController::do_loader_start(self : FragmentController) -> Unit {
  m_fragment_controller__do_loader_start.invoke_void_0(self.0)
}

///|
let m_fragment_controller__do_loader_stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentController", b"doLoaderStop", b"(Z)V", false,
)

///|
/// Stops the loaders, optionally retaining their state.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#doLoaderStop(boolean)>
pub fn FragmentController::do_loader_stop(
  self : FragmentController,
  retain : Bool,
) -> Unit {
  m_fragment_controller__do_loader_stop.invoke_void_bool(self.0, retain)
}

///|
let m_fragment_controller__dump_loaders : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentController", b"dumpLoaders", b"(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V",
  false,
)

///|
/// Dumps the current state of the loaders.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#dumpLoaders(java.lang.String,%20java.io.FileDescriptor,%20java.io.PrintWriter,%20java.lang.String[])>
pub fn[T1 : @JavaIo.IsFileDescriptor, T2 : @JavaIo.IsPrintWriter] FragmentController::dump_loaders(
  self : FragmentController,
  prefix : String,
  fd : T1?,
  writer : T2,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  let args = m_fragment_controller__dump_loaders.borrow_args(4)
  args.set_string(0, prefix)
  let held1 = match fd {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_file_descriptor().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = writer.as_print_writer().as_jobject()
  args.set_obj(2, held2)
  let held3 = match args_ {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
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
  b"androidx/fragment/app/FragmentController", b"execPendingActions", b"()Z", false,
)

///|
/// Execute any pending actions for the Fragments managed by the controller's FragmentManager.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#execPendingActions()>
pub fn FragmentController::exec_pending_actions(
  self : FragmentController,
) -> Bool {
  let value = m_fragment_controller__exec_pending_actions.invoke_bool_0(self.0)
  value
}

///|
let m_fragment_controller__find_fragment_by_who : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentController", b"findFragmentByWho", b"(Ljava/lang/String;)Landroidx/fragment/app/Fragment;",
  false,
)

///|
/// Returns a fragment with the given identifier.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#findFragmentByWho(java.lang.String)>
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
let m_fragment_controller__get_active_fragments : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentController", b"getActiveFragments", b"(Ljava/util/List;)Ljava/util/List;",
  false,
)

///|
/// Returns the list of active fragments.
/// signature: (Ljava/util/List<Landroidx/fragment/app/Fragment;>;)Ljava/util/List<Landroidx/fragment/app/Fragment;>;
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#getActiveFragments(java.util.List)>
pub fn[T : @JavaUtil.IsList] FragmentController::get_active_fragments(
  self : FragmentController,
  actives : T,
) -> @JavaUtil.List[Fragment] {
  let value = m_fragment_controller__get_active_fragments.invoke_obj_obj(
    self.0,
    actives.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_fragment_controller__note_state_not_saved : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentController", b"noteStateNotSaved", b"()V", false,
)

///|
/// Marks the fragment state as unsaved.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#noteStateNotSaved()>
pub fn FragmentController::note_state_not_saved(
  self : FragmentController,
) -> Unit {
  m_fragment_controller__note_state_not_saved.invoke_void_0(self.0)
}

///|
let m_fragment_controller__on_create_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentController", b"onCreateView", b"(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;",
  false,
)

///|
/// Instantiates a Fragment's view.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#onCreateView(android.view.View,%20java.lang.String,%20android.content.Context,%20android.util.AttributeSet)>
pub fn[
  T0 : @AndroidView.IsView,
  T2 : @AndroidContent.IsContext,
  T3 : @AndroidUtil.IsAttributeSet,
] FragmentController::on_create_view(
  self : FragmentController,
  parent : T0?,
  name : String,
  context : T2,
  attrs : T3,
) -> @AndroidView.View? {
  let args = m_fragment_controller__on_create_view.borrow_args(4)
  let held0 = match parent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view().as_jobject()
  }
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
  b"androidx/fragment/app/FragmentController", b"reportLoaderStart", b"()V", false,
)

///|
/// Lets the loaders know the host is ready to receive notifications.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#reportLoaderStart()>
pub fn FragmentController::report_loader_start(
  self : FragmentController,
) -> Unit {
  m_fragment_controller__report_loader_start.invoke_void_0(self.0)
}

///|
let m_fragment_controller__restore_all_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentController", b"restoreAllState", b"(Landroid/os/Parcelable;Landroidx/fragment/app/FragmentManagerNonConfig;)V",
  false,
)

///|
/// Restores the saved state for all Fragments.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#restoreAllState(android.os.Parcelable,%20androidx.fragment.app.FragmentManagerNonConfig)>
pub fn[T0 : @AndroidOs.IsParcelable, T1 : IsFragmentManagerNonConfig] FragmentController::restore_all_state(
  self : FragmentController,
  state : T0?,
  non_config : T1?,
) -> Unit {
  let held0 = match state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_parcelable().as_jobject()
  }
  let held1 = match non_config {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fragment_manager_non_config().as_jobject()
  }
  m_fragment_controller__restore_all_state.invoke_void_obj_obj(
    self.0,
    held0,
    held1,
  )
}

///|
let m_fragment_controller__restore_all_state_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentController", b"restoreAllState", b"(Landroid/os/Parcelable;Ljava/util/List;)V",
  false,
)

///|
/// Restores the saved state for all Fragments.
/// signature: (Landroid/os/Parcelable;Ljava/util/List<Landroidx/fragment/app/Fragment;>;)V
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#restoreAllState(android.os.Parcelable,%20java.util.List)>
pub fn[T0 : @AndroidOs.IsParcelable, T1 : @JavaUtil.IsList] FragmentController::restore_all_state_list(
  self : FragmentController,
  state : T0?,
  non_config_list : T1?,
) -> Unit {
  let held0 = match state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_parcelable().as_jobject()
  }
  let held1 = match non_config_list {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list().as_jobject()
  }
  m_fragment_controller__restore_all_state_list.invoke_void_obj_obj(
    self.0,
    held0,
    held1,
  )
}

///|
let m_fragment_controller__restore_loader_non_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentController", b"restoreLoaderNonConfig", b"(Landroidx/collection/SimpleArrayMap;)V",
  false,
)

///|
/// Restores the saved state for all LoaderManagers.
/// signature: (Landroidx/collection/SimpleArrayMap<Ljava/lang/String;Landroidx/loader/app/LoaderManager;>;)V
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#restoreLoaderNonConfig(androidx.collection.SimpleArrayMap)>
pub fn[T : @AndroidxCollection.IsSimpleArrayMap] FragmentController::restore_loader_non_config(
  self : FragmentController,
  loader_managers : T,
) -> Unit {
  m_fragment_controller__restore_loader_non_config.invoke_void_obj(
    self.0,
    loader_managers.as_simple_array_map().as_jobject(),
  )
}

///|
let m_fragment_controller__restore_save_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentController", b"restoreSaveState", b"(Landroid/os/Parcelable;)V",
  false,
)

///|
/// Restores the saved state for all Fragments.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#restoreSaveState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] FragmentController::restore_save_state(
  self : FragmentController,
  state : T?,
) -> Unit {
  let held0 = match state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_parcelable().as_jobject()
  }
  m_fragment_controller__restore_save_state.invoke_void_obj(self.0, held0)
}

///|
let m_fragment_controller__retain_loader_non_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentController", b"retainLoaderNonConfig", b"()Landroidx/collection/SimpleArrayMap;",
  false,
)

///|
/// Returns a list of LoaderManagers that have opted to retain their instance across configuration changes.
/// signature: ()Landroidx/collection/SimpleArrayMap<Ljava/lang/String;Landroidx/loader/app/LoaderManager;>;
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#retainLoaderNonConfig()>
pub fn FragmentController::retain_loader_non_config(
  self : FragmentController,
) -> @AndroidxCollection.SimpleArrayMap[
  @JavaLang.JString,
  @AndroidxLoaderApp.LoaderManager,
]? {
  let value = m_fragment_controller__retain_loader_non_config.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidxCollection.SimpleArrayMap::from_jobject(obj))
  }
}

///|
let m_fragment_controller__retain_nested_non_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentController", b"retainNestedNonConfig", b"()Landroidx/fragment/app/FragmentManagerNonConfig;",
  false,
)

///|
/// Returns a nested tree of Fragments that have opted to retain their instance across configuration changes.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#retainNestedNonConfig()>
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
  b"androidx/fragment/app/FragmentController", b"retainNonConfig", b"()Ljava/util/List;",
  false,
)

///|
/// Returns a list of Fragments that have opted to retain their instance across configuration changes.
/// signature: ()Ljava/util/List<Landroidx/fragment/app/Fragment;>;
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#retainNonConfig()>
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
  b"androidx/fragment/app/FragmentController", b"saveAllState", b"()Landroid/os/Parcelable;",
  false,
)

///|
/// Saves the state for all Fragments.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#saveAllState()>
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
let m_fragment_controller__support_fragment_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentController", b"getSupportFragmentManager", b"()Landroidx/fragment/app/FragmentManager;",
  false,
)

///|
/// Returns a `FragmentManager` for this controller.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#getSupportFragmentManager()>
pub fn FragmentController::support_fragment_manager(
  self : FragmentController,
) -> FragmentManager {
  let value = m_fragment_controller__support_fragment_manager.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      FragmentManager::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => FragmentManager::from_jobject(obj)
  }
}

///|
let m_fragment_controller__support_loader_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentController", b"getSupportLoaderManager", b"()Landroidx/loader/app/LoaderManager;",
  false,
)

///|
/// Returns a `LoaderManager`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentController#getSupportLoaderManager()>
pub fn FragmentController::support_loader_manager(
  self : FragmentController,
) -> @AndroidxLoaderApp.LoaderManager? {
  let value = m_fragment_controller__support_loader_manager.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidxLoaderApp.LoaderManager::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] FragmentController::cast(
  obj : T,
) -> FragmentController? {
  @JniRuntime.cast(obj.as_jobject())
}
