///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandlesVM>
/// java: androidx.lifecycle.SavedStateHandlesVM
pub struct SavedStateHandlesVM(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SavedStateHandlesVM with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SavedStateHandlesVM with fn from_jobject(
  obj,
) {
  SavedStateHandlesVM(obj)
}

///|
pub impl @JniRuntime.JavaObject for SavedStateHandlesVM with fn static_class_name() {
  Some(b"androidx/lifecycle/SavedStateHandlesVM")
}

///|
pub impl Eq for SavedStateHandlesVM with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SavedStateHandlesVM with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SavedStateHandlesVM with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SavedStateHandlesVM with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SavedStateHandlesVM with Eq::{equal, not_equal}

///|
pub extend SavedStateHandlesVM with Hash::{hash_combine, hash}

///|
pub extend SavedStateHandlesVM with Show::{output, to_string}

///|
pub impl @debug.Debug for SavedStateHandlesVM with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SavedStateHandlesVM",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SavedStateHandlesVM with @debug.Debug::{to_repr}

///|
pub(open) trait IsSavedStateHandlesVM {
  fn as_saved_state_handles_vm(Self) -> SavedStateHandlesVM
}

///|
pub impl IsSavedStateHandlesVM for SavedStateHandlesVM with fn as_saved_state_handles_vm(
  self,
) {
  self
}

///|
pub extend SavedStateHandlesVM with IsSavedStateHandlesVM::{
  as_saved_state_handles_vm,
}

///|
pub impl IsViewModel for SavedStateHandlesVM with fn as_view_model(self) {
  ViewModel::from_jobject(self.0)
}

///|
pub extend SavedStateHandlesVM with IsViewModel::{as_view_model}

///|
pub impl @JavaLang.IsObject for SavedStateHandlesVM with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SavedStateHandlesVM with @JavaLang.IsObject::{as_object}

///|
let m_saved_state_handles_vm__handles : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateHandlesVM", b"getHandles", b"()Ljava/util/Map;",
  false,
)

///|
/// signature: ()Ljava/util/Map<Ljava/lang/String;Landroidx/lifecycle/SavedStateHandle;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandlesVM#getHandles()>
pub fn SavedStateHandlesVM::handles(
  self : SavedStateHandlesVM,
) -> @JavaUtil.Map[@JavaLang.JString, SavedStateHandle] {
  let value = m_saved_state_handles_vm__handles.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Map::from_jobject(obj)
  }
}

///|
let m_saved_state_handles_vm__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateHandlesVM", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandlesVM#SavedStateHandlesVM()>
pub fn SavedStateHandlesVM::new() -> SavedStateHandlesVM {
  let made = m_saved_state_handles_vm__new.invoke_new_0()
  match made {
    Some(obj) => SavedStateHandlesVM::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SavedStateHandlesVM::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SavedStateHandlesVM::cast(
  obj : T,
) -> SavedStateHandlesVM? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModel#onCleared()>
pub fn SavedStateHandlesVM::on_cleared(self : SavedStateHandlesVM) -> Unit {
  self.as_view_model().on_cleared()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModel#addCloseable(java.lang.String,%20java.lang.AutoCloseable)>
pub fn[T : @JavaLang.IsAutoCloseable] SavedStateHandlesVM::add_closeable_string_auto_closeable(
  self : SavedStateHandlesVM,
  key : String,
  closeable : T,
) -> Unit {
  self.as_view_model().add_closeable_string_auto_closeable(key, closeable)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModel#addCloseable(java.lang.AutoCloseable)>
pub fn[T : @JavaLang.IsAutoCloseable] SavedStateHandlesVM::add_closeable(
  self : SavedStateHandlesVM,
  closeable : T,
) -> Unit {
  self.as_view_model().add_closeable(closeable)
}

///|
/// signature: <T::Ljava/lang/AutoCloseable;>(Ljava/lang/String;)TT;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModel#getCloseable(java.lang.String)>
pub fn SavedStateHandlesVM::get_closeable(
  self : SavedStateHandlesVM,
  key : String,
) -> @JavaLang.AutoCloseable? {
  self.as_view_model().get_closeable(key)
}
