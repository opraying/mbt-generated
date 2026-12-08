///|
/// signature: <VM:Landroidx/lifecycle/ViewModel;>Ljava/lang/Object;Lkotlin/Lazy<TVM;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelLazy>
/// java: androidx.lifecycle.ViewModelLazy
pub struct ViewModelLazy[VM](@JniRuntime.JObject)

///|
pub impl[VM] @JniRuntime.JavaObject for ViewModelLazy[VM] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[VM] @JniRuntime.JavaObject for ViewModelLazy[VM] with fn from_jobject(
  obj,
) {
  ViewModelLazy(obj)
}

///|
pub impl[VM] @JniRuntime.JavaObject for ViewModelLazy[VM] with fn static_class_name() {
  Some(b"androidx/lifecycle/ViewModelLazy")
}

///|
pub impl[VM] Eq for ViewModelLazy[VM] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[VM] Hash for ViewModelLazy[VM] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[VM] Show for ViewModelLazy[VM] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewModelLazy with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewModelLazy with Eq::{equal, not_equal}

///|
pub extend ViewModelLazy with Hash::{hash_combine, hash}

///|
pub extend ViewModelLazy with Show::{output, to_string}

///|
pub impl[VM] @debug.Debug for ViewModelLazy[VM] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewModelLazy",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewModelLazy with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewModelLazy {
  fn as_view_model_lazy(Self) -> ViewModelLazy[@JniRuntime.JObject]
}

///|
pub impl[VM] IsViewModelLazy for ViewModelLazy[VM] with fn as_view_model_lazy(
  self,
) {
  ViewModelLazy::from_jobject(self.0)
}

///|
pub extend ViewModelLazy with IsViewModelLazy::{as_view_model_lazy}

///|
pub impl[VM] @JavaLang.IsObject for ViewModelLazy[VM] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewModelLazy with @JavaLang.IsObject::{as_object}

///|
pub impl[VM] @Kotlin.IsLazy for ViewModelLazy[VM] with fn as_lazy(self) {
  @Kotlin.Lazy::from_jobject(self.0)
}

///|
pub extend ViewModelLazy with @Kotlin.IsLazy::{as_lazy}

///|
let m_view_model_lazy__is_initialized : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModelLazy", b"isInitialized", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelLazy#isInitialized()>
pub fn[VM] ViewModelLazy::is_initialized(self : ViewModelLazy[VM]) -> Bool {
  let value = m_view_model_lazy__is_initialized.invoke_bool_0(self.0)
  value
}

///|
let m_view_model_lazy__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModelLazy", b"<init>", b"(Lkotlin/reflect/KClass;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V",
  false,
)

///|
/// signature: (Lkotlin/reflect/KClass<TVM;>;Lkotlin/jvm/functions/Function0<+Landroidx/lifecycle/ViewModelStore;>;Lkotlin/jvm/functions/Function0<+Landroidx/lifecycle/ViewModelProvider$Factory;>;)V
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelLazy#ViewModelLazy(kotlin.reflect.KClass,%20kotlin.jvm.functions.Function0,%20kotlin.jvm.functions.Function0)>
pub fn[
  VM,
  T0 : @KotlinReflect.IsKClass,
  T1 : @KotlinJvmFunctions.IsFunction0,
  T2 : @KotlinJvmFunctions.IsFunction0,
] ViewModelLazy::new(
  view_model_class : T0,
  store_producer : T1,
  factory_producer : T2,
) -> ViewModelLazy[VM] {
  let args = m_view_model_lazy__new.borrow_args(3)
  let held0 = view_model_class.as_k_class().as_jobject()
  args.set_obj(0, held0)
  let held1 = store_producer.as_function0().as_jobject()
  args.set_obj(1, held1)
  let held2 = factory_producer.as_function0().as_jobject()
  args.set_obj(2, held2)
  let made = m_view_model_lazy__new.invoke_new(args)
  m_view_model_lazy__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => ViewModelLazy::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ViewModelLazy::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_view_model_lazy__new_function0 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModelLazy", b"<init>", b"(Lkotlin/reflect/KClass;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V",
  false,
)

///|
/// signature: (Lkotlin/reflect/KClass<TVM;>;Lkotlin/jvm/functions/Function0<+Landroidx/lifecycle/ViewModelStore;>;Lkotlin/jvm/functions/Function0<+Landroidx/lifecycle/ViewModelProvider$Factory;>;Lkotlin/jvm/functions/Function0<+Landroidx/lifecycle/viewmodel/CreationExtras;>;)V
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelLazy#ViewModelLazy(kotlin.reflect.KClass,%20kotlin.jvm.functions.Function0,%20kotlin.jvm.functions.Function0,%20kotlin.jvm.functions.Function0)>
pub fn[
  VM,
  T0 : @KotlinReflect.IsKClass,
  T1 : @KotlinJvmFunctions.IsFunction0,
  T2 : @KotlinJvmFunctions.IsFunction0,
  T3 : @KotlinJvmFunctions.IsFunction0,
] ViewModelLazy::new_function0(
  view_model_class : T0,
  store_producer : T1,
  factory_producer : T2,
  extras_producer : T3,
) -> ViewModelLazy[VM] {
  let args = m_view_model_lazy__new_function0.borrow_args(4)
  let held0 = view_model_class.as_k_class().as_jobject()
  args.set_obj(0, held0)
  let held1 = store_producer.as_function0().as_jobject()
  args.set_obj(1, held1)
  let held2 = factory_producer.as_function0().as_jobject()
  args.set_obj(2, held2)
  let held3 = extras_producer.as_function0().as_jobject()
  args.set_obj(3, held3)
  let made = m_view_model_lazy__new_function0.invoke_new(args)
  m_view_model_lazy__new_function0.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => ViewModelLazy::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ViewModelLazy::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_view_model_lazy__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModelLazy", b"getValue", b"()Landroidx/lifecycle/ViewModel;",
  false,
)

///|
/// signature: ()TVM;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelLazy#getValue()>
pub fn[VM : @JniRuntime.JavaObject] ViewModelLazy::value(
  self : ViewModelLazy[VM],
) -> VM {
  let value = m_view_model_lazy__value.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      VM::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VM::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject, VM] ViewModelLazy::cast(
  obj : T,
) -> ViewModelLazy[VM]? {
  @JniRuntime.cast(obj.as_jobject())
}
