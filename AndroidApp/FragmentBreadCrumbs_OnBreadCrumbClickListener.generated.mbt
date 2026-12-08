///|
/// Interface to intercept clicks on the bread crumbs.
/// Docs: <https://developer.android.com/reference/android/app/FragmentBreadCrumbs.OnBreadCrumbClickListener>
/// java: android.app.FragmentBreadCrumbs$OnBreadCrumbClickListener
pub struct FragmentBreadCrumbs_OnBreadCrumbClickListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FragmentBreadCrumbs_OnBreadCrumbClickListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FragmentBreadCrumbs_OnBreadCrumbClickListener with fn from_jobject(
  obj,
) {
  FragmentBreadCrumbs_OnBreadCrumbClickListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for FragmentBreadCrumbs_OnBreadCrumbClickListener with fn static_class_name() {
  Some(b"android/app/FragmentBreadCrumbs$OnBreadCrumbClickListener")
}

///|
pub impl Eq for FragmentBreadCrumbs_OnBreadCrumbClickListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for FragmentBreadCrumbs_OnBreadCrumbClickListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FragmentBreadCrumbs_OnBreadCrumbClickListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FragmentBreadCrumbs_OnBreadCrumbClickListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FragmentBreadCrumbs_OnBreadCrumbClickListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend FragmentBreadCrumbs_OnBreadCrumbClickListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend FragmentBreadCrumbs_OnBreadCrumbClickListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for FragmentBreadCrumbs_OnBreadCrumbClickListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "FragmentBreadCrumbs_OnBreadCrumbClickListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FragmentBreadCrumbs_OnBreadCrumbClickListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsFragmentBreadCrumbs_OnBreadCrumbClickListener {
  fn as_fragment_bread_crumbs_on_bread_crumb_click_listener(Self) -> FragmentBreadCrumbs_OnBreadCrumbClickListener
}

///|
pub impl IsFragmentBreadCrumbs_OnBreadCrumbClickListener for FragmentBreadCrumbs_OnBreadCrumbClickListener with fn as_fragment_bread_crumbs_on_bread_crumb_click_listener(
  self,
) {
  self
}

///|
pub extend FragmentBreadCrumbs_OnBreadCrumbClickListener with IsFragmentBreadCrumbs_OnBreadCrumbClickListener::{
  as_fragment_bread_crumbs_on_bread_crumb_click_listener,
}

///|
pub impl @JavaLang.IsObject for FragmentBreadCrumbs_OnBreadCrumbClickListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FragmentBreadCrumbs_OnBreadCrumbClickListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_fragment_bread_crumbs_on_bread_crumb_click_listener__on_bread_crumb_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentBreadCrumbs$OnBreadCrumbClickListener", b"onBreadCrumbClick",
  b"(Landroid/app/FragmentManager$BackStackEntry;I)Z", false,
)

///|
/// Called when a bread crumb is clicked.
/// Docs: <https://developer.android.com/reference/android/app/FragmentBreadCrumbs.OnBreadCrumbClickListener#onBreadCrumbClick(android.app.FragmentManager.BackStackEntry,%20int)>
pub fn[T : IsFragmentManager_BackStackEntry] FragmentBreadCrumbs_OnBreadCrumbClickListener::on_bread_crumb_click(
  self : FragmentBreadCrumbs_OnBreadCrumbClickListener,
  back_stack : T,
  flags : Int32,
) -> Bool {
  let args = m_fragment_bread_crumbs_on_bread_crumb_click_listener__on_bread_crumb_click.borrow_args(
    2,
  )
  let held0 = back_stack.as_fragment_manager_back_stack_entry().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  let value = m_fragment_bread_crumbs_on_bread_crumb_click_listener__on_bread_crumb_click.invoke_bool(
    self.0,
    args,
  )
  m_fragment_bread_crumbs_on_bread_crumb_click_listener__on_bread_crumb_click.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] FragmentBreadCrumbs_OnBreadCrumbClickListener::cast(
  obj : T,
) -> FragmentBreadCrumbs_OnBreadCrumbClickListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.app.FragmentBreadCrumbs$OnBreadCrumbClickListener.onBreadCrumbClick`.
pub fn FragmentBreadCrumbs_OnBreadCrumbClickListener::implement(
  on_bread_crumb_click : (FragmentManager_BackStackEntry?, Int32) -> Bool raise?,
) -> FragmentBreadCrumbs_OnBreadCrumbClickListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/app/FragmentBreadCrumbs$OnBreadCrumbClickListener"],
    (__sig, __args) => {
      if __sig ==
        "onBreadCrumbClick(Landroid/app/FragmentManager$BackStackEntry;I)Z" &&
        __args.length() >= 2 {
        let __a0 : FragmentManager_BackStackEntry? = match __args[0] {
          None => None
          Some(obj) => Some(FragmentManager_BackStackEntry::from_jobject(obj))
        }
        let __a1 = @JniRuntime.unbox_int(__args[1])
        Some(@JniRuntime.box_bool(on_bread_crumb_click(__a0, __a1)))
      } else {
        None
      }
    },
  )
  FragmentBreadCrumbs_OnBreadCrumbClickListener::from_jobject(__proxy)
}
