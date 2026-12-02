/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandle.Companion>
/// java: androidx.lifecycle.SavedStateHandle$Companion
pub struct SavedStateHandle_Companion(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for SavedStateHandle_Companion with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for SavedStateHandle_Companion with from_jobject(obj) {
  SavedStateHandle_Companion(obj)
}

pub impl @JniRuntime.JavaObject for SavedStateHandle_Companion with static_class_name() {
  Some(b"androidx/lifecycle/SavedStateHandle$Companion")
}

pub impl Eq for SavedStateHandle_Companion with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for SavedStateHandle_Companion with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for SavedStateHandle_Companion with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend SavedStateHandle_Companion with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend SavedStateHandle_Companion with Eq::{equal, not_equal}

pub extend SavedStateHandle_Companion with Hash::{hash_combine, hash}

pub extend SavedStateHandle_Companion with Show::{output, to_string}

pub impl @debug.Debug for SavedStateHandle_Companion with to_repr(self) {
  @debug.Repr::opaque_("SavedStateHandle_Companion", @debug.Repr::literal(self.0.to_string()))
}

pub extend SavedStateHandle_Companion with @debug.Debug::{to_repr}

pub(open) trait IsSavedStateHandle_Companion {
  as_saved_state_handle_companion(Self) -> SavedStateHandle_Companion
}

pub impl IsSavedStateHandle_Companion for SavedStateHandle_Companion with as_saved_state_handle_companion(self) {
  self
}

pub extend SavedStateHandle_Companion with IsSavedStateHandle_Companion::{as_saved_state_handle_companion}

pub impl @JavaLang.IsObject for SavedStateHandle_Companion with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend SavedStateHandle_Companion with @JavaLang.IsObject::{as_object}

let m_saved_state_handle_companion__create_handle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/lifecycle/SavedStateHandle$Companion", b"createHandle", b"(Landroid/os/Bundle;Landroid/os/Bundle;)Landroidx/lifecycle/SavedStateHandle;", false)
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandle.Companion#createHandle(android.os.Bundle,%20android.os.Bundle)>
pub fn[T0 : @AndroidOs.IsBundle, T1 : @AndroidOs.IsBundle] SavedStateHandle_Companion::create_handle(self : SavedStateHandle_Companion, restored_state : T0?, default_state : T1?) -> SavedStateHandle {
  let args = m_saved_state_handle_companion__create_handle.borrow_args(2)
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
  let value = m_saved_state_handle_companion__create_handle.invoke_obj(self.0, args)
  m_saved_state_handle_companion__create_handle.release_args()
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

let m_saved_state_handle_companion__validate_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/lifecycle/SavedStateHandle$Companion", b"validateValue", b"(Ljava/lang/Object;)Z", false)
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandle.Companion#validateValue(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SavedStateHandle_Companion::validate_value(self : SavedStateHandle_Companion, value : T?) -> Bool {
  let held0 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_saved_state_handle_companion__validate_value.invoke_bool_obj(self.0, held0)
  value
}

pub fn[T : @JniRuntime.JavaObject] SavedStateHandle_Companion::cast(obj : T) -> SavedStateHandle_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}

