///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ImmLeaksCleaner.ValidCleaner>
/// java: androidx.activity.ImmLeaksCleaner$ValidCleaner
pub struct ImmLeaksCleaner_ValidCleaner(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ImmLeaksCleaner_ValidCleaner with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ImmLeaksCleaner_ValidCleaner with fn from_jobject(
  obj,
) {
  ImmLeaksCleaner_ValidCleaner(obj)
}

///|
pub impl @JniRuntime.JavaObject for ImmLeaksCleaner_ValidCleaner with fn static_class_name() {
  Some(b"androidx/activity/ImmLeaksCleaner$ValidCleaner")
}

///|
pub impl Eq for ImmLeaksCleaner_ValidCleaner with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ImmLeaksCleaner_ValidCleaner with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ImmLeaksCleaner_ValidCleaner with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ImmLeaksCleaner_ValidCleaner with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ImmLeaksCleaner_ValidCleaner with Eq::{equal, not_equal}

///|
pub extend ImmLeaksCleaner_ValidCleaner with Hash::{hash_combine, hash}

///|
pub extend ImmLeaksCleaner_ValidCleaner with Show::{output, to_string}

///|
pub impl @debug.Debug for ImmLeaksCleaner_ValidCleaner with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ImmLeaksCleaner_ValidCleaner",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ImmLeaksCleaner_ValidCleaner with @debug.Debug::{to_repr}

///|
pub(open) trait IsImmLeaksCleaner_ValidCleaner {
  fn as_imm_leaks_cleaner_valid_cleaner(Self) -> ImmLeaksCleaner_ValidCleaner
}

///|
pub impl IsImmLeaksCleaner_ValidCleaner for ImmLeaksCleaner_ValidCleaner with fn as_imm_leaks_cleaner_valid_cleaner(
  self,
) {
  self
}

///|
pub extend ImmLeaksCleaner_ValidCleaner with IsImmLeaksCleaner_ValidCleaner::{
  as_imm_leaks_cleaner_valid_cleaner,
}

///|
pub impl IsImmLeaksCleaner_Cleaner for ImmLeaksCleaner_ValidCleaner with fn as_imm_leaks_cleaner_cleaner(
  self,
) {
  ImmLeaksCleaner_Cleaner::from_jobject(self.0)
}

///|
pub extend ImmLeaksCleaner_ValidCleaner with IsImmLeaksCleaner_Cleaner::{
  as_imm_leaks_cleaner_cleaner,
}

///|
pub impl @JavaLang.IsObject for ImmLeaksCleaner_ValidCleaner with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ImmLeaksCleaner_ValidCleaner with @JavaLang.IsObject::{as_object}

///|
let m_imm_leaks_cleaner_valid_cleaner__clear_next_served_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ImmLeaksCleaner$ValidCleaner", b"clearNextServedView", b"(Landroid/view/inputmethod/InputMethodManager;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ImmLeaksCleaner.ValidCleaner#clearNextServedView(android.view.inputmethod.InputMethodManager)>
pub fn[T : @AndroidViewInputmethod.IsInputMethodManager] ImmLeaksCleaner_ValidCleaner::clear_next_served_view(
  self : ImmLeaksCleaner_ValidCleaner,
  receiver : T,
) -> Bool {
  let value = m_imm_leaks_cleaner_valid_cleaner__clear_next_served_view.invoke_bool_obj(
    self.0,
    receiver.as_input_method_manager().as_jobject(),
  )
  value
}

///|
let m_imm_leaks_cleaner_valid_cleaner__get_lock : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ImmLeaksCleaner$ValidCleaner", b"getLock", b"(Landroid/view/inputmethod/InputMethodManager;)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ImmLeaksCleaner.ValidCleaner#getLock(android.view.inputmethod.InputMethodManager)>
pub fn[T : @AndroidViewInputmethod.IsInputMethodManager] ImmLeaksCleaner_ValidCleaner::get_lock(
  self : ImmLeaksCleaner_ValidCleaner,
  receiver : T,
) -> @JavaLang.Object? {
  let value = m_imm_leaks_cleaner_valid_cleaner__get_lock.invoke_obj_obj(
    self.0,
    receiver.as_input_method_manager().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_imm_leaks_cleaner_valid_cleaner__get_served_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ImmLeaksCleaner$ValidCleaner", b"getServedView", b"(Landroid/view/inputmethod/InputMethodManager;)Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ImmLeaksCleaner.ValidCleaner#getServedView(android.view.inputmethod.InputMethodManager)>
pub fn[T : @AndroidViewInputmethod.IsInputMethodManager] ImmLeaksCleaner_ValidCleaner::get_served_view(
  self : ImmLeaksCleaner_ValidCleaner,
  receiver : T,
) -> @AndroidView.View? {
  let value = m_imm_leaks_cleaner_valid_cleaner__get_served_view.invoke_obj_obj(
    self.0,
    receiver.as_input_method_manager().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_imm_leaks_cleaner_valid_cleaner__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ImmLeaksCleaner$ValidCleaner", b"<init>", b"(Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ImmLeaksCleaner.ValidCleaner#ValidCleaner(java.lang.reflect.Field,%20java.lang.reflect.Field,%20java.lang.reflect.Field)>
pub fn[
  T0 : @JavaLangReflect.IsField,
  T1 : @JavaLangReflect.IsField,
  T2 : @JavaLangReflect.IsField,
] ImmLeaksCleaner_ValidCleaner::new(
  h_field : T0,
  served_view_field : T1,
  next_served_view_field : T2,
) -> ImmLeaksCleaner_ValidCleaner {
  let args = m_imm_leaks_cleaner_valid_cleaner__new.borrow_args(3)
  let held0 = h_field.as_field().as_jobject()
  args.set_obj(0, held0)
  let held1 = served_view_field.as_field().as_jobject()
  args.set_obj(1, held1)
  let held2 = next_served_view_field.as_field().as_jobject()
  args.set_obj(2, held2)
  let made = m_imm_leaks_cleaner_valid_cleaner__new.invoke_new(args)
  m_imm_leaks_cleaner_valid_cleaner__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => ImmLeaksCleaner_ValidCleaner::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ImmLeaksCleaner_ValidCleaner::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ImmLeaksCleaner_ValidCleaner::cast(
  obj : T,
) -> ImmLeaksCleaner_ValidCleaner? {
  @JniRuntime.cast(obj.as_jobject())
}
