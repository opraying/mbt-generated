///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager>
/// java: android.view.inputmethod.InputMethodManager
pub struct InputMethodManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InputMethodManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InputMethodManager with fn from_jobject(obj) {
  InputMethodManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for InputMethodManager with fn static_class_name() {
  Some(b"android/view/inputmethod/InputMethodManager")
}

///|
pub impl Eq for InputMethodManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InputMethodManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InputMethodManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InputMethodManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InputMethodManager with Eq::{equal, not_equal}

///|
pub extend InputMethodManager with Hash::{hash_combine, hash}

///|
pub extend InputMethodManager with Show::{output, to_string}

///|
pub impl @debug.Debug for InputMethodManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InputMethodManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InputMethodManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsInputMethodManager {
  fn as_input_method_manager(Self) -> InputMethodManager
}

///|
pub impl IsInputMethodManager for InputMethodManager with fn as_input_method_manager(
  self,
) {
  self
}

///|
pub extend InputMethodManager with IsInputMethodManager::{
  as_input_method_manager,
}

///|
pub impl @JavaLang.IsObject for InputMethodManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InputMethodManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#HANDWRITING_DELEGATE_FLAG_HOME_DELEGATOR_ALLOWED>
pub const InputMethodManager_HANDWRITING_DELEGATE_FLAG_HOME_DELEGATOR_ALLOWED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#HIDE_IMPLICIT_ONLY>
pub const InputMethodManager_HIDE_IMPLICIT_ONLY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#HIDE_NOT_ALWAYS>
pub const InputMethodManager_HIDE_NOT_ALWAYS : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#RESULT_HIDDEN>
pub const InputMethodManager_RESULT_HIDDEN : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#RESULT_SHOWN>
pub const InputMethodManager_RESULT_SHOWN : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#RESULT_UNCHANGED_HIDDEN>
pub const InputMethodManager_RESULT_UNCHANGED_HIDDEN : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#RESULT_UNCHANGED_SHOWN>
pub const InputMethodManager_RESULT_UNCHANGED_SHOWN : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#SHOW_FORCED>
pub const InputMethodManager_SHOW_FORCED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#SHOW_IMPLICIT>
pub const InputMethodManager_SHOW_IMPLICIT : Int32 = 1

///|
let m_input_method_manager__accept_stylus_handwriting_delegation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"acceptStylusHandwritingDelegation",
  b"(Landroid/view/View;)Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#acceptStylusHandwritingDelegation(android.view.View)>
pub fn[T : @AndroidView.IsView] InputMethodManager::accept_stylus_handwriting_delegation(
  self : InputMethodManager,
  delegate_view : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_input_method_manager__accept_stylus_handwriting_delegation.invoke_bool_obj(
    self.0,
    delegate_view.as_view().as_jobject(),
  )
  value
}

///|
pub fn InputMethodManager::accept_stylus_handwriting_delegation_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_input_method_manager__accept_stylus_handwriting_delegation_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"acceptStylusHandwritingDelegation",
  b"(Landroid/view/View;Ljava/lang/String;)Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#acceptStylusHandwritingDelegation(android.view.View,%20java.lang.String)>
pub fn[T : @AndroidView.IsView] InputMethodManager::accept_stylus_handwriting_delegation_string(
  self : InputMethodManager,
  delegate_view : T,
  delegator_package_name : String,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_input_method_manager__accept_stylus_handwriting_delegation_string.borrow_args(
    2,
  )
  let held0 = delegate_view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, delegator_package_name)
  let value = m_input_method_manager__accept_stylus_handwriting_delegation_string.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_input_method_manager__accept_stylus_handwriting_delegation_string.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn InputMethodManager::accept_stylus_handwriting_delegation_string_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_input_method_manager__accept_stylus_handwriting_delegation_string_executor_consumer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"acceptStylusHandwritingDelegation",
  b"(Landroid/view/View;Ljava/lang/String;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V",
  false,
)

///|
/// signature: (Landroid/view/View;Ljava/lang/String;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer<Ljava/lang/Boolean;>;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#acceptStylusHandwritingDelegation(android.view.View,%20java.lang.String,%20java.util.concurrent.Executor,%20java.util.function.Consumer)>
pub fn[
  T0 : @AndroidView.IsView,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : @JavaUtilFunction.IsConsumer,
] InputMethodManager::accept_stylus_handwriting_delegation_string_executor_consumer(
  self : InputMethodManager,
  delegate_view : T0,
  delegator_package_name : String,
  executor : T2,
  callback : T3,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_input_method_manager__accept_stylus_handwriting_delegation_string_executor_consumer.borrow_args(
    4,
  )
  let held0 = delegate_view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, delegator_package_name)
  let held2 = executor.as_executor().as_jobject()
  args.set_obj(2, held2)
  let held3 = callback.as_consumer().as_jobject()
  args.set_obj(3, held3)
  m_input_method_manager__accept_stylus_handwriting_delegation_string_executor_consumer.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_input_method_manager__accept_stylus_handwriting_delegation_string_executor_consumer.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
pub fn InputMethodManager::accept_stylus_handwriting_delegation_string_executor_consumer_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_input_method_manager__accept_stylus_handwriting_delegation_string_int_executor_consumer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"acceptStylusHandwritingDelegation",
  b"(Landroid/view/View;Ljava/lang/String;ILjava/util/concurrent/Executor;Ljava/util/function/Consumer;)V",
  false,
)

///|
/// signature: (Landroid/view/View;Ljava/lang/String;ILjava/util/concurrent/Executor;Ljava/util/function/Consumer<Ljava/lang/Boolean;>;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#acceptStylusHandwritingDelegation(android.view.View,%20java.lang.String,%20int,%20java.util.concurrent.Executor,%20java.util.function.Consumer)>
pub fn[
  T0 : @AndroidView.IsView,
  T3 : @JavaUtilConcurrent.IsExecutor,
  T4 : @JavaUtilFunction.IsConsumer,
] InputMethodManager::accept_stylus_handwriting_delegation_string_int_executor_consumer(
  self : InputMethodManager,
  delegate_view : T0,
  delegator_package_name : String,
  flags : Int32,
  executor : T3,
  callback : T4,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_input_method_manager__accept_stylus_handwriting_delegation_string_int_executor_consumer.borrow_args(
    5,
  )
  let held0 = delegate_view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, delegator_package_name)
  args.set_i32(2, flags)
  let held3 = executor.as_executor().as_jobject()
  args.set_obj(3, held3)
  let held4 = callback.as_consumer().as_jobject()
  args.set_obj(4, held4)
  m_input_method_manager__accept_stylus_handwriting_delegation_string_int_executor_consumer.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_input_method_manager__accept_stylus_handwriting_delegation_string_int_executor_consumer.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
pub fn InputMethodManager::accept_stylus_handwriting_delegation_string_int_executor_consumer_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_input_method_manager__current_input_method_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"getCurrentInputMethodInfo", b"()Landroid/view/inputmethod/InputMethodInfo;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#getCurrentInputMethodInfo()>
pub fn InputMethodManager::current_input_method_info(
  self : InputMethodManager,
) -> InputMethodInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_input_method_manager__current_input_method_info.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(InputMethodInfo::from_jobject(obj))
  }
}

///|
pub fn InputMethodManager::current_input_method_info_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_input_method_manager__current_input_method_subtype : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"getCurrentInputMethodSubtype",
  b"()Landroid/view/inputmethod/InputMethodSubtype;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#getCurrentInputMethodSubtype()>
pub fn InputMethodManager::current_input_method_subtype(
  self : InputMethodManager,
) -> InputMethodSubtype? {
  let value = m_input_method_manager__current_input_method_subtype.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(InputMethodSubtype::from_jobject(obj))
  }
}

///|
let m_input_method_manager__dispatch_key_event_from_input_method : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"dispatchKeyEventFromInputMethod",
  b"(Landroid/view/View;Landroid/view/KeyEvent;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#dispatchKeyEventFromInputMethod(android.view.View,%20android.view.KeyEvent)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsKeyEvent] InputMethodManager::dispatch_key_event_from_input_method(
  self : InputMethodManager,
  target_view : T0?,
  event : T1,
) -> Unit {
  let held0 = match target_view {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view().as_jobject()
  }
  m_input_method_manager__dispatch_key_event_from_input_method.invoke_void_obj_obj(
    self.0,
    held0,
    event.as_key_event().as_jobject(),
  )
}

///|
let m_input_method_manager__display_completions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"displayCompletions", b"(Landroid/view/View;[Landroid/view/inputmethod/CompletionInfo;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#displayCompletions(android.view.View,%20android.view.inputmethod.CompletionInfo[])>
pub fn[T : @AndroidView.IsView] InputMethodManager::display_completions(
  self : InputMethodManager,
  view : T,
  completions : @JniRuntime.JObjectArray[CompletionInfo],
) -> Unit {
  m_input_method_manager__display_completions.invoke_void_obj_obj(
    self.0,
    view.as_view().as_jobject(),
    completions.as_jobject(),
  )
}

///|
let m_input_method_manager__enabled_input_method_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"getEnabledInputMethodList", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#getEnabledInputMethodList()>
pub fn InputMethodManager::enabled_input_method_list(
  self : InputMethodManager,
) -> @JavaUtil.List[InputMethodInfo] {
  let value = m_input_method_manager__enabled_input_method_list.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_input_method_manager__get_enabled_input_method_subtype_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"getEnabledInputMethodSubtypeList",
  b"(Landroid/view/inputmethod/InputMethodInfo;Z)Ljava/util/List;", false,
)

///|
/// signature: (Landroid/view/inputmethod/InputMethodInfo;Z)Ljava/util/List<Landroid/view/inputmethod/InputMethodSubtype;>;
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#getEnabledInputMethodSubtypeList(android.view.inputmethod.InputMethodInfo,%20boolean)>
pub fn[T : IsInputMethodInfo] InputMethodManager::get_enabled_input_method_subtype_list(
  self : InputMethodManager,
  imi : T?,
  allows_implicitly_enabled_subtypes : Bool,
) -> @JavaUtil.List[InputMethodSubtype] {
  let args = m_input_method_manager__get_enabled_input_method_subtype_list.borrow_args(
    2,
  )
  let held0 = match imi {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_input_method_info().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_bool(1, allows_implicitly_enabled_subtypes)
  let value = m_input_method_manager__get_enabled_input_method_subtype_list.invoke_obj(
    self.0,
    args,
  )
  m_input_method_manager__get_enabled_input_method_subtype_list.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_input_method_manager__hide_soft_input_from_input_method : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"hideSoftInputFromInputMethod",
  b"(Landroid/os/IBinder;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#hideSoftInputFromInputMethod(android.os.IBinder,%20int)>
pub fn[T : @AndroidOs.IsIBinder] InputMethodManager::hide_soft_input_from_input_method(
  self : InputMethodManager,
  token : T,
  flags : Int32,
) -> Unit {
  m_input_method_manager__hide_soft_input_from_input_method.invoke_void_obj_i32(
    self.0,
    token.as_i_binder().as_jobject(),
    flags,
  )
}

///|
let m_input_method_manager__hide_soft_input_from_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"hideSoftInputFromWindow", b"(Landroid/os/IBinder;I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#hideSoftInputFromWindow(android.os.IBinder,%20int)>
pub fn[T : @AndroidOs.IsIBinder] InputMethodManager::hide_soft_input_from_window(
  self : InputMethodManager,
  window_token : T,
  flags : Int32,
) -> Bool {
  let args = m_input_method_manager__hide_soft_input_from_window.borrow_args(2)
  let held0 = window_token.as_i_binder().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  let value = m_input_method_manager__hide_soft_input_from_window.invoke_bool(
    self.0,
    args,
  )
  m_input_method_manager__hide_soft_input_from_window.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_input_method_manager__hide_soft_input_from_window_result_receiver : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"hideSoftInputFromWindow", b"(Landroid/os/IBinder;ILandroid/os/ResultReceiver;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#hideSoftInputFromWindow(android.os.IBinder,%20int,%20android.os.ResultReceiver)>
pub fn[T0 : @AndroidOs.IsIBinder, T2 : @AndroidOs.IsResultReceiver] InputMethodManager::hide_soft_input_from_window_result_receiver(
  self : InputMethodManager,
  window_token : T0,
  flags : Int32,
  result_receiver : T2,
) -> Bool {
  let args = m_input_method_manager__hide_soft_input_from_window_result_receiver.borrow_args(
    3,
  )
  let held0 = window_token.as_i_binder().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  let held2 = result_receiver.as_result_receiver().as_jobject()
  args.set_obj(2, held2)
  let value = m_input_method_manager__hide_soft_input_from_window_result_receiver.invoke_bool(
    self.0,
    args,
  )
  m_input_method_manager__hide_soft_input_from_window_result_receiver.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_input_method_manager__hide_status_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"hideStatusIcon", b"(Landroid/os/IBinder;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#hideStatusIcon(android.os.IBinder)>
pub fn[T : @AndroidOs.IsIBinder] InputMethodManager::hide_status_icon(
  self : InputMethodManager,
  ime_token : T,
) -> Unit {
  m_input_method_manager__hide_status_icon.invoke_void_obj(
    self.0,
    ime_token.as_i_binder().as_jobject(),
  )
}

///|
let m_input_method_manager__input_method_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"getInputMethodList", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#getInputMethodList()>
pub fn InputMethodManager::input_method_list(
  self : InputMethodManager,
) -> @JavaUtil.List[InputMethodInfo] {
  let value = m_input_method_manager__input_method_list.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_input_method_manager__invalidate_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"invalidateInput", b"(Landroid/view/View;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#invalidateInput(android.view.View)>
pub fn[T : @AndroidView.IsView] InputMethodManager::invalidate_input(
  self : InputMethodManager,
  view : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_input_method_manager__invalidate_input.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
pub fn InputMethodManager::invalidate_input_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_input_method_manager__is_accepting_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"isAcceptingText", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#isAcceptingText()>
pub fn InputMethodManager::is_accepting_text(self : InputMethodManager) -> Bool {
  let value = m_input_method_manager__is_accepting_text.invoke_bool_0(self.0)
  value
}

///|
let m_input_method_manager__is_active : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"isActive", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#isActive()>
pub fn InputMethodManager::is_active(self : InputMethodManager) -> Bool {
  let value = m_input_method_manager__is_active.invoke_bool_0(self.0)
  value
}

///|
let m_input_method_manager__is_active_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"isActive", b"(Landroid/view/View;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#isActive(android.view.View)>
pub fn[T : @AndroidView.IsView] InputMethodManager::is_active_view(
  self : InputMethodManager,
  view : T,
) -> Bool {
  let value = m_input_method_manager__is_active_view.invoke_bool_obj(
    self.0,
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_input_method_manager__is_connectionless_stylus_handwriting_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"isConnectionlessStylusHandwritingAvailable",
  b"()Z", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#isConnectionlessStylusHandwritingAvailable()>
pub fn InputMethodManager::is_connectionless_stylus_handwriting_available(
  self : InputMethodManager,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_input_method_manager__is_connectionless_stylus_handwriting_available.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn InputMethodManager::is_connectionless_stylus_handwriting_available_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_input_method_manager__is_fullscreen_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"isFullscreenMode", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#isFullscreenMode()>
pub fn InputMethodManager::is_fullscreen_mode(
  self : InputMethodManager,
) -> Bool {
  let value = m_input_method_manager__is_fullscreen_mode.invoke_bool_0(self.0)
  value
}

///|
let m_input_method_manager__is_input_method_suppressing_spell_checker : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"isInputMethodSuppressingSpellChecker",
  b"()Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#isInputMethodSuppressingSpellChecker()>
pub fn InputMethodManager::is_input_method_suppressing_spell_checker(
  self : InputMethodManager,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_input_method_manager__is_input_method_suppressing_spell_checker.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn InputMethodManager::is_input_method_suppressing_spell_checker_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_input_method_manager__is_stylus_handwriting_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"isStylusHandwritingAvailable",
  b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#isStylusHandwritingAvailable()>
pub fn InputMethodManager::is_stylus_handwriting_available(
  self : InputMethodManager,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_input_method_manager__is_stylus_handwriting_available.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn InputMethodManager::is_stylus_handwriting_available_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_input_method_manager__is_watching_cursor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"isWatchingCursor", b"(Landroid/view/View;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#isWatchingCursor(android.view.View)>
pub fn[T : @AndroidView.IsView] InputMethodManager::is_watching_cursor(
  self : InputMethodManager,
  view : T,
) -> Bool {
  let value = m_input_method_manager__is_watching_cursor.invoke_bool_obj(
    self.0,
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_input_method_manager__last_input_method_subtype : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"getLastInputMethodSubtype", b"()Landroid/view/inputmethod/InputMethodSubtype;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#getLastInputMethodSubtype()>
pub fn InputMethodManager::last_input_method_subtype(
  self : InputMethodManager,
) -> InputMethodSubtype? {
  let value = m_input_method_manager__last_input_method_subtype.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(InputMethodSubtype::from_jobject(obj))
  }
}

///|
let m_input_method_manager__prepare_stylus_handwriting_delegation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"prepareStylusHandwritingDelegation",
  b"(Landroid/view/View;)V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#prepareStylusHandwritingDelegation(android.view.View)>
pub fn[T : @AndroidView.IsView] InputMethodManager::prepare_stylus_handwriting_delegation(
  self : InputMethodManager,
  delegator_view : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_input_method_manager__prepare_stylus_handwriting_delegation.invoke_void_obj(
    self.0,
    delegator_view.as_view().as_jobject(),
  )
}

///|
pub fn InputMethodManager::prepare_stylus_handwriting_delegation_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_input_method_manager__prepare_stylus_handwriting_delegation_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"prepareStylusHandwritingDelegation",
  b"(Landroid/view/View;Ljava/lang/String;)V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#prepareStylusHandwritingDelegation(android.view.View,%20java.lang.String)>
pub fn[T : @AndroidView.IsView] InputMethodManager::prepare_stylus_handwriting_delegation_string(
  self : InputMethodManager,
  delegator_view : T,
  delegate_package_name : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_input_method_manager__prepare_stylus_handwriting_delegation_string.borrow_args(
    2,
  )
  let held0 = delegator_view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, delegate_package_name)
  m_input_method_manager__prepare_stylus_handwriting_delegation_string.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_input_method_manager__prepare_stylus_handwriting_delegation_string.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn InputMethodManager::prepare_stylus_handwriting_delegation_string_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_input_method_manager__restart_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"restartInput", b"(Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#restartInput(android.view.View)>
pub fn[T : @AndroidView.IsView] InputMethodManager::restart_input(
  self : InputMethodManager,
  view : T,
) -> Unit {
  m_input_method_manager__restart_input.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_input_method_manager__send_app_private_command : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"sendAppPrivateCommand", b"(Landroid/view/View;Ljava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#sendAppPrivateCommand(android.view.View,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidOs.IsBundle] InputMethodManager::send_app_private_command(
  self : InputMethodManager,
  view : T0,
  action : String,
  data : T2,
) -> Unit {
  let args = m_input_method_manager__send_app_private_command.borrow_args(3)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, action)
  let held2 = data.as_bundle().as_jobject()
  args.set_obj(2, held2)
  m_input_method_manager__send_app_private_command.invoke_void(self.0, args)
  args.drop_locals()
  m_input_method_manager__send_app_private_command.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_input_method_manager__set_additional_input_method_subtypes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"setAdditionalInputMethodSubtypes",
  b"(Ljava/lang/String;[Landroid/view/inputmethod/InputMethodSubtype;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#setAdditionalInputMethodSubtypes(java.lang.String,%20android.view.inputmethod.InputMethodSubtype[])>
pub fn InputMethodManager::set_additional_input_method_subtypes(
  self : InputMethodManager,
  imi_id : String,
  subtypes : @JniRuntime.JObjectArray[InputMethodSubtype],
) -> Unit {
  let args = m_input_method_manager__set_additional_input_method_subtypes.borrow_args(
    2,
  )
  args.set_string(0, imi_id)
  let held1 = subtypes.as_jobject()
  args.set_obj(1, held1)
  m_input_method_manager__set_additional_input_method_subtypes.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_input_method_manager__set_additional_input_method_subtypes.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_input_method_manager__set_current_input_method_subtype : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"setCurrentInputMethodSubtype",
  b"(Landroid/view/inputmethod/InputMethodSubtype;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#setCurrentInputMethodSubtype(android.view.inputmethod.InputMethodSubtype)>
pub fn[T : IsInputMethodSubtype] InputMethodManager::set_current_input_method_subtype(
  self : InputMethodManager,
  subtype : T,
) -> Bool {
  let value = m_input_method_manager__set_current_input_method_subtype.invoke_bool_obj(
    self.0,
    subtype.as_input_method_subtype().as_jobject(),
  )
  value
}

///|
let m_input_method_manager__set_explicitly_enabled_input_method_subtypes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"setExplicitlyEnabledInputMethodSubtypes",
  b"(Ljava/lang/String;[I)V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#setExplicitlyEnabledInputMethodSubtypes(java.lang.String,%20int[])>
pub fn InputMethodManager::set_explicitly_enabled_input_method_subtypes(
  self : InputMethodManager,
  imi_id : String,
  subtype_hash_codes : @JniRuntime.JIntArray,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_input_method_manager__set_explicitly_enabled_input_method_subtypes.borrow_args(
    2,
  )
  args.set_string(0, imi_id)
  let held1 = subtype_hash_codes.as_jobject()
  args.set_obj(1, held1)
  m_input_method_manager__set_explicitly_enabled_input_method_subtypes.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_input_method_manager__set_explicitly_enabled_input_method_subtypes.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn InputMethodManager::set_explicitly_enabled_input_method_subtypes_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_input_method_manager__set_input_method : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"setInputMethod", b"(Landroid/os/IBinder;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#setInputMethod(android.os.IBinder,%20java.lang.String)>
pub fn[T : @AndroidOs.IsIBinder] InputMethodManager::set_input_method(
  self : InputMethodManager,
  token : T,
  id : String,
) -> Unit {
  let args = m_input_method_manager__set_input_method.borrow_args(2)
  let held0 = token.as_i_binder().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, id)
  m_input_method_manager__set_input_method.invoke_void(self.0, args)
  args.drop_locals()
  m_input_method_manager__set_input_method.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_input_method_manager__set_input_method_and_subtype : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"setInputMethodAndSubtype", b"(Landroid/os/IBinder;Ljava/lang/String;Landroid/view/inputmethod/InputMethodSubtype;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#setInputMethodAndSubtype(android.os.IBinder,%20java.lang.String,%20android.view.inputmethod.InputMethodSubtype)>
pub fn[T0 : @AndroidOs.IsIBinder, T2 : IsInputMethodSubtype] InputMethodManager::set_input_method_and_subtype(
  self : InputMethodManager,
  token : T0,
  id : String,
  subtype : T2,
) -> Unit {
  let args = m_input_method_manager__set_input_method_and_subtype.borrow_args(3)
  let held0 = token.as_i_binder().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, id)
  let held2 = subtype.as_input_method_subtype().as_jobject()
  args.set_obj(2, held2)
  m_input_method_manager__set_input_method_and_subtype.invoke_void(self.0, args)
  args.drop_locals()
  m_input_method_manager__set_input_method_and_subtype.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_input_method_manager__shortcut_input_methods_and_subtypes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"getShortcutInputMethodsAndSubtypes",
  b"()Ljava/util/Map;", false,
)

///|
/// signature: ()Ljava/util/Map<Landroid/view/inputmethod/InputMethodInfo;Ljava/util/List<Landroid/view/inputmethod/InputMethodSubtype;>;>;
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#getShortcutInputMethodsAndSubtypes()>
pub fn InputMethodManager::shortcut_input_methods_and_subtypes(
  self : InputMethodManager,
) -> @JavaUtil.Map[InputMethodInfo, @JavaUtil.List[InputMethodSubtype]]? {
  let value = m_input_method_manager__shortcut_input_methods_and_subtypes.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Map::from_jobject(obj))
  }
}

///|
let m_input_method_manager__should_offer_switching_to_next_input_method : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"shouldOfferSwitchingToNextInputMethod",
  b"(Landroid/os/IBinder;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#shouldOfferSwitchingToNextInputMethod(android.os.IBinder)>
pub fn[T : @AndroidOs.IsIBinder] InputMethodManager::should_offer_switching_to_next_input_method(
  self : InputMethodManager,
  ime_token : T,
) -> Bool {
  let value = m_input_method_manager__should_offer_switching_to_next_input_method.invoke_bool_obj(
    self.0,
    ime_token.as_i_binder().as_jobject(),
  )
  value
}

///|
let m_input_method_manager__show_input_method_and_subtype_enabler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"showInputMethodAndSubtypeEnabler",
  b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#showInputMethodAndSubtypeEnabler(java.lang.String)>
pub fn InputMethodManager::show_input_method_and_subtype_enabler(
  self : InputMethodManager,
  imi_id : String?,
) -> Unit {
  let args = m_input_method_manager__show_input_method_and_subtype_enabler.borrow_args(
    1,
  )
  args.set_string_opt(0, imi_id)
  m_input_method_manager__show_input_method_and_subtype_enabler.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_input_method_manager__show_input_method_and_subtype_enabler.release_args()
}

///|
let m_input_method_manager__show_input_method_picker : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"showInputMethodPicker", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#showInputMethodPicker()>
pub fn InputMethodManager::show_input_method_picker(
  self : InputMethodManager,
) -> Unit {
  m_input_method_manager__show_input_method_picker.invoke_void_0(self.0)
}

///|
let m_input_method_manager__show_soft_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"showSoftInput", b"(Landroid/view/View;I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#showSoftInput(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] InputMethodManager::show_soft_input(
  self : InputMethodManager,
  view : T,
  flags : Int32,
) -> Bool {
  let args = m_input_method_manager__show_soft_input.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  let value = m_input_method_manager__show_soft_input.invoke_bool(self.0, args)
  m_input_method_manager__show_soft_input.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_input_method_manager__show_soft_input_from_input_method : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"showSoftInputFromInputMethod",
  b"(Landroid/os/IBinder;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#showSoftInputFromInputMethod(android.os.IBinder,%20int)>
pub fn[T : @AndroidOs.IsIBinder] InputMethodManager::show_soft_input_from_input_method(
  self : InputMethodManager,
  token : T,
  flags : Int32,
) -> Unit {
  m_input_method_manager__show_soft_input_from_input_method.invoke_void_obj_i32(
    self.0,
    token.as_i_binder().as_jobject(),
    flags,
  )
}

///|
let m_input_method_manager__show_soft_input_result_receiver : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"showSoftInput", b"(Landroid/view/View;ILandroid/os/ResultReceiver;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#showSoftInput(android.view.View,%20int,%20android.os.ResultReceiver)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidOs.IsResultReceiver] InputMethodManager::show_soft_input_result_receiver(
  self : InputMethodManager,
  view : T0,
  flags : Int32,
  result_receiver : T2,
) -> Bool {
  let args = m_input_method_manager__show_soft_input_result_receiver.borrow_args(
    3,
  )
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  let held2 = result_receiver.as_result_receiver().as_jobject()
  args.set_obj(2, held2)
  let value = m_input_method_manager__show_soft_input_result_receiver.invoke_bool(
    self.0,
    args,
  )
  m_input_method_manager__show_soft_input_result_receiver.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_input_method_manager__show_status_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"showStatusIcon", b"(Landroid/os/IBinder;Ljava/lang/String;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#showStatusIcon(android.os.IBinder,%20java.lang.String,%20int)>
pub fn[T : @AndroidOs.IsIBinder] InputMethodManager::show_status_icon(
  self : InputMethodManager,
  ime_token : T,
  package_name : String,
  icon_id : Int32,
) -> Unit {
  let args = m_input_method_manager__show_status_icon.borrow_args(3)
  let held0 = ime_token.as_i_binder().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, package_name)
  args.set_i32(2, icon_id)
  m_input_method_manager__show_status_icon.invoke_void(self.0, args)
  args.drop_locals()
  m_input_method_manager__show_status_icon.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_input_method_manager__start_connectionless_stylus_handwriting : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"startConnectionlessStylusHandwriting",
  b"(Landroid/view/View;Landroid/view/inputmethod/CursorAnchorInfo;Ljava/util/concurrent/Executor;Landroid/view/inputmethod/ConnectionlessHandwritingCallback;)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#startConnectionlessStylusHandwriting(android.view.View,%20android.view.inputmethod.CursorAnchorInfo,%20java.util.concurrent.Executor,%20android.view.inputmethod.ConnectionlessHandwritingCallback)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : IsCursorAnchorInfo,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : IsConnectionlessHandwritingCallback,
] InputMethodManager::start_connectionless_stylus_handwriting(
  self : InputMethodManager,
  view : T0,
  cursor_anchor_info : T1?,
  callback_executor : T2,
  callback : T3,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_input_method_manager__start_connectionless_stylus_handwriting.borrow_args(
    4,
  )
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = match cursor_anchor_info {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cursor_anchor_info().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = callback_executor.as_executor().as_jobject()
  args.set_obj(2, held2)
  let held3 = callback.as_connectionless_handwriting_callback().as_jobject()
  args.set_obj(3, held3)
  m_input_method_manager__start_connectionless_stylus_handwriting.invoke_void(
    self.0,
    args,
  )
  m_input_method_manager__start_connectionless_stylus_handwriting.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
pub fn InputMethodManager::start_connectionless_stylus_handwriting_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_input_method_manager__start_connectionless_stylus_handwriting_for_delegation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"startConnectionlessStylusHandwritingForDelegation",
  b"(Landroid/view/View;Landroid/view/inputmethod/CursorAnchorInfo;Ljava/util/concurrent/Executor;Landroid/view/inputmethod/ConnectionlessHandwritingCallback;)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#startConnectionlessStylusHandwritingForDelegation(android.view.View,%20android.view.inputmethod.CursorAnchorInfo,%20java.util.concurrent.Executor,%20android.view.inputmethod.ConnectionlessHandwritingCallback)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : IsCursorAnchorInfo,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : IsConnectionlessHandwritingCallback,
] InputMethodManager::start_connectionless_stylus_handwriting_for_delegation(
  self : InputMethodManager,
  delegator_view : T0,
  cursor_anchor_info : T1?,
  callback_executor : T2,
  callback : T3,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_input_method_manager__start_connectionless_stylus_handwriting_for_delegation.borrow_args(
    4,
  )
  let held0 = delegator_view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = match cursor_anchor_info {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cursor_anchor_info().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = callback_executor.as_executor().as_jobject()
  args.set_obj(2, held2)
  let held3 = callback.as_connectionless_handwriting_callback().as_jobject()
  args.set_obj(3, held3)
  m_input_method_manager__start_connectionless_stylus_handwriting_for_delegation.invoke_void(
    self.0,
    args,
  )
  m_input_method_manager__start_connectionless_stylus_handwriting_for_delegation.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
pub fn InputMethodManager::start_connectionless_stylus_handwriting_for_delegation_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_input_method_manager__start_connectionless_stylus_handwriting_for_delegation_string_executor_connectionless_handwriting_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"startConnectionlessStylusHandwritingForDelegation",
  b"(Landroid/view/View;Landroid/view/inputmethod/CursorAnchorInfo;Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/view/inputmethod/ConnectionlessHandwritingCallback;)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#startConnectionlessStylusHandwritingForDelegation(android.view.View,%20android.view.inputmethod.CursorAnchorInfo,%20java.lang.String,%20java.util.concurrent.Executor,%20android.view.inputmethod.ConnectionlessHandwritingCallback)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : IsCursorAnchorInfo,
  T3 : @JavaUtilConcurrent.IsExecutor,
  T4 : IsConnectionlessHandwritingCallback,
] InputMethodManager::start_connectionless_stylus_handwriting_for_delegation_string_executor_connectionless_handwriting_callback(
  self : InputMethodManager,
  delegator_view : T0,
  cursor_anchor_info : T1?,
  delegate_package_name : String,
  callback_executor : T3,
  callback : T4,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_input_method_manager__start_connectionless_stylus_handwriting_for_delegation_string_executor_connectionless_handwriting_callback.borrow_args(
    5,
  )
  let held0 = delegator_view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = match cursor_anchor_info {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cursor_anchor_info().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_string(2, delegate_package_name)
  let held3 = callback_executor.as_executor().as_jobject()
  args.set_obj(3, held3)
  let held4 = callback.as_connectionless_handwriting_callback().as_jobject()
  args.set_obj(4, held4)
  m_input_method_manager__start_connectionless_stylus_handwriting_for_delegation_string_executor_connectionless_handwriting_callback.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_input_method_manager__start_connectionless_stylus_handwriting_for_delegation_string_executor_connectionless_handwriting_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
pub fn InputMethodManager::start_connectionless_stylus_handwriting_for_delegation_string_executor_connectionless_handwriting_callback_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_input_method_manager__start_stylus_handwriting : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"startStylusHandwriting", b"(Landroid/view/View;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#startStylusHandwriting(android.view.View)>
pub fn[T : @AndroidView.IsView] InputMethodManager::start_stylus_handwriting(
  self : InputMethodManager,
  view : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_input_method_manager__start_stylus_handwriting.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
pub fn InputMethodManager::start_stylus_handwriting_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_input_method_manager__switch_to_last_input_method : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"switchToLastInputMethod", b"(Landroid/os/IBinder;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#switchToLastInputMethod(android.os.IBinder)>
pub fn[T : @AndroidOs.IsIBinder] InputMethodManager::switch_to_last_input_method(
  self : InputMethodManager,
  ime_token : T,
) -> Bool {
  let value = m_input_method_manager__switch_to_last_input_method.invoke_bool_obj(
    self.0,
    ime_token.as_i_binder().as_jobject(),
  )
  value
}

///|
let m_input_method_manager__switch_to_next_input_method : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"switchToNextInputMethod", b"(Landroid/os/IBinder;Z)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#switchToNextInputMethod(android.os.IBinder,%20boolean)>
pub fn[T : @AndroidOs.IsIBinder] InputMethodManager::switch_to_next_input_method(
  self : InputMethodManager,
  ime_token : T,
  only_current_ime : Bool,
) -> Bool {
  let value = m_input_method_manager__switch_to_next_input_method.invoke_bool_obj_bool(
    self.0,
    ime_token.as_i_binder().as_jobject(),
    only_current_ime,
  )
  value
}

///|
let m_input_method_manager__toggle_soft_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"toggleSoftInput", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#toggleSoftInput(int,%20int)>
pub fn InputMethodManager::toggle_soft_input(
  self : InputMethodManager,
  show_flags : Int32,
  hide_flags : Int32,
) -> Unit {
  m_input_method_manager__toggle_soft_input.invoke_void_i32_i32(
    self.0,
    show_flags,
    hide_flags,
  )
}

///|
let m_input_method_manager__toggle_soft_input_from_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"toggleSoftInputFromWindow", b"(Landroid/os/IBinder;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#toggleSoftInputFromWindow(android.os.IBinder,%20int,%20int)>
pub fn[T : @AndroidOs.IsIBinder] InputMethodManager::toggle_soft_input_from_window(
  self : InputMethodManager,
  window_token : T,
  show_flags : Int32,
  hide_flags : Int32,
) -> Unit {
  m_input_method_manager__toggle_soft_input_from_window.invoke_void_obj_i32_i32(
    self.0,
    window_token.as_i_binder().as_jobject(),
    show_flags,
    hide_flags,
  )
}

///|
let m_input_method_manager__update_cursor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"updateCursor", b"(Landroid/view/View;IIII)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#updateCursor(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] InputMethodManager::update_cursor(
  self : InputMethodManager,
  view : T,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  let args = m_input_method_manager__update_cursor.borrow_args(5)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, left)
  args.set_i32(2, top)
  args.set_i32(3, right)
  args.set_i32(4, bottom)
  m_input_method_manager__update_cursor.invoke_void(self.0, args)
  m_input_method_manager__update_cursor.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_input_method_manager__update_cursor_anchor_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"updateCursorAnchorInfo", b"(Landroid/view/View;Landroid/view/inputmethod/CursorAnchorInfo;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#updateCursorAnchorInfo(android.view.View,%20android.view.inputmethod.CursorAnchorInfo)>
pub fn[T0 : @AndroidView.IsView, T1 : IsCursorAnchorInfo] InputMethodManager::update_cursor_anchor_info(
  self : InputMethodManager,
  view : T0,
  cursor_anchor_info : T1,
) -> Unit {
  m_input_method_manager__update_cursor_anchor_info.invoke_void_obj_obj(
    self.0,
    view.as_view().as_jobject(),
    cursor_anchor_info.as_cursor_anchor_info().as_jobject(),
  )
}

///|
let m_input_method_manager__update_extracted_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"updateExtractedText", b"(Landroid/view/View;ILandroid/view/inputmethod/ExtractedText;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#updateExtractedText(android.view.View,%20int,%20android.view.inputmethod.ExtractedText)>
pub fn[T0 : @AndroidView.IsView, T2 : IsExtractedText] InputMethodManager::update_extracted_text(
  self : InputMethodManager,
  view : T0,
  token : Int32,
  text : T2,
) -> Unit {
  let args = m_input_method_manager__update_extracted_text.borrow_args(3)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, token)
  let held2 = text.as_extracted_text().as_jobject()
  args.set_obj(2, held2)
  m_input_method_manager__update_extracted_text.invoke_void(self.0, args)
  m_input_method_manager__update_extracted_text.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_input_method_manager__update_selection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"updateSelection", b"(Landroid/view/View;IIII)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#updateSelection(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] InputMethodManager::update_selection(
  self : InputMethodManager,
  view : T,
  sel_start : Int32,
  sel_end : Int32,
  candidates_start : Int32,
  candidates_end : Int32,
) -> Unit {
  let args = m_input_method_manager__update_selection.borrow_args(5)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, sel_start)
  args.set_i32(2, sel_end)
  args.set_i32(3, candidates_start)
  args.set_i32(4, candidates_end)
  m_input_method_manager__update_selection.invoke_void(self.0, args)
  m_input_method_manager__update_selection.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_input_method_manager__view_clicked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodManager", b"viewClicked", b"(Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodManager#viewClicked(android.view.View)>
pub fn[T : @AndroidView.IsView] InputMethodManager::view_clicked(
  self : InputMethodManager,
  view : T,
) -> Unit {
  m_input_method_manager__view_clicked.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] InputMethodManager::cast(
  obj : T,
) -> InputMethodManager? {
  @JniRuntime.cast(obj.as_jobject())
}
