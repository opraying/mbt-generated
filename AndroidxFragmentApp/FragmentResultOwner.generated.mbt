/// A class that manages passing data between fragments.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentResultOwner>
/// java: androidx.fragment.app.FragmentResultOwner
pub struct FragmentResultOwner(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for FragmentResultOwner with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for FragmentResultOwner with from_jobject(obj) {
  FragmentResultOwner(obj)
}

pub impl @JniRuntime.JavaObject for FragmentResultOwner with static_class_name() {
  Some(b"androidx/fragment/app/FragmentResultOwner")
}

pub impl Eq for FragmentResultOwner with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for FragmentResultOwner with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for FragmentResultOwner with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend FragmentResultOwner with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend FragmentResultOwner with Eq::{equal, not_equal}

pub extend FragmentResultOwner with Hash::{hash_combine, hash}

pub extend FragmentResultOwner with Show::{output, to_string}

pub impl @debug.Debug for FragmentResultOwner with to_repr(self) {
  @debug.Repr::opaque_("FragmentResultOwner", @debug.Repr::literal(self.0.to_string()))
}

pub extend FragmentResultOwner with @debug.Debug::{to_repr}

pub(open) trait IsFragmentResultOwner {
  as_fragment_result_owner(Self) -> FragmentResultOwner
}

pub impl IsFragmentResultOwner for FragmentResultOwner with as_fragment_result_owner(self) {
  self
}

pub extend FragmentResultOwner with IsFragmentResultOwner::{as_fragment_result_owner}

pub impl @JavaLang.IsObject for FragmentResultOwner with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend FragmentResultOwner with @JavaLang.IsObject::{as_object}

let m_fragment_result_owner__clear_fragment_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentResultOwner", b"clearFragmentResult", b"(Ljava/lang/String;)V", false)
/// Clears the stored result for the given requestKey.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentResultOwner#clearFragmentResult(java.lang.String)>
pub fn FragmentResultOwner::clear_fragment_result(self : FragmentResultOwner, request_key : String) -> Unit {
  let args = m_fragment_result_owner__clear_fragment_result.borrow_args(1)
  args.set_string(0, request_key)
  m_fragment_result_owner__clear_fragment_result.invoke_void(self.0, args)
  args.drop_locals()
  m_fragment_result_owner__clear_fragment_result.release_args()
}

let m_fragment_result_owner__clear_fragment_result_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentResultOwner", b"clearFragmentResultListener", b"(Ljava/lang/String;)V", false)
/// Clears the stored `FragmentResultListener` for the given requestKey.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentResultOwner#clearFragmentResultListener(java.lang.String)>
pub fn FragmentResultOwner::clear_fragment_result_listener(self : FragmentResultOwner, request_key : String) -> Unit {
  let args = m_fragment_result_owner__clear_fragment_result_listener.borrow_args(1)
  args.set_string(0, request_key)
  m_fragment_result_owner__clear_fragment_result_listener.invoke_void(self.0, args)
  args.drop_locals()
  m_fragment_result_owner__clear_fragment_result_listener.release_args()
}

let m_fragment_result_owner__set_fragment_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentResultOwner", b"setFragmentResult", b"(Ljava/lang/String;Landroid/os/Bundle;)V", false)
/// Sets the given result for the requestKey.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentResultOwner#setFragmentResult(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] FragmentResultOwner::set_fragment_result(self : FragmentResultOwner, request_key : String, result : T) -> Unit {
  let args = m_fragment_result_owner__set_fragment_result.borrow_args(2)
  args.set_string(0, request_key)
  let held1 = result.as_bundle().as_jobject()
  args.set_obj(1, held1)
  m_fragment_result_owner__set_fragment_result.invoke_void(self.0, args)
  args.drop_locals()
  m_fragment_result_owner__set_fragment_result.release_args()
  @JniRuntime.keepalive(held1)
}

let m_fragment_result_owner__set_fragment_result_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentResultOwner", b"setFragmentResultListener", b"(Ljava/lang/String;Landroidx/lifecycle/LifecycleOwner;Landroidx/fragment/app/FragmentResultListener;)V", false)
/// Sets the `FragmentResultListener` for a given requestKey.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentResultOwner#setFragmentResultListener(java.lang.String,%20androidx.lifecycle.LifecycleOwner,%20androidx.fragment.app.FragmentResultListener)>
pub fn[T1 : @AndroidxLifecycle.IsLifecycleOwner, T2 : IsFragmentResultListener] FragmentResultOwner::set_fragment_result_listener(self : FragmentResultOwner, request_key : String, lifecycle_owner : T1, listener : T2) -> Unit {
  let args = m_fragment_result_owner__set_fragment_result_listener.borrow_args(3)
  args.set_string(0, request_key)
  let held1 = lifecycle_owner.as_lifecycle_owner().as_jobject()
  args.set_obj(1, held1)
  let held2 = listener.as_fragment_result_listener().as_jobject()
  args.set_obj(2, held2)
  m_fragment_result_owner__set_fragment_result_listener.invoke_void(self.0, args)
  args.drop_locals()
  m_fragment_result_owner__set_fragment_result_listener.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

pub fn[T : @JniRuntime.JavaObject] FragmentResultOwner::cast(obj : T) -> FragmentResultOwner? {
  @JniRuntime.cast(obj.as_jobject())
}

