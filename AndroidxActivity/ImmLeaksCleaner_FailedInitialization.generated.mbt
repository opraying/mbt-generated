///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ImmLeaksCleaner.FailedInitialization>
/// java: androidx.activity.ImmLeaksCleaner$FailedInitialization
pub struct ImmLeaksCleaner_FailedInitialization(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ImmLeaksCleaner_FailedInitialization with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ImmLeaksCleaner_FailedInitialization with fn from_jobject(
  obj,
) {
  ImmLeaksCleaner_FailedInitialization(obj)
}

///|
pub impl @JniRuntime.JavaObject for ImmLeaksCleaner_FailedInitialization with fn static_class_name() {
  Some(b"androidx/activity/ImmLeaksCleaner$FailedInitialization")
}

///|
pub impl Eq for ImmLeaksCleaner_FailedInitialization with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ImmLeaksCleaner_FailedInitialization with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ImmLeaksCleaner_FailedInitialization with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ImmLeaksCleaner_FailedInitialization with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ImmLeaksCleaner_FailedInitialization with Eq::{equal, not_equal}

///|
pub extend ImmLeaksCleaner_FailedInitialization with Hash::{hash_combine, hash}

///|
pub extend ImmLeaksCleaner_FailedInitialization with Show::{output, to_string}

///|
pub impl @debug.Debug for ImmLeaksCleaner_FailedInitialization with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ImmLeaksCleaner_FailedInitialization",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ImmLeaksCleaner_FailedInitialization with @debug.Debug::{to_repr}

///|
pub(open) trait IsImmLeaksCleaner_FailedInitialization {
  fn as_imm_leaks_cleaner_failed_initialization(Self) -> ImmLeaksCleaner_FailedInitialization
}

///|
pub impl IsImmLeaksCleaner_FailedInitialization for ImmLeaksCleaner_FailedInitialization with fn as_imm_leaks_cleaner_failed_initialization(
  self,
) {
  self
}

///|
pub extend ImmLeaksCleaner_FailedInitialization with IsImmLeaksCleaner_FailedInitialization::{
  as_imm_leaks_cleaner_failed_initialization,
}

///|
pub impl IsImmLeaksCleaner_Cleaner for ImmLeaksCleaner_FailedInitialization with fn as_imm_leaks_cleaner_cleaner(
  self,
) {
  ImmLeaksCleaner_Cleaner::from_jobject(self.0)
}

///|
pub extend ImmLeaksCleaner_FailedInitialization with IsImmLeaksCleaner_Cleaner::{
  as_imm_leaks_cleaner_cleaner,
}

///|
pub impl @JavaLang.IsObject for ImmLeaksCleaner_FailedInitialization with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ImmLeaksCleaner_FailedInitialization with @JavaLang.IsObject::{
  as_object,
}

///|
let f_imm_leaks_cleaner_failed_initialization__instance : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/activity/ImmLeaksCleaner$FailedInitialization", b"INSTANCE", b"Landroidx/activity/ImmLeaksCleaner$FailedInitialization;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ImmLeaksCleaner.FailedInitialization#INSTANCE>
pub fn ImmLeaksCleaner_FailedInitialization::get_instance() -> ImmLeaksCleaner_FailedInitialization {
  match f_imm_leaks_cleaner_failed_initialization__instance.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ImmLeaksCleaner_FailedInitialization::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ImmLeaksCleaner_FailedInitialization::from_jobject(obj)
  }
}

///|
let m_imm_leaks_cleaner_failed_initialization__clear_next_served_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ImmLeaksCleaner$FailedInitialization", b"clearNextServedView",
  b"(Landroid/view/inputmethod/InputMethodManager;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ImmLeaksCleaner.FailedInitialization#clearNextServedView(android.view.inputmethod.InputMethodManager)>
pub fn[T : @AndroidViewInputmethod.IsInputMethodManager] ImmLeaksCleaner_FailedInitialization::clear_next_served_view(
  self : ImmLeaksCleaner_FailedInitialization,
  receiver : T,
) -> Bool {
  let value = m_imm_leaks_cleaner_failed_initialization__clear_next_served_view.invoke_bool_obj(
    self.0,
    receiver.as_input_method_manager().as_jobject(),
  )
  value
}

///|
let m_imm_leaks_cleaner_failed_initialization__get_lock : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ImmLeaksCleaner$FailedInitialization", b"getLock", b"(Landroid/view/inputmethod/InputMethodManager;)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ImmLeaksCleaner.FailedInitialization#getLock(android.view.inputmethod.InputMethodManager)>
pub fn[T : @AndroidViewInputmethod.IsInputMethodManager] ImmLeaksCleaner_FailedInitialization::get_lock(
  self : ImmLeaksCleaner_FailedInitialization,
  receiver : T,
) -> @JavaLang.Object? {
  let value = m_imm_leaks_cleaner_failed_initialization__get_lock.invoke_obj_obj(
    self.0,
    receiver.as_input_method_manager().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_imm_leaks_cleaner_failed_initialization__get_served_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ImmLeaksCleaner$FailedInitialization", b"getServedView", b"(Landroid/view/inputmethod/InputMethodManager;)Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ImmLeaksCleaner.FailedInitialization#getServedView(android.view.inputmethod.InputMethodManager)>
pub fn[T : @AndroidViewInputmethod.IsInputMethodManager] ImmLeaksCleaner_FailedInitialization::get_served_view(
  self : ImmLeaksCleaner_FailedInitialization,
  receiver : T,
) -> @AndroidView.View? {
  let value = m_imm_leaks_cleaner_failed_initialization__get_served_view.invoke_obj_obj(
    self.0,
    receiver.as_input_method_manager().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ImmLeaksCleaner_FailedInitialization::cast(
  obj : T,
) -> ImmLeaksCleaner_FailedInitialization? {
  @JniRuntime.cast(obj.as_jobject())
}
