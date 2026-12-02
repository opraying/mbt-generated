/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider.NewInstanceFactory>
/// java: androidx.lifecycle.ViewModelProvider$NewInstanceFactory
pub struct ViewModelProvider_NewInstanceFactory(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ViewModelProvider_NewInstanceFactory with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ViewModelProvider_NewInstanceFactory with from_jobject(obj) {
  ViewModelProvider_NewInstanceFactory(obj)
}

pub impl @JniRuntime.JavaObject for ViewModelProvider_NewInstanceFactory with static_class_name() {
  Some(b"androidx/lifecycle/ViewModelProvider$NewInstanceFactory")
}

pub impl Eq for ViewModelProvider_NewInstanceFactory with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ViewModelProvider_NewInstanceFactory with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ViewModelProvider_NewInstanceFactory with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ViewModelProvider_NewInstanceFactory with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ViewModelProvider_NewInstanceFactory with Eq::{equal, not_equal}

pub extend ViewModelProvider_NewInstanceFactory with Hash::{hash_combine, hash}

pub extend ViewModelProvider_NewInstanceFactory with Show::{output, to_string}

pub impl @debug.Debug for ViewModelProvider_NewInstanceFactory with to_repr(self) {
  @debug.Repr::opaque_("ViewModelProvider_NewInstanceFactory", @debug.Repr::literal(self.0.to_string()))
}

pub extend ViewModelProvider_NewInstanceFactory with @debug.Debug::{to_repr}

pub(open) trait IsViewModelProvider_NewInstanceFactory {
  as_view_model_provider_new_instance_factory(Self) -> ViewModelProvider_NewInstanceFactory
}

pub impl IsViewModelProvider_NewInstanceFactory for ViewModelProvider_NewInstanceFactory with as_view_model_provider_new_instance_factory(self) {
  self
}

pub extend ViewModelProvider_NewInstanceFactory with IsViewModelProvider_NewInstanceFactory::{as_view_model_provider_new_instance_factory}

pub impl IsViewModelProvider_Factory for ViewModelProvider_NewInstanceFactory with as_view_model_provider_factory(self) {
  ViewModelProvider_Factory::from_jobject(self.0)
}

pub extend ViewModelProvider_NewInstanceFactory with IsViewModelProvider_Factory::{as_view_model_provider_factory}

pub impl @JavaLang.IsObject for ViewModelProvider_NewInstanceFactory with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ViewModelProvider_NewInstanceFactory with @JavaLang.IsObject::{as_object}

let f_view_model_provider_new_instance_factory__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"androidx/lifecycle/ViewModelProvider$NewInstanceFactory", b"Companion", b"Landroidx/lifecycle/ViewModelProvider$NewInstanceFactory$Companion;", true)
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider.NewInstanceFactory#Companion>
pub fn ViewModelProvider_NewInstanceFactory::get_companion() -> ViewModelProvider_NewInstanceFactory_Companion {
  match f_view_model_provider_new_instance_factory__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ViewModelProvider_NewInstanceFactory_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewModelProvider_NewInstanceFactory_Companion::from_jobject(obj)
  }
}

let f_view_model_provider_new_instance_factory__view_model_key : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"androidx/lifecycle/ViewModelProvider$NewInstanceFactory", b"VIEW_MODEL_KEY", b"Landroidx/lifecycle/viewmodel/CreationExtras$Key;", true)
/// signature: Landroidx/lifecycle/viewmodel/CreationExtras$Key<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider.NewInstanceFactory#VIEW_MODEL_KEY>
pub fn ViewModelProvider_NewInstanceFactory::get_view_model_key() -> @AndroidxLifecycleViewmodel.CreationExtras_Key[@JniRuntime.JObject] {
  match f_view_model_provider_new_instance_factory__view_model_key.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidxLifecycleViewmodel.CreationExtras_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxLifecycleViewmodel.CreationExtras_Key::from_jobject(obj)
  }
}

let m_view_model_provider_new_instance_factory__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/lifecycle/ViewModelProvider$NewInstanceFactory", b"create", b"(Ljava/lang/Class;)Landroidx/lifecycle/ViewModel;", false)
/// signature: <T:Landroidx/lifecycle/ViewModel;>(Ljava/lang/Class<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider.NewInstanceFactory#create(java.lang.Class)>
pub fn[T : @JniRuntime.JavaObject] ViewModelProvider_NewInstanceFactory::create(self : ViewModelProvider_NewInstanceFactory, model_class : @JavaLang.Class[T]) -> T {
  let value = m_view_model_provider_new_instance_factory__create.invoke_obj_obj(self.0, model_class.as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      T::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => T::from_jobject(obj)
  }
}

let m_view_model_provider_new_instance_factory__create_creation_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/lifecycle/ViewModelProvider$NewInstanceFactory", b"create", b"(Ljava/lang/Class;Landroidx/lifecycle/viewmodel/CreationExtras;)Landroidx/lifecycle/ViewModel;", false)
/// signature: <T:Landroidx/lifecycle/ViewModel;>(Ljava/lang/Class<TT;>;Landroidx/lifecycle/viewmodel/CreationExtras;)TT;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider.NewInstanceFactory#create(java.lang.Class,%20androidx.lifecycle.viewmodel.CreationExtras)>
pub fn[T : @JniRuntime.JavaObject, W : @AndroidxLifecycleViewmodel.IsCreationExtras] ViewModelProvider_NewInstanceFactory::create_creation_extras(self : ViewModelProvider_NewInstanceFactory, model_class : @JavaLang.Class[T], extras : W) -> T {
  let args = m_view_model_provider_new_instance_factory__create_creation_extras.borrow_args(2)
  let held0 = model_class.as_jobject()
  args.set_obj(0, held0)
  let held1 = extras.as_creation_extras().as_jobject()
  args.set_obj(1, held1)
  let value = m_view_model_provider_new_instance_factory__create_creation_extras.invoke_obj(self.0, args)
  m_view_model_provider_new_instance_factory__create_creation_extras.release_args()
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

let m_view_model_provider_new_instance_factory__create_k_class_creation_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/lifecycle/ViewModelProvider$NewInstanceFactory", b"create", b"(Lkotlin/reflect/KClass;Landroidx/lifecycle/viewmodel/CreationExtras;)Landroidx/lifecycle/ViewModel;", false)
/// signature: <T:Landroidx/lifecycle/ViewModel;>(Lkotlin/reflect/KClass<TT;>;Landroidx/lifecycle/viewmodel/CreationExtras;)TT;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider.NewInstanceFactory#create(kotlin.reflect.KClass,%20androidx.lifecycle.viewmodel.CreationExtras)>
pub fn[T : @JniRuntime.JavaObject, W : @AndroidxLifecycleViewmodel.IsCreationExtras] ViewModelProvider_NewInstanceFactory::create_k_class_creation_extras(self : ViewModelProvider_NewInstanceFactory, model_class : @KotlinReflect.KClass[T], extras : W) -> T {
  let args = m_view_model_provider_new_instance_factory__create_k_class_creation_extras.borrow_args(2)
  let held0 = model_class.as_jobject()
  args.set_obj(0, held0)
  let held1 = extras.as_creation_extras().as_jobject()
  args.set_obj(1, held1)
  let value = m_view_model_provider_new_instance_factory__create_k_class_creation_extras.invoke_obj(self.0, args)
  m_view_model_provider_new_instance_factory__create_k_class_creation_extras.release_args()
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

let m_view_model_provider_new_instance_factory__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/lifecycle/ViewModelProvider$NewInstanceFactory", b"getInstance", b"()Landroidx/lifecycle/ViewModelProvider$NewInstanceFactory;", true)
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider.NewInstanceFactory#getInstance()>
pub fn ViewModelProvider_NewInstanceFactory::instance() -> ViewModelProvider_NewInstanceFactory {
  let value = m_view_model_provider_new_instance_factory__instance.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewModelProvider_NewInstanceFactory::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewModelProvider_NewInstanceFactory::from_jobject(obj)
  }
}

let m_view_model_provider_new_instance_factory__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/lifecycle/ViewModelProvider$NewInstanceFactory", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider.NewInstanceFactory#NewInstanceFactory()>
pub fn ViewModelProvider_NewInstanceFactory::new() -> ViewModelProvider_NewInstanceFactory {
  let made = m_view_model_provider_new_instance_factory__new.invoke_new_0()
  match made {
    Some(obj) => ViewModelProvider_NewInstanceFactory::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ViewModelProvider_NewInstanceFactory::from_jobject(@JniRuntime.null_object())
    }
  }
}

pub fn[T : @JniRuntime.JavaObject] ViewModelProvider_NewInstanceFactory::cast(obj : T) -> ViewModelProvider_NewInstanceFactory? {
  @JniRuntime.cast(obj.as_jobject())
}

