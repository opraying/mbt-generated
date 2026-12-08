///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider>
/// java: androidx.lifecycle.ViewModelProvider
pub struct ViewModelProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewModelProvider with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewModelProvider with fn from_jobject(obj) {
  ViewModelProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewModelProvider with fn static_class_name() {
  Some(b"androidx/lifecycle/ViewModelProvider")
}

///|
pub impl Eq for ViewModelProvider with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewModelProvider with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewModelProvider with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewModelProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewModelProvider with Eq::{equal, not_equal}

///|
pub extend ViewModelProvider with Hash::{hash_combine, hash}

///|
pub extend ViewModelProvider with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewModelProvider with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewModelProvider",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewModelProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewModelProvider {
  fn as_view_model_provider(Self) -> ViewModelProvider
}

///|
pub impl IsViewModelProvider for ViewModelProvider with fn as_view_model_provider(
  self,
) {
  self
}

///|
pub extend ViewModelProvider with IsViewModelProvider::{as_view_model_provider}

///|
pub impl @JavaLang.IsObject for ViewModelProvider with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewModelProvider with @JavaLang.IsObject::{as_object}

///|
let f_view_model_provider__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/lifecycle/ViewModelProvider", b"Companion", b"Landroidx/lifecycle/ViewModelProvider$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider#Companion>
pub fn ViewModelProvider::get_companion() -> ViewModelProvider_Companion {
  match f_view_model_provider__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ViewModelProvider_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewModelProvider_Companion::from_jobject(obj)
  }
}

///|
let f_view_model_provider__view_model_key : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/lifecycle/ViewModelProvider", b"VIEW_MODEL_KEY", b"Landroidx/lifecycle/viewmodel/CreationExtras$Key;",
  true,
)

///|
/// signature: Landroidx/lifecycle/viewmodel/CreationExtras$Key<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider#VIEW_MODEL_KEY>
pub fn ViewModelProvider::get_view_model_key() -> @AndroidxLifecycleViewmodel.CreationExtras_Key[
  @JniRuntime.JObject,
] {
  match f_view_model_provider__view_model_key.get_static_obj() {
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
let m_view_model_provider__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModelProvider", b"create", b"(Landroidx/lifecycle/ViewModelStore;Landroidx/lifecycle/ViewModelProvider$Factory;Landroidx/lifecycle/viewmodel/CreationExtras;)Landroidx/lifecycle/ViewModelProvider;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider#create(androidx.lifecycle.ViewModelStore,%20androidx.lifecycle.ViewModelProvider.Factory,%20androidx.lifecycle.viewmodel.CreationExtras)>
pub fn[
  T0 : IsViewModelStore,
  T1 : IsViewModelProvider_Factory,
  T2 : @AndroidxLifecycleViewmodel.IsCreationExtras,
] ViewModelProvider::create(
  store : T0,
  factory : T1,
  extras : T2,
) -> ViewModelProvider {
  let args = m_view_model_provider__create.borrow_args(3)
  let held0 = store.as_view_model_store().as_jobject()
  args.set_obj(0, held0)
  let held1 = factory.as_view_model_provider_factory().as_jobject()
  args.set_obj(1, held1)
  let held2 = extras.as_creation_extras().as_jobject()
  args.set_obj(2, held2)
  let value = m_view_model_provider__create.invoke_static_obj(args)
  m_view_model_provider__create.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewModelProvider::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewModelProvider::from_jobject(obj)
  }
}

///|
let m_view_model_provider__create_view_model_store_owner_factory_creation_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModelProvider", b"create", b"(Landroidx/lifecycle/ViewModelStoreOwner;Landroidx/lifecycle/ViewModelProvider$Factory;Landroidx/lifecycle/viewmodel/CreationExtras;)Landroidx/lifecycle/ViewModelProvider;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider#create(androidx.lifecycle.ViewModelStoreOwner,%20androidx.lifecycle.ViewModelProvider.Factory,%20androidx.lifecycle.viewmodel.CreationExtras)>
pub fn[
  T0 : IsViewModelStoreOwner,
  T1 : IsViewModelProvider_Factory,
  T2 : @AndroidxLifecycleViewmodel.IsCreationExtras,
] ViewModelProvider::create_view_model_store_owner_factory_creation_extras(
  owner : T0,
  factory : T1,
  extras : T2,
) -> ViewModelProvider {
  let args = m_view_model_provider__create_view_model_store_owner_factory_creation_extras.borrow_args(
    3,
  )
  let held0 = owner.as_view_model_store_owner().as_jobject()
  args.set_obj(0, held0)
  let held1 = factory.as_view_model_provider_factory().as_jobject()
  args.set_obj(1, held1)
  let held2 = extras.as_creation_extras().as_jobject()
  args.set_obj(2, held2)
  let value = m_view_model_provider__create_view_model_store_owner_factory_creation_extras.invoke_static_obj(
    args,
  )
  m_view_model_provider__create_view_model_store_owner_factory_creation_extras.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewModelProvider::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewModelProvider::from_jobject(obj)
  }
}

///|
let m_view_model_provider__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModelProvider", b"get", b"(Ljava/lang/Class;)Landroidx/lifecycle/ViewModel;",
  false,
)

///|
/// signature: <T:Landroidx/lifecycle/ViewModel;>(Ljava/lang/Class<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider#get(java.lang.Class)>
pub fn[T : @JniRuntime.JavaObject] ViewModelProvider::get(
  self : ViewModelProvider,
  model_class : @JavaLang.Class[T],
) -> T {
  let value = m_view_model_provider__get.invoke_obj_obj(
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
let m_view_model_provider__get_k_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModelProvider", b"get", b"(Lkotlin/reflect/KClass;)Landroidx/lifecycle/ViewModel;",
  false,
)

///|
/// signature: <T:Landroidx/lifecycle/ViewModel;>(Lkotlin/reflect/KClass<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider#get(kotlin.reflect.KClass)>
pub fn[T : @JniRuntime.JavaObject] ViewModelProvider::get_k_class(
  self : ViewModelProvider,
  model_class : @KotlinReflect.KClass[T],
) -> T {
  let value = m_view_model_provider__get_k_class.invoke_obj_obj(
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
let m_view_model_provider__get_string_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModelProvider", b"get", b"(Ljava/lang/String;Ljava/lang/Class;)Landroidx/lifecycle/ViewModel;",
  false,
)

///|
/// signature: <T:Landroidx/lifecycle/ViewModel;>(Ljava/lang/String;Ljava/lang/Class<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider#get(java.lang.String,%20java.lang.Class)>
pub fn[T : @JniRuntime.JavaObject] ViewModelProvider::get_string_class(
  self : ViewModelProvider,
  key : String,
  model_class : @JavaLang.Class[T],
) -> T {
  let args = m_view_model_provider__get_string_class.borrow_args(2)
  args.set_string(0, key)
  let held1 = model_class.as_jobject()
  args.set_obj(1, held1)
  let value = m_view_model_provider__get_string_class.invoke_obj(self.0, args)
  args.drop_locals()
  m_view_model_provider__get_string_class.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      T::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => T::from_jobject(obj)
  }
}

///|
let m_view_model_provider__get_string_k_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModelProvider", b"get", b"(Ljava/lang/String;Lkotlin/reflect/KClass;)Landroidx/lifecycle/ViewModel;",
  false,
)

///|
/// signature: <T:Landroidx/lifecycle/ViewModel;>(Ljava/lang/String;Lkotlin/reflect/KClass<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider#get(java.lang.String,%20kotlin.reflect.KClass)>
pub fn[T : @JniRuntime.JavaObject] ViewModelProvider::get_string_k_class(
  self : ViewModelProvider,
  key : String,
  model_class : @KotlinReflect.KClass[T],
) -> T {
  let args = m_view_model_provider__get_string_k_class.borrow_args(2)
  args.set_string(0, key)
  let held1 = model_class.as_jobject()
  args.set_obj(1, held1)
  let value = m_view_model_provider__get_string_k_class.invoke_obj(self.0, args)
  args.drop_locals()
  m_view_model_provider__get_string_k_class.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      T::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => T::from_jobject(obj)
  }
}

///|
let m_view_model_provider__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModelProvider", b"<init>", b"(Landroidx/lifecycle/ViewModelStoreOwner;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider#ViewModelProvider(androidx.lifecycle.ViewModelStoreOwner)>
pub fn[T : IsViewModelStoreOwner] ViewModelProvider::new(
  owner : T,
) -> ViewModelProvider {
  let made = m_view_model_provider__new.invoke_new_obj(
    owner.as_view_model_store_owner().as_jobject(),
  )
  match made {
    Some(obj) => ViewModelProvider::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ViewModelProvider::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_view_model_provider__new_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModelProvider", b"<init>", b"(Landroidx/lifecycle/ViewModelStoreOwner;Landroidx/lifecycle/ViewModelProvider$Factory;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider#ViewModelProvider(androidx.lifecycle.ViewModelStoreOwner,%20androidx.lifecycle.ViewModelProvider.Factory)>
pub fn[T0 : IsViewModelStoreOwner, T1 : IsViewModelProvider_Factory] ViewModelProvider::new_factory(
  owner : T0,
  factory : T1,
) -> ViewModelProvider {
  let args = m_view_model_provider__new_factory.borrow_args(2)
  let held0 = owner.as_view_model_store_owner().as_jobject()
  args.set_obj(0, held0)
  let held1 = factory.as_view_model_provider_factory().as_jobject()
  args.set_obj(1, held1)
  let made = m_view_model_provider__new_factory.invoke_new(args)
  m_view_model_provider__new_factory.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ViewModelProvider::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ViewModelProvider::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_view_model_provider__new_view_model_store_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModelProvider", b"<init>", b"(Landroidx/lifecycle/ViewModelStore;Landroidx/lifecycle/ViewModelProvider$Factory;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider#ViewModelProvider(androidx.lifecycle.ViewModelStore,%20androidx.lifecycle.ViewModelProvider.Factory)>
pub fn[T0 : IsViewModelStore, T1 : IsViewModelProvider_Factory] ViewModelProvider::new_view_model_store_factory(
  store : T0,
  factory : T1,
) -> ViewModelProvider {
  let args = m_view_model_provider__new_view_model_store_factory.borrow_args(2)
  let held0 = store.as_view_model_store().as_jobject()
  args.set_obj(0, held0)
  let held1 = factory.as_view_model_provider_factory().as_jobject()
  args.set_obj(1, held1)
  let made = m_view_model_provider__new_view_model_store_factory.invoke_new(
    args,
  )
  m_view_model_provider__new_view_model_store_factory.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ViewModelProvider::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ViewModelProvider::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_view_model_provider__new_view_model_store_factory_creation_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModelProvider", b"<init>", b"(Landroidx/lifecycle/ViewModelStore;Landroidx/lifecycle/ViewModelProvider$Factory;Landroidx/lifecycle/viewmodel/CreationExtras;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider#ViewModelProvider(androidx.lifecycle.ViewModelStore,%20androidx.lifecycle.ViewModelProvider.Factory,%20androidx.lifecycle.viewmodel.CreationExtras)>
pub fn[
  T0 : IsViewModelStore,
  T1 : IsViewModelProvider_Factory,
  T2 : @AndroidxLifecycleViewmodel.IsCreationExtras,
] ViewModelProvider::new_view_model_store_factory_creation_extras(
  store : T0,
  factory : T1,
  default_creation_extras : T2,
) -> ViewModelProvider {
  let args = m_view_model_provider__new_view_model_store_factory_creation_extras.borrow_args(
    3,
  )
  let held0 = store.as_view_model_store().as_jobject()
  args.set_obj(0, held0)
  let held1 = factory.as_view_model_provider_factory().as_jobject()
  args.set_obj(1, held1)
  let held2 = default_creation_extras.as_creation_extras().as_jobject()
  args.set_obj(2, held2)
  let made = m_view_model_provider__new_view_model_store_factory_creation_extras.invoke_new(
    args,
  )
  m_view_model_provider__new_view_model_store_factory_creation_extras.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => ViewModelProvider::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ViewModelProvider::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewModelProvider::cast(
  obj : T,
) -> ViewModelProvider? {
  @JniRuntime.cast(obj.as_jobject())
}
