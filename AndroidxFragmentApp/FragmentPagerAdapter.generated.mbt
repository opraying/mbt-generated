///|
/// Implementation of `PagerAdapter` that represents each page as a `Fragment` that is persistently kept in the fragment manager as long as the user can return to the page.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentPagerAdapter>
/// java: androidx.fragment.app.FragmentPagerAdapter
pub struct FragmentPagerAdapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FragmentPagerAdapter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FragmentPagerAdapter with fn from_jobject(
  obj,
) {
  FragmentPagerAdapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for FragmentPagerAdapter with fn static_class_name() {
  Some(b"androidx/fragment/app/FragmentPagerAdapter")
}

///|
pub impl Eq for FragmentPagerAdapter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FragmentPagerAdapter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FragmentPagerAdapter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FragmentPagerAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FragmentPagerAdapter with Eq::{equal, not_equal}

///|
pub extend FragmentPagerAdapter with Hash::{hash_combine, hash}

///|
pub extend FragmentPagerAdapter with Show::{output, to_string}

///|
pub impl @debug.Debug for FragmentPagerAdapter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FragmentPagerAdapter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FragmentPagerAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsFragmentPagerAdapter {
  fn as_fragment_pager_adapter(Self) -> FragmentPagerAdapter
}

///|
pub impl IsFragmentPagerAdapter for FragmentPagerAdapter with fn as_fragment_pager_adapter(
  self,
) {
  self
}

///|
pub extend FragmentPagerAdapter with IsFragmentPagerAdapter::{
  as_fragment_pager_adapter,
}

///|
pub impl @AndroidxViewpagerWidget.IsPagerAdapter for FragmentPagerAdapter with fn as_pager_adapter(
  self,
) {
  @AndroidxViewpagerWidget.PagerAdapter::from_jobject(self.0)
}

///|
pub extend FragmentPagerAdapter with @AndroidxViewpagerWidget.IsPagerAdapter::{
  as_pager_adapter,
}

///|
pub impl @JavaLang.IsObject for FragmentPagerAdapter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FragmentPagerAdapter with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentPagerAdapter#BEHAVIOR_RESUME_ONLY_CURRENT_FRAGMENT>
pub const FragmentPagerAdapter_BEHAVIOR_RESUME_ONLY_CURRENT_FRAGMENT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentPagerAdapter#BEHAVIOR_SET_USER_VISIBLE_HINT>
pub const FragmentPagerAdapter_BEHAVIOR_SET_USER_VISIBLE_HINT : Int32 = 0

///|
let m_fragment_pager_adapter__destroy_item_view_group_int_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentPagerAdapter", b"destroyItem", b"(Landroid/view/ViewGroup;ILjava/lang/Object;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentPagerAdapter#destroyItem(android.view.ViewGroup,%20int,%20java.lang.Object)>
pub fn[T0 : @AndroidView.IsViewGroup, T2 : @JavaLang.IsObject] FragmentPagerAdapter::destroy_item_view_group_int_object(
  self : FragmentPagerAdapter,
  container : T0,
  position : Int32,
  object : T2,
) -> Unit {
  let args = m_fragment_pager_adapter__destroy_item_view_group_int_object.borrow_args(
    3,
  )
  let held0 = container.as_view_group().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, position)
  let held2 = object.as_object().as_jobject()
  args.set_obj(2, held2)
  m_fragment_pager_adapter__destroy_item_view_group_int_object.invoke_void(
    self.0,
    args,
  )
  m_fragment_pager_adapter__destroy_item_view_group_int_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_fragment_pager_adapter__finish_update_view_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentPagerAdapter", b"finishUpdate", b"(Landroid/view/ViewGroup;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentPagerAdapter#finishUpdate(android.view.ViewGroup)>
pub fn[T : @AndroidView.IsViewGroup] FragmentPagerAdapter::finish_update_view_group(
  self : FragmentPagerAdapter,
  container : T,
) -> Unit {
  m_fragment_pager_adapter__finish_update_view_group.invoke_void_obj(
    self.0,
    container.as_view_group().as_jobject(),
  )
}

///|
let m_fragment_pager_adapter__get_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentPagerAdapter", b"getItem", b"(I)Landroidx/fragment/app/Fragment;",
  false,
)

///|
/// Return the Fragment associated with a specified position.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentPagerAdapter#getItem(int)>
pub fn FragmentPagerAdapter::get_item(
  self : FragmentPagerAdapter,
  position : Int32,
) -> Fragment {
  let value = m_fragment_pager_adapter__get_item.invoke_obj_i32(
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
let m_fragment_pager_adapter__get_item_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentPagerAdapter", b"getItemId", b"(I)J", false,
)

///|
/// Return a unique identifier for the item at the given position.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentPagerAdapter#getItemId(int)>
pub fn FragmentPagerAdapter::get_item_id(
  self : FragmentPagerAdapter,
  position : Int32,
) -> Int64 {
  let value = m_fragment_pager_adapter__get_item_id.invoke_i64_i32(
    self.0,
    position,
  )
  value
}

///|
let m_fragment_pager_adapter__instantiate_item_view_group_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentPagerAdapter", b"instantiateItem", b"(Landroid/view/ViewGroup;I)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentPagerAdapter#instantiateItem(android.view.ViewGroup,%20int)>
pub fn[T : @AndroidView.IsViewGroup] FragmentPagerAdapter::instantiate_item_view_group_int(
  self : FragmentPagerAdapter,
  container : T,
  position : Int32,
) -> @JavaLang.Object {
  let args = m_fragment_pager_adapter__instantiate_item_view_group_int.borrow_args(
    2,
  )
  let held0 = container.as_view_group().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, position)
  let value = m_fragment_pager_adapter__instantiate_item_view_group_int.invoke_obj(
    self.0,
    args,
  )
  m_fragment_pager_adapter__instantiate_item_view_group_int.release_args()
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
let m_fragment_pager_adapter__is_view_from_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentPagerAdapter", b"isViewFromObject", b"(Landroid/view/View;Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentPagerAdapter#isViewFromObject(android.view.View,%20java.lang.Object)>
pub fn[T0 : @AndroidView.IsView, T1 : @JavaLang.IsObject] FragmentPagerAdapter::is_view_from_object(
  self : FragmentPagerAdapter,
  view : T0,
  object : T1,
) -> Bool {
  let args = m_fragment_pager_adapter__is_view_from_object.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = object.as_object().as_jobject()
  args.set_obj(1, held1)
  let value = m_fragment_pager_adapter__is_view_from_object.invoke_bool(
    self.0,
    args,
  )
  m_fragment_pager_adapter__is_view_from_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_fragment_pager_adapter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentPagerAdapter", b"<init>", b"(Landroidx/fragment/app/FragmentManager;)V",
  false,
)

///|
/// Constructor for `FragmentPagerAdapter` that sets the fragment manager for the adapter.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentPagerAdapter#FragmentPagerAdapter(androidx.fragment.app.FragmentManager)>
pub fn[T : IsFragmentManager] FragmentPagerAdapter::new(
  fm : T,
) -> FragmentPagerAdapter {
  let made = m_fragment_pager_adapter__new.invoke_new_obj(
    fm.as_fragment_manager().as_jobject(),
  )
  match made {
    Some(obj) => FragmentPagerAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FragmentPagerAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_fragment_pager_adapter__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentPagerAdapter", b"<init>", b"(Landroidx/fragment/app/FragmentManager;I)V",
  false,
)

///|
/// Constructor for `FragmentPagerAdapter`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentPagerAdapter#FragmentPagerAdapter(androidx.fragment.app.FragmentManager,%20int)>
pub fn[T : IsFragmentManager] FragmentPagerAdapter::new_int(
  fm : T,
  behavior : Int32,
) -> FragmentPagerAdapter {
  let args = m_fragment_pager_adapter__new_int.borrow_args(2)
  let held0 = fm.as_fragment_manager().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, behavior)
  let made = m_fragment_pager_adapter__new_int.invoke_new(args)
  m_fragment_pager_adapter__new_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => FragmentPagerAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FragmentPagerAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_fragment_pager_adapter__restore_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentPagerAdapter", b"restoreState", b"(Landroid/os/Parcelable;Ljava/lang/ClassLoader;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentPagerAdapter#restoreState(android.os.Parcelable,%20java.lang.ClassLoader)>
pub fn[T0 : @AndroidOs.IsParcelable, T1 : @JavaLang.IsClassLoader] FragmentPagerAdapter::restore_state(
  self : FragmentPagerAdapter,
  state : T0,
  loader : T1,
) -> Unit {
  m_fragment_pager_adapter__restore_state.invoke_void_obj_obj(
    self.0,
    state.as_parcelable().as_jobject(),
    loader.as_class_loader().as_jobject(),
  )
}

///|
let m_fragment_pager_adapter__save_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentPagerAdapter", b"saveState", b"()Landroid/os/Parcelable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentPagerAdapter#saveState()>
pub fn FragmentPagerAdapter::save_state(
  self : FragmentPagerAdapter,
) -> @AndroidOs.Parcelable? {
  let value = m_fragment_pager_adapter__save_state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable::from_jobject(obj))
  }
}

///|
let m_fragment_pager_adapter__set_primary_item_view_group_int_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentPagerAdapter", b"setPrimaryItem", b"(Landroid/view/ViewGroup;ILjava/lang/Object;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentPagerAdapter#setPrimaryItem(android.view.ViewGroup,%20int,%20java.lang.Object)>
pub fn[T0 : @AndroidView.IsViewGroup, T2 : @JavaLang.IsObject] FragmentPagerAdapter::set_primary_item_view_group_int_object(
  self : FragmentPagerAdapter,
  container : T0,
  position : Int32,
  object : T2,
) -> Unit {
  let args = m_fragment_pager_adapter__set_primary_item_view_group_int_object.borrow_args(
    3,
  )
  let held0 = container.as_view_group().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, position)
  let held2 = object.as_object().as_jobject()
  args.set_obj(2, held2)
  m_fragment_pager_adapter__set_primary_item_view_group_int_object.invoke_void(
    self.0,
    args,
  )
  m_fragment_pager_adapter__set_primary_item_view_group_int_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_fragment_pager_adapter__start_update_view_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentPagerAdapter", b"startUpdate", b"(Landroid/view/ViewGroup;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentPagerAdapter#startUpdate(android.view.ViewGroup)>
pub fn[T : @AndroidView.IsViewGroup] FragmentPagerAdapter::start_update_view_group(
  self : FragmentPagerAdapter,
  container : T,
) -> Unit {
  m_fragment_pager_adapter__start_update_view_group.invoke_void_obj(
    self.0,
    container.as_view_group().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] FragmentPagerAdapter::cast(
  obj : T,
) -> FragmentPagerAdapter? {
  @JniRuntime.cast(obj.as_jobject())
}
