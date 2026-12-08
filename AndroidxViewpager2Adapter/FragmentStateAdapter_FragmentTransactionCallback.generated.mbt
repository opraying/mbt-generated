///|
/// Callback interface for listening to fragment lifecycle changes that happen inside the adapter.
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/adapter/FragmentStateAdapter.FragmentTransactionCallback>
/// java: androidx.viewpager2.adapter.FragmentStateAdapter$FragmentTransactionCallback
pub struct FragmentStateAdapter_FragmentTransactionCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FragmentStateAdapter_FragmentTransactionCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FragmentStateAdapter_FragmentTransactionCallback with fn from_jobject(
  obj,
) {
  FragmentStateAdapter_FragmentTransactionCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for FragmentStateAdapter_FragmentTransactionCallback with fn static_class_name() {
  Some(
    b"androidx/viewpager2/adapter/FragmentStateAdapter$FragmentTransactionCallback",
  )
}

///|
pub impl Eq for FragmentStateAdapter_FragmentTransactionCallback with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for FragmentStateAdapter_FragmentTransactionCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FragmentStateAdapter_FragmentTransactionCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FragmentStateAdapter_FragmentTransactionCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FragmentStateAdapter_FragmentTransactionCallback with Eq::{
  equal,
  not_equal,
}

///|
pub extend FragmentStateAdapter_FragmentTransactionCallback with Hash::{
  hash_combine,
  hash,
}

///|
pub extend FragmentStateAdapter_FragmentTransactionCallback with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for FragmentStateAdapter_FragmentTransactionCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "FragmentStateAdapter_FragmentTransactionCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FragmentStateAdapter_FragmentTransactionCallback with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsFragmentStateAdapter_FragmentTransactionCallback {
  fn as_fragment_state_adapter_fragment_transaction_callback(Self) -> FragmentStateAdapter_FragmentTransactionCallback
}

///|
pub impl IsFragmentStateAdapter_FragmentTransactionCallback for FragmentStateAdapter_FragmentTransactionCallback with fn as_fragment_state_adapter_fragment_transaction_callback(
  self,
) {
  self
}

///|
pub extend FragmentStateAdapter_FragmentTransactionCallback with IsFragmentStateAdapter_FragmentTransactionCallback::{
  as_fragment_state_adapter_fragment_transaction_callback,
}

///|
pub impl @JavaLang.IsObject for FragmentStateAdapter_FragmentTransactionCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FragmentStateAdapter_FragmentTransactionCallback with @JavaLang.IsObject::{
  as_object,
}

///|
let m_fragment_state_adapter_fragment_transaction_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/adapter/FragmentStateAdapter$FragmentTransactionCallback",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/adapter/FragmentStateAdapter.FragmentTransactionCallback#FragmentTransactionCallback()>
pub fn FragmentStateAdapter_FragmentTransactionCallback::new() -> FragmentStateAdapter_FragmentTransactionCallback {
  let made = m_fragment_state_adapter_fragment_transaction_callback__new.invoke_new_0()
  match made {
    Some(obj) =>
      FragmentStateAdapter_FragmentTransactionCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FragmentStateAdapter_FragmentTransactionCallback::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_fragment_state_adapter_fragment_transaction_callback__on_fragment_max_lifecycle_pre_updated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/adapter/FragmentStateAdapter$FragmentTransactionCallback",
  b"onFragmentMaxLifecyclePreUpdated", b"(Landroidx/fragment/app/Fragment;Landroidx/lifecycle/Lifecycle$State;)Landroidx/viewpager2/adapter/FragmentStateAdapter$FragmentTransactionCallback$OnPostEventListener;",
  false,
)

///|
/// Called right before Fragment's maximum state is capped via `FragmentTransaction#setMaxLifecycle`.
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/adapter/FragmentStateAdapter.FragmentTransactionCallback#onFragmentMaxLifecyclePreUpdated(androidx.fragment.app.Fragment,%20androidx.lifecycle.Lifecycle.State)>
pub fn[
  T0 : @AndroidxFragmentApp.IsFragment,
  T1 : @AndroidxLifecycle.IsLifecycle_State,
] FragmentStateAdapter_FragmentTransactionCallback::on_fragment_max_lifecycle_pre_updated(
  self : FragmentStateAdapter_FragmentTransactionCallback,
  fragment : T0,
  max_lifecycle_state : T1,
) -> FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener {
  let value = m_fragment_state_adapter_fragment_transaction_callback__on_fragment_max_lifecycle_pre_updated.invoke_obj_obj_obj(
    self.0,
    fragment.as_fragment().as_jobject(),
    max_lifecycle_state.as_lifecycle_state().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener::from_jobject(
        obj,
      )
  }
}

///|
let m_fragment_state_adapter_fragment_transaction_callback__on_fragment_pre_added : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/adapter/FragmentStateAdapter$FragmentTransactionCallback",
  b"onFragmentPreAdded", b"(Landroidx/fragment/app/Fragment;)Landroidx/viewpager2/adapter/FragmentStateAdapter$FragmentTransactionCallback$OnPostEventListener;",
  false,
)

///|
/// Called right before the Fragment is added to adapter's FragmentManager.
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/adapter/FragmentStateAdapter.FragmentTransactionCallback#onFragmentPreAdded(androidx.fragment.app.Fragment)>
pub fn[T : @AndroidxFragmentApp.IsFragment] FragmentStateAdapter_FragmentTransactionCallback::on_fragment_pre_added(
  self : FragmentStateAdapter_FragmentTransactionCallback,
  fragment : T,
) -> FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener {
  let value = m_fragment_state_adapter_fragment_transaction_callback__on_fragment_pre_added.invoke_obj_obj(
    self.0,
    fragment.as_fragment().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener::from_jobject(
        obj,
      )
  }
}

///|
let m_fragment_state_adapter_fragment_transaction_callback__on_fragment_pre_removed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/adapter/FragmentStateAdapter$FragmentTransactionCallback",
  b"onFragmentPreRemoved", b"(Landroidx/fragment/app/Fragment;)Landroidx/viewpager2/adapter/FragmentStateAdapter$FragmentTransactionCallback$OnPostEventListener;",
  false,
)

///|
/// Called right before the Fragment is removed from adapter's FragmentManager.
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/adapter/FragmentStateAdapter.FragmentTransactionCallback#onFragmentPreRemoved(androidx.fragment.app.Fragment)>
pub fn[T : @AndroidxFragmentApp.IsFragment] FragmentStateAdapter_FragmentTransactionCallback::on_fragment_pre_removed(
  self : FragmentStateAdapter_FragmentTransactionCallback,
  fragment : T,
) -> FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener {
  let value = m_fragment_state_adapter_fragment_transaction_callback__on_fragment_pre_removed.invoke_obj_obj(
    self.0,
    fragment.as_fragment().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener::from_jobject(
        obj,
      )
  }
}

///|
let m_fragment_state_adapter_fragment_transaction_callback__on_fragment_pre_saved_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/adapter/FragmentStateAdapter$FragmentTransactionCallback",
  b"onFragmentPreSavedInstanceState", b"(Landroidx/fragment/app/Fragment;)Landroidx/viewpager2/adapter/FragmentStateAdapter$FragmentTransactionCallback$OnPostEventListener;",
  false,
)

///|
/// Called right before Fragment's state is being saved through a `FragmentManager#saveFragmentInstanceState` call.
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/adapter/FragmentStateAdapter.FragmentTransactionCallback#onFragmentPreSavedInstanceState(androidx.fragment.app.Fragment)>
pub fn[T : @AndroidxFragmentApp.IsFragment] FragmentStateAdapter_FragmentTransactionCallback::on_fragment_pre_saved_instance_state(
  self : FragmentStateAdapter_FragmentTransactionCallback,
  fragment : T,
) -> FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener {
  let value = m_fragment_state_adapter_fragment_transaction_callback__on_fragment_pre_saved_instance_state.invoke_obj_obj(
    self.0,
    fragment.as_fragment().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      FragmentStateAdapter_FragmentTransactionCallback_OnPostEventListener::from_jobject(
        obj,
      )
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] FragmentStateAdapter_FragmentTransactionCallback::cast(
  obj : T,
) -> FragmentStateAdapter_FragmentTransactionCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
