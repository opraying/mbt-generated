///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ImmLeaksCleaner.Cleaner>
/// java: androidx.activity.ImmLeaksCleaner$Cleaner
pub struct ImmLeaksCleaner_Cleaner(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ImmLeaksCleaner_Cleaner with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ImmLeaksCleaner_Cleaner with fn from_jobject(
  obj,
) {
  ImmLeaksCleaner_Cleaner(obj)
}

///|
pub impl @JniRuntime.JavaObject for ImmLeaksCleaner_Cleaner with fn static_class_name() {
  Some(b"androidx/activity/ImmLeaksCleaner$Cleaner")
}

///|
pub impl Eq for ImmLeaksCleaner_Cleaner with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ImmLeaksCleaner_Cleaner with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ImmLeaksCleaner_Cleaner with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ImmLeaksCleaner_Cleaner with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ImmLeaksCleaner_Cleaner with Eq::{equal, not_equal}

///|
pub extend ImmLeaksCleaner_Cleaner with Hash::{hash_combine, hash}

///|
pub extend ImmLeaksCleaner_Cleaner with Show::{output, to_string}

///|
pub impl @debug.Debug for ImmLeaksCleaner_Cleaner with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ImmLeaksCleaner_Cleaner",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ImmLeaksCleaner_Cleaner with @debug.Debug::{to_repr}

///|
pub(open) trait IsImmLeaksCleaner_Cleaner {
  fn as_imm_leaks_cleaner_cleaner(Self) -> ImmLeaksCleaner_Cleaner
}

///|
pub impl IsImmLeaksCleaner_Cleaner for ImmLeaksCleaner_Cleaner with fn as_imm_leaks_cleaner_cleaner(
  self,
) {
  self
}

///|
pub extend ImmLeaksCleaner_Cleaner with IsImmLeaksCleaner_Cleaner::{
  as_imm_leaks_cleaner_cleaner,
}

///|
pub impl @JavaLang.IsObject for ImmLeaksCleaner_Cleaner with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ImmLeaksCleaner_Cleaner with @JavaLang.IsObject::{as_object}

///|
let m_imm_leaks_cleaner_cleaner__clear_next_served_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ImmLeaksCleaner$Cleaner", b"clearNextServedView", b"(Landroid/view/inputmethod/InputMethodManager;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ImmLeaksCleaner.Cleaner#clearNextServedView(android.view.inputmethod.InputMethodManager)>
pub fn[T : @AndroidViewInputmethod.IsInputMethodManager] ImmLeaksCleaner_Cleaner::clear_next_served_view(
  self : ImmLeaksCleaner_Cleaner,
  receiver : T,
) -> Bool {
  let value = m_imm_leaks_cleaner_cleaner__clear_next_served_view.invoke_bool_obj(
    self.0,
    receiver.as_input_method_manager().as_jobject(),
  )
  value
}

///|
let m_imm_leaks_cleaner_cleaner__get_lock : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ImmLeaksCleaner$Cleaner", b"getLock", b"(Landroid/view/inputmethod/InputMethodManager;)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ImmLeaksCleaner.Cleaner#getLock(android.view.inputmethod.InputMethodManager)>
pub fn[T : @AndroidViewInputmethod.IsInputMethodManager] ImmLeaksCleaner_Cleaner::get_lock(
  self : ImmLeaksCleaner_Cleaner,
  receiver : T,
) -> @JavaLang.Object? {
  let value = m_imm_leaks_cleaner_cleaner__get_lock.invoke_obj_obj(
    self.0,
    receiver.as_input_method_manager().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_imm_leaks_cleaner_cleaner__get_served_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ImmLeaksCleaner$Cleaner", b"getServedView", b"(Landroid/view/inputmethod/InputMethodManager;)Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ImmLeaksCleaner.Cleaner#getServedView(android.view.inputmethod.InputMethodManager)>
pub fn[T : @AndroidViewInputmethod.IsInputMethodManager] ImmLeaksCleaner_Cleaner::get_served_view(
  self : ImmLeaksCleaner_Cleaner,
  receiver : T,
) -> @AndroidView.View? {
  let value = m_imm_leaks_cleaner_cleaner__get_served_view.invoke_obj_obj(
    self.0,
    receiver.as_input_method_manager().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ImmLeaksCleaner_Cleaner::cast(
  obj : T,
) -> ImmLeaksCleaner_Cleaner? {
  @JniRuntime.cast(obj.as_jobject())
}
