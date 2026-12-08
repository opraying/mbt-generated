///|
/// A Fragment is a piece of an application's user interface or behavior that can be placed in an `Activity`.
/// Docs: <https://developer.android.com/reference/android/app/Fragment>
/// java: android.app.Fragment
pub struct Fragment(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Fragment with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Fragment with fn from_jobject(obj) {
  Fragment(obj)
}

///|
pub impl @JniRuntime.JavaObject for Fragment with fn static_class_name() {
  Some(b"android/app/Fragment")
}

///|
pub impl Eq for Fragment with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Fragment with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Fragment with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Fragment with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Fragment with Eq::{equal, not_equal}

///|
pub extend Fragment with Hash::{hash_combine, hash}

///|
pub extend Fragment with Show::{output, to_string}

///|
pub impl @debug.Debug for Fragment with fn to_repr(self) {
  @debug.Repr::opaque_("Fragment", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Fragment with @debug.Debug::{to_repr}

///|
pub(open) trait IsFragment {
  fn as_fragment(Self) -> Fragment
}

///|
pub impl IsFragment for Fragment with fn as_fragment(self) {
  self
}

///|
pub extend Fragment with IsFragment::{as_fragment}

///|
pub impl @AndroidContent.IsComponentCallbacks for Fragment with fn as_component_callbacks(
  self,
) {
  @AndroidContent.ComponentCallbacks::from_jobject(self.0)
}

///|
pub extend Fragment with @AndroidContent.IsComponentCallbacks::{
  as_component_callbacks,
}

///|
pub impl @AndroidContent.IsComponentCallbacks2 for Fragment with fn as_component_callbacks2(
  self,
) {
  @AndroidContent.ComponentCallbacks2::from_jobject(self.0)
}

///|
pub extend Fragment with @AndroidContent.IsComponentCallbacks2::{
  as_component_callbacks2,
}

///|
pub impl @AndroidView.IsView_OnCreateContextMenuListener for Fragment with fn as_view_on_create_context_menu_listener(
  self,
) {
  @AndroidView.View_OnCreateContextMenuListener::from_jobject(self.0)
}

///|
pub extend Fragment with @AndroidView.IsView_OnCreateContextMenuListener::{
  as_view_on_create_context_menu_listener,
}

///|
pub impl @JavaLang.IsObject for Fragment with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Fragment with @JavaLang.IsObject::{as_object}

///|
let m_fragment__activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"getActivity", b"()Landroid/app/Activity;", false,
)

///|
/// Return the Activity this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getActivity()>
pub fn Fragment::activity(self : Fragment) -> Activity? {
  let value = m_fragment__activity.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Activity::from_jobject(obj))
  }
}

///|
let m_fragment__allow_enter_transition_overlap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"getAllowEnterTransitionOverlap", b"()Z", false,
)

///|
/// Returns whether the exit transition and enter transition overlap or not.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getAllowEnterTransitionOverlap()>
pub fn Fragment::allow_enter_transition_overlap(self : Fragment) -> Bool {
  let value = m_fragment__allow_enter_transition_overlap.invoke_bool_0(self.0)
  value
}

///|
let m_fragment__allow_return_transition_overlap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"getAllowReturnTransitionOverlap", b"()Z", false,
)

///|
/// Returns whether the return transition and reenter transition overlap or not.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getAllowReturnTransitionOverlap()>
pub fn Fragment::allow_return_transition_overlap(self : Fragment) -> Bool {
  let value = m_fragment__allow_return_transition_overlap.invoke_bool_0(self.0)
  value
}

///|
let m_fragment__arguments : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"getArguments", b"()Landroid/os/Bundle;", false,
)

///|
/// Return the arguments supplied to `#setArguments`, if any.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getArguments()>
pub fn Fragment::arguments(self : Fragment) -> @AndroidOs.Bundle? {
  let value = m_fragment__arguments.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_fragment__child_fragment_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"getChildFragmentManager", b"()Landroid/app/FragmentManager;",
  false,
)

///|
/// Return a private FragmentManager for placing and managing Fragments inside of this Fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getChildFragmentManager()>
pub fn Fragment::child_fragment_manager(self : Fragment) -> FragmentManager? {
  let value = m_fragment__child_fragment_manager.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(FragmentManager::from_jobject(obj))
  }
}

///|
let m_fragment__context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"getContext", b"()Landroid/content/Context;", false,
)

///|
/// Return the `Context` this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getContext()>
pub fn Fragment::context(self : Fragment) -> @AndroidContent.Context? {
  let value = m_fragment__context.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Context::from_jobject(obj))
  }
}

///|
let m_fragment__dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"dump", b"(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V",
  false,
)

///|
/// Print the Fragments's state into the given stream.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#dump(java.lang.String,%20java.io.FileDescriptor,%20java.io.PrintWriter,%20java.lang.String[])>
pub fn[T1 : @JavaIo.IsFileDescriptor, T2 : @JavaIo.IsPrintWriter] Fragment::dump(
  self : Fragment,
  prefix : String,
  fd : T1,
  writer : T2,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  let args = m_fragment__dump.borrow_args(4)
  args.set_string(0, prefix)
  let held1 = fd.as_file_descriptor().as_jobject()
  args.set_obj(1, held1)
  let held2 = writer.as_print_writer().as_jobject()
  args.set_obj(2, held2)
  let held3 = args_.as_jobject()
  args.set_obj(3, held3)
  m_fragment__dump.invoke_void(self.0, args)
  args.drop_locals()
  m_fragment__dump.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_fragment__enter_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"getEnterTransition", b"()Landroid/transition/Transition;",
  false,
)

///|
/// Returns the Transition that will be used to move Views into the initial scene.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getEnterTransition()>
pub fn Fragment::enter_transition(
  self : Fragment,
) -> @AndroidTransition.Transition? {
  let value = m_fragment__enter_transition.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidTransition.Transition::from_jobject(obj))
  }
}

///|
let m_fragment__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Subclasses can not override equals().
/// Docs: <https://developer.android.com/reference/android/app/Fragment#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Fragment::equals(
  self : Fragment,
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_fragment__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_fragment__exit_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"getExitTransition", b"()Landroid/transition/Transition;",
  false,
)

///|
/// Returns the Transition that will be used to move Views out of the scene when the fragment is removed, hidden, or detached when not popping the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getExitTransition()>
pub fn Fragment::exit_transition(
  self : Fragment,
) -> @AndroidTransition.Transition? {
  let value = m_fragment__exit_transition.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidTransition.Transition::from_jobject(obj))
  }
}

///|
let m_fragment__fragment_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"getFragmentManager", b"()Landroid/app/FragmentManager;",
  false,
)

///|
/// Return the FragmentManager for interacting with fragments associated with this fragment's activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getFragmentManager()>
pub fn Fragment::fragment_manager(self : Fragment) -> FragmentManager? {
  let value = m_fragment__fragment_manager.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(FragmentManager::from_jobject(obj))
  }
}

///|
let m_fragment__get_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"getString", b"(I)Ljava/lang/String;", false,
)

///|
/// Return a localized string from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getString(int)>
pub fn Fragment::get_string(self : Fragment, res_id : Int32) -> String? {
  let value = m_fragment__get_string.invoke_string_i32(self.0, res_id)
  value
}

///|
let m_fragment__get_string_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"getString", b"(I[Ljava/lang/Object;)Ljava/lang/String;",
  false,
)

///|
/// Return a localized formatted string from the application's package's default string table, substituting the format arguments as defined in `java.util.Formatter` and `java.lang.String#format`.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getString(int,%20java.lang.Object[])>
pub fn Fragment::get_string_array_object(
  self : Fragment,
  res_id : Int32,
  format_args : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> String? {
  let args = m_fragment__get_string_array_object.borrow_args(2)
  args.set_i32(0, res_id)
  let held1 = format_args.as_jobject()
  args.set_obj(1, held1)
  let value = m_fragment__get_string_array_object.invoke_string(self.0, args)
  m_fragment__get_string_array_object.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_fragment__get_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"getText", b"(I)Ljava/lang/CharSequence;", false,
)

///|
/// Return a localized, styled CharSequence from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getText(int)>
pub fn Fragment::get_text(
  self : Fragment,
  res_id : Int32,
) -> @JavaLang.CharSequence? {
  let value = m_fragment__get_text.invoke_obj_i32(self.0, res_id)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_fragment__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"hashCode", b"()I", false,
)

///|
/// Subclasses can not override hashCode().
/// Docs: <https://developer.android.com/reference/android/app/Fragment#hashCode()>
pub fn Fragment::hash_code(self : Fragment) -> Int32 {
  let value = m_fragment__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_fragment__host : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"getHost", b"()Ljava/lang/Object;", false,
)

///|
/// Return the host object of this fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getHost()>
pub fn Fragment::host(self : Fragment) -> @JavaLang.Object? {
  let value = m_fragment__host.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_fragment__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"getId", b"()I", false,
)

///|
/// Return the identifier this fragment is known by.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getId()>
pub fn Fragment::id(self : Fragment) -> Int32 {
  let value = m_fragment__id.invoke_i32_0(self.0)
  value
}

///|
let m_fragment__instantiate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"instantiate", b"(Landroid/content/Context;Ljava/lang/String;)Landroid/app/Fragment;",
  true,
)

///|
/// Like `#instantiate(Context, String, Bundle)` but with a null argument Bundle.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#instantiate(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] Fragment::instantiate(
  context : T,
  fname : String,
) -> Fragment? {
  let args = m_fragment__instantiate.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, fname)
  let value = m_fragment__instantiate.invoke_static_obj(args)
  args.drop_locals()
  m_fragment__instantiate.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Fragment::from_jobject(obj))
  }
}

///|
let m_fragment__instantiate_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"instantiate", b"(Landroid/content/Context;Ljava/lang/String;Landroid/os/Bundle;)Landroid/app/Fragment;",
  true,
)

///|
/// Create a new instance of a Fragment with the given class name.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#instantiate(android.content.Context,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsContext, T2 : @AndroidOs.IsBundle] Fragment::instantiate_bundle(
  context : T0,
  fname : String,
  args_ : T2?,
) -> Fragment? {
  let args = m_fragment__instantiate_bundle.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, fname)
  let held2 = match args_ {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_fragment__instantiate_bundle.invoke_static_obj(args)
  args.drop_locals()
  m_fragment__instantiate_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(Fragment::from_jobject(obj))
  }
}

///|
let m_fragment__is_added : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"isAdded", b"()Z", false,
)

///|
/// Return true if the fragment is currently added to its activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isAdded()>
pub fn Fragment::is_added(self : Fragment) -> Bool {
  let value = m_fragment__is_added.invoke_bool_0(self.0)
  value
}

///|
let m_fragment__is_detached : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"isDetached", b"()Z", false,
)

///|
/// Return true if the fragment has been explicitly detached from the UI.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isDetached()>
pub fn Fragment::is_detached(self : Fragment) -> Bool {
  let value = m_fragment__is_detached.invoke_bool_0(self.0)
  value
}

///|
let m_fragment__is_hidden : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"isHidden", b"()Z", false,
)

///|
/// Return true if the fragment has been hidden.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isHidden()>
pub fn Fragment::is_hidden(self : Fragment) -> Bool {
  let value = m_fragment__is_hidden.invoke_bool_0(self.0)
  value
}

///|
let m_fragment__is_in_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"isInLayout", b"()Z", false,
)

///|
/// Return true if the layout is included as part of an activity view hierarchy via the &lt;fragment&gt; tag.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isInLayout()>
pub fn Fragment::is_in_layout(self : Fragment) -> Bool {
  let value = m_fragment__is_in_layout.invoke_bool_0(self.0)
  value
}

///|
let m_fragment__is_removing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"isRemoving", b"()Z", false,
)

///|
/// Return true if this fragment is currently being removed from its activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isRemoving()>
pub fn Fragment::is_removing(self : Fragment) -> Bool {
  let value = m_fragment__is_removing.invoke_bool_0(self.0)
  value
}

///|
let m_fragment__is_resumed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"isResumed", b"()Z", false,
)

///|
/// Return true if the fragment is in the resumed state.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isResumed()>
pub fn Fragment::is_resumed(self : Fragment) -> Bool {
  let value = m_fragment__is_resumed.invoke_bool_0(self.0)
  value
}

///|
let m_fragment__is_state_saved : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"isStateSaved", b"()Z", false,
)

///|
/// Returns true if this fragment is added and its state has already been saved by its host.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isStateSaved()>
pub fn Fragment::is_state_saved(self : Fragment) -> Bool {
  let value = m_fragment__is_state_saved.invoke_bool_0(self.0)
  value
}

///|
let m_fragment__is_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"isVisible", b"()Z", false,
)

///|
/// Return true if the fragment is currently visible to the user.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isVisible()>
pub fn Fragment::is_visible(self : Fragment) -> Bool {
  let value = m_fragment__is_visible.invoke_bool_0(self.0)
  value
}

///|
let m_fragment__layout_inflater : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"getLayoutInflater", b"()Landroid/view/LayoutInflater;",
  false,
)

///|
/// Returns the cached LayoutInflater used to inflate Views of this Fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getLayoutInflater()>
pub fn Fragment::layout_inflater(
  self : Fragment,
) -> @AndroidView.LayoutInflater? {
  let value = m_fragment__layout_inflater.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.LayoutInflater::from_jobject(obj))
  }
}

///|
let m_fragment__loader_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"getLoaderManager", b"()Landroid/app/LoaderManager;",
  false,
)

///|
/// Return the LoaderManager for this fragment, creating it if needed.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getLoaderManager()>
pub fn Fragment::loader_manager(self : Fragment) -> LoaderManager? {
  let value = m_fragment__loader_manager.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(LoaderManager::from_jobject(obj))
  }
}

///|
let m_fragment__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"<init>", b"()V", false,
)

///|
/// Default constructor.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#Fragment()>
pub fn Fragment::new() -> Fragment {
  let made = m_fragment__new.invoke_new_0()
  match made {
    Some(obj) => Fragment::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Fragment::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_fragment__on_activity_created : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onActivityCreated", b"(Landroid/os/Bundle;)V", false,
)

///|
/// Called when the fragment's activity has been created and this fragment's view hierarchy instantiated.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onActivityCreated(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Fragment::on_activity_created(
  self : Fragment,
  saved_instance_state : T?,
) -> Unit {
  let held0 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_fragment__on_activity_created.invoke_void_obj(self.0, held0)
}

///|
let m_fragment__on_activity_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onActivityResult", b"(IILandroid/content/Intent;)V",
  false,
)

///|
/// Receive the result from a previous call to `#startActivityForResult(Intent, int)`.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onActivityResult(int,%20int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] Fragment::on_activity_result(
  self : Fragment,
  request_code : Int32,
  result_code : Int32,
  data : T,
) -> Unit {
  let args = m_fragment__on_activity_result.borrow_args(3)
  args.set_i32(0, request_code)
  args.set_i32(1, result_code)
  let held2 = data.as_intent().as_jobject()
  args.set_obj(2, held2)
  m_fragment__on_activity_result.invoke_void(self.0, args)
  m_fragment__on_activity_result.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_fragment__on_attach : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onAttach", b"(Landroid/app/Activity;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onAttach(android.app.Activity)>
pub fn[T : IsActivity] Fragment::on_attach(
  self : Fragment,
  activity : T,
) -> Unit {
  m_fragment__on_attach.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
let m_fragment__on_attach_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onAttach", b"(Landroid/content/Context;)V", false,
)

///|
/// Called when a fragment is first attached to its context.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onAttach(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] Fragment::on_attach_context(
  self : Fragment,
  context : T,
) -> Unit {
  m_fragment__on_attach_context.invoke_void_obj(
    self.0,
    context.as_context().as_jobject(),
  )
}

///|
let m_fragment__on_attach_fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onAttachFragment", b"(Landroid/app/Fragment;)V", false,
)

///|
/// Called when a fragment is attached as a child of this fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onAttachFragment(android.app.Fragment)>
pub fn[T : IsFragment] Fragment::on_attach_fragment(
  self : Fragment,
  child_fragment : T,
) -> Unit {
  m_fragment__on_attach_fragment.invoke_void_obj(
    self.0,
    child_fragment.as_fragment().as_jobject(),
  )
}

///|
let m_fragment__on_configuration_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onConfigurationChanged", b"(Landroid/content/res/Configuration;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] Fragment::on_configuration_changed(
  self : Fragment,
  new_config : T,
) -> Unit {
  m_fragment__on_configuration_changed.invoke_void_obj(
    self.0,
    new_config.as_configuration().as_jobject(),
  )
}

///|
let m_fragment__on_context_item_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onContextItemSelected", b"(Landroid/view/MenuItem;)Z",
  false,
)

///|
/// This hook is called whenever an item in a context menu is selected.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onContextItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] Fragment::on_context_item_selected(
  self : Fragment,
  item : T,
) -> Bool {
  let value = m_fragment__on_context_item_selected.invoke_bool_obj(
    self.0,
    item.as_menu_item().as_jobject(),
  )
  value
}

///|
let m_fragment__on_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onCreate", b"(Landroid/os/Bundle;)V", false,
)

///|
/// Called to do initial creation of a fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onCreate(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Fragment::on_create(
  self : Fragment,
  saved_instance_state : T?,
) -> Unit {
  let held0 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_fragment__on_create.invoke_void_obj(self.0, held0)
}

///|
let m_fragment__on_create_animator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onCreateAnimator", b"(IZI)Landroid/animation/Animator;",
  false,
)

///|
/// Called when a fragment loads an animation.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onCreateAnimator(int,%20boolean,%20int)>
pub fn Fragment::on_create_animator(
  self : Fragment,
  transit : Int32,
  enter : Bool,
  next_anim : Int32,
) -> @AndroidAnimation.Animator? {
  let args = m_fragment__on_create_animator.borrow_args(3)
  args.set_i32(0, transit)
  args.set_bool(1, enter)
  args.set_i32(2, next_anim)
  let value = m_fragment__on_create_animator.invoke_obj(self.0, args)
  m_fragment__on_create_animator.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidAnimation.Animator::from_jobject(obj))
  }
}

///|
let m_fragment__on_create_context_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onCreateContextMenu", b"(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V",
  false,
)

///|
/// Called when a context menu for the `view` is about to be shown.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onCreateContextMenu(android.view.ContextMenu,%20android.view.View,%20android.view.ContextMenu.ContextMenuInfo)>
pub fn[
  T0 : @AndroidView.IsContextMenu,
  T1 : @AndroidView.IsView,
  T2 : @AndroidView.IsContextMenu_ContextMenuInfo,
] Fragment::on_create_context_menu(
  self : Fragment,
  menu : T0,
  v : T1,
  menu_info : T2,
) -> Unit {
  let args = m_fragment__on_create_context_menu.borrow_args(3)
  let held0 = menu.as_context_menu().as_jobject()
  args.set_obj(0, held0)
  let held1 = v.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = menu_info.as_context_menu_context_menu_info().as_jobject()
  args.set_obj(2, held2)
  m_fragment__on_create_context_menu.invoke_void(self.0, args)
  m_fragment__on_create_context_menu.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_fragment__on_create_options_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onCreateOptionsMenu", b"(Landroid/view/Menu;Landroid/view/MenuInflater;)V",
  false,
)

///|
/// Initialize the contents of the Activity's standard options menu.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onCreateOptionsMenu(android.view.Menu,%20android.view.MenuInflater)>
pub fn[T0 : @AndroidView.IsMenu, T1 : @AndroidView.IsMenuInflater] Fragment::on_create_options_menu(
  self : Fragment,
  menu : T0,
  inflater : T1,
) -> Unit {
  m_fragment__on_create_options_menu.invoke_void_obj_obj(
    self.0,
    menu.as_menu().as_jobject(),
    inflater.as_menu_inflater().as_jobject(),
  )
}

///|
let m_fragment__on_create_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onCreateView", b"(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;",
  false,
)

///|
/// Called to have the fragment instantiate its user interface view.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onCreateView(android.view.LayoutInflater,%20android.view.ViewGroup,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidView.IsLayoutInflater,
  T1 : @AndroidView.IsViewGroup,
  T2 : @AndroidOs.IsBundle,
] Fragment::on_create_view(
  self : Fragment,
  inflater : T0,
  container : T1?,
  saved_instance_state : T2,
) -> @AndroidView.View? {
  let args = m_fragment__on_create_view.borrow_args(3)
  let held0 = inflater.as_layout_inflater().as_jobject()
  args.set_obj(0, held0)
  let held1 = match container {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view_group().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = saved_instance_state.as_bundle().as_jobject()
  args.set_obj(2, held2)
  let value = m_fragment__on_create_view.invoke_obj(self.0, args)
  m_fragment__on_create_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_fragment__on_destroy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onDestroy", b"()V", false,
)

///|
/// Called when the fragment is no longer in use.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onDestroy()>
pub fn Fragment::on_destroy(self : Fragment) -> Unit {
  m_fragment__on_destroy.invoke_void_0(self.0)
}

///|
let m_fragment__on_destroy_options_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onDestroyOptionsMenu", b"()V", false,
)

///|
/// Called when this fragment's option menu items are no longer being included in the overall options menu.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onDestroyOptionsMenu()>
pub fn Fragment::on_destroy_options_menu(self : Fragment) -> Unit {
  m_fragment__on_destroy_options_menu.invoke_void_0(self.0)
}

///|
let m_fragment__on_destroy_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onDestroyView", b"()V", false,
)

///|
/// Called when the view previously created by `#onCreateView` has been detached from the fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onDestroyView()>
pub fn Fragment::on_destroy_view(self : Fragment) -> Unit {
  m_fragment__on_destroy_view.invoke_void_0(self.0)
}

///|
let m_fragment__on_detach : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onDetach", b"()V", false,
)

///|
/// Called when the fragment is no longer attached to its activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onDetach()>
pub fn Fragment::on_detach(self : Fragment) -> Unit {
  m_fragment__on_detach.invoke_void_0(self.0)
}

///|
let m_fragment__on_get_layout_inflater : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onGetLayoutInflater", b"(Landroid/os/Bundle;)Landroid/view/LayoutInflater;",
  false,
)

///|
/// Returns the LayoutInflater used to inflate Views of this Fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onGetLayoutInflater(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Fragment::on_get_layout_inflater(
  self : Fragment,
  saved_instance_state : T,
) -> @AndroidView.LayoutInflater? {
  let value = m_fragment__on_get_layout_inflater.invoke_obj_obj(
    self.0,
    saved_instance_state.as_bundle().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.LayoutInflater::from_jobject(obj))
  }
}

///|
let m_fragment__on_hidden_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onHiddenChanged", b"(Z)V", false,
)

///|
/// Called when the hidden state (as returned by `#isHidden()` of the fragment has changed.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onHiddenChanged(boolean)>
pub fn Fragment::on_hidden_changed(self : Fragment, hidden : Bool) -> Unit {
  m_fragment__on_hidden_changed.invoke_void_bool(self.0, hidden)
}

///|
let m_fragment__on_inflate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onInflate", b"(Landroid/util/AttributeSet;Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onInflate(android.util.AttributeSet,%20android.os.Bundle)>
pub fn[T0 : @AndroidUtil.IsAttributeSet, T1 : @AndroidOs.IsBundle] Fragment::on_inflate(
  self : Fragment,
  attrs : T0,
  saved_instance_state : T1,
) -> Unit {
  m_fragment__on_inflate.invoke_void_obj_obj(
    self.0,
    attrs.as_attribute_set().as_jobject(),
    saved_instance_state.as_bundle().as_jobject(),
  )
}

///|
let m_fragment__on_inflate_activity_attribute_set_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onInflate", b"(Landroid/app/Activity;Landroid/util/AttributeSet;Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onInflate(android.app.Activity,%20android.util.AttributeSet,%20android.os.Bundle)>
pub fn[
  T0 : IsActivity,
  T1 : @AndroidUtil.IsAttributeSet,
  T2 : @AndroidOs.IsBundle,
] Fragment::on_inflate_activity_attribute_set_bundle(
  self : Fragment,
  activity : T0,
  attrs : T1,
  saved_instance_state : T2,
) -> Unit {
  let args = m_fragment__on_inflate_activity_attribute_set_bundle.borrow_args(3)
  let held0 = activity.as_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let held2 = saved_instance_state.as_bundle().as_jobject()
  args.set_obj(2, held2)
  m_fragment__on_inflate_activity_attribute_set_bundle.invoke_void(self.0, args)
  m_fragment__on_inflate_activity_attribute_set_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_fragment__on_inflate_context_attribute_set_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onInflate", b"(Landroid/content/Context;Landroid/util/AttributeSet;Landroid/os/Bundle;)V",
  false,
)

///|
/// Called when a fragment is being created as part of a view layout inflation, typically from setting the content view of an activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onInflate(android.content.Context,%20android.util.AttributeSet,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidUtil.IsAttributeSet,
  T2 : @AndroidOs.IsBundle,
] Fragment::on_inflate_context_attribute_set_bundle(
  self : Fragment,
  context : T0,
  attrs : T1,
  saved_instance_state : T2,
) -> Unit {
  let args = m_fragment__on_inflate_context_attribute_set_bundle.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let held2 = saved_instance_state.as_bundle().as_jobject()
  args.set_obj(2, held2)
  m_fragment__on_inflate_context_attribute_set_bundle.invoke_void(self.0, args)
  m_fragment__on_inflate_context_attribute_set_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_fragment__on_low_memory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onLowMemory", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onLowMemory()>
pub fn Fragment::on_low_memory(self : Fragment) -> Unit {
  m_fragment__on_low_memory.invoke_void_0(self.0)
}

///|
let m_fragment__on_multi_window_mode_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onMultiWindowModeChanged", b"(Z)V", false,
)

///|
/// Called when the Fragment's activity changes from fullscreen mode to multi-window mode and visa-versa.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onMultiWindowModeChanged(boolean)>
pub fn Fragment::on_multi_window_mode_changed(
  self : Fragment,
  is_in_multi_window_mode : Bool,
) -> Unit {
  m_fragment__on_multi_window_mode_changed.invoke_void_bool(
    self.0,
    is_in_multi_window_mode,
  )
}

///|
let m_fragment__on_multi_window_mode_changed_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onMultiWindowModeChanged", b"(ZLandroid/content/res/Configuration;)V",
  false,
)

///|
/// Called when the Fragment's activity changes from fullscreen mode to multi-window mode and visa-versa.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onMultiWindowModeChanged(boolean,%20android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] Fragment::on_multi_window_mode_changed_configuration(
  self : Fragment,
  is_in_multi_window_mode : Bool,
  new_config : T,
) -> Unit {
  let args = m_fragment__on_multi_window_mode_changed_configuration.borrow_args(
    2,
  )
  args.set_bool(0, is_in_multi_window_mode)
  let held1 = new_config.as_configuration().as_jobject()
  args.set_obj(1, held1)
  m_fragment__on_multi_window_mode_changed_configuration.invoke_void(
    self.0,
    args,
  )
  m_fragment__on_multi_window_mode_changed_configuration.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_fragment__on_options_item_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onOptionsItemSelected", b"(Landroid/view/MenuItem;)Z",
  false,
)

///|
/// This hook is called whenever an item in your options menu is selected.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onOptionsItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] Fragment::on_options_item_selected(
  self : Fragment,
  item : T,
) -> Bool {
  let value = m_fragment__on_options_item_selected.invoke_bool_obj(
    self.0,
    item.as_menu_item().as_jobject(),
  )
  value
}

///|
let m_fragment__on_options_menu_closed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onOptionsMenuClosed", b"(Landroid/view/Menu;)V", false,
)

///|
/// This hook is called whenever the options menu is being closed (either by the user canceling the menu with the back/menu button, or when an item is selected).
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onOptionsMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] Fragment::on_options_menu_closed(
  self : Fragment,
  menu : T,
) -> Unit {
  m_fragment__on_options_menu_closed.invoke_void_obj(
    self.0,
    menu.as_menu().as_jobject(),
  )
}

///|
let m_fragment__on_pause : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onPause", b"()V", false,
)

///|
/// Called when the Fragment is no longer resumed.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onPause()>
pub fn Fragment::on_pause(self : Fragment) -> Unit {
  m_fragment__on_pause.invoke_void_0(self.0)
}

///|
let m_fragment__on_picture_in_picture_mode_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onPictureInPictureModeChanged", b"(Z)V", false,
)

///|
/// Called by the system when the activity changes to and from picture-in-picture mode.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onPictureInPictureModeChanged(boolean)>
pub fn Fragment::on_picture_in_picture_mode_changed(
  self : Fragment,
  is_in_picture_in_picture_mode : Bool,
) -> Unit {
  m_fragment__on_picture_in_picture_mode_changed.invoke_void_bool(
    self.0,
    is_in_picture_in_picture_mode,
  )
}

///|
let m_fragment__on_picture_in_picture_mode_changed_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onPictureInPictureModeChanged", b"(ZLandroid/content/res/Configuration;)V",
  false,
)

///|
/// Called by the system when the activity changes to and from picture-in-picture mode.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onPictureInPictureModeChanged(boolean,%20android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] Fragment::on_picture_in_picture_mode_changed_configuration(
  self : Fragment,
  is_in_picture_in_picture_mode : Bool,
  new_config : T,
) -> Unit {
  let args = m_fragment__on_picture_in_picture_mode_changed_configuration.borrow_args(
    2,
  )
  args.set_bool(0, is_in_picture_in_picture_mode)
  let held1 = new_config.as_configuration().as_jobject()
  args.set_obj(1, held1)
  m_fragment__on_picture_in_picture_mode_changed_configuration.invoke_void(
    self.0,
    args,
  )
  m_fragment__on_picture_in_picture_mode_changed_configuration.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_fragment__on_prepare_options_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onPrepareOptionsMenu", b"(Landroid/view/Menu;)V", false,
)

///|
/// Prepare the Screen's standard options menu to be displayed.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onPrepareOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] Fragment::on_prepare_options_menu(
  self : Fragment,
  menu : T,
) -> Unit {
  m_fragment__on_prepare_options_menu.invoke_void_obj(
    self.0,
    menu.as_menu().as_jobject(),
  )
}

///|
let m_fragment__on_request_permissions_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onRequestPermissionsResult", b"(I[Ljava/lang/String;[I)V",
  false,
)

///|
/// Callback for the result from requesting permissions.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onRequestPermissionsResult(int,%20java.lang.String[],%20int[])>
pub fn Fragment::on_request_permissions_result(
  self : Fragment,
  request_code : Int32,
  permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
  grant_results : @JniRuntime.JIntArray,
) -> Unit {
  let args = m_fragment__on_request_permissions_result.borrow_args(3)
  args.set_i32(0, request_code)
  let held1 = permissions.as_jobject()
  args.set_obj(1, held1)
  let held2 = grant_results.as_jobject()
  args.set_obj(2, held2)
  m_fragment__on_request_permissions_result.invoke_void(self.0, args)
  m_fragment__on_request_permissions_result.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_fragment__on_resume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onResume", b"()V", false,
)

///|
/// Called when the fragment is visible to the user and actively running.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onResume()>
pub fn Fragment::on_resume(self : Fragment) -> Unit {
  m_fragment__on_resume.invoke_void_0(self.0)
}

///|
let m_fragment__on_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onSaveInstanceState", b"(Landroid/os/Bundle;)V", false,
)

///|
/// Called to ask the fragment to save its current dynamic state, so it can later be reconstructed in a new instance of its process is restarted.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onSaveInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Fragment::on_save_instance_state(
  self : Fragment,
  out_state : T,
) -> Unit {
  m_fragment__on_save_instance_state.invoke_void_obj(
    self.0,
    out_state.as_bundle().as_jobject(),
  )
}

///|
let m_fragment__on_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onStart", b"()V", false,
)

///|
/// Called when the Fragment is visible to the user.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onStart()>
pub fn Fragment::on_start(self : Fragment) -> Unit {
  m_fragment__on_start.invoke_void_0(self.0)
}

///|
let m_fragment__on_stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onStop", b"()V", false,
)

///|
/// Called when the Fragment is no longer started.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onStop()>
pub fn Fragment::on_stop(self : Fragment) -> Unit {
  m_fragment__on_stop.invoke_void_0(self.0)
}

///|
let m_fragment__on_trim_memory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onTrimMemory", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onTrimMemory(int)>
pub fn Fragment::on_trim_memory(self : Fragment, level : Int32) -> Unit {
  m_fragment__on_trim_memory.invoke_void_i32(self.0, level)
}

///|
let m_fragment__on_view_created : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onViewCreated", b"(Landroid/view/View;Landroid/os/Bundle;)V",
  false,
)

///|
/// Called immediately after `#onCreateView(LayoutInflater, ViewGroup, Bundle)` has returned, but before any saved state has been restored in to the view.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onViewCreated(android.view.View,%20android.os.Bundle)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidOs.IsBundle] Fragment::on_view_created(
  self : Fragment,
  view : T0,
  saved_instance_state : T1?,
) -> Unit {
  let held1 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_fragment__on_view_created.invoke_void_obj_obj(
    self.0,
    view.as_view().as_jobject(),
    held1,
  )
}

///|
let m_fragment__on_view_state_restored : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"onViewStateRestored", b"(Landroid/os/Bundle;)V", false,
)

///|
/// Called when all saved state has been restored into the view hierarchy of the fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onViewStateRestored(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Fragment::on_view_state_restored(
  self : Fragment,
  saved_instance_state : T,
) -> Unit {
  m_fragment__on_view_state_restored.invoke_void_obj(
    self.0,
    saved_instance_state.as_bundle().as_jobject(),
  )
}

///|
let m_fragment__parent_fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"getParentFragment", b"()Landroid/app/Fragment;", false,
)

///|
/// Returns the parent Fragment containing this Fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getParentFragment()>
pub fn Fragment::parent_fragment(self : Fragment) -> Fragment? {
  let value = m_fragment__parent_fragment.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Fragment::from_jobject(obj))
  }
}

///|
let m_fragment__postpone_enter_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"postponeEnterTransition", b"()V", false,
)

///|
/// Postpone the entering Fragment transition until `#startPostponedEnterTransition()` or `FragmentManager#executePendingTransactions()` has been called.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#postponeEnterTransition()>
pub fn Fragment::postpone_enter_transition(self : Fragment) -> Unit {
  m_fragment__postpone_enter_transition.invoke_void_0(self.0)
}

///|
let m_fragment__reenter_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"getReenterTransition", b"()Landroid/transition/Transition;",
  false,
)

///|
/// Returns the Transition that will be used to move Views in to the scene when returning due to popping a back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getReenterTransition()>
pub fn Fragment::reenter_transition(
  self : Fragment,
) -> @AndroidTransition.Transition? {
  let value = m_fragment__reenter_transition.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidTransition.Transition::from_jobject(obj))
  }
}

///|
let m_fragment__register_for_context_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"registerForContextMenu", b"(Landroid/view/View;)V",
  false,
)

///|
/// Registers a context menu to be shown for the given view (multiple views can show the context menu).
/// Docs: <https://developer.android.com/reference/android/app/Fragment#registerForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] Fragment::register_for_context_menu(
  self : Fragment,
  view : T,
) -> Unit {
  m_fragment__register_for_context_menu.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_fragment__request_permissions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"requestPermissions", b"([Ljava/lang/String;I)V", false,
)

///|
/// Requests permissions to be granted to this application.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#requestPermissions(java.lang.String[],%20int)>
pub fn Fragment::request_permissions(
  self : Fragment,
  permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
  request_code : Int32,
) -> Unit {
  m_fragment__request_permissions.invoke_void_obj_i32(
    self.0,
    permissions.as_jobject(),
    request_code,
  )
}

///|
let m_fragment__resources : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"getResources", b"()Landroid/content/res/Resources;",
  false,
)

///|
/// Return getActivity().getResources().
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getResources()>
pub fn Fragment::resources(self : Fragment) -> @AndroidContentRes.Resources? {
  let value = m_fragment__resources.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.Resources::from_jobject(obj))
  }
}

///|
let m_fragment__retain_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"getRetainInstance", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getRetainInstance()>
pub fn Fragment::retain_instance(self : Fragment) -> Bool {
  let value = m_fragment__retain_instance.invoke_bool_0(self.0)
  value
}

///|
let m_fragment__return_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"getReturnTransition", b"()Landroid/transition/Transition;",
  false,
)

///|
/// Returns the Transition that will be used to move Views out of the scene when the Fragment is preparing to be removed, hidden, or detached because of popping the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getReturnTransition()>
pub fn Fragment::return_transition(
  self : Fragment,
) -> @AndroidTransition.Transition? {
  let value = m_fragment__return_transition.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidTransition.Transition::from_jobject(obj))
  }
}

///|
let m_fragment__set_allow_enter_transition_overlap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"setAllowEnterTransitionOverlap", b"(Z)V", false,
)

///|
/// Sets whether the exit transition and enter transition overlap or not.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setAllowEnterTransitionOverlap(boolean)>
pub fn Fragment::set_allow_enter_transition_overlap(
  self : Fragment,
  allow : Bool,
) -> Unit {
  m_fragment__set_allow_enter_transition_overlap.invoke_void_bool(self.0, allow)
}

///|
let m_fragment__set_allow_return_transition_overlap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"setAllowReturnTransitionOverlap", b"(Z)V", false,
)

///|
/// Sets whether the return transition and reenter transition overlap or not.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setAllowReturnTransitionOverlap(boolean)>
pub fn Fragment::set_allow_return_transition_overlap(
  self : Fragment,
  allow : Bool,
) -> Unit {
  m_fragment__set_allow_return_transition_overlap.invoke_void_bool(
    self.0,
    allow,
  )
}

///|
let m_fragment__set_arguments : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"setArguments", b"(Landroid/os/Bundle;)V", false,
)

///|
/// Supply the construction arguments for this fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setArguments(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Fragment::set_arguments(
  self : Fragment,
  args_ : T,
) -> Unit {
  m_fragment__set_arguments.invoke_void_obj(
    self.0,
    args_.as_bundle().as_jobject(),
  )
}

///|
let m_fragment__set_enter_shared_element_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"setEnterSharedElementCallback", b"(Landroid/app/SharedElementCallback;)V",
  false,
)

///|
/// When custom transitions are used with Fragments, the enter transition callback is called when this Fragment is attached or detached when not popping the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setEnterSharedElementCallback(android.app.SharedElementCallback)>
pub fn[T : IsSharedElementCallback] Fragment::set_enter_shared_element_callback(
  self : Fragment,
  callback : T,
) -> Unit {
  m_fragment__set_enter_shared_element_callback.invoke_void_obj(
    self.0,
    callback.as_shared_element_callback().as_jobject(),
  )
}

///|
let m_fragment__set_enter_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"setEnterTransition", b"(Landroid/transition/Transition;)V",
  false,
)

///|
/// Sets the Transition that will be used to move Views into the initial scene.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setEnterTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] Fragment::set_enter_transition(
  self : Fragment,
  transition : T,
) -> Unit {
  m_fragment__set_enter_transition.invoke_void_obj(
    self.0,
    transition.as_transition().as_jobject(),
  )
}

///|
let m_fragment__set_exit_shared_element_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"setExitSharedElementCallback", b"(Landroid/app/SharedElementCallback;)V",
  false,
)

///|
/// When custom transitions are used with Fragments, the exit transition callback is called when this Fragment is attached or detached when popping the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setExitSharedElementCallback(android.app.SharedElementCallback)>
pub fn[T : IsSharedElementCallback] Fragment::set_exit_shared_element_callback(
  self : Fragment,
  callback : T,
) -> Unit {
  m_fragment__set_exit_shared_element_callback.invoke_void_obj(
    self.0,
    callback.as_shared_element_callback().as_jobject(),
  )
}

///|
let m_fragment__set_exit_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"setExitTransition", b"(Landroid/transition/Transition;)V",
  false,
)

///|
/// Sets the Transition that will be used to move Views out of the scene when the fragment is removed, hidden, or detached when not popping the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setExitTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] Fragment::set_exit_transition(
  self : Fragment,
  transition : T,
) -> Unit {
  m_fragment__set_exit_transition.invoke_void_obj(
    self.0,
    transition.as_transition().as_jobject(),
  )
}

///|
let m_fragment__set_has_options_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"setHasOptionsMenu", b"(Z)V", false,
)

///|
/// Report that this fragment would like to participate in populating the options menu by receiving a call to `#onCreateOptionsMenu` and related methods.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setHasOptionsMenu(boolean)>
pub fn Fragment::set_has_options_menu(self : Fragment, has_menu : Bool) -> Unit {
  m_fragment__set_has_options_menu.invoke_void_bool(self.0, has_menu)
}

///|
let m_fragment__set_initial_saved_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"setInitialSavedState", b"(Landroid/app/Fragment$SavedState;)V",
  false,
)

///|
/// Set the initial saved state that this Fragment should restore itself from when first being constructed, as returned by `FragmentManager#saveFragmentInstanceState(Fragment)` FragmentManager.saveFragmentInstanceState}.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setInitialSavedState(android.app.Fragment.SavedState)>
pub fn[T : IsFragment_SavedState] Fragment::set_initial_saved_state(
  self : Fragment,
  state : T,
) -> Unit {
  m_fragment__set_initial_saved_state.invoke_void_obj(
    self.0,
    state.as_fragment_saved_state().as_jobject(),
  )
}

///|
let m_fragment__set_menu_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"setMenuVisibility", b"(Z)V", false,
)

///|
/// Set a hint for whether this fragment's menu should be visible.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setMenuVisibility(boolean)>
pub fn Fragment::set_menu_visibility(
  self : Fragment,
  menu_visible : Bool,
) -> Unit {
  m_fragment__set_menu_visibility.invoke_void_bool(self.0, menu_visible)
}

///|
let m_fragment__set_reenter_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"setReenterTransition", b"(Landroid/transition/Transition;)V",
  false,
)

///|
/// Sets the Transition that will be used to move Views in to the scene when returning due to popping a back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setReenterTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] Fragment::set_reenter_transition(
  self : Fragment,
  transition : T,
) -> Unit {
  m_fragment__set_reenter_transition.invoke_void_obj(
    self.0,
    transition.as_transition().as_jobject(),
  )
}

///|
let m_fragment__set_retain_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"setRetainInstance", b"(Z)V", false,
)

///|
/// Control whether a fragment instance is retained across Activity re-creation (such as from a configuration change).
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setRetainInstance(boolean)>
pub fn Fragment::set_retain_instance(self : Fragment, retain : Bool) -> Unit {
  m_fragment__set_retain_instance.invoke_void_bool(self.0, retain)
}

///|
let m_fragment__set_return_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"setReturnTransition", b"(Landroid/transition/Transition;)V",
  false,
)

///|
/// Sets the Transition that will be used to move Views out of the scene when the Fragment is preparing to be removed, hidden, or detached because of popping the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setReturnTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] Fragment::set_return_transition(
  self : Fragment,
  transition : T,
) -> Unit {
  m_fragment__set_return_transition.invoke_void_obj(
    self.0,
    transition.as_transition().as_jobject(),
  )
}

///|
let m_fragment__set_shared_element_enter_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"setSharedElementEnterTransition", b"(Landroid/transition/Transition;)V",
  false,
)

///|
/// Sets the Transition that will be used for shared elements transferred into the content Scene.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setSharedElementEnterTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] Fragment::set_shared_element_enter_transition(
  self : Fragment,
  transition : T,
) -> Unit {
  m_fragment__set_shared_element_enter_transition.invoke_void_obj(
    self.0,
    transition.as_transition().as_jobject(),
  )
}

///|
let m_fragment__set_shared_element_return_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"setSharedElementReturnTransition", b"(Landroid/transition/Transition;)V",
  false,
)

///|
/// Sets the Transition that will be used for shared elements transferred back during a pop of the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setSharedElementReturnTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] Fragment::set_shared_element_return_transition(
  self : Fragment,
  transition : T,
) -> Unit {
  m_fragment__set_shared_element_return_transition.invoke_void_obj(
    self.0,
    transition.as_transition().as_jobject(),
  )
}

///|
let m_fragment__set_target_fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"setTargetFragment", b"(Landroid/app/Fragment;I)V", false,
)

///|
/// Optional target for this fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setTargetFragment(android.app.Fragment,%20int)>
pub fn[T : IsFragment] Fragment::set_target_fragment(
  self : Fragment,
  fragment : T,
  request_code : Int32,
) -> Unit {
  m_fragment__set_target_fragment.invoke_void_obj_i32(
    self.0,
    fragment.as_fragment().as_jobject(),
    request_code,
  )
}

///|
let m_fragment__set_user_visible_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"setUserVisibleHint", b"(Z)V", false,
)

///|
/// Set a hint to the system about whether this fragment's UI is currently visible to the user.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setUserVisibleHint(boolean)>
pub fn Fragment::set_user_visible_hint(
  self : Fragment,
  is_visible_to_user : Bool,
) -> Unit {
  m_fragment__set_user_visible_hint.invoke_void_bool(self.0, is_visible_to_user)
}

///|
let m_fragment__shared_element_enter_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"getSharedElementEnterTransition", b"()Landroid/transition/Transition;",
  false,
)

///|
/// Returns the Transition that will be used for shared elements transferred into the content Scene.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getSharedElementEnterTransition()>
pub fn Fragment::shared_element_enter_transition(
  self : Fragment,
) -> @AndroidTransition.Transition? {
  let value = m_fragment__shared_element_enter_transition.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidTransition.Transition::from_jobject(obj))
  }
}

///|
let m_fragment__shared_element_return_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"getSharedElementReturnTransition", b"()Landroid/transition/Transition;",
  false,
)

///|
/// Return the Transition that will be used for shared elements transferred back during a pop of the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getSharedElementReturnTransition()>
pub fn Fragment::shared_element_return_transition(
  self : Fragment,
) -> @AndroidTransition.Transition? {
  let value = m_fragment__shared_element_return_transition.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidTransition.Transition::from_jobject(obj))
  }
}

///|
let m_fragment__should_show_request_permission_rationale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"shouldShowRequestPermissionRationale", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Gets whether you should show UI with rationale before requesting a permission.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#shouldShowRequestPermissionRationale(java.lang.String)>
pub fn Fragment::should_show_request_permission_rationale(
  self : Fragment,
  permission : String,
) -> Bool {
  let args = m_fragment__should_show_request_permission_rationale.borrow_args(1)
  args.set_string(0, permission)
  let value = m_fragment__should_show_request_permission_rationale.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_fragment__should_show_request_permission_rationale.release_args()
  value
}

///|
let m_fragment__start_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"startActivity", b"(Landroid/content/Intent;)V", false,
)

///|
/// Call `Activity#startActivity(Intent)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#startActivity(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] Fragment::start_activity(
  self : Fragment,
  intent : T,
) -> Unit {
  m_fragment__start_activity.invoke_void_obj(
    self.0,
    intent.as_intent().as_jobject(),
  )
}

///|
let m_fragment__start_activity_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"startActivity", b"(Landroid/content/Intent;Landroid/os/Bundle;)V",
  false,
)

///|
/// Call `Activity#startActivity(Intent, Bundle)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#startActivity(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] Fragment::start_activity_bundle(
  self : Fragment,
  intent : T0,
  options : T1,
) -> Unit {
  m_fragment__start_activity_bundle.invoke_void_obj_obj(
    self.0,
    intent.as_intent().as_jobject(),
    options.as_bundle().as_jobject(),
  )
}

///|
let m_fragment__start_activity_for_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"startActivityForResult", b"(Landroid/content/Intent;I)V",
  false,
)

///|
/// Call `Activity#startActivityForResult(Intent, int)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#startActivityForResult(android.content.Intent,%20int)>
pub fn[T : @AndroidContent.IsIntent] Fragment::start_activity_for_result(
  self : Fragment,
  intent : T,
  request_code : Int32,
) -> Unit {
  m_fragment__start_activity_for_result.invoke_void_obj_i32(
    self.0,
    intent.as_intent().as_jobject(),
    request_code,
  )
}

///|
let m_fragment__start_activity_for_result_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"startActivityForResult", b"(Landroid/content/Intent;ILandroid/os/Bundle;)V",
  false,
)

///|
/// Call `Activity#startActivityForResult(Intent, int, Bundle)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#startActivityForResult(android.content.Intent,%20int,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] Fragment::start_activity_for_result_bundle(
  self : Fragment,
  intent : T0,
  request_code : Int32,
  options : T2,
) -> Unit {
  let args = m_fragment__start_activity_for_result_bundle.borrow_args(3)
  let held0 = intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, request_code)
  let held2 = options.as_bundle().as_jobject()
  args.set_obj(2, held2)
  m_fragment__start_activity_for_result_bundle.invoke_void(self.0, args)
  m_fragment__start_activity_for_result_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_fragment__start_intent_sender_for_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"startIntentSenderForResult", b"(Landroid/content/IntentSender;ILandroid/content/Intent;IIILandroid/os/Bundle;)V",
  false,
)

///|
/// Call `Activity#startIntentSenderForResult(IntentSender, int, Intent, int, int, int,` Bundle)} from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#startIntentSenderForResult(android.content.IntentSender,%20int,%20android.content.Intent,%20int,%20int,%20int,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntentSender,
  T2 : @AndroidContent.IsIntent,
  T6 : @AndroidOs.IsBundle,
] Fragment::start_intent_sender_for_result(
  self : Fragment,
  intent : T0,
  request_code : Int32,
  fill_in_intent : T2?,
  flags_mask : Int32,
  flags_values : Int32,
  extra_flags : Int32,
  options : T6,
) -> Unit raise @JniRuntime.JniError {
  let args = m_fragment__start_intent_sender_for_result.borrow_args(7)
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
  let held6 = options.as_bundle().as_jobject()
  args.set_obj(6, held6)
  m_fragment__start_intent_sender_for_result.invoke_void(self.0, args)
  m_fragment__start_intent_sender_for_result.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held6)
  @JniRuntime.check_jni()
}

///|
let m_fragment__start_postponed_enter_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"startPostponedEnterTransition", b"()V", false,
)

///|
/// Begin postponed transitions after `#postponeEnterTransition()` was called.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#startPostponedEnterTransition()>
pub fn Fragment::start_postponed_enter_transition(self : Fragment) -> Unit {
  m_fragment__start_postponed_enter_transition.invoke_void_0(self.0)
}

///|
let m_fragment__tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"getTag", b"()Ljava/lang/String;", false,
)

///|
/// Get the tag name of the fragment, if specified.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getTag()>
pub fn Fragment::tag(self : Fragment) -> String? {
  let value = m_fragment__tag.invoke_string_0(self.0)
  value
}

///|
let m_fragment__target_fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"getTargetFragment", b"()Landroid/app/Fragment;", false,
)

///|
/// Return the target fragment set by `#setTargetFragment`.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getTargetFragment()>
pub fn Fragment::target_fragment(self : Fragment) -> Fragment? {
  let value = m_fragment__target_fragment.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Fragment::from_jobject(obj))
  }
}

///|
let m_fragment__target_request_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"getTargetRequestCode", b"()I", false,
)

///|
/// Return the target request code set by `#setTargetFragment`.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getTargetRequestCode()>
pub fn Fragment::target_request_code(self : Fragment) -> Int32 {
  let value = m_fragment__target_request_code.invoke_i32_0(self.0)
  value
}

///|
let m_fragment__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#toString()>
pub fn Fragment::to_string_(self : Fragment) -> String? {
  let value = m_fragment__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_fragment__unregister_for_context_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"unregisterForContextMenu", b"(Landroid/view/View;)V",
  false,
)

///|
/// Prevents a context menu to be shown for the given view.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#unregisterForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] Fragment::unregister_for_context_menu(
  self : Fragment,
  view : T,
) -> Unit {
  m_fragment__unregister_for_context_menu.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_fragment__user_visible_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"getUserVisibleHint", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getUserVisibleHint()>
pub fn Fragment::user_visible_hint(self : Fragment) -> Bool {
  let value = m_fragment__user_visible_hint.invoke_bool_0(self.0)
  value
}

///|
let m_fragment__view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment", b"getView", b"()Landroid/view/View;", false,
)

///|
/// Get the root view for the fragment's layout (the one returned by `#onCreateView`), if provided.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getView()>
pub fn Fragment::view(self : Fragment) -> @AndroidView.View? {
  let value = m_fragment__view.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Fragment::cast(obj : T) -> Fragment? {
  @JniRuntime.cast(obj.as_jobject())
}
