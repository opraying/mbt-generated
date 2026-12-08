///|
/// Interface for interacting with `Fragment` objects inside of an `Activity` Developer Guides
/// Docs: <https://developer.android.com/reference/android/app/FragmentManager>
/// java: android.app.FragmentManager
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
  Some(b"android/app/FragmentManager")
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
pub impl @JavaLang.IsObject for FragmentManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FragmentManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/app/FragmentManager#POP_BACK_STACK_INCLUSIVE>
pub const FragmentManager_POP_BACK_STACK_INCLUSIVE : Int32 = 1

///|
let m_fragment_manager__add_on_back_stack_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentManager", b"addOnBackStackChangedListener", b"(Landroid/app/FragmentManager$OnBackStackChangedListener;)V",
  false,
)

///|
/// Add a new listener for changes to the fragment back stack.
/// Docs: <https://developer.android.com/reference/android/app/FragmentManager#addOnBackStackChangedListener(android.app.FragmentManager.OnBackStackChangedListener)>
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
  b"android/app/FragmentManager", b"getBackStackEntryCount", b"()I", false,
)

///|
/// Return the number of entries currently in the back stack.
/// Docs: <https://developer.android.com/reference/android/app/FragmentManager#getBackStackEntryCount()>
pub fn FragmentManager::back_stack_entry_count(self : FragmentManager) -> Int32 {
  let value = m_fragment_manager__back_stack_entry_count.invoke_i32_0(self.0)
  value
}

///|
let m_fragment_manager__begin_transaction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentManager", b"beginTransaction", b"()Landroid/app/FragmentTransaction;",
  false,
)

///|
/// Start a series of edit operations on the Fragments associated with this FragmentManager.
/// Docs: <https://developer.android.com/reference/android/app/FragmentManager#beginTransaction()>
pub fn FragmentManager::begin_transaction(
  self : FragmentManager,
) -> FragmentTransaction? {
  let value = m_fragment_manager__begin_transaction.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(FragmentTransaction::from_jobject(obj))
  }
}

///|
let m_fragment_manager__dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentManager", b"dump", b"(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V",
  false,
)

///|
/// Print the FragmentManager's state into the given stream.
/// Docs: <https://developer.android.com/reference/android/app/FragmentManager#dump(java.lang.String,%20java.io.FileDescriptor,%20java.io.PrintWriter,%20java.lang.String[])>
pub fn[T1 : @JavaIo.IsFileDescriptor, T2 : @JavaIo.IsPrintWriter] FragmentManager::dump(
  self : FragmentManager,
  prefix : String,
  fd : T1,
  writer : T2,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  let args = m_fragment_manager__dump.borrow_args(4)
  args.set_string(0, prefix)
  let held1 = fd.as_file_descriptor().as_jobject()
  args.set_obj(1, held1)
  let held2 = writer.as_print_writer().as_jobject()
  args.set_obj(2, held2)
  let held3 = args_.as_jobject()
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
  b"android/app/FragmentManager", b"enableDebugLogging", b"(Z)V", true,
)

///|
/// Control whether the framework's internal fragment manager debugging logs are turned on.
/// Docs: <https://developer.android.com/reference/android/app/FragmentManager#enableDebugLogging(boolean)>
pub fn FragmentManager::enable_debug_logging(enabled : Bool) -> Unit {
  let args = m_fragment_manager__enable_debug_logging.borrow_args(1)
  args.set_bool(0, enabled)
  m_fragment_manager__enable_debug_logging.invoke_static_void(args)
  m_fragment_manager__enable_debug_logging.release_args()
}

///|
let m_fragment_manager__execute_pending_transactions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentManager", b"executePendingTransactions", b"()Z", false,
)

///|
/// After a `FragmentTransaction` is committed with `FragmentTransaction#commit FragmentTransaction.commit()`, it is scheduled to be executed asynchronously on the process's main thread.
/// Docs: <https://developer.android.com/reference/android/app/FragmentManager#executePendingTransactions()>
pub fn FragmentManager::execute_pending_transactions(
  self : FragmentManager,
) -> Bool {
  let value = m_fragment_manager__execute_pending_transactions.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_fragment_manager__find_fragment_by_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentManager", b"findFragmentById", b"(I)Landroid/app/Fragment;",
  false,
)

///|
/// Finds a fragment that was identified by the given id either when inflated from XML or as the container ID when added in a transaction.
/// Docs: <https://developer.android.com/reference/android/app/FragmentManager#findFragmentById(int)>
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
  b"android/app/FragmentManager", b"findFragmentByTag", b"(Ljava/lang/String;)Landroid/app/Fragment;",
  false,
)

///|
/// Finds a fragment that was identified by the given tag either when inflated from XML or as supplied when added in a transaction.
/// Docs: <https://developer.android.com/reference/android/app/FragmentManager#findFragmentByTag(java.lang.String)>
pub fn FragmentManager::find_fragment_by_tag(
  self : FragmentManager,
  tag : String,
) -> Fragment? {
  let args = m_fragment_manager__find_fragment_by_tag.borrow_args(1)
  args.set_string(0, tag)
  let value = m_fragment_manager__find_fragment_by_tag.invoke_obj(self.0, args)
  args.drop_locals()
  m_fragment_manager__find_fragment_by_tag.release_args()
  match value {
    None => None
    Some(obj) => Some(Fragment::from_jobject(obj))
  }
}

///|
let m_fragment_manager__fragments : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentManager", b"getFragments", b"()Ljava/util/List;", false,
)

///|
/// Get a list of all fragments that are currently added to the FragmentManager.
/// signature: ()Ljava/util/List<Landroid/app/Fragment;>;
/// Docs: <https://developer.android.com/reference/android/app/FragmentManager#getFragments()>
pub fn FragmentManager::fragments(
  self : FragmentManager,
) -> @JavaUtil.List[Fragment]? {
  let value = m_fragment_manager__fragments.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_fragment_manager__get_back_stack_entry_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentManager", b"getBackStackEntryAt", b"(I)Landroid/app/FragmentManager$BackStackEntry;",
  false,
)

///|
/// Return the BackStackEntry at index index in the back stack; where the item on the bottom of the stack has index 0.
/// Docs: <https://developer.android.com/reference/android/app/FragmentManager#getBackStackEntryAt(int)>
pub fn FragmentManager::get_back_stack_entry_at(
  self : FragmentManager,
  index : Int32,
) -> FragmentManager_BackStackEntry? {
  let value = m_fragment_manager__get_back_stack_entry_at.invoke_obj_i32(
    self.0,
    index,
  )
  match value {
    None => None
    Some(obj) => Some(FragmentManager_BackStackEntry::from_jobject(obj))
  }
}

///|
let m_fragment_manager__get_fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentManager", b"getFragment", b"(Landroid/os/Bundle;Ljava/lang/String;)Landroid/app/Fragment;",
  false,
)

///|
/// Retrieve the current Fragment instance for a reference previously placed with `#putFragment(Bundle, String, Fragment)`.
/// Docs: <https://developer.android.com/reference/android/app/FragmentManager#getFragment(android.os.Bundle,%20java.lang.String)>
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
let m_fragment_manager__invalidate_options_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentManager", b"invalidateOptionsMenu", b"()V", false,
)

///|
/// Invalidate the attached activity's options menu as necessary.
/// Docs: <https://developer.android.com/reference/android/app/FragmentManager#invalidateOptionsMenu()>
pub fn FragmentManager::invalidate_options_menu(self : FragmentManager) -> Unit {
  m_fragment_manager__invalidate_options_menu.invoke_void_0(self.0)
}

///|
let m_fragment_manager__is_destroyed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentManager", b"isDestroyed", b"()Z", false,
)

///|
/// Returns true if the final `Activity#onDestroy() Activity.onDestroy()` call has been made on the FragmentManager's Activity, so this instance is now dead.
/// Docs: <https://developer.android.com/reference/android/app/FragmentManager#isDestroyed()>
pub fn FragmentManager::is_destroyed(self : FragmentManager) -> Bool {
  let value = m_fragment_manager__is_destroyed.invoke_bool_0(self.0)
  value
}

///|
let m_fragment_manager__is_state_saved : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentManager", b"isStateSaved", b"()Z", false,
)

///|
/// Returns `true` if the FragmentManager's state has already been saved by its host.
/// Docs: <https://developer.android.com/reference/android/app/FragmentManager#isStateSaved()>
pub fn FragmentManager::is_state_saved(self : FragmentManager) -> Bool {
  let value = m_fragment_manager__is_state_saved.invoke_bool_0(self.0)
  value
}

///|
let m_fragment_manager__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentManager", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/FragmentManager#FragmentManager()>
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
let m_fragment_manager__pop_back_stack : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentManager", b"popBackStack", b"()V", false,
)

///|
/// Pop the top state off the back stack.
/// Docs: <https://developer.android.com/reference/android/app/FragmentManager#popBackStack()>
pub fn FragmentManager::pop_back_stack(self : FragmentManager) -> Unit {
  m_fragment_manager__pop_back_stack.invoke_void_0(self.0)
}

///|
let m_fragment_manager__pop_back_stack_immediate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentManager", b"popBackStackImmediate", b"()Z", false,
)

///|
/// Like `#popBackStack()`, but performs the operation immediately inside of the call.
/// Docs: <https://developer.android.com/reference/android/app/FragmentManager#popBackStackImmediate()>
pub fn FragmentManager::pop_back_stack_immediate(
  self : FragmentManager,
) -> Bool {
  let value = m_fragment_manager__pop_back_stack_immediate.invoke_bool_0(self.0)
  value
}

///|
let m_fragment_manager__pop_back_stack_immediate_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentManager", b"popBackStackImmediate", b"(II)Z", false,
)

///|
/// Like `#popBackStack(int, int)`, but performs the operation immediately inside of the call.
/// Docs: <https://developer.android.com/reference/android/app/FragmentManager#popBackStackImmediate(int,%20int)>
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
  b"android/app/FragmentManager", b"popBackStackImmediate", b"(Ljava/lang/String;I)Z",
  false,
)

///|
/// Like `#popBackStack(String, int)`, but performs the operation immediately inside of the call.
/// Docs: <https://developer.android.com/reference/android/app/FragmentManager#popBackStackImmediate(java.lang.String,%20int)>
pub fn FragmentManager::pop_back_stack_immediate_string_int(
  self : FragmentManager,
  name : String,
  flags : Int32,
) -> Bool {
  let args = m_fragment_manager__pop_back_stack_immediate_string_int.borrow_args(
    2,
  )
  args.set_string(0, name)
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
  b"android/app/FragmentManager", b"popBackStack", b"(II)V", false,
)

///|
/// Pop all back stack states up to the one with the given identifier.
/// Docs: <https://developer.android.com/reference/android/app/FragmentManager#popBackStack(int,%20int)>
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
  b"android/app/FragmentManager", b"popBackStack", b"(Ljava/lang/String;I)V", false,
)

///|
/// Pop the last fragment transition from the manager's fragment back stack.
/// Docs: <https://developer.android.com/reference/android/app/FragmentManager#popBackStack(java.lang.String,%20int)>
pub fn FragmentManager::pop_back_stack_string_int(
  self : FragmentManager,
  name : String,
  flags : Int32,
) -> Unit {
  let args = m_fragment_manager__pop_back_stack_string_int.borrow_args(2)
  args.set_string(0, name)
  args.set_i32(1, flags)
  m_fragment_manager__pop_back_stack_string_int.invoke_void(self.0, args)
  args.drop_locals()
  m_fragment_manager__pop_back_stack_string_int.release_args()
}

///|
let m_fragment_manager__primary_navigation_fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentManager", b"getPrimaryNavigationFragment", b"()Landroid/app/Fragment;",
  false,
)

///|
/// Return the currently active primary navigation fragment for this FragmentManager.
/// Docs: <https://developer.android.com/reference/android/app/FragmentManager#getPrimaryNavigationFragment()>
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
  b"android/app/FragmentManager", b"putFragment", b"(Landroid/os/Bundle;Ljava/lang/String;Landroid/app/Fragment;)V",
  false,
)

///|
/// Put a reference to a fragment in a Bundle.
/// Docs: <https://developer.android.com/reference/android/app/FragmentManager#putFragment(android.os.Bundle,%20java.lang.String,%20android.app.Fragment)>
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
  b"android/app/FragmentManager", b"registerFragmentLifecycleCallbacks", b"(Landroid/app/FragmentManager$FragmentLifecycleCallbacks;Z)V",
  false,
)

///|
/// Registers a `FragmentLifecycleCallbacks` to listen to fragment lifecycle events happening in this FragmentManager.
/// Docs: <https://developer.android.com/reference/android/app/FragmentManager#registerFragmentLifecycleCallbacks(android.app.FragmentManager.FragmentLifecycleCallbacks,%20boolean)>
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
let m_fragment_manager__remove_on_back_stack_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentManager", b"removeOnBackStackChangedListener", b"(Landroid/app/FragmentManager$OnBackStackChangedListener;)V",
  false,
)

///|
/// Remove a listener that was previously added with `#addOnBackStackChangedListener(OnBackStackChangedListener)`.
/// Docs: <https://developer.android.com/reference/android/app/FragmentManager#removeOnBackStackChangedListener(android.app.FragmentManager.OnBackStackChangedListener)>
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
let m_fragment_manager__save_fragment_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentManager", b"saveFragmentInstanceState", b"(Landroid/app/Fragment;)Landroid/app/Fragment$SavedState;",
  false,
)

///|
/// Save the current instance state of the given Fragment.
/// Docs: <https://developer.android.com/reference/android/app/FragmentManager#saveFragmentInstanceState(android.app.Fragment)>
pub fn[T : IsFragment] FragmentManager::save_fragment_instance_state(
  self : FragmentManager,
  f : T,
) -> Fragment_SavedState? {
  let value = m_fragment_manager__save_fragment_instance_state.invoke_obj_obj(
    self.0,
    f.as_fragment().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Fragment_SavedState::from_jobject(obj))
  }
}

///|
let m_fragment_manager__unregister_fragment_lifecycle_callbacks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentManager", b"unregisterFragmentLifecycleCallbacks", b"(Landroid/app/FragmentManager$FragmentLifecycleCallbacks;)V",
  false,
)

///|
/// Unregisters a previously registered `FragmentLifecycleCallbacks`.
/// Docs: <https://developer.android.com/reference/android/app/FragmentManager#unregisterFragmentLifecycleCallbacks(android.app.FragmentManager.FragmentLifecycleCallbacks)>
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
