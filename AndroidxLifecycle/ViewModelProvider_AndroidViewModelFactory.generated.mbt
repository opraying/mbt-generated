///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider.AndroidViewModelFactory>
/// java: androidx.lifecycle.ViewModelProvider$AndroidViewModelFactory
pub struct ViewModelProvider_AndroidViewModelFactory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewModelProvider_AndroidViewModelFactory with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewModelProvider_AndroidViewModelFactory with fn from_jobject(
  obj,
) {
  ViewModelProvider_AndroidViewModelFactory(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewModelProvider_AndroidViewModelFactory with fn static_class_name() {
  Some(b"androidx/lifecycle/ViewModelProvider$AndroidViewModelFactory")
}

///|
pub impl Eq for ViewModelProvider_AndroidViewModelFactory with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ViewModelProvider_AndroidViewModelFactory with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewModelProvider_AndroidViewModelFactory with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewModelProvider_AndroidViewModelFactory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewModelProvider_AndroidViewModelFactory with Eq::{equal, not_equal}

///|
pub extend ViewModelProvider_AndroidViewModelFactory with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ViewModelProvider_AndroidViewModelFactory with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ViewModelProvider_AndroidViewModelFactory with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ViewModelProvider_AndroidViewModelFactory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewModelProvider_AndroidViewModelFactory with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsViewModelProvider_AndroidViewModelFactory {
  fn as_view_model_provider_android_view_model_factory(Self) -> ViewModelProvider_AndroidViewModelFactory
}

///|
pub impl IsViewModelProvider_AndroidViewModelFactory for ViewModelProvider_AndroidViewModelFactory with fn as_view_model_provider_android_view_model_factory(
  self,
) {
  self
}

///|
pub extend ViewModelProvider_AndroidViewModelFactory with IsViewModelProvider_AndroidViewModelFactory::{
  as_view_model_provider_android_view_model_factory,
}

///|
pub impl IsViewModelProvider_Factory for ViewModelProvider_AndroidViewModelFactory with fn as_view_model_provider_factory(
  self,
) {
  ViewModelProvider_Factory::from_jobject(self.0)
}

///|
pub extend ViewModelProvider_AndroidViewModelFactory with IsViewModelProvider_Factory::{
  as_view_model_provider_factory,
}

///|
pub impl IsViewModelProvider_NewInstanceFactory for ViewModelProvider_AndroidViewModelFactory with fn as_view_model_provider_new_instance_factory(
  self,
) {
  ViewModelProvider_NewInstanceFactory::from_jobject(self.0)
}

///|
pub extend ViewModelProvider_AndroidViewModelFactory with IsViewModelProvider_NewInstanceFactory::{
  as_view_model_provider_new_instance_factory,
}

///|
pub impl @JavaLang.IsObject for ViewModelProvider_AndroidViewModelFactory with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewModelProvider_AndroidViewModelFactory with @JavaLang.IsObject::{
  as_object,
}

///|
let f_view_model_provider_android_view_model_factory__application_key : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/lifecycle/ViewModelProvider$AndroidViewModelFactory", b"APPLICATION_KEY",
  b"Landroidx/lifecycle/viewmodel/CreationExtras$Key;", true,
)

///|
/// signature: Landroidx/lifecycle/viewmodel/CreationExtras$Key<Landroid/app/Application;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider.AndroidViewModelFactory#APPLICATION_KEY>
pub fn ViewModelProvider_AndroidViewModelFactory::get_application_key() -> @AndroidxLifecycleViewmodel.CreationExtras_Key[
  @JniRuntime.JObject,
] {
  match
    f_view_model_provider_android_view_model_factory__application_key.get_static_obj() {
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
let f_view_model_provider_android_view_model_factory__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/lifecycle/ViewModelProvider$AndroidViewModelFactory", b"Companion",
  b"Landroidx/lifecycle/ViewModelProvider$AndroidViewModelFactory$Companion;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider.AndroidViewModelFactory#Companion>
pub fn ViewModelProvider_AndroidViewModelFactory::get_companion() -> ViewModelProvider_AndroidViewModelFactory_Companion {
  match
    f_view_model_provider_android_view_model_factory__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ViewModelProvider_AndroidViewModelFactory_Companion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      ViewModelProvider_AndroidViewModelFactory_Companion::from_jobject(obj)
  }
}

///|
let m_view_model_provider_android_view_model_factory__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModelProvider$AndroidViewModelFactory", b"create", b"(Ljava/lang/Class;)Landroidx/lifecycle/ViewModel;",
  false,
)

///|
/// signature: <T:Landroidx/lifecycle/ViewModel;>(Ljava/lang/Class<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider.AndroidViewModelFactory#create(java.lang.Class)>
pub fn[T : @JniRuntime.JavaObject] ViewModelProvider_AndroidViewModelFactory::create(
  self : ViewModelProvider_AndroidViewModelFactory,
  model_class : @JavaLang.Class[T],
) -> T {
  let value = m_view_model_provider_android_view_model_factory__create.invoke_obj_obj(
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
let m_view_model_provider_android_view_model_factory__create_creation_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModelProvider$AndroidViewModelFactory", b"create", b"(Ljava/lang/Class;Landroidx/lifecycle/viewmodel/CreationExtras;)Landroidx/lifecycle/ViewModel;",
  false,
)

///|
/// signature: <T:Landroidx/lifecycle/ViewModel;>(Ljava/lang/Class<TT;>;Landroidx/lifecycle/viewmodel/CreationExtras;)TT;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider.AndroidViewModelFactory#create(java.lang.Class,%20androidx.lifecycle.viewmodel.CreationExtras)>
pub fn[
  T : @JniRuntime.JavaObject,
  W : @AndroidxLifecycleViewmodel.IsCreationExtras,
] ViewModelProvider_AndroidViewModelFactory::create_creation_extras(
  self : ViewModelProvider_AndroidViewModelFactory,
  model_class : @JavaLang.Class[T],
  extras : W,
) -> T {
  let value = m_view_model_provider_android_view_model_factory__create_creation_extras.invoke_obj_obj_obj(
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
let m_view_model_provider_android_view_model_factory__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModelProvider$AndroidViewModelFactory", b"getInstance",
  b"(Landroid/app/Application;)Landroidx/lifecycle/ViewModelProvider$AndroidViewModelFactory;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider.AndroidViewModelFactory#getInstance(android.app.Application)>
pub fn[T : @AndroidApp.IsApplication] ViewModelProvider_AndroidViewModelFactory::get_instance(
  application : T,
) -> ViewModelProvider_AndroidViewModelFactory {
  let value = m_view_model_provider_android_view_model_factory__get_instance.invoke_static_obj_obj(
    application.as_application().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewModelProvider_AndroidViewModelFactory::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ViewModelProvider_AndroidViewModelFactory::from_jobject(obj)
  }
}

///|
let m_view_model_provider_android_view_model_factory__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModelProvider$AndroidViewModelFactory", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider.AndroidViewModelFactory#AndroidViewModelFactory()>
pub fn ViewModelProvider_AndroidViewModelFactory::new() -> ViewModelProvider_AndroidViewModelFactory {
  let made = m_view_model_provider_android_view_model_factory__new.invoke_new_0()
  match made {
    Some(obj) => ViewModelProvider_AndroidViewModelFactory::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ViewModelProvider_AndroidViewModelFactory::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_view_model_provider_android_view_model_factory__new_application : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModelProvider$AndroidViewModelFactory", b"<init>", b"(Landroid/app/Application;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider.AndroidViewModelFactory#AndroidViewModelFactory(android.app.Application)>
pub fn[T : @AndroidApp.IsApplication] ViewModelProvider_AndroidViewModelFactory::new_application(
  application : T,
) -> ViewModelProvider_AndroidViewModelFactory {
  let made = m_view_model_provider_android_view_model_factory__new_application.invoke_new_obj(
    application.as_application().as_jobject(),
  )
  match made {
    Some(obj) => ViewModelProvider_AndroidViewModelFactory::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ViewModelProvider_AndroidViewModelFactory::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewModelProvider_AndroidViewModelFactory::cast(
  obj : T,
) -> ViewModelProvider_AndroidViewModelFactory? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: <T:Landroidx/lifecycle/ViewModel;>(Lkotlin/reflect/KClass<TT;>;Landroidx/lifecycle/viewmodel/CreationExtras;)TT;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider.NewInstanceFactory#create(kotlin.reflect.KClass,%20androidx.lifecycle.viewmodel.CreationExtras)>
pub fn[
  T : @JniRuntime.JavaObject,
  W : @AndroidxLifecycleViewmodel.IsCreationExtras,
] ViewModelProvider_AndroidViewModelFactory::create_k_class_creation_extras(
  self : ViewModelProvider_AndroidViewModelFactory,
  model_class : @KotlinReflect.KClass[T],
  extras : W,
) -> T {
  self
  .as_view_model_provider_new_instance_factory()
  .create_k_class_creation_extras(model_class, extras)
}
