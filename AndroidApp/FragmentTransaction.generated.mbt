///|
/// API for performing a set of Fragment operations.
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction>
/// java: android.app.FragmentTransaction
pub struct FragmentTransaction(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FragmentTransaction with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FragmentTransaction with fn from_jobject(
  obj,
) {
  FragmentTransaction(obj)
}

///|
pub impl @JniRuntime.JavaObject for FragmentTransaction with fn static_class_name() {
  Some(b"android/app/FragmentTransaction")
}

///|
pub impl Eq for FragmentTransaction with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FragmentTransaction with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FragmentTransaction with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FragmentTransaction with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FragmentTransaction with Eq::{equal, not_equal}

///|
pub extend FragmentTransaction with Hash::{hash_combine, hash}

///|
pub extend FragmentTransaction with Show::{output, to_string}

///|
pub impl @debug.Debug for FragmentTransaction with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FragmentTransaction",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FragmentTransaction with @debug.Debug::{to_repr}

///|
pub(open) trait IsFragmentTransaction {
  fn as_fragment_transaction(Self) -> FragmentTransaction
}

///|
pub impl IsFragmentTransaction for FragmentTransaction with fn as_fragment_transaction(
  self,
) {
  self
}

///|
pub extend FragmentTransaction with IsFragmentTransaction::{
  as_fragment_transaction,
}

///|
pub impl @JavaLang.IsObject for FragmentTransaction with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FragmentTransaction with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#TRANSIT_ENTER_MASK>
pub const FragmentTransaction_TRANSIT_ENTER_MASK : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#TRANSIT_EXIT_MASK>
pub const FragmentTransaction_TRANSIT_EXIT_MASK : Int32 = 8192

///|
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#TRANSIT_FRAGMENT_CLOSE>
pub const FragmentTransaction_TRANSIT_FRAGMENT_CLOSE : Int32 = 8194

///|
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#TRANSIT_FRAGMENT_FADE>
pub const FragmentTransaction_TRANSIT_FRAGMENT_FADE : Int32 = 4099

///|
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#TRANSIT_FRAGMENT_OPEN>
pub const FragmentTransaction_TRANSIT_FRAGMENT_OPEN : Int32 = 4097

///|
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#TRANSIT_NONE>
pub const FragmentTransaction_TRANSIT_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#TRANSIT_UNSET>
pub const FragmentTransaction_TRANSIT_UNSET : Int32 = -1

///|
let m_fragment_transaction__add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentTransaction", b"add", b"(Landroid/app/Fragment;Ljava/lang/String;)Landroid/app/FragmentTransaction;",
  false,
)

///|
/// Calls `#add(int, Fragment, String)` with a 0 containerViewId.
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#add(android.app.Fragment,%20java.lang.String)>
pub fn[T : IsFragment] FragmentTransaction::add(
  self : FragmentTransaction,
  fragment : T,
  tag : String,
) -> FragmentTransaction? {
  let args = m_fragment_transaction__add.borrow_args(2)
  let held0 = fragment.as_fragment().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, tag)
  let value = m_fragment_transaction__add.invoke_obj(self.0, args)
  args.drop_locals()
  m_fragment_transaction__add.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(FragmentTransaction::from_jobject(obj))
  }
}

///|
let m_fragment_transaction__add_int_fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentTransaction", b"add", b"(ILandroid/app/Fragment;)Landroid/app/FragmentTransaction;",
  false,
)

///|
/// Calls `#add(int, Fragment, String)` with a null tag.
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#add(int,%20android.app.Fragment)>
pub fn[T : IsFragment] FragmentTransaction::add_int_fragment(
  self : FragmentTransaction,
  container_view_id : Int32,
  fragment : T,
) -> FragmentTransaction? {
  let value = m_fragment_transaction__add_int_fragment.invoke_obj_i32_obj(
    self.0,
    container_view_id,
    fragment.as_fragment().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(FragmentTransaction::from_jobject(obj))
  }
}

///|
let m_fragment_transaction__add_int_fragment_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentTransaction", b"add", b"(ILandroid/app/Fragment;Ljava/lang/String;)Landroid/app/FragmentTransaction;",
  false,
)

///|
/// Add a fragment to the activity state.
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#add(int,%20android.app.Fragment,%20java.lang.String)>
pub fn[T : IsFragment] FragmentTransaction::add_int_fragment_string(
  self : FragmentTransaction,
  container_view_id : Int32,
  fragment : T,
  tag : String,
) -> FragmentTransaction? {
  let args = m_fragment_transaction__add_int_fragment_string.borrow_args(3)
  args.set_i32(0, container_view_id)
  let held1 = fragment.as_fragment().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, tag)
  let value = m_fragment_transaction__add_int_fragment_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_fragment_transaction__add_int_fragment_string.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(FragmentTransaction::from_jobject(obj))
  }
}

///|
let m_fragment_transaction__add_shared_element : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentTransaction", b"addSharedElement", b"(Landroid/view/View;Ljava/lang/String;)Landroid/app/FragmentTransaction;",
  false,
)

///|
/// Used with to map a View from a removed or hidden Fragment to a View from a shown or added Fragment.
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#addSharedElement(android.view.View,%20java.lang.String)>
pub fn[T : @AndroidView.IsView] FragmentTransaction::add_shared_element(
  self : FragmentTransaction,
  shared_element : T,
  name : String,
) -> FragmentTransaction? {
  let args = m_fragment_transaction__add_shared_element.borrow_args(2)
  let held0 = shared_element.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  let value = m_fragment_transaction__add_shared_element.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_fragment_transaction__add_shared_element.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(FragmentTransaction::from_jobject(obj))
  }
}

///|
let m_fragment_transaction__add_to_back_stack : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentTransaction", b"addToBackStack", b"(Ljava/lang/String;)Landroid/app/FragmentTransaction;",
  false,
)

///|
/// Add this transaction to the back stack.
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#addToBackStack(java.lang.String)>
pub fn FragmentTransaction::add_to_back_stack(
  self : FragmentTransaction,
  name : String?,
) -> FragmentTransaction? {
  let args = m_fragment_transaction__add_to_back_stack.borrow_args(1)
  args.set_string_opt(0, name)
  let value = m_fragment_transaction__add_to_back_stack.invoke_obj(self.0, args)
  args.drop_locals()
  m_fragment_transaction__add_to_back_stack.release_args()
  match value {
    None => None
    Some(obj) => Some(FragmentTransaction::from_jobject(obj))
  }
}

///|
let m_fragment_transaction__attach : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentTransaction", b"attach", b"(Landroid/app/Fragment;)Landroid/app/FragmentTransaction;",
  false,
)

///|
/// Re-attach a fragment after it had previously been detached from the UI with `#detach(Fragment)`.
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#attach(android.app.Fragment)>
pub fn[T : IsFragment] FragmentTransaction::attach(
  self : FragmentTransaction,
  fragment : T,
) -> FragmentTransaction? {
  let value = m_fragment_transaction__attach.invoke_obj_obj(
    self.0,
    fragment.as_fragment().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(FragmentTransaction::from_jobject(obj))
  }
}

///|
let m_fragment_transaction__commit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentTransaction", b"commit", b"()I", false,
)

///|
/// Schedules a commit of this transaction.
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#commit()>
pub fn FragmentTransaction::commit(self : FragmentTransaction) -> Int32 {
  let value = m_fragment_transaction__commit.invoke_i32_0(self.0)
  value
}

///|
let m_fragment_transaction__commit_allowing_state_loss : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentTransaction", b"commitAllowingStateLoss", b"()I", false,
)

///|
/// Like `#commit` but allows the commit to be executed after an activity's state is saved.
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#commitAllowingStateLoss()>
pub fn FragmentTransaction::commit_allowing_state_loss(
  self : FragmentTransaction,
) -> Int32 {
  let value = m_fragment_transaction__commit_allowing_state_loss.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_fragment_transaction__commit_now : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentTransaction", b"commitNow", b"()V", false,
)

///|
/// Commits this transaction synchronously.
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#commitNow()>
pub fn FragmentTransaction::commit_now(self : FragmentTransaction) -> Unit {
  m_fragment_transaction__commit_now.invoke_void_0(self.0)
}

///|
let m_fragment_transaction__commit_now_allowing_state_loss : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentTransaction", b"commitNowAllowingStateLoss", b"()V", false,
)

///|
/// Like `#commitNow` but allows the commit to be executed after an activity's state is saved.
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#commitNowAllowingStateLoss()>
pub fn FragmentTransaction::commit_now_allowing_state_loss(
  self : FragmentTransaction,
) -> Unit {
  m_fragment_transaction__commit_now_allowing_state_loss.invoke_void_0(self.0)
}

///|
let m_fragment_transaction__detach : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentTransaction", b"detach", b"(Landroid/app/Fragment;)Landroid/app/FragmentTransaction;",
  false,
)

///|
/// Detach the given fragment from the UI.
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#detach(android.app.Fragment)>
pub fn[T : IsFragment] FragmentTransaction::detach(
  self : FragmentTransaction,
  fragment : T,
) -> FragmentTransaction? {
  let value = m_fragment_transaction__detach.invoke_obj_obj(
    self.0,
    fragment.as_fragment().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(FragmentTransaction::from_jobject(obj))
  }
}

///|
let m_fragment_transaction__disallow_add_to_back_stack : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentTransaction", b"disallowAddToBackStack", b"()Landroid/app/FragmentTransaction;",
  false,
)

///|
/// Disallow calls to `#addToBackStack(String)`.
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#disallowAddToBackStack()>
pub fn FragmentTransaction::disallow_add_to_back_stack(
  self : FragmentTransaction,
) -> FragmentTransaction? {
  let value = m_fragment_transaction__disallow_add_to_back_stack.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(FragmentTransaction::from_jobject(obj))
  }
}

///|
let m_fragment_transaction__hide : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentTransaction", b"hide", b"(Landroid/app/Fragment;)Landroid/app/FragmentTransaction;",
  false,
)

///|
/// Hides an existing fragment.
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#hide(android.app.Fragment)>
pub fn[T : IsFragment] FragmentTransaction::hide(
  self : FragmentTransaction,
  fragment : T,
) -> FragmentTransaction? {
  let value = m_fragment_transaction__hide.invoke_obj_obj(
    self.0,
    fragment.as_fragment().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(FragmentTransaction::from_jobject(obj))
  }
}

///|
let m_fragment_transaction__is_add_to_back_stack_allowed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentTransaction", b"isAddToBackStackAllowed", b"()Z", false,
)

///|
/// Returns true if this FragmentTransaction is allowed to be added to the back stack.
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#isAddToBackStackAllowed()>
pub fn FragmentTransaction::is_add_to_back_stack_allowed(
  self : FragmentTransaction,
) -> Bool {
  let value = m_fragment_transaction__is_add_to_back_stack_allowed.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_fragment_transaction__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentTransaction", b"isEmpty", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#isEmpty()>
pub fn FragmentTransaction::is_empty(self : FragmentTransaction) -> Bool {
  let value = m_fragment_transaction__is_empty.invoke_bool_0(self.0)
  value
}

///|
let m_fragment_transaction__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentTransaction", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#FragmentTransaction()>
pub fn FragmentTransaction::new() -> FragmentTransaction {
  let made = m_fragment_transaction__new.invoke_new_0()
  match made {
    Some(obj) => FragmentTransaction::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FragmentTransaction::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_fragment_transaction__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentTransaction", b"remove", b"(Landroid/app/Fragment;)Landroid/app/FragmentTransaction;",
  false,
)

///|
/// Remove an existing fragment.
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#remove(android.app.Fragment)>
pub fn[T : IsFragment] FragmentTransaction::remove(
  self : FragmentTransaction,
  fragment : T,
) -> FragmentTransaction? {
  let value = m_fragment_transaction__remove.invoke_obj_obj(
    self.0,
    fragment.as_fragment().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(FragmentTransaction::from_jobject(obj))
  }
}

///|
let m_fragment_transaction__replace : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentTransaction", b"replace", b"(ILandroid/app/Fragment;)Landroid/app/FragmentTransaction;",
  false,
)

///|
/// Calls `#replace(int, Fragment, String)` with a null tag.
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#replace(int,%20android.app.Fragment)>
pub fn[T : IsFragment] FragmentTransaction::replace(
  self : FragmentTransaction,
  container_view_id : Int32,
  fragment : T,
) -> FragmentTransaction? {
  let value = m_fragment_transaction__replace.invoke_obj_i32_obj(
    self.0,
    container_view_id,
    fragment.as_fragment().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(FragmentTransaction::from_jobject(obj))
  }
}

///|
let m_fragment_transaction__replace_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentTransaction", b"replace", b"(ILandroid/app/Fragment;Ljava/lang/String;)Landroid/app/FragmentTransaction;",
  false,
)

///|
/// Replace an existing fragment that was added to a container.
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#replace(int,%20android.app.Fragment,%20java.lang.String)>
pub fn[T : IsFragment] FragmentTransaction::replace_string(
  self : FragmentTransaction,
  container_view_id : Int32,
  fragment : T,
  tag : String,
) -> FragmentTransaction? {
  let args = m_fragment_transaction__replace_string.borrow_args(3)
  args.set_i32(0, container_view_id)
  let held1 = fragment.as_fragment().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, tag)
  let value = m_fragment_transaction__replace_string.invoke_obj(self.0, args)
  args.drop_locals()
  m_fragment_transaction__replace_string.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(FragmentTransaction::from_jobject(obj))
  }
}

///|
let m_fragment_transaction__run_on_commit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentTransaction", b"runOnCommit", b"(Ljava/lang/Runnable;)Landroid/app/FragmentTransaction;",
  false,
)

///|
/// Add a Runnable to this transaction that will be run after this transaction has been committed.
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#runOnCommit(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] FragmentTransaction::run_on_commit(
  self : FragmentTransaction,
  runnable : T,
) -> FragmentTransaction? {
  let value = m_fragment_transaction__run_on_commit.invoke_obj_obj(
    self.0,
    runnable.as_runnable().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(FragmentTransaction::from_jobject(obj))
  }
}

///|
let m_fragment_transaction__set_bread_crumb_short_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentTransaction", b"setBreadCrumbShortTitle", b"(Ljava/lang/CharSequence;)Landroid/app/FragmentTransaction;",
  false,
)

///|
/// Like `#setBreadCrumbShortTitle(int)` but taking a raw string; this method is not recommended, as the string can not be changed later if the locale changes.
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#setBreadCrumbShortTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] FragmentTransaction::set_bread_crumb_short_title(
  self : FragmentTransaction,
  text : T,
) -> FragmentTransaction? {
  let value = m_fragment_transaction__set_bread_crumb_short_title.invoke_obj_obj(
    self.0,
    text.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(FragmentTransaction::from_jobject(obj))
  }
}

///|
let m_fragment_transaction__set_bread_crumb_short_title_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentTransaction", b"setBreadCrumbShortTitle", b"(I)Landroid/app/FragmentTransaction;",
  false,
)

///|
/// Set the short title to show as a bread crumb when this transaction is on the back stack, as used by `FragmentBreadCrumbs`.
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#setBreadCrumbShortTitle(int)>
pub fn FragmentTransaction::set_bread_crumb_short_title_int(
  self : FragmentTransaction,
  res : Int32,
) -> FragmentTransaction? {
  let value = m_fragment_transaction__set_bread_crumb_short_title_int.invoke_obj_i32(
    self.0,
    res,
  )
  match value {
    None => None
    Some(obj) => Some(FragmentTransaction::from_jobject(obj))
  }
}

///|
let m_fragment_transaction__set_bread_crumb_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentTransaction", b"setBreadCrumbTitle", b"(Ljava/lang/CharSequence;)Landroid/app/FragmentTransaction;",
  false,
)

///|
/// Like `#setBreadCrumbTitle(int)` but taking a raw string; this method is not recommended, as the string can not be changed later if the locale changes.
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#setBreadCrumbTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] FragmentTransaction::set_bread_crumb_title(
  self : FragmentTransaction,
  text : T,
) -> FragmentTransaction? {
  let value = m_fragment_transaction__set_bread_crumb_title.invoke_obj_obj(
    self.0,
    text.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(FragmentTransaction::from_jobject(obj))
  }
}

///|
let m_fragment_transaction__set_bread_crumb_title_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentTransaction", b"setBreadCrumbTitle", b"(I)Landroid/app/FragmentTransaction;",
  false,
)

///|
/// Set the full title to show as a bread crumb when this transaction is on the back stack, as used by `FragmentBreadCrumbs`.
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#setBreadCrumbTitle(int)>
pub fn FragmentTransaction::set_bread_crumb_title_int(
  self : FragmentTransaction,
  res : Int32,
) -> FragmentTransaction? {
  let value = m_fragment_transaction__set_bread_crumb_title_int.invoke_obj_i32(
    self.0,
    res,
  )
  match value {
    None => None
    Some(obj) => Some(FragmentTransaction::from_jobject(obj))
  }
}

///|
let m_fragment_transaction__set_custom_animations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentTransaction", b"setCustomAnimations", b"(II)Landroid/app/FragmentTransaction;",
  false,
)

///|
/// Set specific animation resources to run for the fragments that are entering and exiting in this transaction.
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#setCustomAnimations(int,%20int)>
pub fn FragmentTransaction::set_custom_animations(
  self : FragmentTransaction,
  enter : Int32,
  exit : Int32,
) -> FragmentTransaction? {
  let value = m_fragment_transaction__set_custom_animations.invoke_obj_i32_i32(
    self.0,
    enter,
    exit,
  )
  match value {
    None => None
    Some(obj) => Some(FragmentTransaction::from_jobject(obj))
  }
}

///|
let m_fragment_transaction__set_custom_animations_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentTransaction", b"setCustomAnimations", b"(IIII)Landroid/app/FragmentTransaction;",
  false,
)

///|
/// Set specific animation resources to run for the fragments that are entering and exiting in this transaction.
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#setCustomAnimations(int,%20int,%20int,%20int)>
pub fn FragmentTransaction::set_custom_animations_int_int(
  self : FragmentTransaction,
  enter : Int32,
  exit : Int32,
  pop_enter : Int32,
  pop_exit : Int32,
) -> FragmentTransaction? {
  let args = m_fragment_transaction__set_custom_animations_int_int.borrow_args(
    4,
  )
  args.set_i32(0, enter)
  args.set_i32(1, exit)
  args.set_i32(2, pop_enter)
  args.set_i32(3, pop_exit)
  let value = m_fragment_transaction__set_custom_animations_int_int.invoke_obj(
    self.0,
    args,
  )
  m_fragment_transaction__set_custom_animations_int_int.release_args()
  match value {
    None => None
    Some(obj) => Some(FragmentTransaction::from_jobject(obj))
  }
}

///|
let m_fragment_transaction__set_primary_navigation_fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentTransaction", b"setPrimaryNavigationFragment", b"(Landroid/app/Fragment;)Landroid/app/FragmentTransaction;",
  false,
)

///|
/// Set a currently active fragment in this FragmentManager as the primary navigation fragment.
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#setPrimaryNavigationFragment(android.app.Fragment)>
pub fn[T : IsFragment] FragmentTransaction::set_primary_navigation_fragment(
  self : FragmentTransaction,
  fragment : T,
) -> FragmentTransaction? {
  let value = m_fragment_transaction__set_primary_navigation_fragment.invoke_obj_obj(
    self.0,
    fragment.as_fragment().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(FragmentTransaction::from_jobject(obj))
  }
}

///|
let m_fragment_transaction__set_reordering_allowed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentTransaction", b"setReorderingAllowed", b"(Z)Landroid/app/FragmentTransaction;",
  false,
)

///|
/// Sets whether or not to allow optimizing operations within and across transactions.
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#setReorderingAllowed(boolean)>
pub fn FragmentTransaction::set_reordering_allowed(
  self : FragmentTransaction,
  reordering_allowed : Bool,
) -> FragmentTransaction? {
  let args = m_fragment_transaction__set_reordering_allowed.borrow_args(1)
  args.set_bool(0, reordering_allowed)
  let value = m_fragment_transaction__set_reordering_allowed.invoke_obj(
    self.0,
    args,
  )
  m_fragment_transaction__set_reordering_allowed.release_args()
  match value {
    None => None
    Some(obj) => Some(FragmentTransaction::from_jobject(obj))
  }
}

///|
let m_fragment_transaction__set_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentTransaction", b"setTransition", b"(I)Landroid/app/FragmentTransaction;",
  false,
)

///|
/// Select a standard transition animation for this transaction.
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#setTransition(int)>
pub fn FragmentTransaction::set_transition(
  self : FragmentTransaction,
  transit : Int32,
) -> FragmentTransaction? {
  let value = m_fragment_transaction__set_transition.invoke_obj_i32(
    self.0,
    transit,
  )
  match value {
    None => None
    Some(obj) => Some(FragmentTransaction::from_jobject(obj))
  }
}

///|
let m_fragment_transaction__set_transition_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentTransaction", b"setTransitionStyle", b"(I)Landroid/app/FragmentTransaction;",
  false,
)

///|
/// Set a custom style resource that will be used for resolving transit animations.
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#setTransitionStyle(int)>
pub fn FragmentTransaction::set_transition_style(
  self : FragmentTransaction,
  style_res : Int32,
) -> FragmentTransaction? {
  let value = m_fragment_transaction__set_transition_style.invoke_obj_i32(
    self.0,
    style_res,
  )
  match value {
    None => None
    Some(obj) => Some(FragmentTransaction::from_jobject(obj))
  }
}

///|
let m_fragment_transaction__show : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentTransaction", b"show", b"(Landroid/app/Fragment;)Landroid/app/FragmentTransaction;",
  false,
)

///|
/// Shows a previously hidden fragment.
/// Docs: <https://developer.android.com/reference/android/app/FragmentTransaction#show(android.app.Fragment)>
pub fn[T : IsFragment] FragmentTransaction::show(
  self : FragmentTransaction,
  fragment : T,
) -> FragmentTransaction? {
  let value = m_fragment_transaction__show.invoke_obj_obj(
    self.0,
    fragment.as_fragment().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(FragmentTransaction::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] FragmentTransaction::cast(
  obj : T,
) -> FragmentTransaction? {
  @JniRuntime.cast(obj.as_jobject())
}
