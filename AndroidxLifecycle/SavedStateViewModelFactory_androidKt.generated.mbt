///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateViewModelFactory_androidKt>
/// java: androidx.lifecycle.SavedStateViewModelFactory_androidKt
pub struct SavedStateViewModelFactory_androidKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SavedStateViewModelFactory_androidKt with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SavedStateViewModelFactory_androidKt with fn from_jobject(
  obj,
) {
  SavedStateViewModelFactory_androidKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for SavedStateViewModelFactory_androidKt with fn static_class_name() {
  Some(b"androidx/lifecycle/SavedStateViewModelFactory_androidKt")
}

///|
pub impl Eq for SavedStateViewModelFactory_androidKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SavedStateViewModelFactory_androidKt with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SavedStateViewModelFactory_androidKt with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SavedStateViewModelFactory_androidKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SavedStateViewModelFactory_androidKt with Eq::{equal, not_equal}

///|
pub extend SavedStateViewModelFactory_androidKt with Hash::{hash_combine, hash}

///|
pub extend SavedStateViewModelFactory_androidKt with Show::{output, to_string}

///|
pub impl @debug.Debug for SavedStateViewModelFactory_androidKt with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "SavedStateViewModelFactory_androidKt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SavedStateViewModelFactory_androidKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsSavedStateViewModelFactory_androidKt {
  fn as_saved_state_view_model_factory_android_kt(Self) -> SavedStateViewModelFactory_androidKt
}

///|
pub impl IsSavedStateViewModelFactory_androidKt for SavedStateViewModelFactory_androidKt with fn as_saved_state_view_model_factory_android_kt(
  self,
) {
  self
}

///|
pub extend SavedStateViewModelFactory_androidKt with IsSavedStateViewModelFactory_androidKt::{
  as_saved_state_view_model_factory_android_kt,
}

///|
pub impl @JavaLang.IsObject for SavedStateViewModelFactory_androidKt with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SavedStateViewModelFactory_androidKt with @JavaLang.IsObject::{
  as_object,
}

///|
let m_saved_state_view_model_factory_android_kt__find_matching_constructor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateViewModelFactory_androidKt", b"findMatchingConstructor",
  b"(Ljava/lang/Class;Ljava/util/List;)Ljava/lang/reflect/Constructor;", true,
)

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/Class<TT;>;Ljava/util/List<+Ljava/lang/Class<*>;>;)Ljava/lang/reflect/Constructor<TT;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateViewModelFactory_androidKt#findMatchingConstructor(java.lang.Class,%20java.util.List)>
pub fn[T, W : @JavaUtil.IsList] SavedStateViewModelFactory_androidKt::find_matching_constructor(
  model_class : @JavaLang.Class[T],
  signature : W,
) -> @JavaLangReflect.Constructor[T]? {
  let args = m_saved_state_view_model_factory_android_kt__find_matching_constructor.borrow_args(
    2,
  )
  let held0 = model_class.as_jobject()
  args.set_obj(0, held0)
  let held1 = signature.as_list().as_jobject()
  args.set_obj(1, held1)
  let value = m_saved_state_view_model_factory_android_kt__find_matching_constructor.invoke_static_obj(
    args,
  )
  m_saved_state_view_model_factory_android_kt__find_matching_constructor.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaLangReflect.Constructor::from_jobject(obj))
  }
}

///|
let m_saved_state_view_model_factory_android_kt__new_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateViewModelFactory_androidKt", b"newInstance", b"(Ljava/lang/Class;Ljava/lang/reflect/Constructor;[Ljava/lang/Object;)Landroidx/lifecycle/ViewModel;",
  true,
)

///|
/// signature: <T:Landroidx/lifecycle/ViewModel;>(Ljava/lang/Class<TT;>;Ljava/lang/reflect/Constructor<TT;>;[Ljava/lang/Object;)TT;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateViewModelFactory_androidKt#newInstance(java.lang.Class,%20java.lang.reflect.Constructor,%20java.lang.Object[])>
pub fn[T : @JniRuntime.JavaObject] SavedStateViewModelFactory_androidKt::new_instance(
  model_class : @JavaLang.Class[T],
  constructor_ : @JavaLangReflect.Constructor[T],
  params : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> T? {
  let args = m_saved_state_view_model_factory_android_kt__new_instance.borrow_args(
    3,
  )
  let held0 = model_class.as_jobject()
  args.set_obj(0, held0)
  let held1 = constructor_.as_jobject()
  args.set_obj(1, held1)
  let held2 = params.as_jobject()
  args.set_obj(2, held2)
  let value = m_saved_state_view_model_factory_android_kt__new_instance.invoke_static_obj(
    args,
  )
  m_saved_state_view_model_factory_android_kt__new_instance.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SavedStateViewModelFactory_androidKt::cast(
  obj : T,
) -> SavedStateViewModelFactory_androidKt? {
  @JniRuntime.cast(obj.as_jobject())
}
