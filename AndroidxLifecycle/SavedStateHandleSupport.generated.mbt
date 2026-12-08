///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandleSupport>
/// java: androidx.lifecycle.SavedStateHandleSupport
pub struct SavedStateHandleSupport(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SavedStateHandleSupport with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SavedStateHandleSupport with fn from_jobject(
  obj,
) {
  SavedStateHandleSupport(obj)
}

///|
pub impl @JniRuntime.JavaObject for SavedStateHandleSupport with fn static_class_name() {
  Some(b"androidx/lifecycle/SavedStateHandleSupport")
}

///|
pub impl Eq for SavedStateHandleSupport with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SavedStateHandleSupport with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SavedStateHandleSupport with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SavedStateHandleSupport with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SavedStateHandleSupport with Eq::{equal, not_equal}

///|
pub extend SavedStateHandleSupport with Hash::{hash_combine, hash}

///|
pub extend SavedStateHandleSupport with Show::{output, to_string}

///|
pub impl @debug.Debug for SavedStateHandleSupport with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SavedStateHandleSupport",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SavedStateHandleSupport with @debug.Debug::{to_repr}

///|
pub(open) trait IsSavedStateHandleSupport {
  fn as_saved_state_handle_support(Self) -> SavedStateHandleSupport
}

///|
pub impl IsSavedStateHandleSupport for SavedStateHandleSupport with fn as_saved_state_handle_support(
  self,
) {
  self
}

///|
pub extend SavedStateHandleSupport with IsSavedStateHandleSupport::{
  as_saved_state_handle_support,
}

///|
pub impl @JavaLang.IsObject for SavedStateHandleSupport with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SavedStateHandleSupport with @JavaLang.IsObject::{as_object}

///|
let f_saved_state_handle_support__default_args_key : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/lifecycle/SavedStateHandleSupport", b"DEFAULT_ARGS_KEY", b"Landroidx/lifecycle/viewmodel/CreationExtras$Key;",
  true,
)

///|
/// signature: Landroidx/lifecycle/viewmodel/CreationExtras$Key<Landroid/os/Bundle;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandleSupport#DEFAULT_ARGS_KEY>
pub fn SavedStateHandleSupport::get_default_args_key() -> @AndroidxLifecycleViewmodel.CreationExtras_Key[
  @JniRuntime.JObject,
] {
  match f_saved_state_handle_support__default_args_key.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidxLifecycleViewmodel.CreationExtras_Key::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxLifecycleViewmodel.CreationExtras_Key::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandleSupport#SAVED_STATE_KEY>
pub const SavedStateHandleSupport_SAVED_STATE_KEY : String = "androidx.lifecycle.internal.SavedStateHandlesProvider"

///|
let f_saved_state_handle_support__saved_state_registry_owner_key : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/lifecycle/SavedStateHandleSupport", b"SAVED_STATE_REGISTRY_OWNER_KEY",
  b"Landroidx/lifecycle/viewmodel/CreationExtras$Key;", true,
)

///|
/// signature: Landroidx/lifecycle/viewmodel/CreationExtras$Key<Landroidx/savedstate/SavedStateRegistryOwner;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandleSupport#SAVED_STATE_REGISTRY_OWNER_KEY>
pub fn SavedStateHandleSupport::get_saved_state_registry_owner_key() -> @AndroidxLifecycleViewmodel.CreationExtras_Key[
  @JniRuntime.JObject,
] {
  match
    f_saved_state_handle_support__saved_state_registry_owner_key.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidxLifecycleViewmodel.CreationExtras_Key::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxLifecycleViewmodel.CreationExtras_Key::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandleSupport#VIEWMODEL_KEY>
pub const SavedStateHandleSupport_VIEWMODEL_KEY : String = "androidx.lifecycle.internal.SavedStateHandlesVM"

///|
let f_saved_state_handle_support__view_model_store_owner_key : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/lifecycle/SavedStateHandleSupport", b"VIEW_MODEL_STORE_OWNER_KEY", b"Landroidx/lifecycle/viewmodel/CreationExtras$Key;",
  true,
)

///|
/// signature: Landroidx/lifecycle/viewmodel/CreationExtras$Key<Landroidx/lifecycle/ViewModelStoreOwner;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandleSupport#VIEW_MODEL_STORE_OWNER_KEY>
pub fn SavedStateHandleSupport::get_view_model_store_owner_key() -> @AndroidxLifecycleViewmodel.CreationExtras_Key[
  @JniRuntime.JObject,
] {
  match
    f_saved_state_handle_support__view_model_store_owner_key.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidxLifecycleViewmodel.CreationExtras_Key::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxLifecycleViewmodel.CreationExtras_Key::from_jobject(obj)
  }
}

///|
let m_saved_state_handle_support__create_saved_state_handle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateHandleSupport", b"createSavedStateHandle", b"(Landroidx/lifecycle/viewmodel/CreationExtras;)Landroidx/lifecycle/SavedStateHandle;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandleSupport#createSavedStateHandle(androidx.lifecycle.viewmodel.CreationExtras)>
pub fn[T : @AndroidxLifecycleViewmodel.IsCreationExtras] SavedStateHandleSupport::create_saved_state_handle(
  receiver : T,
) -> SavedStateHandle {
  let value = m_saved_state_handle_support__create_saved_state_handle.invoke_static_obj_obj(
    receiver.as_creation_extras().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SavedStateHandle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SavedStateHandle::from_jobject(obj)
  }
}

///|
let m_saved_state_handle_support__enable_saved_state_handles : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateHandleSupport", b"enableSavedStateHandles", b"(Landroidx/savedstate/SavedStateRegistryOwner;)V",
  true,
)

///|
/// signature: <T::Landroidx/savedstate/SavedStateRegistryOwner;:Landroidx/lifecycle/ViewModelStoreOwner;>(TT;)V
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandleSupport#enableSavedStateHandles(androidx.savedstate.SavedStateRegistryOwner)>
pub fn[T : @JniRuntime.JavaObject] SavedStateHandleSupport::enable_saved_state_handles(
  receiver : T,
) -> Unit {
  m_saved_state_handle_support__enable_saved_state_handles.invoke_static_void_obj(
    receiver.as_jobject(),
  )
}

///|
let m_saved_state_handle_support__get_saved_state_handles_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateHandleSupport", b"getSavedStateHandlesProvider",
  b"(Landroidx/savedstate/SavedStateRegistryOwner;)Landroidx/lifecycle/SavedStateHandlesProvider;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandleSupport#getSavedStateHandlesProvider(androidx.savedstate.SavedStateRegistryOwner)>
pub fn[T : @AndroidxSavedstate.IsSavedStateRegistryOwner] SavedStateHandleSupport::get_saved_state_handles_provider(
  receiver : T,
) -> SavedStateHandlesProvider {
  let value = m_saved_state_handle_support__get_saved_state_handles_provider.invoke_static_obj_obj(
    receiver.as_saved_state_registry_owner().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SavedStateHandlesProvider::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SavedStateHandlesProvider::from_jobject(obj)
  }
}

///|
let m_saved_state_handle_support__get_saved_state_handles_vm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateHandleSupport", b"getSavedStateHandlesVM", b"(Landroidx/lifecycle/ViewModelStoreOwner;)Landroidx/lifecycle/SavedStateHandlesVM;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandleSupport#getSavedStateHandlesVM(androidx.lifecycle.ViewModelStoreOwner)>
pub fn[T : IsViewModelStoreOwner] SavedStateHandleSupport::get_saved_state_handles_vm(
  receiver : T,
) -> SavedStateHandlesVM {
  let value = m_saved_state_handle_support__get_saved_state_handles_vm.invoke_static_obj_obj(
    receiver.as_view_model_store_owner().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SavedStateHandlesVM::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SavedStateHandlesVM::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SavedStateHandleSupport::cast(
  obj : T,
) -> SavedStateHandleSupport? {
  @JniRuntime.cast(obj.as_jobject())
}
