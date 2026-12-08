///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/AbstractSavedStateViewModelFactory>
/// java: androidx.lifecycle.AbstractSavedStateViewModelFactory
pub struct AbstractSavedStateViewModelFactory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AbstractSavedStateViewModelFactory with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AbstractSavedStateViewModelFactory with fn from_jobject(
  obj,
) {
  AbstractSavedStateViewModelFactory(obj)
}

///|
pub impl @JniRuntime.JavaObject for AbstractSavedStateViewModelFactory with fn static_class_name() {
  Some(b"androidx/lifecycle/AbstractSavedStateViewModelFactory")
}

///|
pub impl Eq for AbstractSavedStateViewModelFactory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AbstractSavedStateViewModelFactory with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AbstractSavedStateViewModelFactory with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AbstractSavedStateViewModelFactory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AbstractSavedStateViewModelFactory with Eq::{equal, not_equal}

///|
pub extend AbstractSavedStateViewModelFactory with Hash::{hash_combine, hash}

///|
pub extend AbstractSavedStateViewModelFactory with Show::{output, to_string}

///|
pub impl @debug.Debug for AbstractSavedStateViewModelFactory with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AbstractSavedStateViewModelFactory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AbstractSavedStateViewModelFactory with @debug.Debug::{to_repr}

///|
pub(open) trait IsAbstractSavedStateViewModelFactory {
  fn as_abstract_saved_state_view_model_factory(Self) -> AbstractSavedStateViewModelFactory
}

///|
pub impl IsAbstractSavedStateViewModelFactory for AbstractSavedStateViewModelFactory with fn as_abstract_saved_state_view_model_factory(
  self,
) {
  self
}

///|
pub extend AbstractSavedStateViewModelFactory with IsAbstractSavedStateViewModelFactory::{
  as_abstract_saved_state_view_model_factory,
}

///|
pub impl IsViewModelProvider_Factory for AbstractSavedStateViewModelFactory with fn as_view_model_provider_factory(
  self,
) {
  ViewModelProvider_Factory::from_jobject(self.0)
}

///|
pub extend AbstractSavedStateViewModelFactory with IsViewModelProvider_Factory::{
  as_view_model_provider_factory,
}

///|
pub impl IsViewModelProvider_OnRequeryFactory for AbstractSavedStateViewModelFactory with fn as_view_model_provider_on_requery_factory(
  self,
) {
  ViewModelProvider_OnRequeryFactory::from_jobject(self.0)
}

///|
pub extend AbstractSavedStateViewModelFactory with IsViewModelProvider_OnRequeryFactory::{
  as_view_model_provider_on_requery_factory,
}

///|
pub impl @JavaLang.IsObject for AbstractSavedStateViewModelFactory with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AbstractSavedStateViewModelFactory with @JavaLang.IsObject::{
  as_object,
}

///|
let m_abstract_saved_state_view_model_factory__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/AbstractSavedStateViewModelFactory", b"create", b"(Ljava/lang/Class;)Landroidx/lifecycle/ViewModel;",
  false,
)

///|
/// signature: <T:Landroidx/lifecycle/ViewModel;>(Ljava/lang/Class<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/AbstractSavedStateViewModelFactory#create(java.lang.Class)>
pub fn[T : @JniRuntime.JavaObject] AbstractSavedStateViewModelFactory::create(
  self : AbstractSavedStateViewModelFactory,
  model_class : @JavaLang.Class[T],
) -> T {
  let value = m_abstract_saved_state_view_model_factory__create.invoke_obj_obj(
    self.0,
    model_class.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      T::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => T::from_jobject(obj)
  }
}

///|
let m_abstract_saved_state_view_model_factory__create_creation_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/AbstractSavedStateViewModelFactory", b"create", b"(Ljava/lang/Class;Landroidx/lifecycle/viewmodel/CreationExtras;)Landroidx/lifecycle/ViewModel;",
  false,
)

///|
/// signature: <T:Landroidx/lifecycle/ViewModel;>(Ljava/lang/Class<TT;>;Landroidx/lifecycle/viewmodel/CreationExtras;)TT;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/AbstractSavedStateViewModelFactory#create(java.lang.Class,%20androidx.lifecycle.viewmodel.CreationExtras)>
pub fn[
  T : @JniRuntime.JavaObject,
  W : @AndroidxLifecycleViewmodel.IsCreationExtras,
] AbstractSavedStateViewModelFactory::create_creation_extras(
  self : AbstractSavedStateViewModelFactory,
  model_class : @JavaLang.Class[T],
  extras : W,
) -> T {
  let value = m_abstract_saved_state_view_model_factory__create_creation_extras.invoke_obj_obj_obj(
    self.0,
    model_class.as_jobject(),
    extras.as_creation_extras().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      T::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => T::from_jobject(obj)
  }
}

///|
let m_abstract_saved_state_view_model_factory__create_string_class_saved_state_handle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/AbstractSavedStateViewModelFactory", b"create", b"(Ljava/lang/String;Ljava/lang/Class;Landroidx/lifecycle/SavedStateHandle;)Landroidx/lifecycle/ViewModel;",
  false,
)

///|
/// signature: <T:Landroidx/lifecycle/ViewModel;>(Ljava/lang/String;Ljava/lang/Class<TT;>;Landroidx/lifecycle/SavedStateHandle;)TT;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/AbstractSavedStateViewModelFactory#create(java.lang.String,%20java.lang.Class,%20androidx.lifecycle.SavedStateHandle)>
pub fn[T : @JniRuntime.JavaObject, W : IsSavedStateHandle] AbstractSavedStateViewModelFactory::create_string_class_saved_state_handle(
  self : AbstractSavedStateViewModelFactory,
  arg0 : String,
  arg1 : @JavaLang.Class[T],
  arg2 : W,
) -> T {
  let args = m_abstract_saved_state_view_model_factory__create_string_class_saved_state_handle.borrow_args(
    3,
  )
  args.set_string(0, arg0)
  let held1 = arg1.as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_saved_state_handle().as_jobject()
  args.set_obj(2, held2)
  let value = m_abstract_saved_state_view_model_factory__create_string_class_saved_state_handle.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_abstract_saved_state_view_model_factory__create_string_class_saved_state_handle.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      T::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => T::from_jobject(obj)
  }
}

///|
let m_abstract_saved_state_view_model_factory__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/AbstractSavedStateViewModelFactory", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/AbstractSavedStateViewModelFactory#AbstractSavedStateViewModelFactory()>
pub fn AbstractSavedStateViewModelFactory::new() -> AbstractSavedStateViewModelFactory {
  let made = m_abstract_saved_state_view_model_factory__new.invoke_new_0()
  match made {
    Some(obj) => AbstractSavedStateViewModelFactory::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AbstractSavedStateViewModelFactory::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_abstract_saved_state_view_model_factory__new_saved_state_registry_owner_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/AbstractSavedStateViewModelFactory", b"<init>", b"(Landroidx/savedstate/SavedStateRegistryOwner;Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/AbstractSavedStateViewModelFactory#AbstractSavedStateViewModelFactory(androidx.savedstate.SavedStateRegistryOwner,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidxSavedstate.IsSavedStateRegistryOwner,
  T1 : @AndroidOs.IsBundle,
] AbstractSavedStateViewModelFactory::new_saved_state_registry_owner_bundle(
  owner : T0,
  default_args : T1?,
) -> AbstractSavedStateViewModelFactory {
  let args = m_abstract_saved_state_view_model_factory__new_saved_state_registry_owner_bundle.borrow_args(
    2,
  )
  let held0 = owner.as_saved_state_registry_owner().as_jobject()
  args.set_obj(0, held0)
  let held1 = match default_args {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_abstract_saved_state_view_model_factory__new_saved_state_registry_owner_bundle.invoke_new(
    args,
  )
  m_abstract_saved_state_view_model_factory__new_saved_state_registry_owner_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => AbstractSavedStateViewModelFactory::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AbstractSavedStateViewModelFactory::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_abstract_saved_state_view_model_factory__on_requery : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/AbstractSavedStateViewModelFactory", b"onRequery", b"(Landroidx/lifecycle/ViewModel;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/AbstractSavedStateViewModelFactory#onRequery(androidx.lifecycle.ViewModel)>
pub fn[T : IsViewModel] AbstractSavedStateViewModelFactory::on_requery(
  self : AbstractSavedStateViewModelFactory,
  view_model : T,
) -> Unit {
  m_abstract_saved_state_view_model_factory__on_requery.invoke_void_obj(
    self.0,
    view_model.as_view_model().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AbstractSavedStateViewModelFactory::cast(
  obj : T,
) -> AbstractSavedStateViewModelFactory? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: <T:Landroidx/lifecycle/ViewModel;>(Lkotlin/reflect/KClass<TT;>;Landroidx/lifecycle/viewmodel/CreationExtras;)TT;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider.Factory#create(kotlin.reflect.KClass,%20androidx.lifecycle.viewmodel.CreationExtras)>
pub fn[
  T : @JniRuntime.JavaObject,
  W : @AndroidxLifecycleViewmodel.IsCreationExtras,
] AbstractSavedStateViewModelFactory::create_k_class_creation_extras(
  self : AbstractSavedStateViewModelFactory,
  model_class : @KotlinReflect.KClass[T],
  extras : W,
) -> T {
  self
  .as_view_model_provider_factory()
  .create_k_class_creation_extras(model_class, extras)
}
