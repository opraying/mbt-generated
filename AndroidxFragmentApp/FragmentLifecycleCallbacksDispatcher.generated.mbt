///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentLifecycleCallbacksDispatcher>
/// java: androidx.fragment.app.FragmentLifecycleCallbacksDispatcher
pub struct FragmentLifecycleCallbacksDispatcher(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FragmentLifecycleCallbacksDispatcher with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FragmentLifecycleCallbacksDispatcher with fn from_jobject(
  obj,
) {
  FragmentLifecycleCallbacksDispatcher(obj)
}

///|
pub impl @JniRuntime.JavaObject for FragmentLifecycleCallbacksDispatcher with fn static_class_name() {
  Some(b"androidx/fragment/app/FragmentLifecycleCallbacksDispatcher")
}

///|
pub impl Eq for FragmentLifecycleCallbacksDispatcher with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FragmentLifecycleCallbacksDispatcher with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FragmentLifecycleCallbacksDispatcher with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FragmentLifecycleCallbacksDispatcher with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FragmentLifecycleCallbacksDispatcher with Eq::{equal, not_equal}

///|
pub extend FragmentLifecycleCallbacksDispatcher with Hash::{hash_combine, hash}

///|
pub extend FragmentLifecycleCallbacksDispatcher with Show::{output, to_string}

///|
pub impl @debug.Debug for FragmentLifecycleCallbacksDispatcher with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "FragmentLifecycleCallbacksDispatcher",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FragmentLifecycleCallbacksDispatcher with @debug.Debug::{to_repr}

///|
pub(open) trait IsFragmentLifecycleCallbacksDispatcher {
  fn as_fragment_lifecycle_callbacks_dispatcher(Self) -> FragmentLifecycleCallbacksDispatcher
}

///|
pub impl IsFragmentLifecycleCallbacksDispatcher for FragmentLifecycleCallbacksDispatcher with fn as_fragment_lifecycle_callbacks_dispatcher(
  self,
) {
  self
}

///|
pub extend FragmentLifecycleCallbacksDispatcher with IsFragmentLifecycleCallbacksDispatcher::{
  as_fragment_lifecycle_callbacks_dispatcher,
}

///|
pub impl @JavaLang.IsObject for FragmentLifecycleCallbacksDispatcher with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FragmentLifecycleCallbacksDispatcher with @JavaLang.IsObject::{
  as_object,
}

///|
let m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_activity_created : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentLifecycleCallbacksDispatcher", b"dispatchOnFragmentActivityCreated",
  b"(Landroidx/fragment/app/Fragment;Landroid/os/Bundle;Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentLifecycleCallbacksDispatcher#dispatchOnFragmentActivityCreated(androidx.fragment.app.Fragment,%20android.os.Bundle,%20boolean)>
pub fn[T0 : IsFragment, T1 : @AndroidOs.IsBundle] FragmentLifecycleCallbacksDispatcher::dispatch_on_fragment_activity_created(
  self : FragmentLifecycleCallbacksDispatcher,
  f : T0,
  saved_instance_state : T1?,
  only_recursive : Bool,
) -> Unit {
  let args = m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_activity_created.borrow_args(
    3,
  )
  let held0 = f.as_fragment().as_jobject()
  args.set_obj(0, held0)
  let held1 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_bool(2, only_recursive)
  m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_activity_created.invoke_void(
    self.0,
    args,
  )
  m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_activity_created.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_attached : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentLifecycleCallbacksDispatcher", b"dispatchOnFragmentAttached",
  b"(Landroidx/fragment/app/Fragment;Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentLifecycleCallbacksDispatcher#dispatchOnFragmentAttached(androidx.fragment.app.Fragment,%20boolean)>
pub fn[T : IsFragment] FragmentLifecycleCallbacksDispatcher::dispatch_on_fragment_attached(
  self : FragmentLifecycleCallbacksDispatcher,
  f : T,
  only_recursive : Bool,
) -> Unit {
  let args = m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_attached.borrow_args(
    2,
  )
  let held0 = f.as_fragment().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, only_recursive)
  m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_attached.invoke_void(
    self.0,
    args,
  )
  m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_attached.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_created : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentLifecycleCallbacksDispatcher", b"dispatchOnFragmentCreated",
  b"(Landroidx/fragment/app/Fragment;Landroid/os/Bundle;Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentLifecycleCallbacksDispatcher#dispatchOnFragmentCreated(androidx.fragment.app.Fragment,%20android.os.Bundle,%20boolean)>
pub fn[T0 : IsFragment, T1 : @AndroidOs.IsBundle] FragmentLifecycleCallbacksDispatcher::dispatch_on_fragment_created(
  self : FragmentLifecycleCallbacksDispatcher,
  f : T0,
  saved_instance_state : T1?,
  only_recursive : Bool,
) -> Unit {
  let args = m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_created.borrow_args(
    3,
  )
  let held0 = f.as_fragment().as_jobject()
  args.set_obj(0, held0)
  let held1 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_bool(2, only_recursive)
  m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_created.invoke_void(
    self.0,
    args,
  )
  m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_created.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_destroyed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentLifecycleCallbacksDispatcher", b"dispatchOnFragmentDestroyed",
  b"(Landroidx/fragment/app/Fragment;Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentLifecycleCallbacksDispatcher#dispatchOnFragmentDestroyed(androidx.fragment.app.Fragment,%20boolean)>
pub fn[T : IsFragment] FragmentLifecycleCallbacksDispatcher::dispatch_on_fragment_destroyed(
  self : FragmentLifecycleCallbacksDispatcher,
  f : T,
  only_recursive : Bool,
) -> Unit {
  let args = m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_destroyed.borrow_args(
    2,
  )
  let held0 = f.as_fragment().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, only_recursive)
  m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_destroyed.invoke_void(
    self.0,
    args,
  )
  m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_destroyed.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_detached : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentLifecycleCallbacksDispatcher", b"dispatchOnFragmentDetached",
  b"(Landroidx/fragment/app/Fragment;Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentLifecycleCallbacksDispatcher#dispatchOnFragmentDetached(androidx.fragment.app.Fragment,%20boolean)>
pub fn[T : IsFragment] FragmentLifecycleCallbacksDispatcher::dispatch_on_fragment_detached(
  self : FragmentLifecycleCallbacksDispatcher,
  f : T,
  only_recursive : Bool,
) -> Unit {
  let args = m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_detached.borrow_args(
    2,
  )
  let held0 = f.as_fragment().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, only_recursive)
  m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_detached.invoke_void(
    self.0,
    args,
  )
  m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_detached.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_paused : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentLifecycleCallbacksDispatcher", b"dispatchOnFragmentPaused",
  b"(Landroidx/fragment/app/Fragment;Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentLifecycleCallbacksDispatcher#dispatchOnFragmentPaused(androidx.fragment.app.Fragment,%20boolean)>
pub fn[T : IsFragment] FragmentLifecycleCallbacksDispatcher::dispatch_on_fragment_paused(
  self : FragmentLifecycleCallbacksDispatcher,
  f : T,
  only_recursive : Bool,
) -> Unit {
  let args = m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_paused.borrow_args(
    2,
  )
  let held0 = f.as_fragment().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, only_recursive)
  m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_paused.invoke_void(
    self.0,
    args,
  )
  m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_paused.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_pre_attached : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentLifecycleCallbacksDispatcher", b"dispatchOnFragmentPreAttached",
  b"(Landroidx/fragment/app/Fragment;Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentLifecycleCallbacksDispatcher#dispatchOnFragmentPreAttached(androidx.fragment.app.Fragment,%20boolean)>
pub fn[T : IsFragment] FragmentLifecycleCallbacksDispatcher::dispatch_on_fragment_pre_attached(
  self : FragmentLifecycleCallbacksDispatcher,
  f : T,
  only_recursive : Bool,
) -> Unit {
  let args = m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_pre_attached.borrow_args(
    2,
  )
  let held0 = f.as_fragment().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, only_recursive)
  m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_pre_attached.invoke_void(
    self.0,
    args,
  )
  m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_pre_attached.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_pre_created : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentLifecycleCallbacksDispatcher", b"dispatchOnFragmentPreCreated",
  b"(Landroidx/fragment/app/Fragment;Landroid/os/Bundle;Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentLifecycleCallbacksDispatcher#dispatchOnFragmentPreCreated(androidx.fragment.app.Fragment,%20android.os.Bundle,%20boolean)>
pub fn[T0 : IsFragment, T1 : @AndroidOs.IsBundle] FragmentLifecycleCallbacksDispatcher::dispatch_on_fragment_pre_created(
  self : FragmentLifecycleCallbacksDispatcher,
  f : T0,
  saved_instance_state : T1?,
  only_recursive : Bool,
) -> Unit {
  let args = m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_pre_created.borrow_args(
    3,
  )
  let held0 = f.as_fragment().as_jobject()
  args.set_obj(0, held0)
  let held1 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_bool(2, only_recursive)
  m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_pre_created.invoke_void(
    self.0,
    args,
  )
  m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_pre_created.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_resumed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentLifecycleCallbacksDispatcher", b"dispatchOnFragmentResumed",
  b"(Landroidx/fragment/app/Fragment;Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentLifecycleCallbacksDispatcher#dispatchOnFragmentResumed(androidx.fragment.app.Fragment,%20boolean)>
pub fn[T : IsFragment] FragmentLifecycleCallbacksDispatcher::dispatch_on_fragment_resumed(
  self : FragmentLifecycleCallbacksDispatcher,
  f : T,
  only_recursive : Bool,
) -> Unit {
  let args = m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_resumed.borrow_args(
    2,
  )
  let held0 = f.as_fragment().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, only_recursive)
  m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_resumed.invoke_void(
    self.0,
    args,
  )
  m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_resumed.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentLifecycleCallbacksDispatcher", b"dispatchOnFragmentSaveInstanceState",
  b"(Landroidx/fragment/app/Fragment;Landroid/os/Bundle;Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentLifecycleCallbacksDispatcher#dispatchOnFragmentSaveInstanceState(androidx.fragment.app.Fragment,%20android.os.Bundle,%20boolean)>
pub fn[T0 : IsFragment, T1 : @AndroidOs.IsBundle] FragmentLifecycleCallbacksDispatcher::dispatch_on_fragment_save_instance_state(
  self : FragmentLifecycleCallbacksDispatcher,
  f : T0,
  out_state : T1,
  only_recursive : Bool,
) -> Unit {
  let args = m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_save_instance_state.borrow_args(
    3,
  )
  let held0 = f.as_fragment().as_jobject()
  args.set_obj(0, held0)
  let held1 = out_state.as_bundle().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, only_recursive)
  m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_save_instance_state.invoke_void(
    self.0,
    args,
  )
  m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_save_instance_state.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentLifecycleCallbacksDispatcher", b"dispatchOnFragmentStarted",
  b"(Landroidx/fragment/app/Fragment;Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentLifecycleCallbacksDispatcher#dispatchOnFragmentStarted(androidx.fragment.app.Fragment,%20boolean)>
pub fn[T : IsFragment] FragmentLifecycleCallbacksDispatcher::dispatch_on_fragment_started(
  self : FragmentLifecycleCallbacksDispatcher,
  f : T,
  only_recursive : Bool,
) -> Unit {
  let args = m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_started.borrow_args(
    2,
  )
  let held0 = f.as_fragment().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, only_recursive)
  m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_started.invoke_void(
    self.0,
    args,
  )
  m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_started.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_stopped : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentLifecycleCallbacksDispatcher", b"dispatchOnFragmentStopped",
  b"(Landroidx/fragment/app/Fragment;Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentLifecycleCallbacksDispatcher#dispatchOnFragmentStopped(androidx.fragment.app.Fragment,%20boolean)>
pub fn[T : IsFragment] FragmentLifecycleCallbacksDispatcher::dispatch_on_fragment_stopped(
  self : FragmentLifecycleCallbacksDispatcher,
  f : T,
  only_recursive : Bool,
) -> Unit {
  let args = m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_stopped.borrow_args(
    2,
  )
  let held0 = f.as_fragment().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, only_recursive)
  m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_stopped.invoke_void(
    self.0,
    args,
  )
  m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_stopped.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_view_created : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentLifecycleCallbacksDispatcher", b"dispatchOnFragmentViewCreated",
  b"(Landroidx/fragment/app/Fragment;Landroid/view/View;Landroid/os/Bundle;Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentLifecycleCallbacksDispatcher#dispatchOnFragmentViewCreated(androidx.fragment.app.Fragment,%20android.view.View,%20android.os.Bundle,%20boolean)>
pub fn[T0 : IsFragment, T1 : @AndroidView.IsView, T2 : @AndroidOs.IsBundle] FragmentLifecycleCallbacksDispatcher::dispatch_on_fragment_view_created(
  self : FragmentLifecycleCallbacksDispatcher,
  f : T0,
  v : T1,
  saved_instance_state : T2?,
  only_recursive : Bool,
) -> Unit {
  let args = m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_view_created.borrow_args(
    4,
  )
  let held0 = f.as_fragment().as_jobject()
  args.set_obj(0, held0)
  let held1 = v.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  args.set_bool(3, only_recursive)
  m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_view_created.invoke_void(
    self.0,
    args,
  )
  m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_view_created.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_view_destroyed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentLifecycleCallbacksDispatcher", b"dispatchOnFragmentViewDestroyed",
  b"(Landroidx/fragment/app/Fragment;Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentLifecycleCallbacksDispatcher#dispatchOnFragmentViewDestroyed(androidx.fragment.app.Fragment,%20boolean)>
pub fn[T : IsFragment] FragmentLifecycleCallbacksDispatcher::dispatch_on_fragment_view_destroyed(
  self : FragmentLifecycleCallbacksDispatcher,
  f : T,
  only_recursive : Bool,
) -> Unit {
  let args = m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_view_destroyed.borrow_args(
    2,
  )
  let held0 = f.as_fragment().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, only_recursive)
  m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_view_destroyed.invoke_void(
    self.0,
    args,
  )
  m_fragment_lifecycle_callbacks_dispatcher__dispatch_on_fragment_view_destroyed.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_fragment_lifecycle_callbacks_dispatcher__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentLifecycleCallbacksDispatcher", b"<init>", b"(Landroidx/fragment/app/FragmentManager;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentLifecycleCallbacksDispatcher#FragmentLifecycleCallbacksDispatcher(androidx.fragment.app.FragmentManager)>
pub fn[T : IsFragmentManager] FragmentLifecycleCallbacksDispatcher::new(
  fragment_manager : T,
) -> FragmentLifecycleCallbacksDispatcher {
  let made = m_fragment_lifecycle_callbacks_dispatcher__new.invoke_new_obj(
    fragment_manager.as_fragment_manager().as_jobject(),
  )
  match made {
    Some(obj) => FragmentLifecycleCallbacksDispatcher::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FragmentLifecycleCallbacksDispatcher::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_fragment_lifecycle_callbacks_dispatcher__register_fragment_lifecycle_callbacks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentLifecycleCallbacksDispatcher", b"registerFragmentLifecycleCallbacks",
  b"(Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentLifecycleCallbacksDispatcher#registerFragmentLifecycleCallbacks(androidx.fragment.app.FragmentManager.FragmentLifecycleCallbacks,%20boolean)>
pub fn[T : IsFragmentManager_FragmentLifecycleCallbacks] FragmentLifecycleCallbacksDispatcher::register_fragment_lifecycle_callbacks(
  self : FragmentLifecycleCallbacksDispatcher,
  cb : T,
  recursive : Bool,
) -> Unit {
  let args = m_fragment_lifecycle_callbacks_dispatcher__register_fragment_lifecycle_callbacks.borrow_args(
    2,
  )
  let held0 = cb.as_fragment_manager_fragment_lifecycle_callbacks().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, recursive)
  m_fragment_lifecycle_callbacks_dispatcher__register_fragment_lifecycle_callbacks.invoke_void(
    self.0,
    args,
  )
  m_fragment_lifecycle_callbacks_dispatcher__register_fragment_lifecycle_callbacks.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_fragment_lifecycle_callbacks_dispatcher__unregister_fragment_lifecycle_callbacks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentLifecycleCallbacksDispatcher", b"unregisterFragmentLifecycleCallbacks",
  b"(Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentLifecycleCallbacksDispatcher#unregisterFragmentLifecycleCallbacks(androidx.fragment.app.FragmentManager.FragmentLifecycleCallbacks)>
pub fn[T : IsFragmentManager_FragmentLifecycleCallbacks] FragmentLifecycleCallbacksDispatcher::unregister_fragment_lifecycle_callbacks(
  self : FragmentLifecycleCallbacksDispatcher,
  cb : T,
) -> Unit {
  m_fragment_lifecycle_callbacks_dispatcher__unregister_fragment_lifecycle_callbacks.invoke_void_obj(
    self.0,
    cb.as_fragment_manager_fragment_lifecycle_callbacks().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] FragmentLifecycleCallbacksDispatcher::cast(
  obj : T,
) -> FragmentLifecycleCallbacksDispatcher? {
  @JniRuntime.cast(obj.as_jobject())
}
