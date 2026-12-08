///|
/// Interface to watch for changes to the back stack.
/// Docs: <https://developer.android.com/reference/android/app/FragmentManager.OnBackStackChangedListener>
/// java: android.app.FragmentManager$OnBackStackChangedListener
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
  Some(b"android/app/FragmentManager$OnBackStackChangedListener")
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
let m_fragment_manager_on_back_stack_changed_listener__on_back_stack_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentManager$OnBackStackChangedListener", b"onBackStackChanged",
  b"()V", false,
)

///|
/// Called whenever the contents of the back stack change.
/// Docs: <https://developer.android.com/reference/android/app/FragmentManager.OnBackStackChangedListener#onBackStackChanged()>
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
/// Proxy implementing `android.app.FragmentManager$OnBackStackChangedListener.onBackStackChanged`.
pub fn FragmentManager_OnBackStackChangedListener::implement(
  on_back_stack_changed : () -> Unit raise?,
) -> FragmentManager_OnBackStackChangedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/app/FragmentManager$OnBackStackChangedListener"],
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
