///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandlesProvider>
/// java: androidx.lifecycle.SavedStateHandlesProvider
pub struct SavedStateHandlesProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SavedStateHandlesProvider with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SavedStateHandlesProvider with fn from_jobject(
  obj,
) {
  SavedStateHandlesProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for SavedStateHandlesProvider with fn static_class_name() {
  Some(b"androidx/lifecycle/SavedStateHandlesProvider")
}

///|
pub impl Eq for SavedStateHandlesProvider with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SavedStateHandlesProvider with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SavedStateHandlesProvider with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SavedStateHandlesProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SavedStateHandlesProvider with Eq::{equal, not_equal}

///|
pub extend SavedStateHandlesProvider with Hash::{hash_combine, hash}

///|
pub extend SavedStateHandlesProvider with Show::{output, to_string}

///|
pub impl @debug.Debug for SavedStateHandlesProvider with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SavedStateHandlesProvider",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SavedStateHandlesProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsSavedStateHandlesProvider {
  fn as_saved_state_handles_provider(Self) -> SavedStateHandlesProvider
}

///|
pub impl IsSavedStateHandlesProvider for SavedStateHandlesProvider with fn as_saved_state_handles_provider(
  self,
) {
  self
}

///|
pub extend SavedStateHandlesProvider with IsSavedStateHandlesProvider::{
  as_saved_state_handles_provider,
}

///|
pub impl @AndroidxSavedstate.IsSavedStateRegistry_SavedStateProvider for SavedStateHandlesProvider with fn as_saved_state_registry_saved_state_provider(
  self,
) {
  @AndroidxSavedstate.SavedStateRegistry_SavedStateProvider::from_jobject(
    self.0,
  )
}

///|
pub extend SavedStateHandlesProvider with @AndroidxSavedstate.IsSavedStateRegistry_SavedStateProvider::{
  as_saved_state_registry_saved_state_provider,
}

///|
pub impl @JavaLang.IsObject for SavedStateHandlesProvider with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SavedStateHandlesProvider with @JavaLang.IsObject::{as_object}

///|
let m_saved_state_handles_provider__consume_restored_state_for_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateHandlesProvider", b"consumeRestoredStateForKey",
  b"(Ljava/lang/String;)Landroid/os/Bundle;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandlesProvider#consumeRestoredStateForKey(java.lang.String)>
pub fn SavedStateHandlesProvider::consume_restored_state_for_key(
  self : SavedStateHandlesProvider,
  key : String,
) -> @AndroidOs.Bundle? {
  let args = m_saved_state_handles_provider__consume_restored_state_for_key.borrow_args(
    1,
  )
  args.set_string(0, key)
  let value = m_saved_state_handles_provider__consume_restored_state_for_key.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_saved_state_handles_provider__consume_restored_state_for_key.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_saved_state_handles_provider__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateHandlesProvider", b"<init>", b"(Landroidx/savedstate/SavedStateRegistry;Landroidx/lifecycle/ViewModelStoreOwner;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandlesProvider#SavedStateHandlesProvider(androidx.savedstate.SavedStateRegistry,%20androidx.lifecycle.ViewModelStoreOwner)>
pub fn[
  T0 : @AndroidxSavedstate.IsSavedStateRegistry,
  T1 : IsViewModelStoreOwner,
] SavedStateHandlesProvider::new(
  saved_state_registry : T0,
  view_model_store_owner : T1,
) -> SavedStateHandlesProvider {
  let args = m_saved_state_handles_provider__new.borrow_args(2)
  let held0 = saved_state_registry.as_saved_state_registry().as_jobject()
  args.set_obj(0, held0)
  let held1 = view_model_store_owner.as_view_model_store_owner().as_jobject()
  args.set_obj(1, held1)
  let made = m_saved_state_handles_provider__new.invoke_new(args)
  m_saved_state_handles_provider__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SavedStateHandlesProvider::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SavedStateHandlesProvider::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_saved_state_handles_provider__perform_restore : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateHandlesProvider", b"performRestore", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandlesProvider#performRestore()>
pub fn SavedStateHandlesProvider::perform_restore(
  self : SavedStateHandlesProvider,
) -> Unit {
  m_saved_state_handles_provider__perform_restore.invoke_void_0(self.0)
}

///|
let m_saved_state_handles_provider__save_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateHandlesProvider", b"saveState", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandlesProvider#saveState()>
pub fn SavedStateHandlesProvider::save_state(
  self : SavedStateHandlesProvider,
) -> @AndroidOs.Bundle {
  let value = m_saved_state_handles_provider__save_state.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SavedStateHandlesProvider::cast(
  obj : T,
) -> SavedStateHandlesProvider? {
  @JniRuntime.cast(obj.as_jobject())
}
