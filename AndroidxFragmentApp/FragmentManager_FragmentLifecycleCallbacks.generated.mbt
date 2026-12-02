/// Callback interface for listening to fragment state changes that happen within a given FragmentManager.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager.FragmentLifecycleCallbacks>
/// java: androidx.fragment.app.FragmentManager$FragmentLifecycleCallbacks
pub struct FragmentManager_FragmentLifecycleCallbacks(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for FragmentManager_FragmentLifecycleCallbacks with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for FragmentManager_FragmentLifecycleCallbacks with from_jobject(obj) {
  FragmentManager_FragmentLifecycleCallbacks(obj)
}

pub impl @JniRuntime.JavaObject for FragmentManager_FragmentLifecycleCallbacks with static_class_name() {
  Some(b"androidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks")
}

pub impl Eq for FragmentManager_FragmentLifecycleCallbacks with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for FragmentManager_FragmentLifecycleCallbacks with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for FragmentManager_FragmentLifecycleCallbacks with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend FragmentManager_FragmentLifecycleCallbacks with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend FragmentManager_FragmentLifecycleCallbacks with Eq::{equal, not_equal}

pub extend FragmentManager_FragmentLifecycleCallbacks with Hash::{hash_combine, hash}

pub extend FragmentManager_FragmentLifecycleCallbacks with Show::{output, to_string}

pub impl @debug.Debug for FragmentManager_FragmentLifecycleCallbacks with to_repr(self) {
  @debug.Repr::opaque_("FragmentManager_FragmentLifecycleCallbacks", @debug.Repr::literal(self.0.to_string()))
}

pub extend FragmentManager_FragmentLifecycleCallbacks with @debug.Debug::{to_repr}

pub(open) trait IsFragmentManager_FragmentLifecycleCallbacks {
  as_fragment_manager_fragment_lifecycle_callbacks(Self) -> FragmentManager_FragmentLifecycleCallbacks
}

pub impl IsFragmentManager_FragmentLifecycleCallbacks for FragmentManager_FragmentLifecycleCallbacks with as_fragment_manager_fragment_lifecycle_callbacks(self) {
  self
}

pub extend FragmentManager_FragmentLifecycleCallbacks with IsFragmentManager_FragmentLifecycleCallbacks::{as_fragment_manager_fragment_lifecycle_callbacks}

pub impl @JavaLang.IsObject for FragmentManager_FragmentLifecycleCallbacks with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend FragmentManager_FragmentLifecycleCallbacks with @JavaLang.IsObject::{as_object}

let m_fragment_manager_fragment_lifecycle_callbacks__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager.FragmentLifecycleCallbacks#FragmentLifecycleCallbacks()>
pub fn FragmentManager_FragmentLifecycleCallbacks::new() -> FragmentManager_FragmentLifecycleCallbacks {
  let made = m_fragment_manager_fragment_lifecycle_callbacks__new.invoke_new_0()
  match made {
    Some(obj) => FragmentManager_FragmentLifecycleCallbacks::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FragmentManager_FragmentLifecycleCallbacks::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_activity_created : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks", b"onFragmentActivityCreated", b"(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Landroid/os/Bundle;)V", false)
/// Called after the fragment has returned from the FragmentManager's call to `Fragment#onActivityCreated(Bundle)`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager.FragmentLifecycleCallbacks#onFragmentActivityCreated(androidx.fragment.app.FragmentManager,%20androidx.fragment.app.Fragment,%20android.os.Bundle)>
pub fn[T0 : IsFragmentManager, T1 : IsFragment, T2 : @AndroidOs.IsBundle] FragmentManager_FragmentLifecycleCallbacks::on_fragment_activity_created(self : FragmentManager_FragmentLifecycleCallbacks, fm : T0, f : T1, saved_instance_state : T2) -> Unit {
  let args = m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_activity_created.borrow_args(3)
  let held0 = fm.as_fragment_manager().as_jobject()
  args.set_obj(0, held0)
  let held1 = f.as_fragment().as_jobject()
  args.set_obj(1, held1)
  let held2 = saved_instance_state.as_bundle().as_jobject()
  args.set_obj(2, held2)
  m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_activity_created.invoke_void(self.0, args)
  m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_activity_created.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

let m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_attached : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks", b"onFragmentAttached", b"(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Landroid/content/Context;)V", false)
/// Called after the fragment has been attached to its host.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager.FragmentLifecycleCallbacks#onFragmentAttached(androidx.fragment.app.FragmentManager,%20androidx.fragment.app.Fragment,%20android.content.Context)>
pub fn[T0 : IsFragmentManager, T1 : IsFragment, T2 : @AndroidContent.IsContext] FragmentManager_FragmentLifecycleCallbacks::on_fragment_attached(self : FragmentManager_FragmentLifecycleCallbacks, fm : T0, f : T1, context : T2) -> Unit {
  let args = m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_attached.borrow_args(3)
  let held0 = fm.as_fragment_manager().as_jobject()
  args.set_obj(0, held0)
  let held1 = f.as_fragment().as_jobject()
  args.set_obj(1, held1)
  let held2 = context.as_context().as_jobject()
  args.set_obj(2, held2)
  m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_attached.invoke_void(self.0, args)
  m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_attached.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

let m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_created : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks", b"onFragmentCreated", b"(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Landroid/os/Bundle;)V", false)
/// Called after the fragment has returned from the FragmentManager's call to `Fragment#onCreate(Bundle)`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager.FragmentLifecycleCallbacks#onFragmentCreated(androidx.fragment.app.FragmentManager,%20androidx.fragment.app.Fragment,%20android.os.Bundle)>
pub fn[T0 : IsFragmentManager, T1 : IsFragment, T2 : @AndroidOs.IsBundle] FragmentManager_FragmentLifecycleCallbacks::on_fragment_created(self : FragmentManager_FragmentLifecycleCallbacks, fm : T0, f : T1, saved_instance_state : T2) -> Unit {
  let args = m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_created.borrow_args(3)
  let held0 = fm.as_fragment_manager().as_jobject()
  args.set_obj(0, held0)
  let held1 = f.as_fragment().as_jobject()
  args.set_obj(1, held1)
  let held2 = saved_instance_state.as_bundle().as_jobject()
  args.set_obj(2, held2)
  m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_created.invoke_void(self.0, args)
  m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_created.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

let m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_destroyed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks", b"onFragmentDestroyed", b"(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V", false)
/// Called after the fragment has returned from the FragmentManager's call to `Fragment#onDestroy()`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager.FragmentLifecycleCallbacks#onFragmentDestroyed(androidx.fragment.app.FragmentManager,%20androidx.fragment.app.Fragment)>
pub fn[T0 : IsFragmentManager, T1 : IsFragment] FragmentManager_FragmentLifecycleCallbacks::on_fragment_destroyed(self : FragmentManager_FragmentLifecycleCallbacks, fm : T0, f : T1) -> Unit {
  let args = m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_destroyed.borrow_args(2)
  let held0 = fm.as_fragment_manager().as_jobject()
  args.set_obj(0, held0)
  let held1 = f.as_fragment().as_jobject()
  args.set_obj(1, held1)
  m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_destroyed.invoke_void(self.0, args)
  m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_destroyed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_detached : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks", b"onFragmentDetached", b"(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V", false)
/// Called after the fragment has returned from the FragmentManager's call to `Fragment#onDetach()`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager.FragmentLifecycleCallbacks#onFragmentDetached(androidx.fragment.app.FragmentManager,%20androidx.fragment.app.Fragment)>
pub fn[T0 : IsFragmentManager, T1 : IsFragment] FragmentManager_FragmentLifecycleCallbacks::on_fragment_detached(self : FragmentManager_FragmentLifecycleCallbacks, fm : T0, f : T1) -> Unit {
  let args = m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_detached.borrow_args(2)
  let held0 = fm.as_fragment_manager().as_jobject()
  args.set_obj(0, held0)
  let held1 = f.as_fragment().as_jobject()
  args.set_obj(1, held1)
  m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_detached.invoke_void(self.0, args)
  m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_detached.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_paused : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks", b"onFragmentPaused", b"(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V", false)
/// Called after the fragment has returned from the FragmentManager's call to `Fragment#onPause()`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager.FragmentLifecycleCallbacks#onFragmentPaused(androidx.fragment.app.FragmentManager,%20androidx.fragment.app.Fragment)>
pub fn[T0 : IsFragmentManager, T1 : IsFragment] FragmentManager_FragmentLifecycleCallbacks::on_fragment_paused(self : FragmentManager_FragmentLifecycleCallbacks, fm : T0, f : T1) -> Unit {
  let args = m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_paused.borrow_args(2)
  let held0 = fm.as_fragment_manager().as_jobject()
  args.set_obj(0, held0)
  let held1 = f.as_fragment().as_jobject()
  args.set_obj(1, held1)
  m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_paused.invoke_void(self.0, args)
  m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_paused.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_pre_attached : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks", b"onFragmentPreAttached", b"(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Landroid/content/Context;)V", false)
/// Called right before the fragment's `Fragment#onAttach(Context)` method is called.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager.FragmentLifecycleCallbacks#onFragmentPreAttached(androidx.fragment.app.FragmentManager,%20androidx.fragment.app.Fragment,%20android.content.Context)>
pub fn[T0 : IsFragmentManager, T1 : IsFragment, T2 : @AndroidContent.IsContext] FragmentManager_FragmentLifecycleCallbacks::on_fragment_pre_attached(self : FragmentManager_FragmentLifecycleCallbacks, fm : T0, f : T1, context : T2) -> Unit {
  let args = m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_pre_attached.borrow_args(3)
  let held0 = fm.as_fragment_manager().as_jobject()
  args.set_obj(0, held0)
  let held1 = f.as_fragment().as_jobject()
  args.set_obj(1, held1)
  let held2 = context.as_context().as_jobject()
  args.set_obj(2, held2)
  m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_pre_attached.invoke_void(self.0, args)
  m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_pre_attached.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

let m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_pre_created : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks", b"onFragmentPreCreated", b"(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Landroid/os/Bundle;)V", false)
/// Called right before the fragment's `Fragment#onCreate(Bundle)` method is called.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager.FragmentLifecycleCallbacks#onFragmentPreCreated(androidx.fragment.app.FragmentManager,%20androidx.fragment.app.Fragment,%20android.os.Bundle)>
pub fn[T0 : IsFragmentManager, T1 : IsFragment, T2 : @AndroidOs.IsBundle] FragmentManager_FragmentLifecycleCallbacks::on_fragment_pre_created(self : FragmentManager_FragmentLifecycleCallbacks, fm : T0, f : T1, saved_instance_state : T2) -> Unit {
  let args = m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_pre_created.borrow_args(3)
  let held0 = fm.as_fragment_manager().as_jobject()
  args.set_obj(0, held0)
  let held1 = f.as_fragment().as_jobject()
  args.set_obj(1, held1)
  let held2 = saved_instance_state.as_bundle().as_jobject()
  args.set_obj(2, held2)
  m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_pre_created.invoke_void(self.0, args)
  m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_pre_created.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

let m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_resumed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks", b"onFragmentResumed", b"(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V", false)
/// Called after the fragment has returned from the FragmentManager's call to `Fragment#onResume()`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager.FragmentLifecycleCallbacks#onFragmentResumed(androidx.fragment.app.FragmentManager,%20androidx.fragment.app.Fragment)>
pub fn[T0 : IsFragmentManager, T1 : IsFragment] FragmentManager_FragmentLifecycleCallbacks::on_fragment_resumed(self : FragmentManager_FragmentLifecycleCallbacks, fm : T0, f : T1) -> Unit {
  let args = m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_resumed.borrow_args(2)
  let held0 = fm.as_fragment_manager().as_jobject()
  args.set_obj(0, held0)
  let held1 = f.as_fragment().as_jobject()
  args.set_obj(1, held1)
  m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_resumed.invoke_void(self.0, args)
  m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_resumed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks", b"onFragmentSaveInstanceState", b"(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Landroid/os/Bundle;)V", false)
/// Called after the fragment has returned from the FragmentManager's call to `Fragment#onSaveInstanceState(Bundle)`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager.FragmentLifecycleCallbacks#onFragmentSaveInstanceState(androidx.fragment.app.FragmentManager,%20androidx.fragment.app.Fragment,%20android.os.Bundle)>
pub fn[T0 : IsFragmentManager, T1 : IsFragment, T2 : @AndroidOs.IsBundle] FragmentManager_FragmentLifecycleCallbacks::on_fragment_save_instance_state(self : FragmentManager_FragmentLifecycleCallbacks, fm : T0, f : T1, out_state : T2) -> Unit {
  let args = m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_save_instance_state.borrow_args(3)
  let held0 = fm.as_fragment_manager().as_jobject()
  args.set_obj(0, held0)
  let held1 = f.as_fragment().as_jobject()
  args.set_obj(1, held1)
  let held2 = out_state.as_bundle().as_jobject()
  args.set_obj(2, held2)
  m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_save_instance_state.invoke_void(self.0, args)
  m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_save_instance_state.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

let m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks", b"onFragmentStarted", b"(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V", false)
/// Called after the fragment has returned from the FragmentManager's call to `Fragment#onStart()`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager.FragmentLifecycleCallbacks#onFragmentStarted(androidx.fragment.app.FragmentManager,%20androidx.fragment.app.Fragment)>
pub fn[T0 : IsFragmentManager, T1 : IsFragment] FragmentManager_FragmentLifecycleCallbacks::on_fragment_started(self : FragmentManager_FragmentLifecycleCallbacks, fm : T0, f : T1) -> Unit {
  let args = m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_started.borrow_args(2)
  let held0 = fm.as_fragment_manager().as_jobject()
  args.set_obj(0, held0)
  let held1 = f.as_fragment().as_jobject()
  args.set_obj(1, held1)
  m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_started.invoke_void(self.0, args)
  m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_started.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_stopped : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks", b"onFragmentStopped", b"(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V", false)
/// Called after the fragment has returned from the FragmentManager's call to `Fragment#onStop()`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager.FragmentLifecycleCallbacks#onFragmentStopped(androidx.fragment.app.FragmentManager,%20androidx.fragment.app.Fragment)>
pub fn[T0 : IsFragmentManager, T1 : IsFragment] FragmentManager_FragmentLifecycleCallbacks::on_fragment_stopped(self : FragmentManager_FragmentLifecycleCallbacks, fm : T0, f : T1) -> Unit {
  let args = m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_stopped.borrow_args(2)
  let held0 = fm.as_fragment_manager().as_jobject()
  args.set_obj(0, held0)
  let held1 = f.as_fragment().as_jobject()
  args.set_obj(1, held1)
  m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_stopped.invoke_void(self.0, args)
  m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_stopped.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_view_created : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks", b"onFragmentViewCreated", b"(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Landroid/view/View;Landroid/os/Bundle;)V", false)
/// Called after the fragment has returned a non-null view from the FragmentManager's request to `Fragment#onCreateView(LayoutInflater, ViewGroup, Bundle)`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager.FragmentLifecycleCallbacks#onFragmentViewCreated(androidx.fragment.app.FragmentManager,%20androidx.fragment.app.Fragment,%20android.view.View,%20android.os.Bundle)>
pub fn[T0 : IsFragmentManager, T1 : IsFragment, T2 : @AndroidView.IsView, T3 : @AndroidOs.IsBundle] FragmentManager_FragmentLifecycleCallbacks::on_fragment_view_created(self : FragmentManager_FragmentLifecycleCallbacks, fm : T0, f : T1, v : T2, saved_instance_state : T3) -> Unit {
  let args = m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_view_created.borrow_args(4)
  let held0 = fm.as_fragment_manager().as_jobject()
  args.set_obj(0, held0)
  let held1 = f.as_fragment().as_jobject()
  args.set_obj(1, held1)
  let held2 = v.as_view().as_jobject()
  args.set_obj(2, held2)
  let held3 = saved_instance_state.as_bundle().as_jobject()
  args.set_obj(3, held3)
  m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_view_created.invoke_void(self.0, args)
  m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_view_created.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

let m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_view_destroyed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks", b"onFragmentViewDestroyed", b"(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V", false)
/// Called after the fragment has returned from the FragmentManager's call to `Fragment#onDestroyView()`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager.FragmentLifecycleCallbacks#onFragmentViewDestroyed(androidx.fragment.app.FragmentManager,%20androidx.fragment.app.Fragment)>
pub fn[T0 : IsFragmentManager, T1 : IsFragment] FragmentManager_FragmentLifecycleCallbacks::on_fragment_view_destroyed(self : FragmentManager_FragmentLifecycleCallbacks, fm : T0, f : T1) -> Unit {
  let args = m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_view_destroyed.borrow_args(2)
  let held0 = fm.as_fragment_manager().as_jobject()
  args.set_obj(0, held0)
  let held1 = f.as_fragment().as_jobject()
  args.set_obj(1, held1)
  m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_view_destroyed.invoke_void(self.0, args)
  m_fragment_manager_fragment_lifecycle_callbacks__on_fragment_view_destroyed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

pub fn[T : @JniRuntime.JavaObject] FragmentManager_FragmentLifecycleCallbacks::cast(obj : T) -> FragmentManager_FragmentLifecycleCallbacks? {
  @JniRuntime.cast(obj.as_jobject())
}

