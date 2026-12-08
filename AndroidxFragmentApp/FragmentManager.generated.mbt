///|
/// Static library support version of the framework's `android.app.FragmentManager`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager>
/// java: androidx.fragment.app.FragmentManager
pub struct FragmentManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FragmentManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FragmentManager with fn from_jobject(obj) {
  FragmentManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for FragmentManager with fn static_class_name() {
  Some(b"androidx/fragment/app/FragmentManager")
}

///|
pub impl Eq for FragmentManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FragmentManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FragmentManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FragmentManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FragmentManager with Eq::{equal, not_equal}

///|
pub extend FragmentManager with Hash::{hash_combine, hash}

///|
pub extend FragmentManager with Show::{output, to_string}

///|
pub impl @debug.Debug for FragmentManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FragmentManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FragmentManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsFragmentManager {
  fn as_fragment_manager(Self) -> FragmentManager
}

///|
pub impl IsFragmentManager for FragmentManager with fn as_fragment_manager(self) {
  self
}

///|
pub extend FragmentManager with IsFragmentManager::{as_fragment_manager}

///|
pub impl IsFragmentResultOwner for FragmentManager with fn as_fragment_result_owner(
  self,
) {
  FragmentResultOwner::from_jobject(self.0)
}

///|
pub extend FragmentManager with IsFragmentResultOwner::{
  as_fragment_result_owner,
}

///|
pub impl @JavaLang.IsObject for FragmentManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FragmentManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#POP_BACK_STACK_INCLUSIVE>
pub const FragmentManager_POP_BACK_STACK_INCLUSIVE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#TAG>
pub const FragmentManager_TAG : String = "FragmentManager"

///|
let m_fragment_manager__add_fragment_on_attach_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"addFragmentOnAttachListener", b"(Landroidx/fragment/app/FragmentOnAttachListener;)V",
  false,
)

///|
/// Add a `FragmentOnAttachListener` that should receive a call to `FragmentOnAttachListener#onAttachFragment(FragmentManager, Fragment)` when a new Fragment is attached to this FragmentManager.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#addFragmentOnAttachListener(androidx.fragment.app.FragmentOnAttachListener)>
pub fn[T : IsFragmentOnAttachListener] FragmentManager::add_fragment_on_attach_listener(
  self : FragmentManager,
  listener : T,
) -> Unit {
  m_fragment_manager__add_fragment_on_attach_listener.invoke_void_obj(
    self.0,
    listener.as_fragment_on_attach_listener().as_jobject(),
  )
}

///|
let m_fragment_manager__add_on_back_stack_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"addOnBackStackChangedListener", b"(Landroidx/fragment/app/FragmentManager$OnBackStackChangedListener;)V",
  false,
)

///|
/// Add a new listener for changes to the fragment back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#addOnBackStackChangedListener(androidx.fragment.app.FragmentManager.OnBackStackChangedListener)>
pub fn[T : IsFragmentManager_OnBackStackChangedListener] FragmentManager::add_on_back_stack_changed_listener(
  self : FragmentManager,
  listener : T,
) -> Unit {
  m_fragment_manager__add_on_back_stack_changed_listener.invoke_void_obj(
    self.0,
    listener.as_fragment_manager_on_back_stack_changed_listener().as_jobject(),
  )
}

///|
let m_fragment_manager__back_stack_entry_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"getBackStackEntryCount", b"()I", false,
)

///|
/// Return the number of entries currently in the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#getBackStackEntryCount()>
pub fn FragmentManager::back_stack_entry_count(self : FragmentManager) -> Int32 {
  let value = m_fragment_manager__back_stack_entry_count.invoke_i32_0(self.0)
  value
}

///|
let m_fragment_manager__begin_transaction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"beginTransaction", b"()Landroidx/fragment/app/FragmentTransaction;",
  false,
)

///|
/// Start a series of edit operations on the Fragments associated with this FragmentManager.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#beginTransaction()>
pub fn FragmentManager::begin_transaction(
  self : FragmentManager,
) -> FragmentTransaction {
  let value = m_fragment_manager__begin_transaction.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      FragmentTransaction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => FragmentTransaction::from_jobject(obj)
  }
}

///|
let m_fragment_manager__clear_back_stack : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"clearBackStack", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Clears the back stack previously saved via `#saveBackStack(String)`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#clearBackStack(java.lang.String)>
pub fn FragmentManager::clear_back_stack(
  self : FragmentManager,
  name : String,
) -> Unit {
  let args = m_fragment_manager__clear_back_stack.borrow_args(1)
  args.set_string(0, name)
  m_fragment_manager__clear_back_stack.invoke_void(self.0, args)
  args.drop_locals()
  m_fragment_manager__clear_back_stack.release_args()
}

///|
let m_fragment_manager__clear_fragment_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"clearFragmentResult", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#clearFragmentResult(java.lang.String)>
pub fn FragmentManager::clear_fragment_result(
  self : FragmentManager,
  request_key : String,
) -> Unit {
  let args = m_fragment_manager__clear_fragment_result.borrow_args(1)
  args.set_string(0, request_key)
  m_fragment_manager__clear_fragment_result.invoke_void(self.0, args)
  args.drop_locals()
  m_fragment_manager__clear_fragment_result.release_args()
}

///|
let m_fragment_manager__clear_fragment_result_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"clearFragmentResultListener", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#clearFragmentResultListener(java.lang.String)>
pub fn FragmentManager::clear_fragment_result_listener(
  self : FragmentManager,
  request_key : String,
) -> Unit {
  let args = m_fragment_manager__clear_fragment_result_listener.borrow_args(1)
  args.set_string(0, request_key)
  m_fragment_manager__clear_fragment_result_listener.invoke_void(self.0, args)
  args.drop_locals()
  m_fragment_manager__clear_fragment_result_listener.release_args()
}

///|
let m_fragment_manager__dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"dump", b"(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V",
  false,
)

///|
/// Print the FragmentManager's state into the given stream.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#dump(java.lang.String,%20java.io.FileDescriptor,%20java.io.PrintWriter,%20java.lang.String[])>
pub fn[T1 : @JavaIo.IsFileDescriptor, T2 : @JavaIo.IsPrintWriter] FragmentManager::dump(
  self : FragmentManager,
  prefix : String,
  fd : T1?,
  writer : T2,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  let args = m_fragment_manager__dump.borrow_args(4)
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
  m_fragment_manager__dump.invoke_void(self.0, args)
  args.drop_locals()
  m_fragment_manager__dump.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_fragment_manager__enable_debug_logging : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"enableDebugLogging", b"(Z)V", true,
)

///|
/// Control whether the framework's internal fragment manager debugging logs are turned on.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#enableDebugLogging(boolean)>
pub fn FragmentManager::enable_debug_logging(enabled : Bool) -> Unit {
  let args = m_fragment_manager__enable_debug_logging.borrow_args(1)
  args.set_bool(0, enabled)
  m_fragment_manager__enable_debug_logging.invoke_static_void(args)
  m_fragment_manager__enable_debug_logging.release_args()
}

///|
let m_fragment_manager__enable_predictive_back : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"enablePredictiveBack", b"(Z)V", true,
)

///|
/// Control whether FragmentManager uses the new state predictive back feature that allows seeing the previous Fragment when using gesture back.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#enablePredictiveBack(boolean)>
pub fn FragmentManager::enable_predictive_back(enabled : Bool) -> Unit {
  let args = m_fragment_manager__enable_predictive_back.borrow_args(1)
  args.set_bool(0, enabled)
  m_fragment_manager__enable_predictive_back.invoke_static_void(args)
  m_fragment_manager__enable_predictive_back.release_args()
}

///|
let m_fragment_manager__execute_pending_transactions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"executePendingTransactions", b"()Z",
  false,
)

///|
/// After a `FragmentTransaction` is committed with `FragmentTransaction#commit FragmentTransaction.commit()`, it is scheduled to be executed asynchronously on the process's main thread.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#executePendingTransactions()>
pub fn FragmentManager::execute_pending_transactions(
  self : FragmentManager,
) -> Bool {
  let value = m_fragment_manager__execute_pending_transactions.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_fragment_manager__find_fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"findFragment", b"(Landroid/view/View;)Landroidx/fragment/app/Fragment;",
  true,
)

///|
/// Find a `Fragment` associated with the given `View`.
/// signature: <F:Landroidx/fragment/app/Fragment;>(Landroid/view/View;)TF;
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#findFragment(android.view.View)>
pub fn[T : @AndroidView.IsView] FragmentManager::find_fragment(
  view : T,
) -> Fragment {
  let value = m_fragment_manager__find_fragment.invoke_static_obj_obj(
    view.as_view().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Fragment::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Fragment::from_jobject(obj)
  }
}

///|
let m_fragment_manager__find_fragment_by_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"findFragmentById", b"(I)Landroidx/fragment/app/Fragment;",
  false,
)

///|
/// Finds a fragment that was identified by the given id either when inflated from XML or as the container ID when added in a transaction.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#findFragmentById(int)>
pub fn FragmentManager::find_fragment_by_id(
  self : FragmentManager,
  id : Int32,
) -> Fragment? {
  let value = m_fragment_manager__find_fragment_by_id.invoke_obj_i32(self.0, id)
  match value {
    None => None
    Some(obj) => Some(Fragment::from_jobject(obj))
  }
}

///|
let m_fragment_manager__find_fragment_by_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"findFragmentByTag", b"(Ljava/lang/String;)Landroidx/fragment/app/Fragment;",
  false,
)

///|
/// Finds a fragment that was identified by the given tag either when inflated from XML or as supplied when added in a transaction.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#findFragmentByTag(java.lang.String)>
pub fn FragmentManager::find_fragment_by_tag(
  self : FragmentManager,
  tag : String?,
) -> Fragment? {
  let args = m_fragment_manager__find_fragment_by_tag.borrow_args(1)
  args.set_string_opt(0, tag)
  let value = m_fragment_manager__find_fragment_by_tag.invoke_obj(self.0, args)
  args.drop_locals()
  m_fragment_manager__find_fragment_by_tag.release_args()
  match value {
    None => None
    Some(obj) => Some(Fragment::from_jobject(obj))
  }
}

///|
let m_fragment_manager__find_fragment_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"findFragmentManager", b"(Landroid/view/View;)Landroidx/fragment/app/FragmentManager;",
  true,
)

///|
/// Recurse up the view hierarchy, looking for a FragmentManager
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#findFragmentManager(android.view.View)>
pub fn[T : @AndroidView.IsView] FragmentManager::find_fragment_manager(
  view : T,
) -> FragmentManager {
  let value = m_fragment_manager__find_fragment_manager.invoke_static_obj_obj(
    view.as_view().as_jobject(),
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
let m_fragment_manager__fragment_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"getFragmentFactory", b"()Landroidx/fragment/app/FragmentFactory;",
  false,
)

///|
/// Gets the current `FragmentFactory` used to instantiate new Fragment instances.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#getFragmentFactory()>
pub fn FragmentManager::fragment_factory(
  self : FragmentManager,
) -> FragmentFactory {
  let value = m_fragment_manager__fragment_factory.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      FragmentFactory::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => FragmentFactory::from_jobject(obj)
  }
}

///|
let m_fragment_manager__fragments : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"getFragments", b"()Ljava/util/List;",
  false,
)

///|
/// Get a list of all fragments that are currently added to the FragmentManager.
/// signature: ()Ljava/util/List<Landroidx/fragment/app/Fragment;>;
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#getFragments()>
pub fn FragmentManager::fragments(
  self : FragmentManager,
) -> @JavaUtil.List[Fragment] {
  let value = m_fragment_manager__fragments.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_fragment_manager__get_back_stack_entry_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"getBackStackEntryAt", b"(I)Landroidx/fragment/app/FragmentManager$BackStackEntry;",
  false,
)

///|
/// Return the BackStackEntry at index index in the back stack; entries start index 0 being the bottom of the stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#getBackStackEntryAt(int)>
pub fn FragmentManager::get_back_stack_entry_at(
  self : FragmentManager,
  index : Int32,
) -> FragmentManager_BackStackEntry {
  let value = m_fragment_manager__get_back_stack_entry_at.invoke_obj_i32(
    self.0,
    index,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      FragmentManager_BackStackEntry::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => FragmentManager_BackStackEntry::from_jobject(obj)
  }
}

///|
let m_fragment_manager__get_fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"getFragment", b"(Landroid/os/Bundle;Ljava/lang/String;)Landroidx/fragment/app/Fragment;",
  false,
)

///|
/// Retrieve the current Fragment instance for a reference previously placed with `#putFragment(Bundle, String, Fragment)`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#getFragment(android.os.Bundle,%20java.lang.String)>
pub fn[T : @AndroidOs.IsBundle] FragmentManager::get_fragment(
  self : FragmentManager,
  bundle : T,
  key : String,
) -> Fragment? {
  let args = m_fragment_manager__get_fragment.borrow_args(2)
  let held0 = bundle.as_bundle().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, key)
  let value = m_fragment_manager__get_fragment.invoke_obj(self.0, args)
  args.drop_locals()
  m_fragment_manager__get_fragment.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Fragment::from_jobject(obj))
  }
}

///|
let m_fragment_manager__host : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"getHost", b"()Landroidx/fragment/app/FragmentHostCallback;",
  false,
)

///|
/// signature: ()Landroidx/fragment/app/FragmentHostCallback<*>;
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#getHost()>
pub fn FragmentManager::host(
  self : FragmentManager,
) -> FragmentHostCallback[@JniRuntime.JObject] {
  let value = m_fragment_manager__host.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      FragmentHostCallback::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => FragmentHostCallback::from_jobject(obj)
  }
}

///|
let m_fragment_manager__is_destroyed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"isDestroyed", b"()Z", false,
)

///|
/// Returns true if the final `android.app.Activity#onDestroy() Activity.onDestroy()` call has been made on the FragmentManager's Activity, so this instance is now dead.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#isDestroyed()>
pub fn FragmentManager::is_destroyed(self : FragmentManager) -> Bool {
  let value = m_fragment_manager__is_destroyed.invoke_bool_0(self.0)
  value
}

///|
let m_fragment_manager__is_logging_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"isLoggingEnabled", b"(I)Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#isLoggingEnabled(int)>
pub fn FragmentManager::is_logging_enabled(level : Int32) -> Bool {
  let args = m_fragment_manager__is_logging_enabled.borrow_args(1)
  args.set_i32(0, level)
  let value = m_fragment_manager__is_logging_enabled.invoke_static_bool(args)
  m_fragment_manager__is_logging_enabled.release_args()
  value
}

///|
let m_fragment_manager__is_state_saved : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"isStateSaved", b"()Z", false,
)

///|
/// Returns `true` if the FragmentManager's state has already been saved by its host.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#isStateSaved()>
pub fn FragmentManager::is_state_saved(self : FragmentManager) -> Bool {
  let value = m_fragment_manager__is_state_saved.invoke_bool_0(self.0)
  value
}

///|
let m_fragment_manager__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#FragmentManager()>
pub fn FragmentManager::new() -> FragmentManager {
  let made = m_fragment_manager__new.invoke_new_0()
  match made {
    Some(obj) => FragmentManager::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FragmentManager::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_fragment_manager__on_container_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"onContainerAvailable", b"(Landroidx/fragment/app/FragmentContainerView;)V",
  false,
)

///|
/// Callback for when the `FragmentContainerView` becomes available in the view hierarchy and the fragment manager can add the fragment view to its hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#onContainerAvailable(androidx.fragment.app.FragmentContainerView)>
pub fn[T : IsFragmentContainerView] FragmentManager::on_container_available(
  self : FragmentManager,
  container : T,
) -> Unit {
  m_fragment_manager__on_container_available.invoke_void_obj(
    self.0,
    container.as_fragment_container_view().as_jobject(),
  )
}

///|
let m_fragment_manager__open_transaction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"openTransaction", b"()Landroidx/fragment/app/FragmentTransaction;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#openTransaction()>
pub fn FragmentManager::open_transaction(
  self : FragmentManager,
) -> FragmentTransaction {
  let value = m_fragment_manager__open_transaction.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      FragmentTransaction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => FragmentTransaction::from_jobject(obj)
  }
}

///|
let m_fragment_manager__pop_back_stack : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"popBackStack", b"()V", false,
)

///|
/// Pop the top state off the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#popBackStack()>
pub fn FragmentManager::pop_back_stack(self : FragmentManager) -> Unit {
  m_fragment_manager__pop_back_stack.invoke_void_0(self.0)
}

///|
let m_fragment_manager__pop_back_stack_immediate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"popBackStackImmediate", b"()Z", false,
)

///|
/// Like `#popBackStack()`, but performs the operation immediately inside of the call.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#popBackStackImmediate()>
pub fn FragmentManager::pop_back_stack_immediate(
  self : FragmentManager,
) -> Bool {
  let value = m_fragment_manager__pop_back_stack_immediate.invoke_bool_0(self.0)
  value
}

///|
let m_fragment_manager__pop_back_stack_immediate_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"popBackStackImmediate", b"(II)Z", false,
)

///|
/// Like `#popBackStack(int, int)`, but performs the operation immediately inside of the call.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#popBackStackImmediate(int,%20int)>
pub fn FragmentManager::pop_back_stack_immediate_int_int(
  self : FragmentManager,
  id : Int32,
  flags : Int32,
) -> Bool {
  let args = m_fragment_manager__pop_back_stack_immediate_int_int.borrow_args(2)
  args.set_i32(0, id)
  args.set_i32(1, flags)
  let value = m_fragment_manager__pop_back_stack_immediate_int_int.invoke_bool(
    self.0,
    args,
  )
  m_fragment_manager__pop_back_stack_immediate_int_int.release_args()
  value
}

///|
let m_fragment_manager__pop_back_stack_immediate_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"popBackStackImmediate", b"(Ljava/lang/String;I)Z",
  false,
)

///|
/// Like `#popBackStack(String, int)`, but performs the operation immediately inside of the call.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#popBackStackImmediate(java.lang.String,%20int)>
pub fn FragmentManager::pop_back_stack_immediate_string_int(
  self : FragmentManager,
  name : String?,
  flags : Int32,
) -> Bool {
  let args = m_fragment_manager__pop_back_stack_immediate_string_int.borrow_args(
    2,
  )
  args.set_string_opt(0, name)
  args.set_i32(1, flags)
  let value = m_fragment_manager__pop_back_stack_immediate_string_int.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_fragment_manager__pop_back_stack_immediate_string_int.release_args()
  value
}

///|
let m_fragment_manager__pop_back_stack_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"popBackStack", b"(II)V", false,
)

///|
/// Pop all back stack states up to the one with the given identifier.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#popBackStack(int,%20int)>
pub fn FragmentManager::pop_back_stack_int_int(
  self : FragmentManager,
  id : Int32,
  flags : Int32,
) -> Unit {
  m_fragment_manager__pop_back_stack_int_int.invoke_void_i32_i32(
    self.0,
    id,
    flags,
  )
}

///|
let m_fragment_manager__pop_back_stack_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"popBackStack", b"(Ljava/lang/String;I)V",
  false,
)

///|
/// Pop the last fragment transition from the manager's fragment back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#popBackStack(java.lang.String,%20int)>
pub fn FragmentManager::pop_back_stack_string_int(
  self : FragmentManager,
  name : String?,
  flags : Int32,
) -> Unit {
  let args = m_fragment_manager__pop_back_stack_string_int.borrow_args(2)
  args.set_string_opt(0, name)
  args.set_i32(1, flags)
  m_fragment_manager__pop_back_stack_string_int.invoke_void(self.0, args)
  args.drop_locals()
  m_fragment_manager__pop_back_stack_string_int.release_args()
}

///|
let m_fragment_manager__primary_navigation_fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"getPrimaryNavigationFragment", b"()Landroidx/fragment/app/Fragment;",
  false,
)

///|
/// Return the currently active primary navigation fragment for this FragmentManager.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#getPrimaryNavigationFragment()>
pub fn FragmentManager::primary_navigation_fragment(
  self : FragmentManager,
) -> Fragment? {
  let value = m_fragment_manager__primary_navigation_fragment.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(Fragment::from_jobject(obj))
  }
}

///|
let m_fragment_manager__put_fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"putFragment", b"(Landroid/os/Bundle;Ljava/lang/String;Landroidx/fragment/app/Fragment;)V",
  false,
)

///|
/// Put a reference to a fragment in a Bundle.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#putFragment(android.os.Bundle,%20java.lang.String,%20androidx.fragment.app.Fragment)>
pub fn[T0 : @AndroidOs.IsBundle, T2 : IsFragment] FragmentManager::put_fragment(
  self : FragmentManager,
  bundle : T0,
  key : String,
  fragment : T2,
) -> Unit {
  let args = m_fragment_manager__put_fragment.borrow_args(3)
  let held0 = bundle.as_bundle().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, key)
  let held2 = fragment.as_fragment().as_jobject()
  args.set_obj(2, held2)
  m_fragment_manager__put_fragment.invoke_void(self.0, args)
  args.drop_locals()
  m_fragment_manager__put_fragment.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_fragment_manager__register_fragment_lifecycle_callbacks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"registerFragmentLifecycleCallbacks",
  b"(Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;Z)V", false,
)

///|
/// Registers a `FragmentLifecycleCallbacks` to listen to fragment lifecycle events happening in this FragmentManager.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#registerFragmentLifecycleCallbacks(androidx.fragment.app.FragmentManager.FragmentLifecycleCallbacks,%20boolean)>
pub fn[T : IsFragmentManager_FragmentLifecycleCallbacks] FragmentManager::register_fragment_lifecycle_callbacks(
  self : FragmentManager,
  cb : T,
  recursive : Bool,
) -> Unit {
  let args = m_fragment_manager__register_fragment_lifecycle_callbacks.borrow_args(
    2,
  )
  let held0 = cb.as_fragment_manager_fragment_lifecycle_callbacks().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, recursive)
  m_fragment_manager__register_fragment_lifecycle_callbacks.invoke_void(
    self.0,
    args,
  )
  m_fragment_manager__register_fragment_lifecycle_callbacks.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_fragment_manager__remove_fragment_on_attach_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"removeFragmentOnAttachListener", b"(Landroidx/fragment/app/FragmentOnAttachListener;)V",
  false,
)

///|
/// Remove a `FragmentOnAttachListener` that was previously added via `#addFragmentOnAttachListener(FragmentOnAttachListener)`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#removeFragmentOnAttachListener(androidx.fragment.app.FragmentOnAttachListener)>
pub fn[T : IsFragmentOnAttachListener] FragmentManager::remove_fragment_on_attach_listener(
  self : FragmentManager,
  listener : T,
) -> Unit {
  m_fragment_manager__remove_fragment_on_attach_listener.invoke_void_obj(
    self.0,
    listener.as_fragment_on_attach_listener().as_jobject(),
  )
}

///|
let m_fragment_manager__remove_on_back_stack_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"removeOnBackStackChangedListener",
  b"(Landroidx/fragment/app/FragmentManager$OnBackStackChangedListener;)V", false,
)

///|
/// Remove a listener that was previously added with `#addOnBackStackChangedListener(OnBackStackChangedListener)`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#removeOnBackStackChangedListener(androidx.fragment.app.FragmentManager.OnBackStackChangedListener)>
pub fn[T : IsFragmentManager_OnBackStackChangedListener] FragmentManager::remove_on_back_stack_changed_listener(
  self : FragmentManager,
  listener : T,
) -> Unit {
  m_fragment_manager__remove_on_back_stack_changed_listener.invoke_void_obj(
    self.0,
    listener.as_fragment_manager_on_back_stack_changed_listener().as_jobject(),
  )
}

///|
let m_fragment_manager__restore_back_stack : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"restoreBackStack", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Restores the back stack previously saved via `#saveBackStack(String)`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#restoreBackStack(java.lang.String)>
pub fn FragmentManager::restore_back_stack(
  self : FragmentManager,
  name : String,
) -> Unit {
  let args = m_fragment_manager__restore_back_stack.borrow_args(1)
  args.set_string(0, name)
  m_fragment_manager__restore_back_stack.invoke_void(self.0, args)
  args.drop_locals()
  m_fragment_manager__restore_back_stack.release_args()
}

///|
let m_fragment_manager__save_back_stack : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"saveBackStack", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Save the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#saveBackStack(java.lang.String)>
pub fn FragmentManager::save_back_stack(
  self : FragmentManager,
  name : String,
) -> Unit {
  let args = m_fragment_manager__save_back_stack.borrow_args(1)
  args.set_string(0, name)
  m_fragment_manager__save_back_stack.invoke_void(self.0, args)
  args.drop_locals()
  m_fragment_manager__save_back_stack.release_args()
}

///|
let m_fragment_manager__save_fragment_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"saveFragmentInstanceState", b"(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/Fragment$SavedState;",
  false,
)

///|
/// Save the current instance state of the given Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#saveFragmentInstanceState(androidx.fragment.app.Fragment)>
pub fn[T : IsFragment] FragmentManager::save_fragment_instance_state(
  self : FragmentManager,
  fragment : T,
) -> Fragment_SavedState? {
  let value = m_fragment_manager__save_fragment_instance_state.invoke_obj_obj(
    self.0,
    fragment.as_fragment().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Fragment_SavedState::from_jobject(obj))
  }
}

///|
let m_fragment_manager__set_fragment_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"setFragmentFactory", b"(Landroidx/fragment/app/FragmentFactory;)V",
  false,
)

///|
/// Set a `FragmentFactory` for this FragmentManager that will be used to create new Fragment instances from this point onward.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#setFragmentFactory(androidx.fragment.app.FragmentFactory)>
pub fn[T : IsFragmentFactory] FragmentManager::set_fragment_factory(
  self : FragmentManager,
  fragment_factory : T,
) -> Unit {
  m_fragment_manager__set_fragment_factory.invoke_void_obj(
    self.0,
    fragment_factory.as_fragment_factory().as_jobject(),
  )
}

///|
let m_fragment_manager__set_fragment_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"setFragmentResult", b"(Ljava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#setFragmentResult(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] FragmentManager::set_fragment_result(
  self : FragmentManager,
  request_key : String,
  result : T,
) -> Unit {
  let args = m_fragment_manager__set_fragment_result.borrow_args(2)
  args.set_string(0, request_key)
  let held1 = result.as_bundle().as_jobject()
  args.set_obj(1, held1)
  m_fragment_manager__set_fragment_result.invoke_void(self.0, args)
  args.drop_locals()
  m_fragment_manager__set_fragment_result.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_fragment_manager__set_fragment_result_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"setFragmentResultListener", b"(Ljava/lang/String;Landroidx/lifecycle/LifecycleOwner;Landroidx/fragment/app/FragmentResultListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#setFragmentResultListener(java.lang.String,%20androidx.lifecycle.LifecycleOwner,%20androidx.fragment.app.FragmentResultListener)>
pub fn[T1 : @AndroidxLifecycle.IsLifecycleOwner, T2 : IsFragmentResultListener] FragmentManager::set_fragment_result_listener(
  self : FragmentManager,
  request_key : String,
  lifecycle_owner : T1,
  listener : T2,
) -> Unit {
  let args = m_fragment_manager__set_fragment_result_listener.borrow_args(3)
  args.set_string(0, request_key)
  let held1 = lifecycle_owner.as_lifecycle_owner().as_jobject()
  args.set_obj(1, held1)
  let held2 = listener.as_fragment_result_listener().as_jobject()
  args.set_obj(2, held2)
  m_fragment_manager__set_fragment_result_listener.invoke_void(self.0, args)
  args.drop_locals()
  m_fragment_manager__set_fragment_result_listener.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_fragment_manager__set_strict_mode_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"setStrictModePolicy", b"(Landroidx/fragment/app/strictmode/FragmentStrictMode$Policy;)V",
  false,
)

///|
/// Sets the policy for what actions should be detected, as well as the penalty if such actions occur.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#setStrictModePolicy(androidx.fragment.app.strictmode.FragmentStrictMode.Policy)>
pub fn[T : @AndroidxFragmentAppStrictmode.IsFragmentStrictMode_Policy] FragmentManager::set_strict_mode_policy(
  self : FragmentManager,
  policy : T?,
) -> Unit {
  let held0 = match policy {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fragment_strict_mode_policy().as_jobject()
  }
  m_fragment_manager__set_strict_mode_policy.invoke_void_obj(self.0, held0)
}

///|
let m_fragment_manager__strict_mode_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"getStrictModePolicy", b"()Landroidx/fragment/app/strictmode/FragmentStrictMode$Policy;",
  false,
)

///|
/// Returns the current policy for this FragmentManager.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#getStrictModePolicy()>
pub fn FragmentManager::strict_mode_policy(
  self : FragmentManager,
) -> @AndroidxFragmentAppStrictmode.FragmentStrictMode_Policy? {
  let value = m_fragment_manager__strict_mode_policy.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(
        @AndroidxFragmentAppStrictmode.FragmentStrictMode_Policy::from_jobject(
          obj,
        ),
      )
  }
}

///|
let m_fragment_manager__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#toString()>
pub fn FragmentManager::to_string_(self : FragmentManager) -> String {
  let value = m_fragment_manager__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_fragment_manager__unregister_fragment_lifecycle_callbacks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager", b"unregisterFragmentLifecycleCallbacks",
  b"(Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;)V", false,
)

///|
/// Unregisters a previously registered `FragmentLifecycleCallbacks`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager#unregisterFragmentLifecycleCallbacks(androidx.fragment.app.FragmentManager.FragmentLifecycleCallbacks)>
pub fn[T : IsFragmentManager_FragmentLifecycleCallbacks] FragmentManager::unregister_fragment_lifecycle_callbacks(
  self : FragmentManager,
  cb : T,
) -> Unit {
  m_fragment_manager__unregister_fragment_lifecycle_callbacks.invoke_void_obj(
    self.0,
    cb.as_fragment_manager_fragment_lifecycle_callbacks().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] FragmentManager::cast(
  obj : T,
) -> FragmentManager? {
  @JniRuntime.cast(obj.as_jobject())
}
