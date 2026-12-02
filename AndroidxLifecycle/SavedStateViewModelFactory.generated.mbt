/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateViewModelFactory>
/// java: androidx.lifecycle.SavedStateViewModelFactory
pub struct SavedStateViewModelFactory(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for SavedStateViewModelFactory with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for SavedStateViewModelFactory with from_jobject(obj) {
  SavedStateViewModelFactory(obj)
}

pub impl @JniRuntime.JavaObject for SavedStateViewModelFactory with static_class_name() {
  Some(b"androidx/lifecycle/SavedStateViewModelFactory")
}

pub impl Eq for SavedStateViewModelFactory with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for SavedStateViewModelFactory with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for SavedStateViewModelFactory with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend SavedStateViewModelFactory with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend SavedStateViewModelFactory with Eq::{equal, not_equal}

pub extend SavedStateViewModelFactory with Hash::{hash_combine, hash}

pub extend SavedStateViewModelFactory with Show::{output, to_string}

pub impl @debug.Debug for SavedStateViewModelFactory with to_repr(self) {
  @debug.Repr::opaque_("SavedStateViewModelFactory", @debug.Repr::literal(self.0.to_string()))
}

pub extend SavedStateViewModelFactory with @debug.Debug::{to_repr}

pub(open) trait IsSavedStateViewModelFactory {
  as_saved_state_view_model_factory(Self) -> SavedStateViewModelFactory
}

pub impl IsSavedStateViewModelFactory for SavedStateViewModelFactory with as_saved_state_view_model_factory(self) {
  self
}

pub extend SavedStateViewModelFactory with IsSavedStateViewModelFactory::{as_saved_state_view_model_factory}

pub impl IsViewModelProvider_Factory for SavedStateViewModelFactory with as_view_model_provider_factory(self) {
  ViewModelProvider_Factory::from_jobject(self.0)
}

pub extend SavedStateViewModelFactory with IsViewModelProvider_Factory::{as_view_model_provider_factory}

pub impl IsViewModelProvider_OnRequeryFactory for SavedStateViewModelFactory with as_view_model_provider_on_requery_factory(self) {
  ViewModelProvider_OnRequeryFactory::from_jobject(self.0)
}

pub extend SavedStateViewModelFactory with IsViewModelProvider_OnRequeryFactory::{as_view_model_provider_on_requery_factory}

pub impl @JavaLang.IsObject for SavedStateViewModelFactory with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend SavedStateViewModelFactory with @JavaLang.IsObject::{as_object}

let m_saved_state_view_model_factory__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/lifecycle/SavedStateViewModelFactory", b"create", b"(Ljava/lang/Class;)Landroidx/lifecycle/ViewModel;", false)
/// signature: <T:Landroidx/lifecycle/ViewModel;>(Ljava/lang/Class<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateViewModelFactory#create(java.lang.Class)>
pub fn[T : @JniRuntime.JavaObject] SavedStateViewModelFactory::create(self : SavedStateViewModelFactory, model_class : @JavaLang.Class[T]) -> T {
  let value = m_saved_state_view_model_factory__create.invoke_obj_obj(self.0, model_class.as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      T::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => T::from_jobject(obj)
  }
}

let m_saved_state_view_model_factory__create_creation_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/lifecycle/SavedStateViewModelFactory", b"create", b"(Ljava/lang/Class;Landroidx/lifecycle/viewmodel/CreationExtras;)Landroidx/lifecycle/ViewModel;", false)
/// signature: <T:Landroidx/lifecycle/ViewModel;>(Ljava/lang/Class<TT;>;Landroidx/lifecycle/viewmodel/CreationExtras;)TT;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateViewModelFactory#create(java.lang.Class,%20androidx.lifecycle.viewmodel.CreationExtras)>
pub fn[T : @JniRuntime.JavaObject, W : @AndroidxLifecycleViewmodel.IsCreationExtras] SavedStateViewModelFactory::create_creation_extras(self : SavedStateViewModelFactory, model_class : @JavaLang.Class[T], extras : W) -> T {
  let args = m_saved_state_view_model_factory__create_creation_extras.borrow_args(2)
  let held0 = model_class.as_jobject()
  args.set_obj(0, held0)
  let held1 = extras.as_creation_extras().as_jobject()
  args.set_obj(1, held1)
  let value = m_saved_state_view_model_factory__create_creation_extras.invoke_obj(self.0, args)
  m_saved_state_view_model_factory__create_creation_extras.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      T::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => T::from_jobject(obj)
  }
}

let m_saved_state_view_model_factory__create_k_class_creation_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/lifecycle/SavedStateViewModelFactory", b"create", b"(Lkotlin/reflect/KClass;Landroidx/lifecycle/viewmodel/CreationExtras;)Landroidx/lifecycle/ViewModel;", false)
/// signature: <T:Landroidx/lifecycle/ViewModel;>(Lkotlin/reflect/KClass<TT;>;Landroidx/lifecycle/viewmodel/CreationExtras;)TT;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateViewModelFactory#create(kotlin.reflect.KClass,%20androidx.lifecycle.viewmodel.CreationExtras)>
pub fn[T : @JniRuntime.JavaObject, W : @AndroidxLifecycleViewmodel.IsCreationExtras] SavedStateViewModelFactory::create_k_class_creation_extras(self : SavedStateViewModelFactory, model_class : @KotlinReflect.KClass[T], extras : W) -> T {
  let args = m_saved_state_view_model_factory__create_k_class_creation_extras.borrow_args(2)
  let held0 = model_class.as_jobject()
  args.set_obj(0, held0)
  let held1 = extras.as_creation_extras().as_jobject()
  args.set_obj(1, held1)
  let value = m_saved_state_view_model_factory__create_k_class_creation_extras.invoke_obj(self.0, args)
  m_saved_state_view_model_factory__create_k_class_creation_extras.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      T::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => T::from_jobject(obj)
  }
}

let m_saved_state_view_model_factory__create_string_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/lifecycle/SavedStateViewModelFactory", b"create", b"(Ljava/lang/String;Ljava/lang/Class;)Landroidx/lifecycle/ViewModel;", false)
/// signature: <T:Landroidx/lifecycle/ViewModel;>(Ljava/lang/String;Ljava/lang/Class<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateViewModelFactory#create(java.lang.String,%20java.lang.Class)>
pub fn[T : @JniRuntime.JavaObject] SavedStateViewModelFactory::create_string_class(self : SavedStateViewModelFactory, key : String, model_class : @JavaLang.Class[T]) -> T {
  let args = m_saved_state_view_model_factory__create_string_class.borrow_args(2)
  args.set_string(0, key)
  let held1 = model_class.as_jobject()
  args.set_obj(1, held1)
  let value = m_saved_state_view_model_factory__create_string_class.invoke_obj(self.0, args)
  args.drop_locals()
  m_saved_state_view_model_factory__create_string_class.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      T::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => T::from_jobject(obj)
  }
}

let m_saved_state_view_model_factory__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/lifecycle/SavedStateViewModelFactory", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateViewModelFactory#SavedStateViewModelFactory()>
pub fn SavedStateViewModelFactory::new() -> SavedStateViewModelFactory {
  let made = m_saved_state_view_model_factory__new.invoke_new_0()
  match made {
    Some(obj) => SavedStateViewModelFactory::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SavedStateViewModelFactory::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_saved_state_view_model_factory__new_application_saved_state_registry_owner : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/lifecycle/SavedStateViewModelFactory", b"<init>", b"(Landroid/app/Application;Landroidx/savedstate/SavedStateRegistryOwner;)V", false)
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateViewModelFactory#SavedStateViewModelFactory(android.app.Application,%20androidx.savedstate.SavedStateRegistryOwner)>
pub fn[T0 : @AndroidApp.IsApplication, T1 : @AndroidxSavedstate.IsSavedStateRegistryOwner] SavedStateViewModelFactory::new_application_saved_state_registry_owner(application : T0?, owner : T1) -> SavedStateViewModelFactory {
  let args = m_saved_state_view_model_factory__new_application_saved_state_registry_owner.borrow_args(2)
  let held0 = match application {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_application().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = owner.as_saved_state_registry_owner().as_jobject()
  args.set_obj(1, held1)
  let made = m_saved_state_view_model_factory__new_application_saved_state_registry_owner.invoke_new(args)
  m_saved_state_view_model_factory__new_application_saved_state_registry_owner.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SavedStateViewModelFactory::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SavedStateViewModelFactory::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_saved_state_view_model_factory__new_application_saved_state_registry_owner_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/lifecycle/SavedStateViewModelFactory", b"<init>", b"(Landroid/app/Application;Landroidx/savedstate/SavedStateRegistryOwner;Landroid/os/Bundle;)V", false)
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateViewModelFactory#SavedStateViewModelFactory(android.app.Application,%20androidx.savedstate.SavedStateRegistryOwner,%20android.os.Bundle)>
pub fn[T0 : @AndroidApp.IsApplication, T1 : @AndroidxSavedstate.IsSavedStateRegistryOwner, T2 : @AndroidOs.IsBundle] SavedStateViewModelFactory::new_application_saved_state_registry_owner_bundle(application : T0?, owner : T1, default_args : T2?) -> SavedStateViewModelFactory {
  let args = m_saved_state_view_model_factory__new_application_saved_state_registry_owner_bundle.borrow_args(3)
  let held0 = match application {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_application().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = owner.as_saved_state_registry_owner().as_jobject()
  args.set_obj(1, held1)
  let held2 = match default_args {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let made = m_saved_state_view_model_factory__new_application_saved_state_registry_owner_bundle.invoke_new(args)
  m_saved_state_view_model_factory__new_application_saved_state_registry_owner_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => SavedStateViewModelFactory::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SavedStateViewModelFactory::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_saved_state_view_model_factory__on_requery : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/lifecycle/SavedStateViewModelFactory", b"onRequery", b"(Landroidx/lifecycle/ViewModel;)V", false)
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateViewModelFactory#onRequery(androidx.lifecycle.ViewModel)>
pub fn[T : IsViewModel] SavedStateViewModelFactory::on_requery(self : SavedStateViewModelFactory, view_model : T) -> Unit {
  m_saved_state_view_model_factory__on_requery.invoke_void_obj(self.0, view_model.as_view_model().as_jobject())
}

pub fn[T : @JniRuntime.JavaObject] SavedStateViewModelFactory::cast(obj : T) -> SavedStateViewModelFactory? {
  @JniRuntime.cast(obj.as_jobject())
}

