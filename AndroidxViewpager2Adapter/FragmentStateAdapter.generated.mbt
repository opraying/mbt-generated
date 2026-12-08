///|
/// Similar in behavior to `androidx.fragment.app.FragmentStatePagerAdapter` FragmentStatePagerAdapter}
/// signature: Landroidx/recyclerview/widget/RecyclerView$Adapter<Landroidx/viewpager2/adapter/FragmentViewHolder;>;Landroidx/viewpager2/adapter/StatefulAdapter;
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/adapter/FragmentStateAdapter>
/// java: androidx.viewpager2.adapter.FragmentStateAdapter
pub struct FragmentStateAdapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FragmentStateAdapter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FragmentStateAdapter with fn from_jobject(
  obj,
) {
  FragmentStateAdapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for FragmentStateAdapter with fn static_class_name() {
  Some(b"androidx/viewpager2/adapter/FragmentStateAdapter")
}

///|
pub impl Eq for FragmentStateAdapter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FragmentStateAdapter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FragmentStateAdapter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FragmentStateAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FragmentStateAdapter with Eq::{equal, not_equal}

///|
pub extend FragmentStateAdapter with Hash::{hash_combine, hash}

///|
pub extend FragmentStateAdapter with Show::{output, to_string}

///|
pub impl @debug.Debug for FragmentStateAdapter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FragmentStateAdapter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FragmentStateAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsFragmentStateAdapter {
  fn as_fragment_state_adapter(Self) -> FragmentStateAdapter
}

///|
pub impl IsFragmentStateAdapter for FragmentStateAdapter with fn as_fragment_state_adapter(
  self,
) {
  self
}

///|
pub extend FragmentStateAdapter with IsFragmentStateAdapter::{
  as_fragment_state_adapter,
}

///|
pub impl @AndroidxRecyclerviewWidget.IsRecyclerView_Adapter for FragmentStateAdapter with fn as_recycler_view_adapter(
  self,
) {
  @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
}

///|
pub extend FragmentStateAdapter with @AndroidxRecyclerviewWidget.IsRecyclerView_Adapter::{
  as_recycler_view_adapter,
}

///|
pub impl IsStatefulAdapter for FragmentStateAdapter with fn as_stateful_adapter(
  self,
) {
  StatefulAdapter::from_jobject(self.0)
}

///|
pub extend FragmentStateAdapter with IsStatefulAdapter::{as_stateful_adapter}

///|
pub impl @JavaLang.IsObject for FragmentStateAdapter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FragmentStateAdapter with @JavaLang.IsObject::{as_object}

///|
let m_fragment_state_adapter__contains_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/adapter/FragmentStateAdapter", b"containsItem", b"(J)Z",
  false,
)

///|
/// Default implementation works for collections that don't add, move, remove items.
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/adapter/FragmentStateAdapter#containsItem(long)>
pub fn FragmentStateAdapter::contains_item(
  self : FragmentStateAdapter,
  item_id : Int64,
) -> Bool {
  let args = m_fragment_state_adapter__contains_item.borrow_args(1)
  args.set_i64(0, item_id)
  let value = m_fragment_state_adapter__contains_item.invoke_bool(self.0, args)
  m_fragment_state_adapter__contains_item.release_args()
  value
}

///|
let m_fragment_state_adapter__create_fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/adapter/FragmentStateAdapter", b"createFragment", b"(I)Landroidx/fragment/app/Fragment;",
  false,
)

///|
/// Provide a new Fragment associated with the specified position.
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/adapter/FragmentStateAdapter#createFragment(int)>
pub fn FragmentStateAdapter::create_fragment(
  self : FragmentStateAdapter,
  position : Int32,
) -> @AndroidxFragmentApp.Fragment {
  let value = m_fragment_state_adapter__create_fragment.invoke_obj_i32(
    self.0,
    position,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxFragmentApp.Fragment::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxFragmentApp.Fragment::from_jobject(obj)
  }
}

///|
let m_fragment_state_adapter__get_item_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/adapter/FragmentStateAdapter", b"getItemId", b"(I)J", false,
)

///|
/// Default implementation works for collections that don't add, move, remove items.
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/adapter/FragmentStateAdapter#getItemId(int)>
pub fn FragmentStateAdapter::get_item_id(
  self : FragmentStateAdapter,
  position : Int32,
) -> Int64 {
  let value = m_fragment_state_adapter__get_item_id.invoke_i64_i32(
    self.0,
    position,
  )
  value
}

///|
let m_fragment_state_adapter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/adapter/FragmentStateAdapter", b"<init>", b"(Landroidx/fragment/app/Fragment;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/adapter/FragmentStateAdapter#FragmentStateAdapter(androidx.fragment.app.Fragment)>
pub fn[T : @AndroidxFragmentApp.IsFragment] FragmentStateAdapter::new(
  fragment : T,
) -> FragmentStateAdapter {
  let made = m_fragment_state_adapter__new.invoke_new_obj(
    fragment.as_fragment().as_jobject(),
  )
  match made {
    Some(obj) => FragmentStateAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FragmentStateAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_fragment_state_adapter__new_fragment_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/adapter/FragmentStateAdapter", b"<init>", b"(Landroidx/fragment/app/FragmentActivity;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/adapter/FragmentStateAdapter#FragmentStateAdapter(androidx.fragment.app.FragmentActivity)>
pub fn[T : @AndroidxFragmentApp.IsFragmentActivity] FragmentStateAdapter::new_fragment_activity(
  fragment_activity : T,
) -> FragmentStateAdapter {
  let made = m_fragment_state_adapter__new_fragment_activity.invoke_new_obj(
    fragment_activity.as_fragment_activity().as_jobject(),
  )
  match made {
    Some(obj) => FragmentStateAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FragmentStateAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_fragment_state_adapter__new_fragment_manager_lifecycle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/adapter/FragmentStateAdapter", b"<init>", b"(Landroidx/fragment/app/FragmentManager;Landroidx/lifecycle/Lifecycle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/adapter/FragmentStateAdapter#FragmentStateAdapter(androidx.fragment.app.FragmentManager,%20androidx.lifecycle.Lifecycle)>
pub fn[
  T0 : @AndroidxFragmentApp.IsFragmentManager,
  T1 : @AndroidxLifecycle.IsLifecycle,
] FragmentStateAdapter::new_fragment_manager_lifecycle(
  fragment_manager : T0,
  lifecycle : T1,
) -> FragmentStateAdapter {
  let args = m_fragment_state_adapter__new_fragment_manager_lifecycle.borrow_args(
    2,
  )
  let held0 = fragment_manager.as_fragment_manager().as_jobject()
  args.set_obj(0, held0)
  let held1 = lifecycle.as_lifecycle().as_jobject()
  args.set_obj(1, held1)
  let made = m_fragment_state_adapter__new_fragment_manager_lifecycle.invoke_new(
    args,
  )
  m_fragment_state_adapter__new_fragment_manager_lifecycle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => FragmentStateAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FragmentStateAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_fragment_state_adapter__on_attached_to_recycler_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/adapter/FragmentStateAdapter", b"onAttachedToRecyclerView",
  b"(Landroidx/recyclerview/widget/RecyclerView;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/adapter/FragmentStateAdapter#onAttachedToRecyclerView(androidx.recyclerview.widget.RecyclerView)>
pub fn[T : @AndroidxRecyclerviewWidget.IsRecyclerView] FragmentStateAdapter::on_attached_to_recycler_view(
  self : FragmentStateAdapter,
  recycler_view : T,
) -> Unit {
  m_fragment_state_adapter__on_attached_to_recycler_view.invoke_void_obj(
    self.0,
    recycler_view.as_recycler_view().as_jobject(),
  )
}

///|
let m_fragment_state_adapter__on_bind_view_holder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/adapter/FragmentStateAdapter", b"onBindViewHolder", b"(Landroidx/viewpager2/adapter/FragmentViewHolder;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/adapter/FragmentStateAdapter#onBindViewHolder(androidx.viewpager2.adapter.FragmentViewHolder,%20int)>
pub fn[T : IsFragmentViewHolder] FragmentStateAdapter::on_bind_view_holder(
  self : FragmentStateAdapter,
  holder : T,
  position : Int32,
) -> Unit {
  m_fragment_state_adapter__on_bind_view_holder.invoke_void_obj_i32(
    self.0,
    holder.as_fragment_view_holder().as_jobject(),
    position,
  )
}

///|
let m_fragment_state_adapter__on_create_view_holder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/adapter/FragmentStateAdapter", b"onCreateViewHolder", b"(Landroid/view/ViewGroup;I)Landroidx/viewpager2/adapter/FragmentViewHolder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/adapter/FragmentStateAdapter#onCreateViewHolder(android.view.ViewGroup,%20int)>
pub fn[T : @AndroidView.IsViewGroup] FragmentStateAdapter::on_create_view_holder(
  self : FragmentStateAdapter,
  parent : T,
  view_type : Int32,
) -> FragmentViewHolder {
  let args = m_fragment_state_adapter__on_create_view_holder.borrow_args(2)
  let held0 = parent.as_view_group().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, view_type)
  let value = m_fragment_state_adapter__on_create_view_holder.invoke_obj(
    self.0,
    args,
  )
  m_fragment_state_adapter__on_create_view_holder.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      FragmentViewHolder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => FragmentViewHolder::from_jobject(obj)
  }
}

///|
let m_fragment_state_adapter__on_detached_from_recycler_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/adapter/FragmentStateAdapter", b"onDetachedFromRecyclerView",
  b"(Landroidx/recyclerview/widget/RecyclerView;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/adapter/FragmentStateAdapter#onDetachedFromRecyclerView(androidx.recyclerview.widget.RecyclerView)>
pub fn[T : @AndroidxRecyclerviewWidget.IsRecyclerView] FragmentStateAdapter::on_detached_from_recycler_view(
  self : FragmentStateAdapter,
  recycler_view : T,
) -> Unit {
  m_fragment_state_adapter__on_detached_from_recycler_view.invoke_void_obj(
    self.0,
    recycler_view.as_recycler_view().as_jobject(),
  )
}

///|
let m_fragment_state_adapter__on_failed_to_recycle_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/adapter/FragmentStateAdapter", b"onFailedToRecycleView",
  b"(Landroidx/viewpager2/adapter/FragmentViewHolder;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/adapter/FragmentStateAdapter#onFailedToRecycleView(androidx.viewpager2.adapter.FragmentViewHolder)>
pub fn[T : IsFragmentViewHolder] FragmentStateAdapter::on_failed_to_recycle_view(
  self : FragmentStateAdapter,
  holder : T,
) -> Bool {
  let value = m_fragment_state_adapter__on_failed_to_recycle_view.invoke_bool_obj(
    self.0,
    holder.as_fragment_view_holder().as_jobject(),
  )
  value
}

///|
let m_fragment_state_adapter__on_view_attached_to_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/adapter/FragmentStateAdapter", b"onViewAttachedToWindow",
  b"(Landroidx/viewpager2/adapter/FragmentViewHolder;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/adapter/FragmentStateAdapter#onViewAttachedToWindow(androidx.viewpager2.adapter.FragmentViewHolder)>
pub fn[T : IsFragmentViewHolder] FragmentStateAdapter::on_view_attached_to_window(
  self : FragmentStateAdapter,
  holder : T,
) -> Unit {
  m_fragment_state_adapter__on_view_attached_to_window.invoke_void_obj(
    self.0,
    holder.as_fragment_view_holder().as_jobject(),
  )
}

///|
let m_fragment_state_adapter__on_view_recycled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/adapter/FragmentStateAdapter", b"onViewRecycled", b"(Landroidx/viewpager2/adapter/FragmentViewHolder;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/adapter/FragmentStateAdapter#onViewRecycled(androidx.viewpager2.adapter.FragmentViewHolder)>
pub fn[T : IsFragmentViewHolder] FragmentStateAdapter::on_view_recycled(
  self : FragmentStateAdapter,
  holder : T,
) -> Unit {
  m_fragment_state_adapter__on_view_recycled.invoke_void_obj(
    self.0,
    holder.as_fragment_view_holder().as_jobject(),
  )
}

///|
let m_fragment_state_adapter__register_fragment_transaction_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/adapter/FragmentStateAdapter", b"registerFragmentTransactionCallback",
  b"(Landroidx/viewpager2/adapter/FragmentStateAdapter$FragmentTransactionCallback;)V",
  false,
)

///|
/// Registers a `FragmentTransactionCallback` to listen to fragment lifecycle changes that happen inside the adapter.
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/adapter/FragmentStateAdapter#registerFragmentTransactionCallback(androidx.viewpager2.adapter.FragmentStateAdapter.FragmentTransactionCallback)>
pub fn[T : IsFragmentStateAdapter_FragmentTransactionCallback] FragmentStateAdapter::register_fragment_transaction_callback(
  self : FragmentStateAdapter,
  callback : T,
) -> Unit {
  m_fragment_state_adapter__register_fragment_transaction_callback.invoke_void_obj(
    self.0,
    callback
    .as_fragment_state_adapter_fragment_transaction_callback()
    .as_jobject(),
  )
}

///|
let m_fragment_state_adapter__restore_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/adapter/FragmentStateAdapter", b"restoreState", b"(Landroid/os/Parcelable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/adapter/FragmentStateAdapter#restoreState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] FragmentStateAdapter::restore_state(
  self : FragmentStateAdapter,
  saved_state : T,
) -> Unit {
  m_fragment_state_adapter__restore_state.invoke_void_obj(
    self.0,
    saved_state.as_parcelable().as_jobject(),
  )
}

///|
let m_fragment_state_adapter__save_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/adapter/FragmentStateAdapter", b"saveState", b"()Landroid/os/Parcelable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/adapter/FragmentStateAdapter#saveState()>
pub fn FragmentStateAdapter::save_state(
  self : FragmentStateAdapter,
) -> @AndroidOs.Parcelable {
  let value = m_fragment_state_adapter__save_state.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable::from_jobject(obj)
  }
}

///|
let m_fragment_state_adapter__set_has_stable_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/adapter/FragmentStateAdapter", b"setHasStableIds", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/adapter/FragmentStateAdapter#setHasStableIds(boolean)>
pub fn FragmentStateAdapter::set_has_stable_ids(
  self : FragmentStateAdapter,
  has_stable_ids : Bool,
) -> Unit {
  m_fragment_state_adapter__set_has_stable_ids.invoke_void_bool(
    self.0,
    has_stable_ids,
  )
}

///|
let m_fragment_state_adapter__unregister_fragment_transaction_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/adapter/FragmentStateAdapter", b"unregisterFragmentTransactionCallback",
  b"(Landroidx/viewpager2/adapter/FragmentStateAdapter$FragmentTransactionCallback;)V",
  false,
)

///|
/// Unregisters a `FragmentTransactionCallback`.
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/adapter/FragmentStateAdapter#unregisterFragmentTransactionCallback(androidx.viewpager2.adapter.FragmentStateAdapter.FragmentTransactionCallback)>
pub fn[T : IsFragmentStateAdapter_FragmentTransactionCallback] FragmentStateAdapter::unregister_fragment_transaction_callback(
  self : FragmentStateAdapter,
  callback : T,
) -> Unit {
  m_fragment_state_adapter__unregister_fragment_transaction_callback.invoke_void_obj(
    self.0,
    callback
    .as_fragment_state_adapter_fragment_transaction_callback()
    .as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] FragmentStateAdapter::cast(
  obj : T,
) -> FragmentStateAdapter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Called by RecyclerView to display the data at the specified position.
/// signature: (TVH;ILjava/util/List<Ljava/lang/Object;>;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#onBindViewHolder(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20int,%20java.util.List)>
pub fn[T0 : IsFragmentViewHolder, T2 : @JavaUtil.IsList] FragmentStateAdapter::on_bind_view_holder_list(
  self : FragmentStateAdapter,
  holder : T0,
  position : Int32,
  payloads : T2,
) -> Unit {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    FragmentViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.on_bind_view_holder_list(
    holder.as_fragment_view_holder(),
    position,
    payloads,
  )
}

///|
/// Returns the position of the given `ViewHolder` in the given `Adapter`.
/// signature: (Landroidx/recyclerview/widget/RecyclerView$Adapter<+Landroidx/recyclerview/widget/RecyclerView$ViewHolder;>;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)I
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#findRelativeAdapterPositionIn(androidx.recyclerview.widget.RecyclerView.Adapter,%20androidx.recyclerview.widget.RecyclerView.ViewHolder,%20int)>
pub fn[
  T0 : @AndroidxRecyclerviewWidget.IsRecyclerView_Adapter,
  T1 : @AndroidxRecyclerviewWidget.IsRecyclerView_ViewHolder,
] FragmentStateAdapter::find_relative_adapter_position_in(
  self : FragmentStateAdapter,
  adapter : T0,
  view_holder : T1,
  local_position : Int32,
) -> Int32 {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    FragmentViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.find_relative_adapter_position_in(adapter, view_holder, local_position)
}

///|
/// This method calls `#onCreateViewHolder(ViewGroup, int)` to create a new `ViewHolder` and initializes some private fields to be used by RecyclerView.
/// signature: (Landroid/view/ViewGroup;I)TVH;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#createViewHolder(android.view.ViewGroup,%20int)>
pub fn[T : @AndroidView.IsViewGroup] FragmentStateAdapter::create_view_holder(
  self : FragmentStateAdapter,
  parent : T,
  view_type : Int32,
) -> FragmentViewHolder {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    FragmentViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.create_view_holder(parent, view_type)
}

///|
/// This method internally calls `#onBindViewHolder(ViewHolder, int)` to update the `ViewHolder` contents with the item at the given position and also sets up some private fields to be
/// signature: (TVH;I)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#bindViewHolder(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20int)>
pub fn[T : IsFragmentViewHolder] FragmentStateAdapter::bind_view_holder(
  self : FragmentStateAdapter,
  holder : T,
  position : Int32,
) -> Unit {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    FragmentViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.bind_view_holder(holder.as_fragment_view_holder(), position)
}

///|
/// Return the view type of the item at position for the purposes of view recycling.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#getItemViewType(int)>
pub fn FragmentStateAdapter::get_item_view_type(
  self : FragmentStateAdapter,
  position : Int32,
) -> Int32 {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    FragmentViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.get_item_view_type(position)
}

///|
/// Returns the total number of items in the data set held by the adapter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#getItemCount()>
pub fn FragmentStateAdapter::item_count(self : FragmentStateAdapter) -> Int32 {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    FragmentViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.item_count()
}

///|
/// Returns true if this adapter publishes a unique long value that can act as a key for the item at a given position in the data set.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#hasStableIds()>
pub fn FragmentStateAdapter::has_stable_ids(
  self : FragmentStateAdapter,
) -> Bool {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    FragmentViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.has_stable_ids()
}

///|
/// Called when a view created by this adapter has been detached from its window.
/// signature: (TVH;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#onViewDetachedFromWindow(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsFragmentViewHolder] FragmentStateAdapter::on_view_detached_from_window(
  self : FragmentStateAdapter,
  holder : T,
) -> Unit {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    FragmentViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.on_view_detached_from_window(holder.as_fragment_view_holder())
}

///|
/// Returns true if one or more observers are attached to this adapter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#hasObservers()>
pub fn FragmentStateAdapter::has_observers(self : FragmentStateAdapter) -> Bool {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    FragmentViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.has_observers()
}

///|
/// Register a new observer to listen for data changes.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#registerAdapterDataObserver(androidx.recyclerview.widget.RecyclerView.AdapterDataObserver)>
pub fn[T : @AndroidxRecyclerviewWidget.IsRecyclerView_AdapterDataObserver] FragmentStateAdapter::register_adapter_data_observer(
  self : FragmentStateAdapter,
  observer : T,
) -> Unit {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    FragmentViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.register_adapter_data_observer(observer)
}

///|
/// Unregister an observer currently listening for data changes.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#unregisterAdapterDataObserver(androidx.recyclerview.widget.RecyclerView.AdapterDataObserver)>
pub fn[T : @AndroidxRecyclerviewWidget.IsRecyclerView_AdapterDataObserver] FragmentStateAdapter::unregister_adapter_data_observer(
  self : FragmentStateAdapter,
  observer : T,
) -> Unit {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    FragmentViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.unregister_adapter_data_observer(observer)
}

///|
/// Notify any registered observers that the data set has changed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyDataSetChanged()>
pub fn FragmentStateAdapter::notify_data_set_changed(
  self : FragmentStateAdapter,
) -> Unit {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    FragmentViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.notify_data_set_changed()
}

///|
/// Notify any registered observers that the item at position has changed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemChanged(int)>
pub fn FragmentStateAdapter::notify_item_changed(
  self : FragmentStateAdapter,
  position : Int32,
) -> Unit {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    FragmentViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.notify_item_changed(position)
}

///|
/// Notify any registered observers that the item at position has changed with an optional payload object.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemChanged(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] FragmentStateAdapter::notify_item_changed_object(
  self : FragmentStateAdapter,
  position : Int32,
  payload : T?,
) -> Unit {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    FragmentViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.notify_item_changed_object(position, payload)
}

///|
/// Notify any registered observers that the itemCount items starting at position positionStart have changed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemRangeChanged(int,%20int)>
pub fn FragmentStateAdapter::notify_item_range_changed(
  self : FragmentStateAdapter,
  position_start : Int32,
  item_count : Int32,
) -> Unit {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    FragmentViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.notify_item_range_changed(position_start, item_count)
}

///|
/// Notify any registered observers that the itemCount items starting at position positionStart have changed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemRangeChanged(int,%20int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] FragmentStateAdapter::notify_item_range_changed_object(
  self : FragmentStateAdapter,
  position_start : Int32,
  item_count : Int32,
  payload : T?,
) -> Unit {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    FragmentViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.notify_item_range_changed_object(position_start, item_count, payload)
}

///|
/// Notify any registered observers that the item reflected at position has been newly inserted.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemInserted(int)>
pub fn FragmentStateAdapter::notify_item_inserted(
  self : FragmentStateAdapter,
  position : Int32,
) -> Unit {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    FragmentViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.notify_item_inserted(position)
}

///|
/// Notify any registered observers that the item reflected at fromPosition has been moved to toPosition.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemMoved(int,%20int)>
pub fn FragmentStateAdapter::notify_item_moved(
  self : FragmentStateAdapter,
  from_position : Int32,
  to_position : Int32,
) -> Unit {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    FragmentViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.notify_item_moved(from_position, to_position)
}

///|
/// Notify any registered observers that the currently reflected itemCount items starting at positionStart have been newly inserted.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemRangeInserted(int,%20int)>
pub fn FragmentStateAdapter::notify_item_range_inserted(
  self : FragmentStateAdapter,
  position_start : Int32,
  item_count : Int32,
) -> Unit {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    FragmentViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.notify_item_range_inserted(position_start, item_count)
}

///|
/// Notify any registered observers that the item previously located at position has been removed from the data set.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemRemoved(int)>
pub fn FragmentStateAdapter::notify_item_removed(
  self : FragmentStateAdapter,
  position : Int32,
) -> Unit {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    FragmentViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.notify_item_removed(position)
}

///|
/// Notify any registered observers that the itemCount items previously located at positionStart have been removed from the data set.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemRangeRemoved(int,%20int)>
pub fn FragmentStateAdapter::notify_item_range_removed(
  self : FragmentStateAdapter,
  position_start : Int32,
  item_count : Int32,
) -> Unit {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    FragmentViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.notify_item_range_removed(position_start, item_count)
}

///|
/// Sets the state restoration strategy for the Adapter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#setStateRestorationPolicy(androidx.recyclerview.widget.RecyclerView.Adapter.StateRestorationPolicy)>
pub fn[
  T : @AndroidxRecyclerviewWidget.IsRecyclerView_Adapter_StateRestorationPolicy,
] FragmentStateAdapter::set_state_restoration_policy(
  self : FragmentStateAdapter,
  strategy : T,
) -> Unit {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    FragmentViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.set_state_restoration_policy(strategy)
}

///|
/// Returns when this Adapter wants to restore the state.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#getStateRestorationPolicy()>
pub fn FragmentStateAdapter::state_restoration_policy(
  self : FragmentStateAdapter,
) -> @AndroidxRecyclerviewWidget.RecyclerView_Adapter_StateRestorationPolicy {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    FragmentViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.state_restoration_policy()
}
