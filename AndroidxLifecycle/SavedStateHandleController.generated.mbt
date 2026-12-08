///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandleController>
/// java: androidx.lifecycle.SavedStateHandleController
pub struct SavedStateHandleController(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SavedStateHandleController with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SavedStateHandleController with fn from_jobject(
  obj,
) {
  SavedStateHandleController(obj)
}

///|
pub impl @JniRuntime.JavaObject for SavedStateHandleController with fn static_class_name() {
  Some(b"androidx/lifecycle/SavedStateHandleController")
}

///|
pub impl Eq for SavedStateHandleController with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SavedStateHandleController with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SavedStateHandleController with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SavedStateHandleController with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SavedStateHandleController with Eq::{equal, not_equal}

///|
pub extend SavedStateHandleController with Hash::{hash_combine, hash}

///|
pub extend SavedStateHandleController with Show::{output, to_string}

///|
pub impl @debug.Debug for SavedStateHandleController with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SavedStateHandleController",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SavedStateHandleController with @debug.Debug::{to_repr}

///|
pub(open) trait IsSavedStateHandleController {
  fn as_saved_state_handle_controller(Self) -> SavedStateHandleController
}

///|
pub impl IsSavedStateHandleController for SavedStateHandleController with fn as_saved_state_handle_controller(
  self,
) {
  self
}

///|
pub extend SavedStateHandleController with IsSavedStateHandleController::{
  as_saved_state_handle_controller,
}

///|
pub impl IsLifecycleEventObserver for SavedStateHandleController with fn as_lifecycle_event_observer(
  self,
) {
  LifecycleEventObserver::from_jobject(self.0)
}

///|
pub extend SavedStateHandleController with IsLifecycleEventObserver::{
  as_lifecycle_event_observer,
}

///|
pub impl IsLifecycleObserver for SavedStateHandleController with fn as_lifecycle_observer(
  self,
) {
  LifecycleObserver::from_jobject(self.0)
}

///|
pub extend SavedStateHandleController with IsLifecycleObserver::{
  as_lifecycle_observer,
}

///|
pub impl @JavaLang.IsAutoCloseable for SavedStateHandleController with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend SavedStateHandleController with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for SavedStateHandleController with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SavedStateHandleController with @JavaLang.IsObject::{as_object}

///|
let m_saved_state_handle_controller__attach_to_lifecycle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateHandleController", b"attachToLifecycle", b"(Landroidx/savedstate/SavedStateRegistry;Landroidx/lifecycle/Lifecycle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandleController#attachToLifecycle(androidx.savedstate.SavedStateRegistry,%20androidx.lifecycle.Lifecycle)>
pub fn[T0 : @AndroidxSavedstate.IsSavedStateRegistry, T1 : IsLifecycle] SavedStateHandleController::attach_to_lifecycle(
  self : SavedStateHandleController,
  registry : T0,
  lifecycle : T1,
) -> Unit {
  m_saved_state_handle_controller__attach_to_lifecycle.invoke_void_obj_obj(
    self.0,
    registry.as_saved_state_registry().as_jobject(),
    lifecycle.as_lifecycle().as_jobject(),
  )
}

///|
let m_saved_state_handle_controller__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateHandleController", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandleController#close()>
pub fn SavedStateHandleController::close(
  self : SavedStateHandleController,
) -> Unit {
  m_saved_state_handle_controller__close.invoke_void_0(self.0)
}

///|
let m_saved_state_handle_controller__handle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateHandleController", b"getHandle", b"()Landroidx/lifecycle/SavedStateHandle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandleController#getHandle()>
pub fn SavedStateHandleController::handle(
  self : SavedStateHandleController,
) -> SavedStateHandle {
  let value = m_saved_state_handle_controller__handle.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      SavedStateHandle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SavedStateHandle::from_jobject(obj)
  }
}

///|
let m_saved_state_handle_controller__is_attached : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateHandleController", b"isAttached", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandleController#isAttached()>
pub fn SavedStateHandleController::is_attached(
  self : SavedStateHandleController,
) -> Bool {
  let value = m_saved_state_handle_controller__is_attached.invoke_bool_0(self.0)
  value
}

///|
let m_saved_state_handle_controller__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateHandleController", b"<init>", b"(Ljava/lang/String;Landroidx/lifecycle/SavedStateHandle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandleController#SavedStateHandleController(java.lang.String,%20androidx.lifecycle.SavedStateHandle)>
pub fn[T : IsSavedStateHandle] SavedStateHandleController::new(
  key : String,
  handle : T,
) -> SavedStateHandleController {
  let args = m_saved_state_handle_controller__new.borrow_args(2)
  args.set_string(0, key)
  let held1 = handle.as_saved_state_handle().as_jobject()
  args.set_obj(1, held1)
  let made = m_saved_state_handle_controller__new.invoke_new(args)
  args.drop_locals()
  m_saved_state_handle_controller__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SavedStateHandleController::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SavedStateHandleController::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_saved_state_handle_controller__on_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateHandleController", b"onStateChanged", b"(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Lifecycle$Event;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandleController#onStateChanged(androidx.lifecycle.LifecycleOwner,%20androidx.lifecycle.Lifecycle.Event)>
pub fn[T0 : IsLifecycleOwner, T1 : IsLifecycle_Event] SavedStateHandleController::on_state_changed(
  self : SavedStateHandleController,
  source : T0,
  event : T1,
) -> Unit {
  m_saved_state_handle_controller__on_state_changed.invoke_void_obj_obj(
    self.0,
    source.as_lifecycle_owner().as_jobject(),
    event.as_lifecycle_event().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] SavedStateHandleController::cast(
  obj : T,
) -> SavedStateHandleController? {
  @JniRuntime.cast(obj.as_jobject())
}
