///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentViewModelLazyKt>
/// java: androidx.fragment.app.FragmentViewModelLazyKt
pub struct FragmentViewModelLazyKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FragmentViewModelLazyKt with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FragmentViewModelLazyKt with fn from_jobject(
  obj,
) {
  FragmentViewModelLazyKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for FragmentViewModelLazyKt with fn static_class_name() {
  Some(b"androidx/fragment/app/FragmentViewModelLazyKt")
}

///|
pub impl Eq for FragmentViewModelLazyKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FragmentViewModelLazyKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FragmentViewModelLazyKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FragmentViewModelLazyKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FragmentViewModelLazyKt with Eq::{equal, not_equal}

///|
pub extend FragmentViewModelLazyKt with Hash::{hash_combine, hash}

///|
pub extend FragmentViewModelLazyKt with Show::{output, to_string}

///|
pub impl @debug.Debug for FragmentViewModelLazyKt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FragmentViewModelLazyKt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FragmentViewModelLazyKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsFragmentViewModelLazyKt {
  fn as_fragment_view_model_lazy_kt(Self) -> FragmentViewModelLazyKt
}

///|
pub impl IsFragmentViewModelLazyKt for FragmentViewModelLazyKt with fn as_fragment_view_model_lazy_kt(
  self,
) {
  self
}

///|
pub extend FragmentViewModelLazyKt with IsFragmentViewModelLazyKt::{
  as_fragment_view_model_lazy_kt,
}

///|
pub impl @JavaLang.IsObject for FragmentViewModelLazyKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FragmentViewModelLazyKt with @JavaLang.IsObject::{as_object}

///|
let m_fragment_view_model_lazy_kt__create_view_model_lazy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentViewModelLazyKt", b"createViewModelLazy", b"(Landroidx/fragment/app/Fragment;Lkotlin/reflect/KClass;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;",
  true,
)

///|
/// signature: <VM:Landroidx/lifecycle/ViewModel;>(Landroidx/fragment/app/Fragment;Lkotlin/reflect/KClass<TVM;>;Lkotlin/jvm/functions/Function0<+Landroidx/lifecycle/ViewModelStore;>;Lkotlin/jvm/functions/Function0<+Landroidx/lifecycle/viewmodel/CreationExtras;>;Lkotlin/jvm/functions/Function0<+Landroidx/lifecycle/ViewModelProvider$Factory;>;)Lkotlin/Lazy<TVM;>;
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentViewModelLazyKt#createViewModelLazy(androidx.fragment.app.Fragment,%20kotlin.reflect.KClass,%20kotlin.jvm.functions.Function0,%20kotlin.jvm.functions.Function0,%20kotlin.jvm.functions.Function0)>
pub fn[
  VM,
  T0 : IsFragment,
  T2 : @KotlinJvmFunctions.IsFunction0,
  T3 : @KotlinJvmFunctions.IsFunction0,
  T4 : @KotlinJvmFunctions.IsFunction0,
] FragmentViewModelLazyKt::create_view_model_lazy(
  receiver : T0,
  view_model_class : @KotlinReflect.KClass[VM],
  store_producer : T2,
  extras_producer : T3,
  factory_producer : T4?,
) -> @Kotlin.Lazy[VM] {
  let args = m_fragment_view_model_lazy_kt__create_view_model_lazy.borrow_args(
    5,
  )
  let held0 = receiver.as_fragment().as_jobject()
  args.set_obj(0, held0)
  let held1 = view_model_class.as_jobject()
  args.set_obj(1, held1)
  let held2 = store_producer.as_function0().as_jobject()
  args.set_obj(2, held2)
  let held3 = extras_producer.as_function0().as_jobject()
  args.set_obj(3, held3)
  let held4 = match factory_producer {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_function0().as_jobject()
  }
  args.set_obj(4, held4)
  let value = m_fragment_view_model_lazy_kt__create_view_model_lazy.invoke_static_obj(
    args,
  )
  m_fragment_view_model_lazy_kt__create_view_model_lazy.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  match value {
    None => {
      @JniRuntime.abort_null()
      @Kotlin.Lazy::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @Kotlin.Lazy::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] FragmentViewModelLazyKt::cast(
  obj : T,
) -> FragmentViewModelLazyKt? {
  @JniRuntime.cast(obj.as_jobject())
}
