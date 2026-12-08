///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider.Companion>
/// java: androidx.lifecycle.ViewModelProvider$Companion
pub struct ViewModelProvider_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewModelProvider_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewModelProvider_Companion with fn from_jobject(
  obj,
) {
  ViewModelProvider_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewModelProvider_Companion with fn static_class_name() {
  Some(b"androidx/lifecycle/ViewModelProvider$Companion")
}

///|
pub impl Eq for ViewModelProvider_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewModelProvider_Companion with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewModelProvider_Companion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewModelProvider_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewModelProvider_Companion with Eq::{equal, not_equal}

///|
pub extend ViewModelProvider_Companion with Hash::{hash_combine, hash}

///|
pub extend ViewModelProvider_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewModelProvider_Companion with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewModelProvider_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewModelProvider_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewModelProvider_Companion {
  fn as_view_model_provider_companion(Self) -> ViewModelProvider_Companion
}

///|
pub impl IsViewModelProvider_Companion for ViewModelProvider_Companion with fn as_view_model_provider_companion(
  self,
) {
  self
}

///|
pub extend ViewModelProvider_Companion with IsViewModelProvider_Companion::{
  as_view_model_provider_companion,
}

///|
pub impl @JavaLang.IsObject for ViewModelProvider_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewModelProvider_Companion with @JavaLang.IsObject::{as_object}

///|
let m_view_model_provider_companion__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModelProvider$Companion", b"create", b"(Landroidx/lifecycle/ViewModelStore;Landroidx/lifecycle/ViewModelProvider$Factory;Landroidx/lifecycle/viewmodel/CreationExtras;)Landroidx/lifecycle/ViewModelProvider;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider.Companion#create(androidx.lifecycle.ViewModelStore,%20androidx.lifecycle.ViewModelProvider.Factory,%20androidx.lifecycle.viewmodel.CreationExtras)>
pub fn[
  T0 : IsViewModelStore,
  T1 : IsViewModelProvider_Factory,
  T2 : @AndroidxLifecycleViewmodel.IsCreationExtras,
] ViewModelProvider_Companion::create(
  self : ViewModelProvider_Companion,
  store : T0,
  factory : T1,
  extras : T2,
) -> ViewModelProvider {
  let args = m_view_model_provider_companion__create.borrow_args(3)
  let held0 = store.as_view_model_store().as_jobject()
  args.set_obj(0, held0)
  let held1 = factory.as_view_model_provider_factory().as_jobject()
  args.set_obj(1, held1)
  let held2 = extras.as_creation_extras().as_jobject()
  args.set_obj(2, held2)
  let value = m_view_model_provider_companion__create.invoke_obj(self.0, args)
  m_view_model_provider_companion__create.release_args()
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
let m_view_model_provider_companion__create_view_model_store_owner_factory_creation_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModelProvider$Companion", b"create", b"(Landroidx/lifecycle/ViewModelStoreOwner;Landroidx/lifecycle/ViewModelProvider$Factory;Landroidx/lifecycle/viewmodel/CreationExtras;)Landroidx/lifecycle/ViewModelProvider;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider.Companion#create(androidx.lifecycle.ViewModelStoreOwner,%20androidx.lifecycle.ViewModelProvider.Factory,%20androidx.lifecycle.viewmodel.CreationExtras)>
pub fn[
  T0 : IsViewModelStoreOwner,
  T1 : IsViewModelProvider_Factory,
  T2 : @AndroidxLifecycleViewmodel.IsCreationExtras,
] ViewModelProvider_Companion::create_view_model_store_owner_factory_creation_extras(
  self : ViewModelProvider_Companion,
  owner : T0,
  factory : T1,
  extras : T2,
) -> ViewModelProvider {
  let args = m_view_model_provider_companion__create_view_model_store_owner_factory_creation_extras.borrow_args(
    3,
  )
  let held0 = owner.as_view_model_store_owner().as_jobject()
  args.set_obj(0, held0)
  let held1 = factory.as_view_model_provider_factory().as_jobject()
  args.set_obj(1, held1)
  let held2 = extras.as_creation_extras().as_jobject()
  args.set_obj(2, held2)
  let value = m_view_model_provider_companion__create_view_model_store_owner_factory_creation_extras.invoke_obj(
    self.0,
    args,
  )
  m_view_model_provider_companion__create_view_model_store_owner_factory_creation_extras.release_args()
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
pub fn[T : @JniRuntime.JavaObject] ViewModelProvider_Companion::cast(
  obj : T,
) -> ViewModelProvider_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
