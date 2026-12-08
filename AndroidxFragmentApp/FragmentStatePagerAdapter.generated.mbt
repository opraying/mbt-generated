///|
/// Implementation of `PagerAdapter` that uses a `Fragment` to manage each page.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentStatePagerAdapter>
/// java: androidx.fragment.app.FragmentStatePagerAdapter
pub struct FragmentStatePagerAdapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FragmentStatePagerAdapter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FragmentStatePagerAdapter with fn from_jobject(
  obj,
) {
  FragmentStatePagerAdapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for FragmentStatePagerAdapter with fn static_class_name() {
  Some(b"androidx/fragment/app/FragmentStatePagerAdapter")
}

///|
pub impl Eq for FragmentStatePagerAdapter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FragmentStatePagerAdapter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FragmentStatePagerAdapter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FragmentStatePagerAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FragmentStatePagerAdapter with Eq::{equal, not_equal}

///|
pub extend FragmentStatePagerAdapter with Hash::{hash_combine, hash}

///|
pub extend FragmentStatePagerAdapter with Show::{output, to_string}

///|
pub impl @debug.Debug for FragmentStatePagerAdapter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FragmentStatePagerAdapter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FragmentStatePagerAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsFragmentStatePagerAdapter {
  fn as_fragment_state_pager_adapter(Self) -> FragmentStatePagerAdapter
}

///|
pub impl IsFragmentStatePagerAdapter for FragmentStatePagerAdapter with fn as_fragment_state_pager_adapter(
  self,
) {
  self
}

///|
pub extend FragmentStatePagerAdapter with IsFragmentStatePagerAdapter::{
  as_fragment_state_pager_adapter,
}

///|
pub impl @AndroidxViewpagerWidget.IsPagerAdapter for FragmentStatePagerAdapter with fn as_pager_adapter(
  self,
) {
  @AndroidxViewpagerWidget.PagerAdapter::from_jobject(self.0)
}

///|
pub extend FragmentStatePagerAdapter with @AndroidxViewpagerWidget.IsPagerAdapter::{
  as_pager_adapter,
}

///|
pub impl @JavaLang.IsObject for FragmentStatePagerAdapter with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FragmentStatePagerAdapter with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentStatePagerAdapter#BEHAVIOR_RESUME_ONLY_CURRENT_FRAGMENT>
pub const FragmentStatePagerAdapter_BEHAVIOR_RESUME_ONLY_CURRENT_FRAGMENT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentStatePagerAdapter#BEHAVIOR_SET_USER_VISIBLE_HINT>
pub const FragmentStatePagerAdapter_BEHAVIOR_SET_USER_VISIBLE_HINT : Int32 = 0

///|
let m_fragment_state_pager_adapter__destroy_item_view_group_int_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentStatePagerAdapter", b"destroyItem", b"(Landroid/view/ViewGroup;ILjava/lang/Object;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentStatePagerAdapter#destroyItem(android.view.ViewGroup,%20int,%20java.lang.Object)>
pub fn[T0 : @AndroidView.IsViewGroup, T2 : @JavaLang.IsObject] FragmentStatePagerAdapter::destroy_item_view_group_int_object(
  self : FragmentStatePagerAdapter,
  container : T0,
  position : Int32,
  object : T2,
) -> Unit {
  let args = m_fragment_state_pager_adapter__destroy_item_view_group_int_object.borrow_args(
    3,
  )
  let held0 = container.as_view_group().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, position)
  let held2 = object.as_object().as_jobject()
  args.set_obj(2, held2)
  m_fragment_state_pager_adapter__destroy_item_view_group_int_object.invoke_void(
    self.0,
    args,
  )
  m_fragment_state_pager_adapter__destroy_item_view_group_int_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_fragment_state_pager_adapter__finish_update_view_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentStatePagerAdapter", b"finishUpdate", b"(Landroid/view/ViewGroup;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentStatePagerAdapter#finishUpdate(android.view.ViewGroup)>
pub fn[T : @AndroidView.IsViewGroup] FragmentStatePagerAdapter::finish_update_view_group(
  self : FragmentStatePagerAdapter,
  container : T,
) -> Unit {
  m_fragment_state_pager_adapter__finish_update_view_group.invoke_void_obj(
    self.0,
    container.as_view_group().as_jobject(),
  )
}

///|
let m_fragment_state_pager_adapter__get_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentStatePagerAdapter", b"getItem", b"(I)Landroidx/fragment/app/Fragment;",
  false,
)

///|
/// Return the Fragment associated with a specified position.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentStatePagerAdapter#getItem(int)>
pub fn FragmentStatePagerAdapter::get_item(
  self : FragmentStatePagerAdapter,
  position : Int32,
) -> Fragment {
  let value = m_fragment_state_pager_adapter__get_item.invoke_obj_i32(
    self.0,
    position,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Fragment::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Fragment::from_jobject(obj)
  }
}

///|
let m_fragment_state_pager_adapter__instantiate_item_view_group_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentStatePagerAdapter", b"instantiateItem", b"(Landroid/view/ViewGroup;I)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentStatePagerAdapter#instantiateItem(android.view.ViewGroup,%20int)>
pub fn[T : @AndroidView.IsViewGroup] FragmentStatePagerAdapter::instantiate_item_view_group_int(
  self : FragmentStatePagerAdapter,
  container : T,
  position : Int32,
) -> @JavaLang.Object {
  let args = m_fragment_state_pager_adapter__instantiate_item_view_group_int.borrow_args(
    2,
  )
  let held0 = container.as_view_group().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, position)
  let value = m_fragment_state_pager_adapter__instantiate_item_view_group_int.invoke_obj(
    self.0,
    args,
  )
  m_fragment_state_pager_adapter__instantiate_item_view_group_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.Object::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.Object::from_jobject(obj)
  }
}

///|
let m_fragment_state_pager_adapter__is_view_from_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentStatePagerAdapter", b"isViewFromObject", b"(Landroid/view/View;Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentStatePagerAdapter#isViewFromObject(android.view.View,%20java.lang.Object)>
pub fn[T0 : @AndroidView.IsView, T1 : @JavaLang.IsObject] FragmentStatePagerAdapter::is_view_from_object(
  self : FragmentStatePagerAdapter,
  view : T0,
  object : T1,
) -> Bool {
  let args = m_fragment_state_pager_adapter__is_view_from_object.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = object.as_object().as_jobject()
  args.set_obj(1, held1)
  let value = m_fragment_state_pager_adapter__is_view_from_object.invoke_bool(
    self.0,
    args,
  )
  m_fragment_state_pager_adapter__is_view_from_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_fragment_state_pager_adapter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentStatePagerAdapter", b"<init>", b"(Landroidx/fragment/app/FragmentManager;)V",
  false,
)

///|
/// Constructor for `FragmentStatePagerAdapter` that sets the fragment manager for the adapter.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentStatePagerAdapter#FragmentStatePagerAdapter(androidx.fragment.app.FragmentManager)>
pub fn[T : IsFragmentManager] FragmentStatePagerAdapter::new(
  fm : T,
) -> FragmentStatePagerAdapter {
  let made = m_fragment_state_pager_adapter__new.invoke_new_obj(
    fm.as_fragment_manager().as_jobject(),
  )
  match made {
    Some(obj) => FragmentStatePagerAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FragmentStatePagerAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_fragment_state_pager_adapter__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentStatePagerAdapter", b"<init>", b"(Landroidx/fragment/app/FragmentManager;I)V",
  false,
)

///|
/// Constructor for `FragmentStatePagerAdapter`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentStatePagerAdapter#FragmentStatePagerAdapter(androidx.fragment.app.FragmentManager,%20int)>
pub fn[T : IsFragmentManager] FragmentStatePagerAdapter::new_int(
  fm : T,
  behavior : Int32,
) -> FragmentStatePagerAdapter {
  let args = m_fragment_state_pager_adapter__new_int.borrow_args(2)
  let held0 = fm.as_fragment_manager().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, behavior)
  let made = m_fragment_state_pager_adapter__new_int.invoke_new(args)
  m_fragment_state_pager_adapter__new_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => FragmentStatePagerAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FragmentStatePagerAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_fragment_state_pager_adapter__restore_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentStatePagerAdapter", b"restoreState", b"(Landroid/os/Parcelable;Ljava/lang/ClassLoader;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentStatePagerAdapter#restoreState(android.os.Parcelable,%20java.lang.ClassLoader)>
pub fn[T0 : @AndroidOs.IsParcelable, T1 : @JavaLang.IsClassLoader] FragmentStatePagerAdapter::restore_state(
  self : FragmentStatePagerAdapter,
  state : T0,
  loader : T1,
) -> Unit {
  m_fragment_state_pager_adapter__restore_state.invoke_void_obj_obj(
    self.0,
    state.as_parcelable().as_jobject(),
    loader.as_class_loader().as_jobject(),
  )
}

///|
let m_fragment_state_pager_adapter__save_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentStatePagerAdapter", b"saveState", b"()Landroid/os/Parcelable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentStatePagerAdapter#saveState()>
pub fn FragmentStatePagerAdapter::save_state(
  self : FragmentStatePagerAdapter,
) -> @AndroidOs.Parcelable? {
  let value = m_fragment_state_pager_adapter__save_state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable::from_jobject(obj))
  }
}

///|
let m_fragment_state_pager_adapter__set_primary_item_view_group_int_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentStatePagerAdapter", b"setPrimaryItem", b"(Landroid/view/ViewGroup;ILjava/lang/Object;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentStatePagerAdapter#setPrimaryItem(android.view.ViewGroup,%20int,%20java.lang.Object)>
pub fn[T0 : @AndroidView.IsViewGroup, T2 : @JavaLang.IsObject] FragmentStatePagerAdapter::set_primary_item_view_group_int_object(
  self : FragmentStatePagerAdapter,
  container : T0,
  position : Int32,
  object : T2,
) -> Unit {
  let args = m_fragment_state_pager_adapter__set_primary_item_view_group_int_object.borrow_args(
    3,
  )
  let held0 = container.as_view_group().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, position)
  let held2 = object.as_object().as_jobject()
  args.set_obj(2, held2)
  m_fragment_state_pager_adapter__set_primary_item_view_group_int_object.invoke_void(
    self.0,
    args,
  )
  m_fragment_state_pager_adapter__set_primary_item_view_group_int_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_fragment_state_pager_adapter__start_update_view_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentStatePagerAdapter", b"startUpdate", b"(Landroid/view/ViewGroup;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentStatePagerAdapter#startUpdate(android.view.ViewGroup)>
pub fn[T : @AndroidView.IsViewGroup] FragmentStatePagerAdapter::start_update_view_group(
  self : FragmentStatePagerAdapter,
  container : T,
) -> Unit {
  m_fragment_state_pager_adapter__start_update_view_group.invoke_void_obj(
    self.0,
    container.as_view_group().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] FragmentStatePagerAdapter::cast(
  obj : T,
) -> FragmentStatePagerAdapter? {
  @JniRuntime.cast(obj.as_jobject())
}
