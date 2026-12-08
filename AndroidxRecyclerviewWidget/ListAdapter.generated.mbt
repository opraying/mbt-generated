///|
/// `RecyclerView.Adapter RecyclerView.Adapter` base class for presenting List data in a `RecyclerView`, including computing diffs between Lists on a background thread.
/// signature: <T:Ljava/lang/Object;VH:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;>Landroidx/recyclerview/widget/RecyclerView$Adapter<TVH;>;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ListAdapter>
/// java: androidx.recyclerview.widget.ListAdapter
pub struct ListAdapter[T, VH](@JniRuntime.JObject)

///|
pub impl[T, VH] @JniRuntime.JavaObject for ListAdapter[T, VH] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T, VH] @JniRuntime.JavaObject for ListAdapter[T, VH] with fn from_jobject(
  obj,
) {
  ListAdapter(obj)
}

///|
pub impl[T, VH] @JniRuntime.JavaObject for ListAdapter[T, VH] with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/ListAdapter")
}

///|
pub impl[T, VH] Eq for ListAdapter[T, VH] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T, VH] Hash for ListAdapter[T, VH] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T, VH] Show for ListAdapter[T, VH] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ListAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ListAdapter with Eq::{equal, not_equal}

///|
pub extend ListAdapter with Hash::{hash_combine, hash}

///|
pub extend ListAdapter with Show::{output, to_string}

///|
pub impl[T, VH] @debug.Debug for ListAdapter[T, VH] with fn to_repr(self) {
  @debug.Repr::opaque_("ListAdapter", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ListAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsListAdapter {
  fn as_list_adapter(Self) -> ListAdapter[
    @JniRuntime.JObject,
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T, VH] IsListAdapter for ListAdapter[T, VH] with fn as_list_adapter(
  self,
) {
  ListAdapter::from_jobject(self.0)
}

///|
pub extend ListAdapter with IsListAdapter::{as_list_adapter}

///|
pub impl[T, VH] IsRecyclerView_Adapter for ListAdapter[T, VH] with fn as_recycler_view_adapter(
  self,
) {
  RecyclerView_Adapter::from_jobject(self.0)
}

///|
pub extend ListAdapter with IsRecyclerView_Adapter::{as_recycler_view_adapter}

///|
pub impl[T, VH] @JavaLang.IsObject for ListAdapter[T, VH] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ListAdapter with @JavaLang.IsObject::{as_object}

///|
let m_list_adapter__current_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ListAdapter", b"getCurrentList", b"()Ljava/util/List;",
  false,
)

///|
/// Get the current List - any diffing to present this list has already been computed and dispatched via the ListUpdateCallback.
/// signature: ()Ljava/util/List<TT;>;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ListAdapter#getCurrentList()>
pub fn[T, VH] ListAdapter::current_list(
  self : ListAdapter[T, VH],
) -> @JavaUtil.List[T] {
  let value = m_list_adapter__current_list.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_list_adapter__get_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ListAdapter", b"getItem", b"(I)Ljava/lang/Object;",
  false,
)

///|
/// signature: (I)TT;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ListAdapter#getItem(int)>
pub fn[T : @JniRuntime.JavaObject, VH] ListAdapter::get_item(
  self : ListAdapter[T, VH],
  position : Int32,
) -> T? {
  let value = m_list_adapter__get_item.invoke_obj_i32(self.0, position)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_list_adapter__item_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ListAdapter", b"getItemCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ListAdapter#getItemCount()>
pub fn[T, VH] ListAdapter::item_count(self : ListAdapter[T, VH]) -> Int32 {
  let value = m_list_adapter__item_count.invoke_i32_0(self.0)
  value
}

///|
let m_list_adapter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ListAdapter", b"<init>", b"(Landroidx/recyclerview/widget/AsyncDifferConfig;)V",
  false,
)

///|
/// signature: (Landroidx/recyclerview/widget/AsyncDifferConfig<TT;>;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ListAdapter#ListAdapter(androidx.recyclerview.widget.AsyncDifferConfig)>
pub fn[T, VH, W : IsAsyncDifferConfig] ListAdapter::new(
  config : W,
) -> ListAdapter[T, VH] {
  let made = m_list_adapter__new.invoke_new_obj(
    config.as_async_differ_config().as_jobject(),
  )
  match made {
    Some(obj) => ListAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ListAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_list_adapter__new_item_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ListAdapter", b"<init>", b"(Landroidx/recyclerview/widget/DiffUtil$ItemCallback;)V",
  false,
)

///|
/// signature: (Landroidx/recyclerview/widget/DiffUtil$ItemCallback<TT;>;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ListAdapter#ListAdapter(androidx.recyclerview.widget.DiffUtil.ItemCallback)>
pub fn[T, VH, W : IsDiffUtil_ItemCallback] ListAdapter::new_item_callback(
  diff_callback : W,
) -> ListAdapter[T, VH] {
  let made = m_list_adapter__new_item_callback.invoke_new_obj(
    diff_callback.as_diff_util_item_callback().as_jobject(),
  )
  match made {
    Some(obj) => ListAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ListAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_list_adapter__on_current_list_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ListAdapter", b"onCurrentListChanged", b"(Ljava/util/List;Ljava/util/List;)V",
  false,
)

///|
/// Called when the current List is updated.
/// signature: (Ljava/util/List<TT;>;Ljava/util/List<TT;>;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ListAdapter#onCurrentListChanged(java.util.List,%20java.util.List)>
pub fn[T, VH, T0 : @JavaUtil.IsList, T1 : @JavaUtil.IsList] ListAdapter::on_current_list_changed(
  self : ListAdapter[T, VH],
  previous_list : T0,
  current_list : T1,
) -> Unit {
  m_list_adapter__on_current_list_changed.invoke_void_obj_obj(
    self.0,
    previous_list.as_list().as_jobject(),
    current_list.as_list().as_jobject(),
  )
}

///|
let m_list_adapter__submit_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ListAdapter", b"submitList", b"(Ljava/util/List;)V",
  false,
)

///|
/// Submits a new list to be diffed, and displayed.
/// signature: (Ljava/util/List<TT;>;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ListAdapter#submitList(java.util.List)>
pub fn[T, VH, W : @JavaUtil.IsList] ListAdapter::submit_list(
  self : ListAdapter[T, VH],
  list : W?,
) -> Unit {
  let held0 = match list {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list().as_jobject()
  }
  m_list_adapter__submit_list.invoke_void_obj(self.0, held0)
}

///|
let m_list_adapter__submit_list_runnable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ListAdapter", b"submitList", b"(Ljava/util/List;Ljava/lang/Runnable;)V",
  false,
)

///|
/// Set the new list to be displayed.
/// signature: (Ljava/util/List<TT;>;Ljava/lang/Runnable;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ListAdapter#submitList(java.util.List,%20java.lang.Runnable)>
pub fn[T, VH, T0 : @JavaUtil.IsList, T1 : @JavaLang.IsRunnable] ListAdapter::submit_list_runnable(
  self : ListAdapter[T, VH],
  list : T0?,
  commit_callback : T1?,
) -> Unit {
  let held0 = match list {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list().as_jobject()
  }
  let held1 = match commit_callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_runnable().as_jobject()
  }
  m_list_adapter__submit_list_runnable.invoke_void_obj_obj(self.0, held0, held1)
}

///|
pub fn[W : @JniRuntime.JavaObject, T, VH] ListAdapter::cast(
  obj : W,
) -> ListAdapter[T, VH]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Called when RecyclerView needs a new `ViewHolder` of the given type to represent an item.
/// signature: (Landroid/view/ViewGroup;I)TVH;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#onCreateViewHolder(android.view.ViewGroup,%20int)>
pub fn[T, VH : @JniRuntime.JavaObject, W : @AndroidView.IsViewGroup] ListAdapter::on_create_view_holder(
  self : ListAdapter[T, VH],
  parent : W,
  view_type : Int32,
) -> VH {
  let super_ : RecyclerView_Adapter[VH] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.on_create_view_holder(parent, view_type)
}

///|
/// Called by RecyclerView to display the data at the specified position.
/// signature: (TVH;I)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#onBindViewHolder(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20int)>
pub fn[T, VH : @JniRuntime.JavaObject] ListAdapter::on_bind_view_holder(
  self : ListAdapter[T, VH],
  holder : VH,
  position : Int32,
) -> Unit {
  let super_ : RecyclerView_Adapter[VH] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.on_bind_view_holder(holder, position)
}

///|
/// Called by RecyclerView to display the data at the specified position.
/// signature: (TVH;ILjava/util/List<Ljava/lang/Object;>;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#onBindViewHolder(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20int,%20java.util.List)>
pub fn[T, VH : @JniRuntime.JavaObject, W : @JavaUtil.IsList] ListAdapter::on_bind_view_holder_list(
  self : ListAdapter[T, VH],
  holder : VH,
  position : Int32,
  payloads : W,
) -> Unit {
  let super_ : RecyclerView_Adapter[VH] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.on_bind_view_holder_list(holder, position, payloads)
}

///|
/// Returns the position of the given `ViewHolder` in the given `Adapter`.
/// signature: (Landroidx/recyclerview/widget/RecyclerView$Adapter<+Landroidx/recyclerview/widget/RecyclerView$ViewHolder;>;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)I
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#findRelativeAdapterPositionIn(androidx.recyclerview.widget.RecyclerView.Adapter,%20androidx.recyclerview.widget.RecyclerView.ViewHolder,%20int)>
pub fn[T, VH, T0 : IsRecyclerView_Adapter, T1 : IsRecyclerView_ViewHolder] ListAdapter::find_relative_adapter_position_in(
  self : ListAdapter[T, VH],
  adapter : T0,
  view_holder : T1,
  local_position : Int32,
) -> Int32 {
  let super_ : RecyclerView_Adapter[VH] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.find_relative_adapter_position_in(adapter, view_holder, local_position)
}

///|
/// This method calls `#onCreateViewHolder(ViewGroup, int)` to create a new `ViewHolder` and initializes some private fields to be used by RecyclerView.
/// signature: (Landroid/view/ViewGroup;I)TVH;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#createViewHolder(android.view.ViewGroup,%20int)>
pub fn[T, VH : @JniRuntime.JavaObject, W : @AndroidView.IsViewGroup] ListAdapter::create_view_holder(
  self : ListAdapter[T, VH],
  parent : W,
  view_type : Int32,
) -> VH {
  let super_ : RecyclerView_Adapter[VH] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.create_view_holder(parent, view_type)
}

///|
/// This method internally calls `#onBindViewHolder(ViewHolder, int)` to update the `ViewHolder` contents with the item at the given position and also sets up some private fields to be
/// signature: (TVH;I)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#bindViewHolder(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20int)>
pub fn[T, VH : @JniRuntime.JavaObject] ListAdapter::bind_view_holder(
  self : ListAdapter[T, VH],
  holder : VH,
  position : Int32,
) -> Unit {
  let super_ : RecyclerView_Adapter[VH] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.bind_view_holder(holder, position)
}

///|
/// Return the view type of the item at position for the purposes of view recycling.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#getItemViewType(int)>
pub fn[T, VH] ListAdapter::get_item_view_type(
  self : ListAdapter[T, VH],
  position : Int32,
) -> Int32 {
  let super_ : RecyclerView_Adapter[VH] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.get_item_view_type(position)
}

///|
/// Indicates whether each item in the data set can be represented with a unique identifier of type `java.lang.Long`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#setHasStableIds(boolean)>
pub fn[T, VH] ListAdapter::set_has_stable_ids(
  self : ListAdapter[T, VH],
  has_stable_ids : Bool,
) -> Unit {
  let super_ : RecyclerView_Adapter[VH] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.set_has_stable_ids(has_stable_ids)
}

///|
/// Return the stable ID for the item at position.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#getItemId(int)>
pub fn[T, VH] ListAdapter::get_item_id(
  self : ListAdapter[T, VH],
  position : Int32,
) -> Int64 {
  let super_ : RecyclerView_Adapter[VH] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.get_item_id(position)
}

///|
/// Returns true if this adapter publishes a unique long value that can act as a key for the item at a given position in the data set.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#hasStableIds()>
pub fn[T, VH] ListAdapter::has_stable_ids(self : ListAdapter[T, VH]) -> Bool {
  let super_ : RecyclerView_Adapter[VH] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.has_stable_ids()
}

///|
/// Called when a view created by this adapter has been recycled.
/// signature: (TVH;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#onViewRecycled(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T, VH : @JniRuntime.JavaObject] ListAdapter::on_view_recycled(
  self : ListAdapter[T, VH],
  holder : VH,
) -> Unit {
  let super_ : RecyclerView_Adapter[VH] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.on_view_recycled(holder)
}

///|
/// Called by the RecyclerView if a ViewHolder created by this Adapter cannot be recycled due to its transient state.
/// signature: (TVH;)Z
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#onFailedToRecycleView(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T, VH : @JniRuntime.JavaObject] ListAdapter::on_failed_to_recycle_view(
  self : ListAdapter[T, VH],
  holder : VH,
) -> Bool {
  let super_ : RecyclerView_Adapter[VH] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.on_failed_to_recycle_view(holder)
}

///|
/// Called when a view created by this adapter has been attached to a window.
/// signature: (TVH;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#onViewAttachedToWindow(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T, VH : @JniRuntime.JavaObject] ListAdapter::on_view_attached_to_window(
  self : ListAdapter[T, VH],
  holder : VH,
) -> Unit {
  let super_ : RecyclerView_Adapter[VH] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.on_view_attached_to_window(holder)
}

///|
/// Called when a view created by this adapter has been detached from its window.
/// signature: (TVH;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#onViewDetachedFromWindow(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T, VH : @JniRuntime.JavaObject] ListAdapter::on_view_detached_from_window(
  self : ListAdapter[T, VH],
  holder : VH,
) -> Unit {
  let super_ : RecyclerView_Adapter[VH] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.on_view_detached_from_window(holder)
}

///|
/// Returns true if one or more observers are attached to this adapter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#hasObservers()>
pub fn[T, VH] ListAdapter::has_observers(self : ListAdapter[T, VH]) -> Bool {
  let super_ : RecyclerView_Adapter[VH] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.has_observers()
}

///|
/// Register a new observer to listen for data changes.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#registerAdapterDataObserver(androidx.recyclerview.widget.RecyclerView.AdapterDataObserver)>
pub fn[T, VH, W : IsRecyclerView_AdapterDataObserver] ListAdapter::register_adapter_data_observer(
  self : ListAdapter[T, VH],
  observer : W,
) -> Unit {
  let super_ : RecyclerView_Adapter[VH] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.register_adapter_data_observer(observer)
}

///|
/// Unregister an observer currently listening for data changes.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#unregisterAdapterDataObserver(androidx.recyclerview.widget.RecyclerView.AdapterDataObserver)>
pub fn[T, VH, W : IsRecyclerView_AdapterDataObserver] ListAdapter::unregister_adapter_data_observer(
  self : ListAdapter[T, VH],
  observer : W,
) -> Unit {
  let super_ : RecyclerView_Adapter[VH] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.unregister_adapter_data_observer(observer)
}

///|
/// Called by RecyclerView when it starts observing this Adapter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#onAttachedToRecyclerView(androidx.recyclerview.widget.RecyclerView)>
pub fn[T, VH, W : IsRecyclerView] ListAdapter::on_attached_to_recycler_view(
  self : ListAdapter[T, VH],
  recycler_view : W,
) -> Unit {
  let super_ : RecyclerView_Adapter[VH] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.on_attached_to_recycler_view(recycler_view)
}

///|
/// Called by RecyclerView when it stops observing this Adapter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#onDetachedFromRecyclerView(androidx.recyclerview.widget.RecyclerView)>
pub fn[T, VH, W : IsRecyclerView] ListAdapter::on_detached_from_recycler_view(
  self : ListAdapter[T, VH],
  recycler_view : W,
) -> Unit {
  let super_ : RecyclerView_Adapter[VH] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.on_detached_from_recycler_view(recycler_view)
}

///|
/// Notify any registered observers that the data set has changed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyDataSetChanged()>
pub fn[T, VH] ListAdapter::notify_data_set_changed(
  self : ListAdapter[T, VH],
) -> Unit {
  let super_ : RecyclerView_Adapter[VH] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.notify_data_set_changed()
}

///|
/// Notify any registered observers that the item at position has changed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemChanged(int)>
pub fn[T, VH] ListAdapter::notify_item_changed(
  self : ListAdapter[T, VH],
  position : Int32,
) -> Unit {
  let super_ : RecyclerView_Adapter[VH] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.notify_item_changed(position)
}

///|
/// Notify any registered observers that the item at position has changed with an optional payload object.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemChanged(int,%20java.lang.Object)>
pub fn[T, VH, W : @JavaLang.IsObject] ListAdapter::notify_item_changed_object(
  self : ListAdapter[T, VH],
  position : Int32,
  payload : W?,
) -> Unit {
  let super_ : RecyclerView_Adapter[VH] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.notify_item_changed_object(position, payload)
}

///|
/// Notify any registered observers that the itemCount items starting at position positionStart have changed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemRangeChanged(int,%20int)>
pub fn[T, VH] ListAdapter::notify_item_range_changed(
  self : ListAdapter[T, VH],
  position_start : Int32,
  item_count : Int32,
) -> Unit {
  let super_ : RecyclerView_Adapter[VH] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.notify_item_range_changed(position_start, item_count)
}

///|
/// Notify any registered observers that the itemCount items starting at position positionStart have changed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemRangeChanged(int,%20int,%20java.lang.Object)>
pub fn[T, VH, W : @JavaLang.IsObject] ListAdapter::notify_item_range_changed_object(
  self : ListAdapter[T, VH],
  position_start : Int32,
  item_count : Int32,
  payload : W?,
) -> Unit {
  let super_ : RecyclerView_Adapter[VH] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.notify_item_range_changed_object(position_start, item_count, payload)
}

///|
/// Notify any registered observers that the item reflected at position has been newly inserted.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemInserted(int)>
pub fn[T, VH] ListAdapter::notify_item_inserted(
  self : ListAdapter[T, VH],
  position : Int32,
) -> Unit {
  let super_ : RecyclerView_Adapter[VH] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.notify_item_inserted(position)
}

///|
/// Notify any registered observers that the item reflected at fromPosition has been moved to toPosition.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemMoved(int,%20int)>
pub fn[T, VH] ListAdapter::notify_item_moved(
  self : ListAdapter[T, VH],
  from_position : Int32,
  to_position : Int32,
) -> Unit {
  let super_ : RecyclerView_Adapter[VH] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.notify_item_moved(from_position, to_position)
}

///|
/// Notify any registered observers that the currently reflected itemCount items starting at positionStart have been newly inserted.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemRangeInserted(int,%20int)>
pub fn[T, VH] ListAdapter::notify_item_range_inserted(
  self : ListAdapter[T, VH],
  position_start : Int32,
  item_count : Int32,
) -> Unit {
  let super_ : RecyclerView_Adapter[VH] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.notify_item_range_inserted(position_start, item_count)
}

///|
/// Notify any registered observers that the item previously located at position has been removed from the data set.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemRemoved(int)>
pub fn[T, VH] ListAdapter::notify_item_removed(
  self : ListAdapter[T, VH],
  position : Int32,
) -> Unit {
  let super_ : RecyclerView_Adapter[VH] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.notify_item_removed(position)
}

///|
/// Notify any registered observers that the itemCount items previously located at positionStart have been removed from the data set.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemRangeRemoved(int,%20int)>
pub fn[T, VH] ListAdapter::notify_item_range_removed(
  self : ListAdapter[T, VH],
  position_start : Int32,
  item_count : Int32,
) -> Unit {
  let super_ : RecyclerView_Adapter[VH] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.notify_item_range_removed(position_start, item_count)
}

///|
/// Sets the state restoration strategy for the Adapter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#setStateRestorationPolicy(androidx.recyclerview.widget.RecyclerView.Adapter.StateRestorationPolicy)>
pub fn[T, VH, W : IsRecyclerView_Adapter_StateRestorationPolicy] ListAdapter::set_state_restoration_policy(
  self : ListAdapter[T, VH],
  strategy : W,
) -> Unit {
  let super_ : RecyclerView_Adapter[VH] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.set_state_restoration_policy(strategy)
}

///|
/// Returns when this Adapter wants to restore the state.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#getStateRestorationPolicy()>
pub fn[T, VH] ListAdapter::state_restoration_policy(
  self : ListAdapter[T, VH],
) -> RecyclerView_Adapter_StateRestorationPolicy {
  let super_ : RecyclerView_Adapter[VH] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.state_restoration_policy()
}
