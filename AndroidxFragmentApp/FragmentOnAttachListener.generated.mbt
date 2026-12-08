///|
/// Listener for receiving a callback immediately following `Fragment#onAttach(Context)`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentOnAttachListener>
/// java: androidx.fragment.app.FragmentOnAttachListener
pub struct FragmentOnAttachListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FragmentOnAttachListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FragmentOnAttachListener with fn from_jobject(
  obj,
) {
  FragmentOnAttachListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for FragmentOnAttachListener with fn static_class_name() {
  Some(b"androidx/fragment/app/FragmentOnAttachListener")
}

///|
pub impl Eq for FragmentOnAttachListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FragmentOnAttachListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FragmentOnAttachListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FragmentOnAttachListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FragmentOnAttachListener with Eq::{equal, not_equal}

///|
pub extend FragmentOnAttachListener with Hash::{hash_combine, hash}

///|
pub extend FragmentOnAttachListener with Show::{output, to_string}

///|
pub impl @debug.Debug for FragmentOnAttachListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FragmentOnAttachListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FragmentOnAttachListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsFragmentOnAttachListener {
  fn as_fragment_on_attach_listener(Self) -> FragmentOnAttachListener
}

///|
pub impl IsFragmentOnAttachListener for FragmentOnAttachListener with fn as_fragment_on_attach_listener(
  self,
) {
  self
}

///|
pub extend FragmentOnAttachListener with IsFragmentOnAttachListener::{
  as_fragment_on_attach_listener,
}

///|
pub impl @JavaLang.IsObject for FragmentOnAttachListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FragmentOnAttachListener with @JavaLang.IsObject::{as_object}

///|
let m_fragment_on_attach_listener__on_attach_fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentOnAttachListener", b"onAttachFragment", b"(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V",
  false,
)

///|
/// Called after the fragment has been attached to its host.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentOnAttachListener#onAttachFragment(androidx.fragment.app.FragmentManager,%20androidx.fragment.app.Fragment)>
pub fn[T0 : IsFragmentManager, T1 : IsFragment] FragmentOnAttachListener::on_attach_fragment(
  self : FragmentOnAttachListener,
  fragment_manager : T0,
  fragment : T1,
) -> Unit {
  m_fragment_on_attach_listener__on_attach_fragment.invoke_void_obj_obj(
    self.0,
    fragment_manager.as_fragment_manager().as_jobject(),
    fragment.as_fragment().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] FragmentOnAttachListener::cast(
  obj : T,
) -> FragmentOnAttachListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.fragment.app.FragmentOnAttachListener.onAttachFragment`.
pub fn FragmentOnAttachListener::implement(
  on_attach_fragment : (FragmentManager, Fragment) -> Unit raise?,
) -> FragmentOnAttachListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/fragment/app/FragmentOnAttachListener"],
    (__sig, __args) => {
      if __sig ==
        "onAttachFragment(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V" &&
        __args.length() >= 2 {
        let __a0 : FragmentManager = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            FragmentManager::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => FragmentManager::from_jobject(obj)
        }
        let __a1 : Fragment = match __args[1] {
          None => {
            @JniRuntime.abort_null()
            Fragment::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => Fragment::from_jobject(obj)
        }
        on_attach_fragment(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  FragmentOnAttachListener::from_jobject(__proxy)
}
