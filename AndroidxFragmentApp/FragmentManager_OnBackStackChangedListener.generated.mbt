///|
/// Interface to watch for changes to the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager.OnBackStackChangedListener>
/// java: androidx.fragment.app.FragmentManager$OnBackStackChangedListener
pub struct FragmentManager_OnBackStackChangedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FragmentManager_OnBackStackChangedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FragmentManager_OnBackStackChangedListener with fn from_jobject(
  obj,
) {
  FragmentManager_OnBackStackChangedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for FragmentManager_OnBackStackChangedListener with fn static_class_name() {
  Some(b"androidx/fragment/app/FragmentManager$OnBackStackChangedListener")
}

///|
pub impl Eq for FragmentManager_OnBackStackChangedListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for FragmentManager_OnBackStackChangedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FragmentManager_OnBackStackChangedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FragmentManager_OnBackStackChangedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FragmentManager_OnBackStackChangedListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend FragmentManager_OnBackStackChangedListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend FragmentManager_OnBackStackChangedListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for FragmentManager_OnBackStackChangedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "FragmentManager_OnBackStackChangedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FragmentManager_OnBackStackChangedListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsFragmentManager_OnBackStackChangedListener {
  fn as_fragment_manager_on_back_stack_changed_listener(Self) -> FragmentManager_OnBackStackChangedListener
}

///|
pub impl IsFragmentManager_OnBackStackChangedListener for FragmentManager_OnBackStackChangedListener with fn as_fragment_manager_on_back_stack_changed_listener(
  self,
) {
  self
}

///|
pub extend FragmentManager_OnBackStackChangedListener with IsFragmentManager_OnBackStackChangedListener::{
  as_fragment_manager_on_back_stack_changed_listener,
}

///|
pub impl @JavaLang.IsObject for FragmentManager_OnBackStackChangedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FragmentManager_OnBackStackChangedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_fragment_manager_on_back_stack_changed_listener__on_back_stack_change_cancelled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager$OnBackStackChangedListener", b"onBackStackChangeCancelled",
  b"()V", false,
)

///|
/// Called whenever a predictive back gesture is cancelled.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager.OnBackStackChangedListener#onBackStackChangeCancelled()>
pub fn FragmentManager_OnBackStackChangedListener::on_back_stack_change_cancelled(
  self : FragmentManager_OnBackStackChangedListener,
) -> Unit {
  m_fragment_manager_on_back_stack_changed_listener__on_back_stack_change_cancelled.invoke_void_0(
    self.0,
  )
}

///|
let m_fragment_manager_on_back_stack_changed_listener__on_back_stack_change_committed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager$OnBackStackChangedListener", b"onBackStackChangeCommitted",
  b"(Landroidx/fragment/app/Fragment;Z)V", false,
)

///|
/// Called whenever the contents of a back stack change is committed.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager.OnBackStackChangedListener#onBackStackChangeCommitted(androidx.fragment.app.Fragment,%20boolean)>
pub fn[T : IsFragment] FragmentManager_OnBackStackChangedListener::on_back_stack_change_committed(
  self : FragmentManager_OnBackStackChangedListener,
  fragment : T,
  pop : Bool,
) -> Unit {
  let args = m_fragment_manager_on_back_stack_changed_listener__on_back_stack_change_committed.borrow_args(
    2,
  )
  let held0 = fragment.as_fragment().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, pop)
  m_fragment_manager_on_back_stack_changed_listener__on_back_stack_change_committed.invoke_void(
    self.0,
    args,
  )
  m_fragment_manager_on_back_stack_changed_listener__on_back_stack_change_committed.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_fragment_manager_on_back_stack_changed_listener__on_back_stack_change_progressed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager$OnBackStackChangedListener", b"onBackStackChangeProgressed",
  b"(Landroidx/activity/BackEventCompat;)V", false,
)

///|
/// Called whenever a predictive back gesture is changing the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager.OnBackStackChangedListener#onBackStackChangeProgressed(androidx.activity.BackEventCompat)>
pub fn[T : @AndroidxActivity.IsBackEventCompat] FragmentManager_OnBackStackChangedListener::on_back_stack_change_progressed(
  self : FragmentManager_OnBackStackChangedListener,
  back_event_compat : T,
) -> Unit {
  m_fragment_manager_on_back_stack_changed_listener__on_back_stack_change_progressed.invoke_void_obj(
    self.0,
    back_event_compat.as_back_event_compat().as_jobject(),
  )
}

///|
let m_fragment_manager_on_back_stack_changed_listener__on_back_stack_change_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager$OnBackStackChangedListener", b"onBackStackChangeStarted",
  b"(Landroidx/fragment/app/Fragment;Z)V", false,
)

///|
/// Called whenever the contents of the back stack are starting to be changed, before any fragment actually changes its lifecycle state.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager.OnBackStackChangedListener#onBackStackChangeStarted(androidx.fragment.app.Fragment,%20boolean)>
pub fn[T : IsFragment] FragmentManager_OnBackStackChangedListener::on_back_stack_change_started(
  self : FragmentManager_OnBackStackChangedListener,
  fragment : T,
  pop : Bool,
) -> Unit {
  let args = m_fragment_manager_on_back_stack_changed_listener__on_back_stack_change_started.borrow_args(
    2,
  )
  let held0 = fragment.as_fragment().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, pop)
  m_fragment_manager_on_back_stack_changed_listener__on_back_stack_change_started.invoke_void(
    self.0,
    args,
  )
  m_fragment_manager_on_back_stack_changed_listener__on_back_stack_change_started.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_fragment_manager_on_back_stack_changed_listener__on_back_stack_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager$OnBackStackChangedListener", b"onBackStackChanged",
  b"()V", false,
)

///|
/// Called whenever the contents of the back stack change, after the fragment manager has moved all of the fragments to their final state.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager.OnBackStackChangedListener#onBackStackChanged()>
pub fn FragmentManager_OnBackStackChangedListener::on_back_stack_changed(
  self : FragmentManager_OnBackStackChangedListener,
) -> Unit {
  m_fragment_manager_on_back_stack_changed_listener__on_back_stack_changed.invoke_void_0(
    self.0,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] FragmentManager_OnBackStackChangedListener::cast(
  obj : T,
) -> FragmentManager_OnBackStackChangedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.fragment.app.FragmentManager$OnBackStackChangedListener.onBackStackChanged`.
pub fn FragmentManager_OnBackStackChangedListener::implement(
  on_back_stack_changed : () -> Unit raise?,
) -> FragmentManager_OnBackStackChangedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/fragment/app/FragmentManager$OnBackStackChangedListener"],
    (__sig, _args) => {
      if __sig == "onBackStackChanged()V" {
        on_back_stack_changed()
        None
      } else {
        None
      }
    },
  )
  FragmentManager_OnBackStackChangedListener::from_jobject(__proxy)
}
