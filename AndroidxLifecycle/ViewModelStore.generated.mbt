/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelStore>
/// java: androidx.lifecycle.ViewModelStore
pub struct ViewModelStore(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ViewModelStore with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ViewModelStore with from_jobject(obj) {
  ViewModelStore(obj)
}

pub impl @JniRuntime.JavaObject for ViewModelStore with static_class_name() {
  Some(b"androidx/lifecycle/ViewModelStore")
}

pub impl Eq for ViewModelStore with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ViewModelStore with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ViewModelStore with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ViewModelStore with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ViewModelStore with Eq::{equal, not_equal}

pub extend ViewModelStore with Hash::{hash_combine, hash}

pub extend ViewModelStore with Show::{output, to_string}

pub impl @debug.Debug for ViewModelStore with to_repr(self) {
  @debug.Repr::opaque_("ViewModelStore", @debug.Repr::literal(self.0.to_string()))
}

pub extend ViewModelStore with @debug.Debug::{to_repr}

pub(open) trait IsViewModelStore {
  as_view_model_store(Self) -> ViewModelStore
}

pub impl IsViewModelStore for ViewModelStore with as_view_model_store(self) {
  self
}

pub extend ViewModelStore with IsViewModelStore::{as_view_model_store}

pub impl @JavaLang.IsObject for ViewModelStore with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ViewModelStore with @JavaLang.IsObject::{as_object}

let m_view_model_store__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/lifecycle/ViewModelStore", b"clear", b"()V", false)
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelStore#clear()>
pub fn ViewModelStore::clear(self : ViewModelStore) -> Unit {
  m_view_model_store__clear.invoke_void_0(self.0)
}

let m_view_model_store__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/lifecycle/ViewModelStore", b"get", b"(Ljava/lang/Object;)Landroidx/lifecycle/ViewModel;", false)
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelStore#get(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ViewModelStore::get(self : ViewModelStore, key : T?) -> ViewModel? {
  let held0 = match key {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_view_model_store__get.invoke_obj_obj(self.0, held0)
  match value {
    None => None
    Some(obj) => Some(ViewModel::from_jobject(obj))
  }
}

let m_view_model_store__get_or_put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/lifecycle/ViewModelStore", b"getOrPut", b"(Ljava/lang/Object;Lkotlin/jvm/functions/Function0;)Landroidx/lifecycle/ViewModel;", false)
/// signature: <T:Landroidx/lifecycle/ViewModel;>(Ljava/lang/Object;Lkotlin/jvm/functions/Function0<+TT;>;)TT;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelStore#getOrPut(java.lang.Object,%20kotlin.jvm.functions.Function0)>
pub fn[T0 : @JavaLang.IsObject, T1 : @KotlinJvmFunctions.IsFunction0] ViewModelStore::get_or_put(self : ViewModelStore, key : T0?, default_value : T1) -> ViewModel {
  let args = m_view_model_store__get_or_put.borrow_args(2)
  let held0 = match key {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = default_value.as_function0().as_jobject()
  args.set_obj(1, held1)
  let value = m_view_model_store__get_or_put.invoke_obj(self.0, args)
  m_view_model_store__get_or_put.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewModel::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewModel::from_jobject(obj)
  }
}

let m_view_model_store__keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/lifecycle/ViewModelStore", b"keys", b"()Ljava/util/Set;", false)
/// signature: ()Ljava/util/Set<Ljava/lang/Object;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelStore#keys()>
pub fn ViewModelStore::keys(self : ViewModelStore) -> @JavaUtil.Set[@JavaLang.Object] {
  let value = m_view_model_store__keys.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

let m_view_model_store__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/lifecycle/ViewModelStore", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelStore#ViewModelStore()>
pub fn ViewModelStore::new() -> ViewModelStore {
  let made = m_view_model_store__new.invoke_new_0()
  match made {
    Some(obj) => ViewModelStore::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ViewModelStore::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_view_model_store__put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/lifecycle/ViewModelStore", b"put", b"(Ljava/lang/Object;Landroidx/lifecycle/ViewModel;)V", false)
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelStore#put(java.lang.Object,%20androidx.lifecycle.ViewModel)>
pub fn[T0 : @JavaLang.IsObject, T1 : IsViewModel] ViewModelStore::put(self : ViewModelStore, key : T0?, view_model : T1) -> Unit {
  let args = m_view_model_store__put.borrow_args(2)
  let held0 = match key {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = view_model.as_view_model().as_jobject()
  args.set_obj(1, held1)
  m_view_model_store__put.invoke_void(self.0, args)
  m_view_model_store__put.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_view_model_store__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/lifecycle/ViewModelStore", b"toString", b"()Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelStore#toString()>
pub fn ViewModelStore::to_string_(self : ViewModelStore) -> String {
  let value = m_view_model_store__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

pub fn[T : @JniRuntime.JavaObject] ViewModelStore::cast(obj : T) -> ViewModelStore? {
  @JniRuntime.cast(obj.as_jobject())
}

