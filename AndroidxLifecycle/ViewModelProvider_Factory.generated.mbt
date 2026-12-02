/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider.Factory>
/// java: androidx.lifecycle.ViewModelProvider$Factory
pub struct ViewModelProvider_Factory(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ViewModelProvider_Factory with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ViewModelProvider_Factory with from_jobject(obj) {
  ViewModelProvider_Factory(obj)
}

pub impl @JniRuntime.JavaObject for ViewModelProvider_Factory with static_class_name() {
  Some(b"androidx/lifecycle/ViewModelProvider$Factory")
}

pub impl Eq for ViewModelProvider_Factory with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ViewModelProvider_Factory with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ViewModelProvider_Factory with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ViewModelProvider_Factory with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ViewModelProvider_Factory with Eq::{equal, not_equal}

pub extend ViewModelProvider_Factory with Hash::{hash_combine, hash}

pub extend ViewModelProvider_Factory with Show::{output, to_string}

pub impl @debug.Debug for ViewModelProvider_Factory with to_repr(self) {
  @debug.Repr::opaque_("ViewModelProvider_Factory", @debug.Repr::literal(self.0.to_string()))
}

pub extend ViewModelProvider_Factory with @debug.Debug::{to_repr}

pub(open) trait IsViewModelProvider_Factory {
  as_view_model_provider_factory(Self) -> ViewModelProvider_Factory
}

pub impl IsViewModelProvider_Factory for ViewModelProvider_Factory with as_view_model_provider_factory(self) {
  self
}

pub extend ViewModelProvider_Factory with IsViewModelProvider_Factory::{as_view_model_provider_factory}

pub impl @JavaLang.IsObject for ViewModelProvider_Factory with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ViewModelProvider_Factory with @JavaLang.IsObject::{as_object}

let f_view_model_provider_factory__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"androidx/lifecycle/ViewModelProvider$Factory", b"Companion", b"Landroidx/lifecycle/ViewModelProvider$Factory$Companion;", true)
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider.Factory#Companion>
pub fn ViewModelProvider_Factory::get_companion() -> ViewModelProvider_Factory_Companion {
  match f_view_model_provider_factory__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ViewModelProvider_Factory_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewModelProvider_Factory_Companion::from_jobject(obj)
  }
}

let m_view_model_provider_factory__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/lifecycle/ViewModelProvider$Factory", b"create", b"(Ljava/lang/Class;)Landroidx/lifecycle/ViewModel;", false)
/// signature: <T:Landroidx/lifecycle/ViewModel;>(Ljava/lang/Class<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider.Factory#create(java.lang.Class)>
pub fn[T : @JniRuntime.JavaObject] ViewModelProvider_Factory::create(self : ViewModelProvider_Factory, model_class : @JavaLang.Class[T]) -> T {
  let value = m_view_model_provider_factory__create.invoke_obj_obj(self.0, model_class.as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      T::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => T::from_jobject(obj)
  }
}

let m_view_model_provider_factory__create_creation_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/lifecycle/ViewModelProvider$Factory", b"create", b"(Ljava/lang/Class;Landroidx/lifecycle/viewmodel/CreationExtras;)Landroidx/lifecycle/ViewModel;", false)
/// signature: <T:Landroidx/lifecycle/ViewModel;>(Ljava/lang/Class<TT;>;Landroidx/lifecycle/viewmodel/CreationExtras;)TT;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider.Factory#create(java.lang.Class,%20androidx.lifecycle.viewmodel.CreationExtras)>
pub fn[T : @JniRuntime.JavaObject, W : @AndroidxLifecycleViewmodel.IsCreationExtras] ViewModelProvider_Factory::create_creation_extras(self : ViewModelProvider_Factory, model_class : @JavaLang.Class[T], extras : W) -> T {
  let args = m_view_model_provider_factory__create_creation_extras.borrow_args(2)
  let held0 = model_class.as_jobject()
  args.set_obj(0, held0)
  let held1 = extras.as_creation_extras().as_jobject()
  args.set_obj(1, held1)
  let value = m_view_model_provider_factory__create_creation_extras.invoke_obj(self.0, args)
  m_view_model_provider_factory__create_creation_extras.release_args()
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

let m_view_model_provider_factory__create_k_class_creation_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/lifecycle/ViewModelProvider$Factory", b"create", b"(Lkotlin/reflect/KClass;Landroidx/lifecycle/viewmodel/CreationExtras;)Landroidx/lifecycle/ViewModel;", false)
/// signature: <T:Landroidx/lifecycle/ViewModel;>(Lkotlin/reflect/KClass<TT;>;Landroidx/lifecycle/viewmodel/CreationExtras;)TT;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider.Factory#create(kotlin.reflect.KClass,%20androidx.lifecycle.viewmodel.CreationExtras)>
pub fn[T : @JniRuntime.JavaObject, W : @AndroidxLifecycleViewmodel.IsCreationExtras] ViewModelProvider_Factory::create_k_class_creation_extras(self : ViewModelProvider_Factory, model_class : @KotlinReflect.KClass[T], extras : W) -> T {
  let args = m_view_model_provider_factory__create_k_class_creation_extras.borrow_args(2)
  let held0 = model_class.as_jobject()
  args.set_obj(0, held0)
  let held1 = extras.as_creation_extras().as_jobject()
  args.set_obj(1, held1)
  let value = m_view_model_provider_factory__create_k_class_creation_extras.invoke_obj(self.0, args)
  m_view_model_provider_factory__create_k_class_creation_extras.release_args()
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

let m_view_model_provider_factory__from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/lifecycle/ViewModelProvider$Factory", b"from", b"([Landroidx/lifecycle/viewmodel/ViewModelInitializer;)Landroidx/lifecycle/ViewModelProvider$Factory;", true)
/// signature: ([Landroidx/lifecycle/viewmodel/ViewModelInitializer<*>;)Landroidx/lifecycle/ViewModelProvider$Factory;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider.Factory#from(androidx.lifecycle.viewmodel.ViewModelInitializer[])>
pub fn ViewModelProvider_Factory::from(initializers : @JniRuntime.JObjectArray[@AndroidxLifecycleViewmodel.ViewModelInitializer[@JniRuntime.JObject]]) -> ViewModelProvider_Factory {
  let value = m_view_model_provider_factory__from.invoke_static_obj_obj(initializers.as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewModelProvider_Factory::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewModelProvider_Factory::from_jobject(obj)
  }
}

pub fn[T : @JniRuntime.JavaObject] ViewModelProvider_Factory::cast(obj : T) -> ViewModelProvider_Factory? {
  @JniRuntime.cast(obj.as_jobject())
}

