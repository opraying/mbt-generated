///|
/// Callbacks to a `Fragment`'s container.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentContainer>
/// java: androidx.fragment.app.FragmentContainer
pub struct FragmentContainer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FragmentContainer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FragmentContainer with fn from_jobject(obj) {
  FragmentContainer(obj)
}

///|
pub impl @JniRuntime.JavaObject for FragmentContainer with fn static_class_name() {
  Some(b"androidx/fragment/app/FragmentContainer")
}

///|
pub impl Eq for FragmentContainer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FragmentContainer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FragmentContainer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FragmentContainer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FragmentContainer with Eq::{equal, not_equal}

///|
pub extend FragmentContainer with Hash::{hash_combine, hash}

///|
pub extend FragmentContainer with Show::{output, to_string}

///|
pub impl @debug.Debug for FragmentContainer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FragmentContainer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FragmentContainer with @debug.Debug::{to_repr}

///|
pub(open) trait IsFragmentContainer {
  fn as_fragment_container(Self) -> FragmentContainer
}

///|
pub impl IsFragmentContainer for FragmentContainer with fn as_fragment_container(
  self,
) {
  self
}

///|
pub extend FragmentContainer with IsFragmentContainer::{as_fragment_container}

///|
pub impl @JavaLang.IsObject for FragmentContainer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FragmentContainer with @JavaLang.IsObject::{as_object}

///|
let m_fragment_container__instantiate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentContainer", b"instantiate", b"(Landroid/content/Context;Ljava/lang/String;Landroid/os/Bundle;)Landroidx/fragment/app/Fragment;",
  false,
)

///|
/// Creates an instance of the specified fragment, can be overridden to construct fragments with dependencies, or change the fragment being constructed.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentContainer#instantiate(android.content.Context,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsContext, T2 : @AndroidOs.IsBundle] FragmentContainer::instantiate(
  self : FragmentContainer,
  context : T0,
  class_name : String,
  arguments : T2?,
) -> Fragment {
  let args = m_fragment_container__instantiate.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, class_name)
  let held2 = match arguments {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_fragment_container__instantiate.invoke_obj(self.0, args)
  args.drop_locals()
  m_fragment_container__instantiate.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      Fragment::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Fragment::from_jobject(obj)
  }
}

///|
let m_fragment_container__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentContainer", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentContainer#FragmentContainer()>
pub fn FragmentContainer::new() -> FragmentContainer {
  let made = m_fragment_container__new.invoke_new_0()
  match made {
    Some(obj) => FragmentContainer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FragmentContainer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_fragment_container__on_find_view_by_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentContainer", b"onFindViewById", b"(I)Landroid/view/View;",
  false,
)

///|
/// Return the view with the given resource ID.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentContainer#onFindViewById(int)>
pub fn FragmentContainer::on_find_view_by_id(
  self : FragmentContainer,
  id : Int32,
) -> @AndroidView.View? {
  let value = m_fragment_container__on_find_view_by_id.invoke_obj_i32(
    self.0,
    id,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_fragment_container__on_has_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentContainer", b"onHasView", b"()Z", false,
)

///|
/// Return `true` if the container holds any view.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentContainer#onHasView()>
pub fn FragmentContainer::on_has_view(self : FragmentContainer) -> Bool {
  let value = m_fragment_container__on_has_view.invoke_bool_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] FragmentContainer::cast(
  obj : T,
) -> FragmentContainer? {
  @JniRuntime.cast(obj.as_jobject())
}
