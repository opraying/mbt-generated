///|
/// An `Adapter` implementation that presents the contents of multiple adapters in sequence.
/// signature: Landroidx/recyclerview/widget/RecyclerView$Adapter<Landroidx/recyclerview/widget/RecyclerView$ViewHolder;>;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter>
/// java: androidx.recyclerview.widget.ConcatAdapter
pub struct ConcatAdapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ConcatAdapter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConcatAdapter with fn from_jobject(obj) {
  ConcatAdapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConcatAdapter with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/ConcatAdapter")
}

///|
pub impl Eq for ConcatAdapter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ConcatAdapter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConcatAdapter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConcatAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConcatAdapter with Eq::{equal, not_equal}

///|
pub extend ConcatAdapter with Hash::{hash_combine, hash}

///|
pub extend ConcatAdapter with Show::{output, to_string}

///|
pub impl @debug.Debug for ConcatAdapter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ConcatAdapter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConcatAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsConcatAdapter {
  fn as_concat_adapter(Self) -> ConcatAdapter
}

///|
pub impl IsConcatAdapter for ConcatAdapter with fn as_concat_adapter(self) {
  self
}

///|
pub extend ConcatAdapter with IsConcatAdapter::{as_concat_adapter}

///|
pub impl IsRecyclerView_Adapter for ConcatAdapter with fn as_recycler_view_adapter(
  self,
) {
  RecyclerView_Adapter::from_jobject(self.0)
}

///|
pub extend ConcatAdapter with IsRecyclerView_Adapter::{as_recycler_view_adapter}

///|
pub impl @JavaLang.IsObject for ConcatAdapter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConcatAdapter with @JavaLang.IsObject::{as_object}

///|
let m_concat_adapter__adapters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ConcatAdapter", b"getAdapters", b"()Ljava/util/List;",
  false,
)

///|
/// Returns an unmodifiable copy of the list of adapters in this `ConcatAdapter`.
/// signature: ()Ljava/util/List<+Landroidx/recyclerview/widget/RecyclerView$Adapter<+Landroidx/recyclerview/widget/RecyclerView$ViewHolder;>;>;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter#getAdapters()>
pub fn ConcatAdapter::adapters(
  self : ConcatAdapter,
) -> @JavaUtil.List[RecyclerView_Adapter[RecyclerView_ViewHolder]] {
  let value = m_concat_adapter__adapters.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_concat_adapter__add_adapter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ConcatAdapter", b"addAdapter", b"(Landroidx/recyclerview/widget/RecyclerView$Adapter;)Z",
  false,
)

///|
/// Appends the given adapter to the existing list of adapters and notifies the observers of this `ConcatAdapter`.
/// signature: (Landroidx/recyclerview/widget/RecyclerView$Adapter<+Landroidx/recyclerview/widget/RecyclerView$ViewHolder;>;)Z
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter#addAdapter(androidx.recyclerview.widget.RecyclerView.Adapter)>
pub fn[T : IsRecyclerView_Adapter] ConcatAdapter::add_adapter(
  self : ConcatAdapter,
  adapter : T,
) -> Bool {
  let value = m_concat_adapter__add_adapter.invoke_bool_obj(
    self.0,
    adapter.as_recycler_view_adapter().as_jobject(),
  )
  value
}

///|
let m_concat_adapter__add_adapter_int_adapter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ConcatAdapter", b"addAdapter", b"(ILandroidx/recyclerview/widget/RecyclerView$Adapter;)Z",
  false,
)

///|
/// Adds the given adapter to the given index among other adapters that are already added.
/// signature: (ILandroidx/recyclerview/widget/RecyclerView$Adapter<+Landroidx/recyclerview/widget/RecyclerView$ViewHolder;>;)Z
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter#addAdapter(int,%20androidx.recyclerview.widget.RecyclerView.Adapter)>
pub fn[T : IsRecyclerView_Adapter] ConcatAdapter::add_adapter_int_adapter(
  self : ConcatAdapter,
  index : Int32,
  adapter : T,
) -> Bool {
  let args = m_concat_adapter__add_adapter_int_adapter.borrow_args(2)
  args.set_i32(0, index)
  let held1 = adapter.as_recycler_view_adapter().as_jobject()
  args.set_obj(1, held1)
  let value = m_concat_adapter__add_adapter_int_adapter.invoke_bool(
    self.0,
    args,
  )
  m_concat_adapter__add_adapter_int_adapter.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_concat_adapter__find_relative_adapter_position_in : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ConcatAdapter", b"findRelativeAdapterPositionIn",
  b"(Landroidx/recyclerview/widget/RecyclerView$Adapter;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)I",
  false,
)

///|
/// Returns the position of the given `ViewHolder` in the given `Adapter`.
/// signature: (Landroidx/recyclerview/widget/RecyclerView$Adapter<+Landroidx/recyclerview/widget/RecyclerView$ViewHolder;>;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)I
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter#findRelativeAdapterPositionIn(androidx.recyclerview.widget.RecyclerView.Adapter,%20androidx.recyclerview.widget.RecyclerView.ViewHolder,%20int)>
pub fn[T0 : IsRecyclerView_Adapter, T1 : IsRecyclerView_ViewHolder] ConcatAdapter::find_relative_adapter_position_in(
  self : ConcatAdapter,
  adapter : T0,
  view_holder : T1,
  local_position : Int32,
) -> Int32 {
  let args = m_concat_adapter__find_relative_adapter_position_in.borrow_args(3)
  let held0 = adapter.as_recycler_view_adapter().as_jobject()
  args.set_obj(0, held0)
  let held1 = view_holder.as_recycler_view_view_holder().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, local_position)
  let value = m_concat_adapter__find_relative_adapter_position_in.invoke_i32(
    self.0,
    args,
  )
  m_concat_adapter__find_relative_adapter_position_in.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_concat_adapter__get_item_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ConcatAdapter", b"getItemId", b"(I)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter#getItemId(int)>
pub fn ConcatAdapter::get_item_id(
  self : ConcatAdapter,
  position : Int32,
) -> Int64 {
  let value = m_concat_adapter__get_item_id.invoke_i64_i32(self.0, position)
  value
}

///|
let m_concat_adapter__get_item_view_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ConcatAdapter", b"getItemViewType", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter#getItemViewType(int)>
pub fn ConcatAdapter::get_item_view_type(
  self : ConcatAdapter,
  position : Int32,
) -> Int32 {
  let value = m_concat_adapter__get_item_view_type.invoke_i32_i32(
    self.0,
    position,
  )
  value
}

///|
let m_concat_adapter__get_wrapped_adapter_and_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ConcatAdapter", b"getWrappedAdapterAndPosition",
  b"(I)Landroid/util/Pair;", false,
)

///|
/// Retrieve the adapter and local position for a given position in this `ConcatAdapter`.
/// signature: (I)Landroid/util/Pair<Landroidx/recyclerview/widget/RecyclerView$Adapter<+Landroidx/recyclerview/widget/RecyclerView$ViewHolder;>;Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter#getWrappedAdapterAndPosition(int)>
pub fn ConcatAdapter::get_wrapped_adapter_and_position(
  self : ConcatAdapter,
  global_position : Int32,
) -> @AndroidUtil.Pair[
  RecyclerView_Adapter[RecyclerView_ViewHolder],
  @JavaLang.Integer,
] {
  let value = m_concat_adapter__get_wrapped_adapter_and_position.invoke_obj_i32(
    self.0,
    global_position,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidUtil.Pair::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidUtil.Pair::from_jobject(obj)
  }
}

///|
let m_concat_adapter__item_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ConcatAdapter", b"getItemCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter#getItemCount()>
pub fn ConcatAdapter::item_count(self : ConcatAdapter) -> Int32 {
  let value = m_concat_adapter__item_count.invoke_i32_0(self.0)
  value
}

///|
let m_concat_adapter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ConcatAdapter", b"<init>", b"(Ljava/util/List;)V",
  false,
)

///|
/// Creates a ConcatAdapter with `Config#DEFAULT` and the given adapters in the given order.
/// signature: (Ljava/util/List<+Landroidx/recyclerview/widget/RecyclerView$Adapter<+Landroidx/recyclerview/widget/RecyclerView$ViewHolder;>;>;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter#ConcatAdapter(java.util.List)>
pub fn[T : @JavaUtil.IsList] ConcatAdapter::new(adapters : T) -> ConcatAdapter {
  let made = m_concat_adapter__new.invoke_new_obj(
    adapters.as_list().as_jobject(),
  )
  match made {
    Some(obj) => ConcatAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConcatAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_concat_adapter__new_array_adapter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ConcatAdapter", b"<init>", b"([Landroidx/recyclerview/widget/RecyclerView$Adapter;)V",
  false,
)

///|
/// Creates a ConcatAdapter with `Config#DEFAULT` and the given adapters in the given order.
/// signature: ([Landroidx/recyclerview/widget/RecyclerView$Adapter<+Landroidx/recyclerview/widget/RecyclerView$ViewHolder;>;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter#ConcatAdapter(androidx.recyclerview.widget.RecyclerView.Adapter[])>
pub fn ConcatAdapter::new_array_adapter(
  adapters : @JniRuntime.JObjectArray[RecyclerView_Adapter[@JniRuntime.JObject]],
) -> ConcatAdapter {
  let made = m_concat_adapter__new_array_adapter.invoke_new_obj(
    adapters.as_jobject(),
  )
  match made {
    Some(obj) => ConcatAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConcatAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_concat_adapter__new_config_array_adapter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ConcatAdapter", b"<init>", b"(Landroidx/recyclerview/widget/ConcatAdapter$Config;[Landroidx/recyclerview/widget/RecyclerView$Adapter;)V",
  false,
)

///|
/// Creates a ConcatAdapter with the given config and the given adapters in the given order.
/// signature: (Landroidx/recyclerview/widget/ConcatAdapter$Config;[Landroidx/recyclerview/widget/RecyclerView$Adapter<+Landroidx/recyclerview/widget/RecyclerView$ViewHolder;>;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter#ConcatAdapter(androidx.recyclerview.widget.ConcatAdapter.Config,%20androidx.recyclerview.widget.RecyclerView.Adapter[])>
pub fn[T : IsConcatAdapter_Config] ConcatAdapter::new_config_array_adapter(
  config : T,
  adapters : @JniRuntime.JObjectArray[RecyclerView_Adapter[@JniRuntime.JObject]],
) -> ConcatAdapter {
  let args = m_concat_adapter__new_config_array_adapter.borrow_args(2)
  let held0 = config.as_concat_adapter_config().as_jobject()
  args.set_obj(0, held0)
  let held1 = adapters.as_jobject()
  args.set_obj(1, held1)
  let made = m_concat_adapter__new_config_array_adapter.invoke_new(args)
  m_concat_adapter__new_config_array_adapter.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ConcatAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConcatAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_concat_adapter__new_config_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ConcatAdapter", b"<init>", b"(Landroidx/recyclerview/widget/ConcatAdapter$Config;Ljava/util/List;)V",
  false,
)

///|
/// Creates a ConcatAdapter with the given config and the given adapters in the given order.
/// signature: (Landroidx/recyclerview/widget/ConcatAdapter$Config;Ljava/util/List<+Landroidx/recyclerview/widget/RecyclerView$Adapter<+Landroidx/recyclerview/widget/RecyclerView$ViewHolder;>;>;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter#ConcatAdapter(androidx.recyclerview.widget.ConcatAdapter.Config,%20java.util.List)>
pub fn[T0 : IsConcatAdapter_Config, T1 : @JavaUtil.IsList] ConcatAdapter::new_config_list(
  config : T0,
  adapters : T1,
) -> ConcatAdapter {
  let args = m_concat_adapter__new_config_list.borrow_args(2)
  let held0 = config.as_concat_adapter_config().as_jobject()
  args.set_obj(0, held0)
  let held1 = adapters.as_list().as_jobject()
  args.set_obj(1, held1)
  let made = m_concat_adapter__new_config_list.invoke_new(args)
  m_concat_adapter__new_config_list.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ConcatAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConcatAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_concat_adapter__on_attached_to_recycler_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ConcatAdapter", b"onAttachedToRecyclerView", b"(Landroidx/recyclerview/widget/RecyclerView;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter#onAttachedToRecyclerView(androidx.recyclerview.widget.RecyclerView)>
pub fn[T : IsRecyclerView] ConcatAdapter::on_attached_to_recycler_view(
  self : ConcatAdapter,
  recycler_view : T,
) -> Unit {
  m_concat_adapter__on_attached_to_recycler_view.invoke_void_obj(
    self.0,
    recycler_view.as_recycler_view().as_jobject(),
  )
}

///|
let m_concat_adapter__on_bind_view_holder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ConcatAdapter", b"onBindViewHolder", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter#onBindViewHolder(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20int)>
pub fn[T : IsRecyclerView_ViewHolder] ConcatAdapter::on_bind_view_holder(
  self : ConcatAdapter,
  holder : T,
  position : Int32,
) -> Unit {
  m_concat_adapter__on_bind_view_holder.invoke_void_obj_i32(
    self.0,
    holder.as_recycler_view_view_holder().as_jobject(),
    position,
  )
}

///|
let m_concat_adapter__on_create_view_holder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ConcatAdapter", b"onCreateViewHolder", b"(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter#onCreateViewHolder(android.view.ViewGroup,%20int)>
pub fn[T : @AndroidView.IsViewGroup] ConcatAdapter::on_create_view_holder(
  self : ConcatAdapter,
  parent : T,
  view_type : Int32,
) -> RecyclerView_ViewHolder {
  let args = m_concat_adapter__on_create_view_holder.borrow_args(2)
  let held0 = parent.as_view_group().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, view_type)
  let value = m_concat_adapter__on_create_view_holder.invoke_obj(self.0, args)
  m_concat_adapter__on_create_view_holder.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      RecyclerView_ViewHolder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RecyclerView_ViewHolder::from_jobject(obj)
  }
}

///|
let m_concat_adapter__on_detached_from_recycler_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ConcatAdapter", b"onDetachedFromRecyclerView", b"(Landroidx/recyclerview/widget/RecyclerView;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter#onDetachedFromRecyclerView(androidx.recyclerview.widget.RecyclerView)>
pub fn[T : IsRecyclerView] ConcatAdapter::on_detached_from_recycler_view(
  self : ConcatAdapter,
  recycler_view : T,
) -> Unit {
  m_concat_adapter__on_detached_from_recycler_view.invoke_void_obj(
    self.0,
    recycler_view.as_recycler_view().as_jobject(),
  )
}

///|
let m_concat_adapter__on_failed_to_recycle_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ConcatAdapter", b"onFailedToRecycleView", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter#onFailedToRecycleView(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] ConcatAdapter::on_failed_to_recycle_view(
  self : ConcatAdapter,
  holder : T,
) -> Bool {
  let value = m_concat_adapter__on_failed_to_recycle_view.invoke_bool_obj(
    self.0,
    holder.as_recycler_view_view_holder().as_jobject(),
  )
  value
}

///|
let m_concat_adapter__on_view_attached_to_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ConcatAdapter", b"onViewAttachedToWindow", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter#onViewAttachedToWindow(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] ConcatAdapter::on_view_attached_to_window(
  self : ConcatAdapter,
  holder : T,
) -> Unit {
  m_concat_adapter__on_view_attached_to_window.invoke_void_obj(
    self.0,
    holder.as_recycler_view_view_holder().as_jobject(),
  )
}

///|
let m_concat_adapter__on_view_detached_from_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ConcatAdapter", b"onViewDetachedFromWindow", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter#onViewDetachedFromWindow(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] ConcatAdapter::on_view_detached_from_window(
  self : ConcatAdapter,
  holder : T,
) -> Unit {
  m_concat_adapter__on_view_detached_from_window.invoke_void_obj(
    self.0,
    holder.as_recycler_view_view_holder().as_jobject(),
  )
}

///|
let m_concat_adapter__on_view_recycled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ConcatAdapter", b"onViewRecycled", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter#onViewRecycled(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] ConcatAdapter::on_view_recycled(
  self : ConcatAdapter,
  holder : T,
) -> Unit {
  m_concat_adapter__on_view_recycled.invoke_void_obj(
    self.0,
    holder.as_recycler_view_view_holder().as_jobject(),
  )
}

///|
let m_concat_adapter__remove_adapter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ConcatAdapter", b"removeAdapter", b"(Landroidx/recyclerview/widget/RecyclerView$Adapter;)Z",
  false,
)

///|
/// Removes the given adapter from the adapters list if it exists
/// signature: (Landroidx/recyclerview/widget/RecyclerView$Adapter<+Landroidx/recyclerview/widget/RecyclerView$ViewHolder;>;)Z
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter#removeAdapter(androidx.recyclerview.widget.RecyclerView.Adapter)>
pub fn[T : IsRecyclerView_Adapter] ConcatAdapter::remove_adapter(
  self : ConcatAdapter,
  adapter : T,
) -> Bool {
  let value = m_concat_adapter__remove_adapter.invoke_bool_obj(
    self.0,
    adapter.as_recycler_view_adapter().as_jobject(),
  )
  value
}

///|
let m_concat_adapter__set_has_stable_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ConcatAdapter", b"setHasStableIds", b"(Z)V", false,
)

///|
/// Calling this method is an error and will result in an `UnsupportedOperationException`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter#setHasStableIds(boolean)>
pub fn ConcatAdapter::set_has_stable_ids(
  self : ConcatAdapter,
  has_stable_ids : Bool,
) -> Unit {
  m_concat_adapter__set_has_stable_ids.invoke_void_bool(self.0, has_stable_ids)
}

///|
let m_concat_adapter__set_state_restoration_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ConcatAdapter", b"setStateRestorationPolicy", b"(Landroidx/recyclerview/widget/RecyclerView$Adapter$StateRestorationPolicy;)V",
  false,
)

///|
/// Calling this method is an error and will result in an `UnsupportedOperationException`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter#setStateRestorationPolicy(androidx.recyclerview.widget.RecyclerView.Adapter.StateRestorationPolicy)>
pub fn[T : IsRecyclerView_Adapter_StateRestorationPolicy] ConcatAdapter::set_state_restoration_policy(
  self : ConcatAdapter,
  strategy : T,
) -> Unit {
  m_concat_adapter__set_state_restoration_policy.invoke_void_obj(
    self.0,
    strategy.as_recycler_view_adapter_state_restoration_policy().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ConcatAdapter::cast(
  obj : T,
) -> ConcatAdapter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Called by RecyclerView to display the data at the specified position.
/// signature: (TVH;ILjava/util/List<Ljava/lang/Object;>;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#onBindViewHolder(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20int,%20java.util.List)>
pub fn[T0 : IsRecyclerView_ViewHolder, T2 : @JavaUtil.IsList] ConcatAdapter::on_bind_view_holder_list(
  self : ConcatAdapter,
  holder : T0,
  position : Int32,
  payloads : T2,
) -> Unit {
  let super_ : RecyclerView_Adapter[RecyclerView_ViewHolder] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.on_bind_view_holder_list(
    holder.as_recycler_view_view_holder(),
    position,
    payloads,
  )
}

///|
/// This method calls `#onCreateViewHolder(ViewGroup, int)` to create a new `ViewHolder` and initializes some private fields to be used by RecyclerView.
/// signature: (Landroid/view/ViewGroup;I)TVH;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#createViewHolder(android.view.ViewGroup,%20int)>
pub fn[T : @AndroidView.IsViewGroup] ConcatAdapter::create_view_holder(
  self : ConcatAdapter,
  parent : T,
  view_type : Int32,
) -> RecyclerView_ViewHolder {
  let super_ : RecyclerView_Adapter[RecyclerView_ViewHolder] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.create_view_holder(parent, view_type)
}

///|
/// This method internally calls `#onBindViewHolder(ViewHolder, int)` to update the `ViewHolder` contents with the item at the given position and also sets up some private fields to be
/// signature: (TVH;I)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#bindViewHolder(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20int)>
pub fn[T : IsRecyclerView_ViewHolder] ConcatAdapter::bind_view_holder(
  self : ConcatAdapter,
  holder : T,
  position : Int32,
) -> Unit {
  let super_ : RecyclerView_Adapter[RecyclerView_ViewHolder] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.bind_view_holder(holder.as_recycler_view_view_holder(), position)
}

///|
/// Returns true if this adapter publishes a unique long value that can act as a key for the item at a given position in the data set.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#hasStableIds()>
pub fn ConcatAdapter::has_stable_ids(self : ConcatAdapter) -> Bool {
  let super_ : RecyclerView_Adapter[RecyclerView_ViewHolder] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.has_stable_ids()
}

///|
/// Returns true if one or more observers are attached to this adapter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#hasObservers()>
pub fn ConcatAdapter::has_observers(self : ConcatAdapter) -> Bool {
  let super_ : RecyclerView_Adapter[RecyclerView_ViewHolder] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.has_observers()
}

///|
/// Register a new observer to listen for data changes.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#registerAdapterDataObserver(androidx.recyclerview.widget.RecyclerView.AdapterDataObserver)>
pub fn[T : IsRecyclerView_AdapterDataObserver] ConcatAdapter::register_adapter_data_observer(
  self : ConcatAdapter,
  observer : T,
) -> Unit {
  let super_ : RecyclerView_Adapter[RecyclerView_ViewHolder] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.register_adapter_data_observer(observer)
}

///|
/// Unregister an observer currently listening for data changes.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#unregisterAdapterDataObserver(androidx.recyclerview.widget.RecyclerView.AdapterDataObserver)>
pub fn[T : IsRecyclerView_AdapterDataObserver] ConcatAdapter::unregister_adapter_data_observer(
  self : ConcatAdapter,
  observer : T,
) -> Unit {
  let super_ : RecyclerView_Adapter[RecyclerView_ViewHolder] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.unregister_adapter_data_observer(observer)
}

///|
/// Notify any registered observers that the data set has changed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyDataSetChanged()>
pub fn ConcatAdapter::notify_data_set_changed(self : ConcatAdapter) -> Unit {
  let super_ : RecyclerView_Adapter[RecyclerView_ViewHolder] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.notify_data_set_changed()
}

///|
/// Notify any registered observers that the item at position has changed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemChanged(int)>
pub fn ConcatAdapter::notify_item_changed(
  self : ConcatAdapter,
  position : Int32,
) -> Unit {
  let super_ : RecyclerView_Adapter[RecyclerView_ViewHolder] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.notify_item_changed(position)
}

///|
/// Notify any registered observers that the item at position has changed with an optional payload object.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemChanged(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ConcatAdapter::notify_item_changed_object(
  self : ConcatAdapter,
  position : Int32,
  payload : T?,
) -> Unit {
  let super_ : RecyclerView_Adapter[RecyclerView_ViewHolder] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.notify_item_changed_object(position, payload)
}

///|
/// Notify any registered observers that the itemCount items starting at position positionStart have changed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemRangeChanged(int,%20int)>
pub fn ConcatAdapter::notify_item_range_changed(
  self : ConcatAdapter,
  position_start : Int32,
  item_count : Int32,
) -> Unit {
  let super_ : RecyclerView_Adapter[RecyclerView_ViewHolder] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.notify_item_range_changed(position_start, item_count)
}

///|
/// Notify any registered observers that the itemCount items starting at position positionStart have changed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemRangeChanged(int,%20int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ConcatAdapter::notify_item_range_changed_object(
  self : ConcatAdapter,
  position_start : Int32,
  item_count : Int32,
  payload : T?,
) -> Unit {
  let super_ : RecyclerView_Adapter[RecyclerView_ViewHolder] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.notify_item_range_changed_object(position_start, item_count, payload)
}

///|
/// Notify any registered observers that the item reflected at position has been newly inserted.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemInserted(int)>
pub fn ConcatAdapter::notify_item_inserted(
  self : ConcatAdapter,
  position : Int32,
) -> Unit {
  let super_ : RecyclerView_Adapter[RecyclerView_ViewHolder] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.notify_item_inserted(position)
}

///|
/// Notify any registered observers that the item reflected at fromPosition has been moved to toPosition.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemMoved(int,%20int)>
pub fn ConcatAdapter::notify_item_moved(
  self : ConcatAdapter,
  from_position : Int32,
  to_position : Int32,
) -> Unit {
  let super_ : RecyclerView_Adapter[RecyclerView_ViewHolder] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.notify_item_moved(from_position, to_position)
}

///|
/// Notify any registered observers that the currently reflected itemCount items starting at positionStart have been newly inserted.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemRangeInserted(int,%20int)>
pub fn ConcatAdapter::notify_item_range_inserted(
  self : ConcatAdapter,
  position_start : Int32,
  item_count : Int32,
) -> Unit {
  let super_ : RecyclerView_Adapter[RecyclerView_ViewHolder] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.notify_item_range_inserted(position_start, item_count)
}

///|
/// Notify any registered observers that the item previously located at position has been removed from the data set.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemRemoved(int)>
pub fn ConcatAdapter::notify_item_removed(
  self : ConcatAdapter,
  position : Int32,
) -> Unit {
  let super_ : RecyclerView_Adapter[RecyclerView_ViewHolder] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.notify_item_removed(position)
}

///|
/// Notify any registered observers that the itemCount items previously located at positionStart have been removed from the data set.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemRangeRemoved(int,%20int)>
pub fn ConcatAdapter::notify_item_range_removed(
  self : ConcatAdapter,
  position_start : Int32,
  item_count : Int32,
) -> Unit {
  let super_ : RecyclerView_Adapter[RecyclerView_ViewHolder] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.notify_item_range_removed(position_start, item_count)
}

///|
/// Returns when this Adapter wants to restore the state.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#getStateRestorationPolicy()>
pub fn ConcatAdapter::state_restoration_policy(
  self : ConcatAdapter,
) -> RecyclerView_Adapter_StateRestorationPolicy {
  let super_ : RecyclerView_Adapter[RecyclerView_ViewHolder] = RecyclerView_Adapter::from_jobject(
    self.0,
  )
  super_.state_restoration_policy()
}
