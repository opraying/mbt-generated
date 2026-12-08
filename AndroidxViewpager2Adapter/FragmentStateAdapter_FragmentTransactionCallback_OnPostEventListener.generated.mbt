///|
/// Callback returned by `#onFragmentPreAdded`, `#onFragmentPreRemoved`, `#onFragmentMaxLifecyclePreUpdated` called after the operation ends.
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/adapter/FragmentStateAdapter.FragmentTransactionCallback.OnPostEventListener>
/// java: androidx.viewpager2.adapter.FragmentStateAdapter$FragmentTransactionCallback$OnPostEventListener
pub struct FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener with fn from_jobject(
  obj,
) {
  FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener with fn static_class_name() {
  Some(
    b"androidx/viewpager2/adapter/FragmentStateAdapter$FragmentTransactionCallback$OnPostEventListener",
  )
}

///|
pub impl Eq for FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsFragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener {
  fn as_fragment_state_adapter_fragment_transaction_callback_on_post_event_listener(
    Self,
  ) -> FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener
}

///|
pub impl IsFragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener for FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener with fn as_fragment_state_adapter_fragment_transaction_callback_on_post_event_listener(
  self,
) {
  self
}

///|
pub extend FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener with IsFragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener::{
  as_fragment_state_adapter_fragment_transaction_callback_on_post_event_listener,
}

///|
pub impl @JavaLang.IsObject for FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_fragment_state_adapter_fragment_transaction_callback_on_post_event_listener__on_post : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/adapter/FragmentStateAdapter$FragmentTransactionCallback$OnPostEventListener",
  b"onPost", b"()V", false,
)

///|
/// Called after the operation is ends.
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/adapter/FragmentStateAdapter.FragmentTransactionCallback.OnPostEventListener#onPost()>
pub fn FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener::on_post(
  self : FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener,
) -> Unit {
  m_fragment_state_adapter_fragment_transaction_callback_on_post_event_listener__on_post.invoke_void_0(
    self.0,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener::cast(
  obj : T,
) -> FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.viewpager2.adapter.FragmentStateAdapter$FragmentTransactionCallback$OnPostEventListener.onPost`.
pub fn FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener::implement(
  on_post : () -> Unit raise?,
) -> FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"androidx/viewpager2/adapter/FragmentStateAdapter$FragmentTransactionCallback$OnPostEventListener",
    ],
    (__sig, _args) => {
      if __sig == "onPost()V" {
        on_post()
        None
      } else {
        None
      }
    },
  )
  FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener::from_jobject(
    __proxy,
  )
}
