///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandle>
/// java: androidx.lifecycle.SavedStateHandle
pub struct SavedStateHandle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SavedStateHandle with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SavedStateHandle with fn from_jobject(obj) {
  SavedStateHandle(obj)
}

///|
pub impl @JniRuntime.JavaObject for SavedStateHandle with fn static_class_name() {
  Some(b"androidx/lifecycle/SavedStateHandle")
}

///|
pub impl Eq for SavedStateHandle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SavedStateHandle with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SavedStateHandle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SavedStateHandle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SavedStateHandle with Eq::{equal, not_equal}

///|
pub extend SavedStateHandle with Hash::{hash_combine, hash}

///|
pub extend SavedStateHandle with Show::{output, to_string}

///|
pub impl @debug.Debug for SavedStateHandle with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SavedStateHandle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SavedStateHandle with @debug.Debug::{to_repr}

///|
pub(open) trait IsSavedStateHandle {
  fn as_saved_state_handle(Self) -> SavedStateHandle
}

///|
pub impl IsSavedStateHandle for SavedStateHandle with fn as_saved_state_handle(
  self,
) {
  self
}

///|
pub extend SavedStateHandle with IsSavedStateHandle::{as_saved_state_handle}

///|
pub impl @JavaLang.IsObject for SavedStateHandle with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SavedStateHandle with @JavaLang.IsObject::{as_object}

///|
let f_saved_state_handle__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/lifecycle/SavedStateHandle", b"Companion", b"Landroidx/lifecycle/SavedStateHandle$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandle#Companion>
pub fn SavedStateHandle::get_companion() -> SavedStateHandle_Companion {
  match f_saved_state_handle__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      SavedStateHandle_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SavedStateHandle_Companion::from_jobject(obj)
  }
}

///|
let m_saved_state_handle__clear_saved_state_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateHandle", b"clearSavedStateProvider", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandle#clearSavedStateProvider(java.lang.String)>
pub fn SavedStateHandle::clear_saved_state_provider(
  self : SavedStateHandle,
  key : String,
) -> Unit {
  let args = m_saved_state_handle__clear_saved_state_provider.borrow_args(1)
  args.set_string(0, key)
  m_saved_state_handle__clear_saved_state_provider.invoke_void(self.0, args)
  args.drop_locals()
  m_saved_state_handle__clear_saved_state_provider.release_args()
}

///|
let m_saved_state_handle__contains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateHandle", b"contains", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandle#contains(java.lang.String)>
pub fn SavedStateHandle::contains(
  self : SavedStateHandle,
  key : String,
) -> Bool {
  let args = m_saved_state_handle__contains.borrow_args(1)
  args.set_string(0, key)
  let value = m_saved_state_handle__contains.invoke_bool(self.0, args)
  args.drop_locals()
  m_saved_state_handle__contains.release_args()
  value
}

///|
let m_saved_state_handle__create_handle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateHandle", b"createHandle", b"(Landroid/os/Bundle;Landroid/os/Bundle;)Landroidx/lifecycle/SavedStateHandle;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandle#createHandle(android.os.Bundle,%20android.os.Bundle)>
pub fn[T0 : @AndroidOs.IsBundle, T1 : @AndroidOs.IsBundle] SavedStateHandle::create_handle(
  restored_state : T0?,
  default_state : T1?,
) -> SavedStateHandle {
  let args = m_saved_state_handle__create_handle.borrow_args(2)
  let held0 = match restored_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match default_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_saved_state_handle__create_handle.invoke_static_obj(args)
  m_saved_state_handle__create_handle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      SavedStateHandle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SavedStateHandle::from_jobject(obj)
  }
}

///|
let m_saved_state_handle__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateHandle", b"get", b"(Ljava/lang/String;)Ljava/lang/Object;",
  false,
)

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/String;)TT;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandle#get(java.lang.String)>
pub fn SavedStateHandle::get(
  self : SavedStateHandle,
  key : String,
) -> @JavaLang.Object? {
  let args = m_saved_state_handle__get.borrow_args(1)
  args.set_string(0, key)
  let value = m_saved_state_handle__get.invoke_obj(self.0, args)
  args.drop_locals()
  m_saved_state_handle__get.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_saved_state_handle__get_live_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateHandle", b"getLiveData", b"(Ljava/lang/String;)Landroidx/lifecycle/MutableLiveData;",
  false,
)

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/String;)Landroidx/lifecycle/MutableLiveData<TT;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandle#getLiveData(java.lang.String)>
pub fn SavedStateHandle::get_live_data(
  self : SavedStateHandle,
  key : String,
) -> MutableLiveData[@JniRuntime.JObject] {
  let args = m_saved_state_handle__get_live_data.borrow_args(1)
  args.set_string(0, key)
  let value = m_saved_state_handle__get_live_data.invoke_obj(self.0, args)
  args.drop_locals()
  m_saved_state_handle__get_live_data.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      MutableLiveData::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MutableLiveData::from_jobject(obj)
  }
}

///|
let m_saved_state_handle__get_live_data_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateHandle", b"getLiveData", b"(Ljava/lang/String;Ljava/lang/Object;)Landroidx/lifecycle/MutableLiveData;",
  false,
)

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/String;TT;)Landroidx/lifecycle/MutableLiveData<TT;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandle#getLiveData(java.lang.String,%20java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] SavedStateHandle::get_live_data_object(
  self : SavedStateHandle,
  key : String,
  initial_value : T,
) -> MutableLiveData[T] {
  let args = m_saved_state_handle__get_live_data_object.borrow_args(2)
  args.set_string(0, key)
  let held1 = initial_value.as_jobject()
  args.set_obj(1, held1)
  let value = m_saved_state_handle__get_live_data_object.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_saved_state_handle__get_live_data_object.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      MutableLiveData::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MutableLiveData::from_jobject(obj)
  }
}

///|
let m_saved_state_handle__get_mutable_state_flow : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateHandle", b"getMutableStateFlow", b"(Ljava/lang/String;Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;",
  false,
)

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/String;TT;)Lkotlinx/coroutines/flow/MutableStateFlow<TT;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandle#getMutableStateFlow(java.lang.String,%20java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] SavedStateHandle::get_mutable_state_flow(
  self : SavedStateHandle,
  key : String,
  initial_value : T,
) -> @KotlinxCoroutinesFlow.MutableStateFlow[T] {
  let args = m_saved_state_handle__get_mutable_state_flow.borrow_args(2)
  args.set_string(0, key)
  let held1 = initial_value.as_jobject()
  args.set_obj(1, held1)
  let value = m_saved_state_handle__get_mutable_state_flow.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_saved_state_handle__get_mutable_state_flow.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinxCoroutinesFlow.MutableStateFlow::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @KotlinxCoroutinesFlow.MutableStateFlow::from_jobject(obj)
  }
}

///|
let m_saved_state_handle__get_state_flow : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateHandle", b"getStateFlow", b"(Ljava/lang/String;Ljava/lang/Object;)Lkotlinx/coroutines/flow/StateFlow;",
  false,
)

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/String;TT;)Lkotlinx/coroutines/flow/StateFlow<TT;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandle#getStateFlow(java.lang.String,%20java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] SavedStateHandle::get_state_flow(
  self : SavedStateHandle,
  key : String,
  initial_value : T,
) -> @KotlinxCoroutinesFlow.StateFlow[T] {
  let args = m_saved_state_handle__get_state_flow.borrow_args(2)
  args.set_string(0, key)
  let held1 = initial_value.as_jobject()
  args.set_obj(1, held1)
  let value = m_saved_state_handle__get_state_flow.invoke_obj(self.0, args)
  args.drop_locals()
  m_saved_state_handle__get_state_flow.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinxCoroutinesFlow.StateFlow::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinxCoroutinesFlow.StateFlow::from_jobject(obj)
  }
}

///|
let m_saved_state_handle__keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateHandle", b"keys", b"()Ljava/util/Set;", false,
)

///|
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandle#keys()>
pub fn SavedStateHandle::keys(
  self : SavedStateHandle,
) -> @JavaUtil.Set[@JavaLang.JString] {
  let value = m_saved_state_handle__keys.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
let m_saved_state_handle__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateHandle", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandle#SavedStateHandle()>
pub fn SavedStateHandle::new() -> SavedStateHandle {
  let made = m_saved_state_handle__new.invoke_new_0()
  match made {
    Some(obj) => SavedStateHandle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SavedStateHandle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_saved_state_handle__new_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateHandle", b"<init>", b"(Ljava/util/Map;)V", false,
)

///|
/// signature: (Ljava/util/Map<Ljava/lang/String;+Ljava/lang/Object;>;)V
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandle#SavedStateHandle(java.util.Map)>
pub fn[T : @JavaUtil.IsMap] SavedStateHandle::new_map(
  initial_state : T,
) -> SavedStateHandle {
  let made = m_saved_state_handle__new_map.invoke_new_obj(
    initial_state.as_map().as_jobject(),
  )
  match made {
    Some(obj) => SavedStateHandle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SavedStateHandle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_saved_state_handle__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateHandle", b"remove", b"(Ljava/lang/String;)Ljava/lang/Object;",
  false,
)

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/String;)TT;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandle#remove(java.lang.String)>
pub fn SavedStateHandle::remove(
  self : SavedStateHandle,
  key : String,
) -> @JavaLang.Object? {
  let args = m_saved_state_handle__remove.borrow_args(1)
  args.set_string(0, key)
  let value = m_saved_state_handle__remove.invoke_obj(self.0, args)
  args.drop_locals()
  m_saved_state_handle__remove.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_saved_state_handle__saved_state_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateHandle", b"savedStateProvider", b"()Landroidx/savedstate/SavedStateRegistry$SavedStateProvider;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandle#savedStateProvider()>
pub fn SavedStateHandle::saved_state_provider(
  self : SavedStateHandle,
) -> @AndroidxSavedstate.SavedStateRegistry_SavedStateProvider {
  let value = m_saved_state_handle__saved_state_provider.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxSavedstate.SavedStateRegistry_SavedStateProvider::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxSavedstate.SavedStateRegistry_SavedStateProvider::from_jobject(
        obj,
      )
  }
}

///|
let m_saved_state_handle__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateHandle", b"set", b"(Ljava/lang/String;Ljava/lang/Object;)V",
  false,
)

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/String;TT;)V
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandle#set(java.lang.String,%20java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] SavedStateHandle::set(
  self : SavedStateHandle,
  key : String,
  value : T?,
) -> Unit {
  let args = m_saved_state_handle__set.borrow_args(2)
  args.set_string(0, key)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  args.set_obj(1, held1)
  m_saved_state_handle__set.invoke_void(self.0, args)
  args.drop_locals()
  m_saved_state_handle__set.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_saved_state_handle__set_saved_state_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateHandle", b"setSavedStateProvider", b"(Ljava/lang/String;Landroidx/savedstate/SavedStateRegistry$SavedStateProvider;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandle#setSavedStateProvider(java.lang.String,%20androidx.savedstate.SavedStateRegistry.SavedStateProvider)>
pub fn[T : @AndroidxSavedstate.IsSavedStateRegistry_SavedStateProvider] SavedStateHandle::set_saved_state_provider(
  self : SavedStateHandle,
  key : String,
  provider : T,
) -> Unit {
  let args = m_saved_state_handle__set_saved_state_provider.borrow_args(2)
  args.set_string(0, key)
  let held1 = provider
    .as_saved_state_registry_saved_state_provider()
    .as_jobject()
  args.set_obj(1, held1)
  m_saved_state_handle__set_saved_state_provider.invoke_void(self.0, args)
  args.drop_locals()
  m_saved_state_handle__set_saved_state_provider.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] SavedStateHandle::cast(
  obj : T,
) -> SavedStateHandle? {
  @JniRuntime.cast(obj.as_jobject())
}
