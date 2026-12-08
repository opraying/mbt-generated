///|
/// Base class for an Adapter
/// signature: <VH:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter>
/// java: androidx.recyclerview.widget.RecyclerView$Adapter
pub struct RecyclerView_Adapter[VH](@JniRuntime.JObject)

///|
pub impl[VH] @JniRuntime.JavaObject for RecyclerView_Adapter[VH] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[VH] @JniRuntime.JavaObject for RecyclerView_Adapter[VH] with fn from_jobject(
  obj,
) {
  RecyclerView_Adapter(obj)
}

///|
pub impl[VH] @JniRuntime.JavaObject for RecyclerView_Adapter[VH] with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/RecyclerView$Adapter")
}

///|
pub impl[VH] Eq for RecyclerView_Adapter[VH] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[VH] Hash for RecyclerView_Adapter[VH] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[VH] Show for RecyclerView_Adapter[VH] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecyclerView_Adapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecyclerView_Adapter with Eq::{equal, not_equal}

///|
pub extend RecyclerView_Adapter with Hash::{hash_combine, hash}

///|
pub extend RecyclerView_Adapter with Show::{output, to_string}

///|
pub impl[VH] @debug.Debug for RecyclerView_Adapter[VH] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RecyclerView_Adapter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecyclerView_Adapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsRecyclerView_Adapter {
  fn as_recycler_view_adapter(Self) -> RecyclerView_Adapter[@JniRuntime.JObject]
}

///|
pub impl[VH] IsRecyclerView_Adapter for RecyclerView_Adapter[VH] with fn as_recycler_view_adapter(
  self,
) {
  RecyclerView_Adapter::from_jobject(self.0)
}

///|
pub extend RecyclerView_Adapter with IsRecyclerView_Adapter::{
  as_recycler_view_adapter,
}

///|
pub impl[VH] @JavaLang.IsObject for RecyclerView_Adapter[VH] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecyclerView_Adapter with @JavaLang.IsObject::{as_object}

///|
let m_recycler_view_adapter__bind_view_holder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"bindViewHolder", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V",
  false,
)

///|
/// This method internally calls `#onBindViewHolder(ViewHolder, int)` to update the `ViewHolder` contents with the item at the given position and also sets up some private fields to be
/// signature: (TVH;I)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#bindViewHolder(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20int)>
pub fn[VH : @JniRuntime.JavaObject] RecyclerView_Adapter::bind_view_holder(
  self : RecyclerView_Adapter[VH],
  holder : VH,
  position : Int32,
) -> Unit {
  m_recycler_view_adapter__bind_view_holder.invoke_void_obj_i32(
    self.0,
    holder.as_jobject(),
    position,
  )
}

///|
let m_recycler_view_adapter__create_view_holder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"createViewHolder", b"(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
  false,
)

///|
/// This method calls `#onCreateViewHolder(ViewGroup, int)` to create a new `ViewHolder` and initializes some private fields to be used by RecyclerView.
/// signature: (Landroid/view/ViewGroup;I)TVH;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#createViewHolder(android.view.ViewGroup,%20int)>
pub fn[VH : @JniRuntime.JavaObject, T : @AndroidView.IsViewGroup] RecyclerView_Adapter::create_view_holder(
  self : RecyclerView_Adapter[VH],
  parent : T,
  view_type : Int32,
) -> VH {
  let args = m_recycler_view_adapter__create_view_holder.borrow_args(2)
  let held0 = parent.as_view_group().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, view_type)
  let value = m_recycler_view_adapter__create_view_holder.invoke_obj(
    self.0,
    args,
  )
  m_recycler_view_adapter__create_view_holder.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      VH::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VH::from_jobject(obj)
  }
}

///|
let m_recycler_view_adapter__find_relative_adapter_position_in : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"findRelativeAdapterPositionIn",
  b"(Landroidx/recyclerview/widget/RecyclerView$Adapter;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)I",
  false,
)

///|
/// Returns the position of the given `ViewHolder` in the given `Adapter`.
/// signature: (Landroidx/recyclerview/widget/RecyclerView$Adapter<+Landroidx/recyclerview/widget/RecyclerView$ViewHolder;>;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)I
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#findRelativeAdapterPositionIn(androidx.recyclerview.widget.RecyclerView.Adapter,%20androidx.recyclerview.widget.RecyclerView.ViewHolder,%20int)>
pub fn[VH, T0 : IsRecyclerView_Adapter, T1 : IsRecyclerView_ViewHolder] RecyclerView_Adapter::find_relative_adapter_position_in(
  self : RecyclerView_Adapter[VH],
  adapter : T0,
  view_holder : T1,
  local_position : Int32,
) -> Int32 {
  let args = m_recycler_view_adapter__find_relative_adapter_position_in.borrow_args(
    3,
  )
  let held0 = adapter.as_recycler_view_adapter().as_jobject()
  args.set_obj(0, held0)
  let held1 = view_holder.as_recycler_view_view_holder().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, local_position)
  let value = m_recycler_view_adapter__find_relative_adapter_position_in.invoke_i32(
    self.0,
    args,
  )
  m_recycler_view_adapter__find_relative_adapter_position_in.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_recycler_view_adapter__get_item_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"getItemId", b"(I)J", false,
)

///|
/// Return the stable ID for the item at position.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#getItemId(int)>
pub fn[VH] RecyclerView_Adapter::get_item_id(
  self : RecyclerView_Adapter[VH],
  position : Int32,
) -> Int64 {
  let value = m_recycler_view_adapter__get_item_id.invoke_i64_i32(
    self.0,
    position,
  )
  value
}

///|
let m_recycler_view_adapter__get_item_view_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"getItemViewType", b"(I)I",
  false,
)

///|
/// Return the view type of the item at position for the purposes of view recycling.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#getItemViewType(int)>
pub fn[VH] RecyclerView_Adapter::get_item_view_type(
  self : RecyclerView_Adapter[VH],
  position : Int32,
) -> Int32 {
  let value = m_recycler_view_adapter__get_item_view_type.invoke_i32_i32(
    self.0,
    position,
  )
  value
}

///|
let m_recycler_view_adapter__has_observers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"hasObservers", b"()Z",
  false,
)

///|
/// Returns true if one or more observers are attached to this adapter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#hasObservers()>
pub fn[VH] RecyclerView_Adapter::has_observers(
  self : RecyclerView_Adapter[VH],
) -> Bool {
  let value = m_recycler_view_adapter__has_observers.invoke_bool_0(self.0)
  value
}

///|
let m_recycler_view_adapter__has_stable_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"hasStableIds", b"()Z",
  false,
)

///|
/// Returns true if this adapter publishes a unique long value that can act as a key for the item at a given position in the data set.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#hasStableIds()>
pub fn[VH] RecyclerView_Adapter::has_stable_ids(
  self : RecyclerView_Adapter[VH],
) -> Bool {
  let value = m_recycler_view_adapter__has_stable_ids.invoke_bool_0(self.0)
  value
}

///|
let m_recycler_view_adapter__item_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"getItemCount", b"()I",
  false,
)

///|
/// Returns the total number of items in the data set held by the adapter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#getItemCount()>
pub fn[VH] RecyclerView_Adapter::item_count(
  self : RecyclerView_Adapter[VH],
) -> Int32 {
  let value = m_recycler_view_adapter__item_count.invoke_i32_0(self.0)
  value
}

///|
let m_recycler_view_adapter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#Adapter()>
pub fn[VH] RecyclerView_Adapter::new() -> RecyclerView_Adapter[VH] {
  let made = m_recycler_view_adapter__new.invoke_new_0()
  match made {
    Some(obj) => RecyclerView_Adapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RecyclerView_Adapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_recycler_view_adapter__notify_data_set_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"notifyDataSetChanged",
  b"()V", false,
)

///|
/// Notify any registered observers that the data set has changed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyDataSetChanged()>
pub fn[VH] RecyclerView_Adapter::notify_data_set_changed(
  self : RecyclerView_Adapter[VH],
) -> Unit {
  m_recycler_view_adapter__notify_data_set_changed.invoke_void_0(self.0)
}

///|
let m_recycler_view_adapter__notify_item_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"notifyItemChanged", b"(I)V",
  false,
)

///|
/// Notify any registered observers that the item at position has changed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemChanged(int)>
pub fn[VH] RecyclerView_Adapter::notify_item_changed(
  self : RecyclerView_Adapter[VH],
  position : Int32,
) -> Unit {
  m_recycler_view_adapter__notify_item_changed.invoke_void_i32(self.0, position)
}

///|
let m_recycler_view_adapter__notify_item_changed_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"notifyItemChanged", b"(ILjava/lang/Object;)V",
  false,
)

///|
/// Notify any registered observers that the item at position has changed with an optional payload object.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemChanged(int,%20java.lang.Object)>
pub fn[VH, T : @JavaLang.IsObject] RecyclerView_Adapter::notify_item_changed_object(
  self : RecyclerView_Adapter[VH],
  position : Int32,
  payload : T?,
) -> Unit {
  let held1 = match payload {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  m_recycler_view_adapter__notify_item_changed_object.invoke_void_i32_obj(
    self.0,
    position,
    held1,
  )
}

///|
let m_recycler_view_adapter__notify_item_inserted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"notifyItemInserted", b"(I)V",
  false,
)

///|
/// Notify any registered observers that the item reflected at position has been newly inserted.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemInserted(int)>
pub fn[VH] RecyclerView_Adapter::notify_item_inserted(
  self : RecyclerView_Adapter[VH],
  position : Int32,
) -> Unit {
  m_recycler_view_adapter__notify_item_inserted.invoke_void_i32(
    self.0,
    position,
  )
}

///|
let m_recycler_view_adapter__notify_item_moved : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"notifyItemMoved", b"(II)V",
  false,
)

///|
/// Notify any registered observers that the item reflected at fromPosition has been moved to toPosition.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemMoved(int,%20int)>
pub fn[VH] RecyclerView_Adapter::notify_item_moved(
  self : RecyclerView_Adapter[VH],
  from_position : Int32,
  to_position : Int32,
) -> Unit {
  m_recycler_view_adapter__notify_item_moved.invoke_void_i32_i32(
    self.0,
    from_position,
    to_position,
  )
}

///|
let m_recycler_view_adapter__notify_item_range_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"notifyItemRangeChanged",
  b"(II)V", false,
)

///|
/// Notify any registered observers that the itemCount items starting at position positionStart have changed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemRangeChanged(int,%20int)>
pub fn[VH] RecyclerView_Adapter::notify_item_range_changed(
  self : RecyclerView_Adapter[VH],
  position_start : Int32,
  item_count : Int32,
) -> Unit {
  m_recycler_view_adapter__notify_item_range_changed.invoke_void_i32_i32(
    self.0,
    position_start,
    item_count,
  )
}

///|
let m_recycler_view_adapter__notify_item_range_changed_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"notifyItemRangeChanged",
  b"(IILjava/lang/Object;)V", false,
)

///|
/// Notify any registered observers that the itemCount items starting at position positionStart have changed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemRangeChanged(int,%20int,%20java.lang.Object)>
pub fn[VH, T : @JavaLang.IsObject] RecyclerView_Adapter::notify_item_range_changed_object(
  self : RecyclerView_Adapter[VH],
  position_start : Int32,
  item_count : Int32,
  payload : T?,
) -> Unit {
  let args = m_recycler_view_adapter__notify_item_range_changed_object.borrow_args(
    3,
  )
  args.set_i32(0, position_start)
  args.set_i32(1, item_count)
  let held2 = match payload {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(2, held2)
  m_recycler_view_adapter__notify_item_range_changed_object.invoke_void(
    self.0,
    args,
  )
  m_recycler_view_adapter__notify_item_range_changed_object.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_recycler_view_adapter__notify_item_range_inserted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"notifyItemRangeInserted",
  b"(II)V", false,
)

///|
/// Notify any registered observers that the currently reflected itemCount items starting at positionStart have been newly inserted.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemRangeInserted(int,%20int)>
pub fn[VH] RecyclerView_Adapter::notify_item_range_inserted(
  self : RecyclerView_Adapter[VH],
  position_start : Int32,
  item_count : Int32,
) -> Unit {
  m_recycler_view_adapter__notify_item_range_inserted.invoke_void_i32_i32(
    self.0,
    position_start,
    item_count,
  )
}

///|
let m_recycler_view_adapter__notify_item_range_removed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"notifyItemRangeRemoved",
  b"(II)V", false,
)

///|
/// Notify any registered observers that the itemCount items previously located at positionStart have been removed from the data set.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemRangeRemoved(int,%20int)>
pub fn[VH] RecyclerView_Adapter::notify_item_range_removed(
  self : RecyclerView_Adapter[VH],
  position_start : Int32,
  item_count : Int32,
) -> Unit {
  m_recycler_view_adapter__notify_item_range_removed.invoke_void_i32_i32(
    self.0,
    position_start,
    item_count,
  )
}

///|
let m_recycler_view_adapter__notify_item_removed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"notifyItemRemoved", b"(I)V",
  false,
)

///|
/// Notify any registered observers that the item previously located at position has been removed from the data set.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemRemoved(int)>
pub fn[VH] RecyclerView_Adapter::notify_item_removed(
  self : RecyclerView_Adapter[VH],
  position : Int32,
) -> Unit {
  m_recycler_view_adapter__notify_item_removed.invoke_void_i32(self.0, position)
}

///|
let m_recycler_view_adapter__on_attached_to_recycler_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"onAttachedToRecyclerView",
  b"(Landroidx/recyclerview/widget/RecyclerView;)V", false,
)

///|
/// Called by RecyclerView when it starts observing this Adapter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#onAttachedToRecyclerView(androidx.recyclerview.widget.RecyclerView)>
pub fn[VH, T : IsRecyclerView] RecyclerView_Adapter::on_attached_to_recycler_view(
  self : RecyclerView_Adapter[VH],
  recycler_view : T,
) -> Unit {
  m_recycler_view_adapter__on_attached_to_recycler_view.invoke_void_obj(
    self.0,
    recycler_view.as_recycler_view().as_jobject(),
  )
}

///|
let m_recycler_view_adapter__on_bind_view_holder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"onBindViewHolder", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V",
  false,
)

///|
/// Called by RecyclerView to display the data at the specified position.
/// signature: (TVH;I)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#onBindViewHolder(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20int)>
pub fn[VH : @JniRuntime.JavaObject] RecyclerView_Adapter::on_bind_view_holder(
  self : RecyclerView_Adapter[VH],
  holder : VH,
  position : Int32,
) -> Unit {
  m_recycler_view_adapter__on_bind_view_holder.invoke_void_obj_i32(
    self.0,
    holder.as_jobject(),
    position,
  )
}

///|
let m_recycler_view_adapter__on_bind_view_holder_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"onBindViewHolder", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/util/List;)V",
  false,
)

///|
/// Called by RecyclerView to display the data at the specified position.
/// signature: (TVH;ILjava/util/List<Ljava/lang/Object;>;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#onBindViewHolder(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20int,%20java.util.List)>
pub fn[VH : @JniRuntime.JavaObject, T : @JavaUtil.IsList] RecyclerView_Adapter::on_bind_view_holder_list(
  self : RecyclerView_Adapter[VH],
  holder : VH,
  position : Int32,
  payloads : T,
) -> Unit {
  let args = m_recycler_view_adapter__on_bind_view_holder_list.borrow_args(3)
  let held0 = holder.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, position)
  let held2 = payloads.as_list().as_jobject()
  args.set_obj(2, held2)
  m_recycler_view_adapter__on_bind_view_holder_list.invoke_void(self.0, args)
  m_recycler_view_adapter__on_bind_view_holder_list.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_recycler_view_adapter__on_create_view_holder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"onCreateViewHolder", b"(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
  false,
)

///|
/// Called when RecyclerView needs a new `ViewHolder` of the given type to represent an item.
/// signature: (Landroid/view/ViewGroup;I)TVH;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#onCreateViewHolder(android.view.ViewGroup,%20int)>
pub fn[VH : @JniRuntime.JavaObject, T : @AndroidView.IsViewGroup] RecyclerView_Adapter::on_create_view_holder(
  self : RecyclerView_Adapter[VH],
  parent : T,
  view_type : Int32,
) -> VH {
  let args = m_recycler_view_adapter__on_create_view_holder.borrow_args(2)
  let held0 = parent.as_view_group().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, view_type)
  let value = m_recycler_view_adapter__on_create_view_holder.invoke_obj(
    self.0,
    args,
  )
  m_recycler_view_adapter__on_create_view_holder.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      VH::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VH::from_jobject(obj)
  }
}

///|
let m_recycler_view_adapter__on_detached_from_recycler_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"onDetachedFromRecyclerView",
  b"(Landroidx/recyclerview/widget/RecyclerView;)V", false,
)

///|
/// Called by RecyclerView when it stops observing this Adapter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#onDetachedFromRecyclerView(androidx.recyclerview.widget.RecyclerView)>
pub fn[VH, T : IsRecyclerView] RecyclerView_Adapter::on_detached_from_recycler_view(
  self : RecyclerView_Adapter[VH],
  recycler_view : T,
) -> Unit {
  m_recycler_view_adapter__on_detached_from_recycler_view.invoke_void_obj(
    self.0,
    recycler_view.as_recycler_view().as_jobject(),
  )
}

///|
let m_recycler_view_adapter__on_failed_to_recycle_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"onFailedToRecycleView",
  b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Z", false,
)

///|
/// Called by the RecyclerView if a ViewHolder created by this Adapter cannot be recycled due to its transient state.
/// signature: (TVH;)Z
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#onFailedToRecycleView(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[VH : @JniRuntime.JavaObject] RecyclerView_Adapter::on_failed_to_recycle_view(
  self : RecyclerView_Adapter[VH],
  holder : VH,
) -> Bool {
  let value = m_recycler_view_adapter__on_failed_to_recycle_view.invoke_bool_obj(
    self.0,
    holder.as_jobject(),
  )
  value
}

///|
let m_recycler_view_adapter__on_view_attached_to_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"onViewAttachedToWindow",
  b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V", false,
)

///|
/// Called when a view created by this adapter has been attached to a window.
/// signature: (TVH;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#onViewAttachedToWindow(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[VH : @JniRuntime.JavaObject] RecyclerView_Adapter::on_view_attached_to_window(
  self : RecyclerView_Adapter[VH],
  holder : VH,
) -> Unit {
  m_recycler_view_adapter__on_view_attached_to_window.invoke_void_obj(
    self.0,
    holder.as_jobject(),
  )
}

///|
let m_recycler_view_adapter__on_view_detached_from_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"onViewDetachedFromWindow",
  b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V", false,
)

///|
/// Called when a view created by this adapter has been detached from its window.
/// signature: (TVH;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#onViewDetachedFromWindow(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[VH : @JniRuntime.JavaObject] RecyclerView_Adapter::on_view_detached_from_window(
  self : RecyclerView_Adapter[VH],
  holder : VH,
) -> Unit {
  m_recycler_view_adapter__on_view_detached_from_window.invoke_void_obj(
    self.0,
    holder.as_jobject(),
  )
}

///|
let m_recycler_view_adapter__on_view_recycled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"onViewRecycled", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V",
  false,
)

///|
/// Called when a view created by this adapter has been recycled.
/// signature: (TVH;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#onViewRecycled(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[VH : @JniRuntime.JavaObject] RecyclerView_Adapter::on_view_recycled(
  self : RecyclerView_Adapter[VH],
  holder : VH,
) -> Unit {
  m_recycler_view_adapter__on_view_recycled.invoke_void_obj(
    self.0,
    holder.as_jobject(),
  )
}

///|
let m_recycler_view_adapter__register_adapter_data_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"registerAdapterDataObserver",
  b"(Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;)V", false,
)

///|
/// Register a new observer to listen for data changes.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#registerAdapterDataObserver(androidx.recyclerview.widget.RecyclerView.AdapterDataObserver)>
pub fn[VH, T : IsRecyclerView_AdapterDataObserver] RecyclerView_Adapter::register_adapter_data_observer(
  self : RecyclerView_Adapter[VH],
  observer : T,
) -> Unit {
  m_recycler_view_adapter__register_adapter_data_observer.invoke_void_obj(
    self.0,
    observer.as_recycler_view_adapter_data_observer().as_jobject(),
  )
}

///|
let m_recycler_view_adapter__set_has_stable_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"setHasStableIds", b"(Z)V",
  false,
)

///|
/// Indicates whether each item in the data set can be represented with a unique identifier of type `java.lang.Long`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#setHasStableIds(boolean)>
pub fn[VH] RecyclerView_Adapter::set_has_stable_ids(
  self : RecyclerView_Adapter[VH],
  has_stable_ids : Bool,
) -> Unit {
  m_recycler_view_adapter__set_has_stable_ids.invoke_void_bool(
    self.0,
    has_stable_ids,
  )
}

///|
let m_recycler_view_adapter__set_state_restoration_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"setStateRestorationPolicy",
  b"(Landroidx/recyclerview/widget/RecyclerView$Adapter$StateRestorationPolicy;)V",
  false,
)

///|
/// Sets the state restoration strategy for the Adapter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#setStateRestorationPolicy(androidx.recyclerview.widget.RecyclerView.Adapter.StateRestorationPolicy)>
pub fn[VH, T : IsRecyclerView_Adapter_StateRestorationPolicy] RecyclerView_Adapter::set_state_restoration_policy(
  self : RecyclerView_Adapter[VH],
  strategy : T,
) -> Unit {
  m_recycler_view_adapter__set_state_restoration_policy.invoke_void_obj(
    self.0,
    strategy.as_recycler_view_adapter_state_restoration_policy().as_jobject(),
  )
}

///|
let m_recycler_view_adapter__state_restoration_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"getStateRestorationPolicy",
  b"()Landroidx/recyclerview/widget/RecyclerView$Adapter$StateRestorationPolicy;",
  false,
)

///|
/// Returns when this Adapter wants to restore the state.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#getStateRestorationPolicy()>
pub fn[VH] RecyclerView_Adapter::state_restoration_policy(
  self : RecyclerView_Adapter[VH],
) -> RecyclerView_Adapter_StateRestorationPolicy {
  let value = m_recycler_view_adapter__state_restoration_policy.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RecyclerView_Adapter_StateRestorationPolicy::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RecyclerView_Adapter_StateRestorationPolicy::from_jobject(obj)
  }
}

///|
let m_recycler_view_adapter__unregister_adapter_data_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"unregisterAdapterDataObserver",
  b"(Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;)V", false,
)

///|
/// Unregister an observer currently listening for data changes.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#unregisterAdapterDataObserver(androidx.recyclerview.widget.RecyclerView.AdapterDataObserver)>
pub fn[VH, T : IsRecyclerView_AdapterDataObserver] RecyclerView_Adapter::unregister_adapter_data_observer(
  self : RecyclerView_Adapter[VH],
  observer : T,
) -> Unit {
  m_recycler_view_adapter__unregister_adapter_data_observer.invoke_void_obj(
    self.0,
    observer.as_recycler_view_adapter_data_observer().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject, VH] RecyclerView_Adapter::cast(
  obj : T,
) -> RecyclerView_Adapter[VH]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// MoonBit side of `mbt.sub.androidx.recyclerview.widget.RecyclerView$Adapter`, a generated Java subclass of this type.
/// Each method gets the Java object first. A `raise` becomes a
/// `RuntimeException` in Java. Methods marked `= _` default to nothing (when
/// void auto-super runs first) or call `super_<method>`.
pub(open) trait RecyclerView_AdapterImpl {
  fn on_create_view_holder(
    Self,
    RecyclerView_Adapter[@JniRuntime.JObject],
    @AndroidView.ViewGroup,
    Int32,
  ) -> RecyclerView_ViewHolder raise
  fn on_bind_view_holder(
    Self,
    RecyclerView_Adapter[@JniRuntime.JObject],
    RecyclerView_ViewHolder,
    Int32,
  ) -> Unit raise
  fn get_item_view_type(Self, RecyclerView_Adapter[@JniRuntime.JObject], Int32) -> Int32 raise = _
  fn get_item_id(Self, RecyclerView_Adapter[@JniRuntime.JObject], Int32) -> Int64 raise = _
  fn item_count(Self, RecyclerView_Adapter[@JniRuntime.JObject]) -> Int32 raise
  fn on_view_recycled(
    Self,
    RecyclerView_Adapter[@JniRuntime.JObject],
    RecyclerView_ViewHolder,
  ) -> Unit raise = _
  fn on_attached_to_recycler_view(
    Self,
    RecyclerView_Adapter[@JniRuntime.JObject],
    RecyclerView,
  ) -> Unit raise = _
  fn on_detached_from_recycler_view(
    Self,
    RecyclerView_Adapter[@JniRuntime.JObject],
    RecyclerView,
  ) -> Unit raise = _
}

///|
let m_recycler_view_adapter_super_get_item_view_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"getItemViewType", b"(I)I",
  false,
)

///|
/// Calls `super.getItemViewType` non-virtually on `androidx.recyclerview.widget.RecyclerView$Adapter`.
pub fn RecyclerView_Adapter::super_get_item_view_type(
  self : RecyclerView_Adapter[@JniRuntime.JObject],
  a0 : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(
      b"androidx/recyclerview/widget/RecyclerView$Adapter",
    ) {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_recycler_view_adapter_super_get_item_view_type.borrow_args(1)
  args.set_i32(0, a0)
  let value = m_recycler_view_adapter_super_get_item_view_type.invoke_nonvirtual_i32(
    self.0,
    super_cls,
    args,
  )
  m_recycler_view_adapter_super_get_item_view_type.release_args()
  @JniRuntime.check_jni()
  value
}

///|
let m_recycler_view_adapter_super_get_item_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"getItemId", b"(I)J", false,
)

///|
/// Calls `super.getItemId` non-virtually on `androidx.recyclerview.widget.RecyclerView$Adapter`.
pub fn RecyclerView_Adapter::super_get_item_id(
  self : RecyclerView_Adapter[@JniRuntime.JObject],
  a0 : Int32,
) -> Int64 raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(
      b"androidx/recyclerview/widget/RecyclerView$Adapter",
    ) {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_recycler_view_adapter_super_get_item_id.borrow_args(1)
  args.set_i32(0, a0)
  let value = m_recycler_view_adapter_super_get_item_id.invoke_nonvirtual_i64(
    self.0,
    super_cls,
    args,
  )
  m_recycler_view_adapter_super_get_item_id.release_args()
  @JniRuntime.check_jni()
  value
}

///|
let m_recycler_view_adapter_super_on_view_recycled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"onViewRecycled", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V",
  false,
)

///|
/// Calls `super.onViewRecycled` non-virtually on `androidx.recyclerview.widget.RecyclerView$Adapter`.
pub fn RecyclerView_Adapter::super_on_view_recycled(
  self : RecyclerView_Adapter[@JniRuntime.JObject],
  a0 : RecyclerView_ViewHolder,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(
      b"androidx/recyclerview/widget/RecyclerView$Adapter",
    ) {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_recycler_view_adapter_super_on_view_recycled.borrow_args(1)
  let held0 = a0.as_jobject()
  args.set_obj(0, held0)
  m_recycler_view_adapter_super_on_view_recycled.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  m_recycler_view_adapter_super_on_view_recycled.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

///|
let m_recycler_view_adapter_super_on_attached_to_recycler_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"onAttachedToRecyclerView",
  b"(Landroidx/recyclerview/widget/RecyclerView;)V", false,
)

///|
/// Calls `super.onAttachedToRecyclerView` non-virtually on `androidx.recyclerview.widget.RecyclerView$Adapter`.
pub fn RecyclerView_Adapter::super_on_attached_to_recycler_view(
  self : RecyclerView_Adapter[@JniRuntime.JObject],
  a0 : RecyclerView,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(
      b"androidx/recyclerview/widget/RecyclerView$Adapter",
    ) {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_recycler_view_adapter_super_on_attached_to_recycler_view.borrow_args(
    1,
  )
  let held0 = a0.as_jobject()
  args.set_obj(0, held0)
  m_recycler_view_adapter_super_on_attached_to_recycler_view.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  m_recycler_view_adapter_super_on_attached_to_recycler_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

///|
let m_recycler_view_adapter_super_on_detached_from_recycler_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter", b"onDetachedFromRecyclerView",
  b"(Landroidx/recyclerview/widget/RecyclerView;)V", false,
)

///|
/// Calls `super.onDetachedFromRecyclerView` non-virtually on `androidx.recyclerview.widget.RecyclerView$Adapter`.
pub fn RecyclerView_Adapter::super_on_detached_from_recycler_view(
  self : RecyclerView_Adapter[@JniRuntime.JObject],
  a0 : RecyclerView,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(
      b"androidx/recyclerview/widget/RecyclerView$Adapter",
    ) {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_recycler_view_adapter_super_on_detached_from_recycler_view.borrow_args(
    1,
  )
  let held0 = a0.as_jobject()
  args.set_obj(0, held0)
  m_recycler_view_adapter_super_on_detached_from_recycler_view.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  m_recycler_view_adapter_super_on_detached_from_recycler_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

///|
/// Calls `super.getItemViewType`.
impl RecyclerView_AdapterImpl with fn get_item_view_type(_self, host, a0) {
  RecyclerView_Adapter::super_get_item_view_type(host, a0)
}

///|
/// Calls `super.getItemId`.
impl RecyclerView_AdapterImpl with fn get_item_id(_self, host, a0) {
  RecyclerView_Adapter::super_get_item_id(host, a0)
}

///|
/// Java already ran `super.onViewRecycled`.
impl RecyclerView_AdapterImpl with fn on_view_recycled(_self, _host, _a0) {
  ()
}

///|
/// Java already ran `super.onAttachedToRecyclerView`.
impl RecyclerView_AdapterImpl with fn on_attached_to_recycler_view(
  _self,
  _host,
  _a0,
) {
  ()
}

///|
/// Java already ran `super.onDetachedFromRecyclerView`.
impl RecyclerView_AdapterImpl with fn on_detached_from_recycler_view(
  _self,
  _host,
  _a0,
) {
  ()
}

///|
fn dispatch_recycler_view_adapter_impl(
  target : &RecyclerView_AdapterImpl,
  obj : @JniRuntime.JObject,
  key : String,
  args : Array[@JniRuntime.JObject?],
) -> @JniRuntime.JObject? raise {
  ignore(args)
  let host : RecyclerView_Adapter[@JniRuntime.JObject] = RecyclerView_Adapter::from_jobject(
    obj,
  )
  match key {
    "on_create_view_holder" => {
      let a0 = match args[1] {
        None => {
          @JniRuntime.abort_null()
          @AndroidView.ViewGroup::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => @AndroidView.ViewGroup::from_jobject(obj)
      }
      let a1 = @JniRuntime.unbox_int(args[2])
      Some(target.on_create_view_holder(host, a0, a1).as_jobject())
    }
    "on_bind_view_holder" => {
      let a0 = match args[1] {
        None => {
          @JniRuntime.abort_null()
          RecyclerView_ViewHolder::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => RecyclerView_ViewHolder::from_jobject(obj)
      }
      let a1 = @JniRuntime.unbox_int(args[2])
      target.on_bind_view_holder(host, a0, a1)
      None
    }
    "get_item_view_type" => {
      let a0 = @JniRuntime.unbox_int(args[1])
      Some(@JniRuntime.box_int(target.get_item_view_type(host, a0)))
    }
    "get_item_id" => {
      let a0 = @JniRuntime.unbox_int(args[1])
      Some(@JniRuntime.box_long(target.get_item_id(host, a0)))
    }
    "item_count" => Some(@JniRuntime.box_int(target.item_count(host)))
    "on_view_recycled" => {
      let a0 = match args[1] {
        None => {
          @JniRuntime.abort_null()
          RecyclerView_ViewHolder::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => RecyclerView_ViewHolder::from_jobject(obj)
      }
      target.on_view_recycled(host, a0)
      None
    }
    "on_attached_to_recycler_view" => {
      let a0 = match args[1] {
        None => {
          @JniRuntime.abort_null()
          RecyclerView::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => RecyclerView::from_jobject(obj)
      }
      target.on_attached_to_recycler_view(host, a0)
      None
    }
    "on_detached_from_recycler_view" => {
      let a0 = match args[1] {
        None => {
          @JniRuntime.abort_null()
          RecyclerView::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => RecyclerView::from_jobject(obj)
      }
      target.on_detached_from_recycler_view(host, a0)
      None
    }
    _ => None
  }
}

///|
fn dispatch_recycler_view_adapter_impl_fast(
  target : &RecyclerView_AdapterImpl,
  obj : @JniRuntime.JObject,
  key : String,
  obj0 : @JniRuntime.JObject?,
  a0 : Int32,
  a1 : Int32,
  a2 : Int32,
  a3 : Int32,
  a4 : Int32,
) -> Int32 raise {
  ignore(obj0)
  ignore(a0)
  ignore(a1)
  ignore(a2)
  ignore(a3)
  ignore(a4)
  let host : RecyclerView_Adapter[@JniRuntime.JObject] = RecyclerView_Adapter::from_jobject(
    obj,
  )
  match key {
    "on_view_recycled" => {
      let arg0 = match obj0 {
        None => {
          @JniRuntime.abort_null()
          RecyclerView_ViewHolder::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => RecyclerView_ViewHolder::from_jobject(obj)
      }
      target.on_view_recycled(host, arg0)
      0
    }
    "on_attached_to_recycler_view" => {
      let arg0 = match obj0 {
        None => {
          @JniRuntime.abort_null()
          RecyclerView::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => RecyclerView::from_jobject(obj)
      }
      target.on_attached_to_recycler_view(host, arg0)
      0
    }
    "on_detached_from_recycler_view" => {
      let arg0 = match obj0 {
        None => {
          @JniRuntime.abort_null()
          RecyclerView::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => RecyclerView::from_jobject(obj)
      }
      target.on_detached_from_recycler_view(host, arg0)
      0
    }
    _ => 0
  }
}

///|
let m_recycler_view_adapter_impl_new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"mbt/sub/androidx/recyclerview/widget/RecyclerView$Adapter", b"<init>", b"(J)V",
  false,
)

///|
/// A new `mbt.sub.androidx.recyclerview.widget.RecyclerView$Adapter` whose overridden methods call `target`.
/// The Java object owns `target`: it is released after the object is
/// collected. Keep a `JWeak`, not the object itself, inside `target`.
pub fn RecyclerView_Adapter::from_impl(
  target : &RecyclerView_AdapterImpl,
) -> RecyclerView_Adapter[@JniRuntime.JObject] raise @JniRuntime.JniError {
  let handle = @JniRuntime.pin_override_fast(
    (obj, key, args) => {
      dispatch_recycler_view_adapter_impl(target, obj, key, args)
    },
    (obj, key, obj0, a0, a1, a2, a3, a4) => {
      dispatch_recycler_view_adapter_impl_fast(
        target, obj, key, obj0, a0, a1, a2, a3, a4,
      )
    },
  )
  let args = @JniRuntime.Args::make(1)
  args.set_i64(0, handle)
  let made = m_recycler_view_adapter_impl_new.invoke_new(args)
  match made {
    Some(obj) => RecyclerView_Adapter::from_jobject(obj)
    None => {
      @JniRuntime.drop_override(handle)
      @JniRuntime.check_jni()
      raise @JniRuntime.JniError::Missing
    }
  }
}

///|
/// Java code that creates `mbt.sub.androidx.recyclerview.widget.RecyclerView$Adapter` itself (WorkManager, FragmentManager,
/// a manifest entry) gets its MoonBit side from `make`. One factory per class:
/// raises `JniError` (`IllegalStateException`) when one is registered already;
/// use `RecyclerView_Adapter::replace_impl_factory` to swap it.
pub fn RecyclerView_Adapter::register_impl_factory(
  make : (RecyclerView_Adapter[@JniRuntime.JObject]) -> &RecyclerView_AdapterImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.register_override_factory(
    "mbt/sub/androidx/recyclerview/widget/RecyclerView$Adapter",
    obj => {
      let target = make(RecyclerView_Adapter::from_jobject(obj))
      @JniRuntime.pin_override_fast(
        (stub, key, args) => {
          dispatch_recycler_view_adapter_impl(target, stub, key, args)
        },
        (stub, key, obj0, a0, a1, a2, a3, a4) => {
          dispatch_recycler_view_adapter_impl_fast(
            target, stub, key, obj0, a0, a1, a2, a3, a4,
          )
        },
      )
    },
  )
}

///|
/// Installs `make` as the factory of `mbt.sub.androidx.recyclerview.widget.RecyclerView$Adapter`, replacing an earlier one
/// (or registering the first). A Java constructor already running the old
/// factory finishes with it; the old factory is released after.
pub fn RecyclerView_Adapter::replace_impl_factory(
  make : (RecyclerView_Adapter[@JniRuntime.JObject]) -> &RecyclerView_AdapterImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.replace_override_factory(
    "mbt/sub/androidx/recyclerview/widget/RecyclerView$Adapter",
    obj => {
      let target = make(RecyclerView_Adapter::from_jobject(obj))
      @JniRuntime.pin_override_fast(
        (stub, key, args) => {
          dispatch_recycler_view_adapter_impl(target, stub, key, args)
        },
        (stub, key, obj0, a0, a1, a2, a3, a4) => {
          dispatch_recycler_view_adapter_impl_fast(
            target, stub, key, obj0, a0, a1, a2, a3, a4,
          )
        },
      )
    },
  )
}

///|
/// `mbt.sub.androidx.recyclerview.widget.RecyclerView$Adapter`, for `Class` arguments and manifests.
pub fn RecyclerView_Adapter::impl_class_name() -> String {
  "mbt.sub.androidx.recyclerview.widget.RecyclerView$Adapter"
}
