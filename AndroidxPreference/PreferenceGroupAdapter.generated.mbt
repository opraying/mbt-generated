///|
/// An adapter that connects a `RecyclerView` to the `Preference`s contained in an associated `PreferenceGroup`.
/// signature: Landroidx/recyclerview/widget/RecyclerView$Adapter<Landroidx/preference/PreferenceViewHolder;>;Landroidx/preference/Preference$OnPreferenceChangeInternalListener;Landroidx/preference/PreferenceGroup$PreferencePositionCallback;
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroupAdapter>
/// java: androidx.preference.PreferenceGroupAdapter
pub struct PreferenceGroupAdapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PreferenceGroupAdapter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PreferenceGroupAdapter with fn from_jobject(
  obj,
) {
  PreferenceGroupAdapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for PreferenceGroupAdapter with fn static_class_name() {
  Some(b"androidx/preference/PreferenceGroupAdapter")
}

///|
pub impl Eq for PreferenceGroupAdapter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PreferenceGroupAdapter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PreferenceGroupAdapter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PreferenceGroupAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PreferenceGroupAdapter with Eq::{equal, not_equal}

///|
pub extend PreferenceGroupAdapter with Hash::{hash_combine, hash}

///|
pub extend PreferenceGroupAdapter with Show::{output, to_string}

///|
pub impl @debug.Debug for PreferenceGroupAdapter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PreferenceGroupAdapter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PreferenceGroupAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsPreferenceGroupAdapter {
  fn as_preference_group_adapter(Self) -> PreferenceGroupAdapter
}

///|
pub impl IsPreferenceGroupAdapter for PreferenceGroupAdapter with fn as_preference_group_adapter(
  self,
) {
  self
}

///|
pub extend PreferenceGroupAdapter with IsPreferenceGroupAdapter::{
  as_preference_group_adapter,
}

///|
pub impl IsPreferenceGroup_PreferencePositionCallback for PreferenceGroupAdapter with fn as_preference_group_preference_position_callback(
  self,
) {
  PreferenceGroup_PreferencePositionCallback::from_jobject(self.0)
}

///|
pub extend PreferenceGroupAdapter with IsPreferenceGroup_PreferencePositionCallback::{
  as_preference_group_preference_position_callback,
}

///|
pub impl @AndroidxRecyclerviewWidget.IsRecyclerView_Adapter for PreferenceGroupAdapter with fn as_recycler_view_adapter(
  self,
) {
  @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
}

///|
pub extend PreferenceGroupAdapter with @AndroidxRecyclerviewWidget.IsRecyclerView_Adapter::{
  as_recycler_view_adapter,
}

///|
pub impl @JavaLang.IsObject for PreferenceGroupAdapter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PreferenceGroupAdapter with @JavaLang.IsObject::{as_object}

///|
let m_preference_group_adapter__get_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroupAdapter", b"getItem", b"(I)Landroidx/preference/Preference;",
  false,
)

///|
/// Returns the `Preference` at the given position
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroupAdapter#getItem(int)>
pub fn PreferenceGroupAdapter::get_item(
  self : PreferenceGroupAdapter,
  position : Int32,
) -> Preference? {
  let value = m_preference_group_adapter__get_item.invoke_obj_i32(
    self.0,
    position,
  )
  match value {
    None => None
    Some(obj) => Some(Preference::from_jobject(obj))
  }
}

///|
let m_preference_group_adapter__get_item_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroupAdapter", b"getItemId", b"(I)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroupAdapter#getItemId(int)>
pub fn PreferenceGroupAdapter::get_item_id(
  self : PreferenceGroupAdapter,
  position : Int32,
) -> Int64 {
  let value = m_preference_group_adapter__get_item_id.invoke_i64_i32(
    self.0,
    position,
  )
  value
}

///|
let m_preference_group_adapter__get_item_view_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroupAdapter", b"getItemViewType", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroupAdapter#getItemViewType(int)>
pub fn PreferenceGroupAdapter::get_item_view_type(
  self : PreferenceGroupAdapter,
  position : Int32,
) -> Int32 {
  let value = m_preference_group_adapter__get_item_view_type.invoke_i32_i32(
    self.0,
    position,
  )
  value
}

///|
let m_preference_group_adapter__get_preference_adapter_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroupAdapter", b"getPreferenceAdapterPosition",
  b"(Landroidx/preference/Preference;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroupAdapter#getPreferenceAdapterPosition(androidx.preference.Preference)>
pub fn[T : IsPreference] PreferenceGroupAdapter::get_preference_adapter_position(
  self : PreferenceGroupAdapter,
  preference : T,
) -> Int32 {
  let value = m_preference_group_adapter__get_preference_adapter_position.invoke_i32_obj(
    self.0,
    preference.as_preference().as_jobject(),
  )
  value
}

///|
let m_preference_group_adapter__get_preference_adapter_position_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroupAdapter", b"getPreferenceAdapterPosition",
  b"(Ljava/lang/String;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroupAdapter#getPreferenceAdapterPosition(java.lang.String)>
pub fn PreferenceGroupAdapter::get_preference_adapter_position_string(
  self : PreferenceGroupAdapter,
  key : String,
) -> Int32 {
  let args = m_preference_group_adapter__get_preference_adapter_position_string.borrow_args(
    1,
  )
  args.set_string(0, key)
  let value = m_preference_group_adapter__get_preference_adapter_position_string.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_preference_group_adapter__get_preference_adapter_position_string.release_args()
  value
}

///|
let m_preference_group_adapter__item_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroupAdapter", b"getItemCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroupAdapter#getItemCount()>
pub fn PreferenceGroupAdapter::item_count(
  self : PreferenceGroupAdapter,
) -> Int32 {
  let value = m_preference_group_adapter__item_count.invoke_i32_0(self.0)
  value
}

///|
let m_preference_group_adapter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroupAdapter", b"<init>", b"(Landroidx/preference/PreferenceGroup;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroupAdapter#PreferenceGroupAdapter(androidx.preference.PreferenceGroup)>
pub fn[T : IsPreferenceGroup] PreferenceGroupAdapter::new(
  preference_group : T,
) -> PreferenceGroupAdapter {
  let made = m_preference_group_adapter__new.invoke_new_obj(
    preference_group.as_preference_group().as_jobject(),
  )
  match made {
    Some(obj) => PreferenceGroupAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PreferenceGroupAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_preference_group_adapter__on_bind_view_holder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroupAdapter", b"onBindViewHolder", b"(Landroidx/preference/PreferenceViewHolder;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroupAdapter#onBindViewHolder(androidx.preference.PreferenceViewHolder,%20int)>
pub fn[T : IsPreferenceViewHolder] PreferenceGroupAdapter::on_bind_view_holder(
  self : PreferenceGroupAdapter,
  holder : T,
  position : Int32,
) -> Unit {
  m_preference_group_adapter__on_bind_view_holder.invoke_void_obj_i32(
    self.0,
    holder.as_preference_view_holder().as_jobject(),
    position,
  )
}

///|
let m_preference_group_adapter__on_create_view_holder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroupAdapter", b"onCreateViewHolder", b"(Landroid/view/ViewGroup;I)Landroidx/preference/PreferenceViewHolder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroupAdapter#onCreateViewHolder(android.view.ViewGroup,%20int)>
pub fn[T : @AndroidView.IsViewGroup] PreferenceGroupAdapter::on_create_view_holder(
  self : PreferenceGroupAdapter,
  parent : T,
  view_type : Int32,
) -> PreferenceViewHolder {
  let args = m_preference_group_adapter__on_create_view_holder.borrow_args(2)
  let held0 = parent.as_view_group().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, view_type)
  let value = m_preference_group_adapter__on_create_view_holder.invoke_obj(
    self.0,
    args,
  )
  m_preference_group_adapter__on_create_view_holder.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      PreferenceViewHolder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PreferenceViewHolder::from_jobject(obj)
  }
}

///|
let m_preference_group_adapter__on_preference_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroupAdapter", b"onPreferenceChange", b"(Landroidx/preference/Preference;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroupAdapter#onPreferenceChange(androidx.preference.Preference)>
pub fn[T : IsPreference] PreferenceGroupAdapter::on_preference_change(
  self : PreferenceGroupAdapter,
  preference : T,
) -> Unit {
  m_preference_group_adapter__on_preference_change.invoke_void_obj(
    self.0,
    preference.as_preference().as_jobject(),
  )
}

///|
let m_preference_group_adapter__on_preference_hierarchy_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroupAdapter", b"onPreferenceHierarchyChange",
  b"(Landroidx/preference/Preference;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroupAdapter#onPreferenceHierarchyChange(androidx.preference.Preference)>
pub fn[T : IsPreference] PreferenceGroupAdapter::on_preference_hierarchy_change(
  self : PreferenceGroupAdapter,
  preference : T,
) -> Unit {
  m_preference_group_adapter__on_preference_hierarchy_change.invoke_void_obj(
    self.0,
    preference.as_preference().as_jobject(),
  )
}

///|
let m_preference_group_adapter__on_preference_visibility_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroupAdapter", b"onPreferenceVisibilityChange",
  b"(Landroidx/preference/Preference;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroupAdapter#onPreferenceVisibilityChange(androidx.preference.Preference)>
pub fn[T : IsPreference] PreferenceGroupAdapter::on_preference_visibility_change(
  self : PreferenceGroupAdapter,
  preference : T,
) -> Unit {
  m_preference_group_adapter__on_preference_visibility_change.invoke_void_obj(
    self.0,
    preference.as_preference().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] PreferenceGroupAdapter::cast(
  obj : T,
) -> PreferenceGroupAdapter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Called by RecyclerView to display the data at the specified position.
/// signature: (TVH;ILjava/util/List<Ljava/lang/Object;>;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#onBindViewHolder(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20int,%20java.util.List)>
pub fn[T0 : IsPreferenceViewHolder, T2 : @JavaUtil.IsList] PreferenceGroupAdapter::on_bind_view_holder_list(
  self : PreferenceGroupAdapter,
  holder : T0,
  position : Int32,
  payloads : T2,
) -> Unit {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    PreferenceViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.on_bind_view_holder_list(
    holder.as_preference_view_holder(),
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
] PreferenceGroupAdapter::find_relative_adapter_position_in(
  self : PreferenceGroupAdapter,
  adapter : T0,
  view_holder : T1,
  local_position : Int32,
) -> Int32 {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    PreferenceViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.find_relative_adapter_position_in(adapter, view_holder, local_position)
}

///|
/// This method calls `#onCreateViewHolder(ViewGroup, int)` to create a new `ViewHolder` and initializes some private fields to be used by RecyclerView.
/// signature: (Landroid/view/ViewGroup;I)TVH;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#createViewHolder(android.view.ViewGroup,%20int)>
pub fn[T : @AndroidView.IsViewGroup] PreferenceGroupAdapter::create_view_holder(
  self : PreferenceGroupAdapter,
  parent : T,
  view_type : Int32,
) -> PreferenceViewHolder {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    PreferenceViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.create_view_holder(parent, view_type)
}

///|
/// This method internally calls `#onBindViewHolder(ViewHolder, int)` to update the `ViewHolder` contents with the item at the given position and also sets up some private fields to be
/// signature: (TVH;I)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#bindViewHolder(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20int)>
pub fn[T : IsPreferenceViewHolder] PreferenceGroupAdapter::bind_view_holder(
  self : PreferenceGroupAdapter,
  holder : T,
  position : Int32,
) -> Unit {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    PreferenceViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.bind_view_holder(holder.as_preference_view_holder(), position)
}

///|
/// Indicates whether each item in the data set can be represented with a unique identifier of type `java.lang.Long`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#setHasStableIds(boolean)>
pub fn PreferenceGroupAdapter::set_has_stable_ids(
  self : PreferenceGroupAdapter,
  has_stable_ids : Bool,
) -> Unit {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    PreferenceViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.set_has_stable_ids(has_stable_ids)
}

///|
/// Returns true if this adapter publishes a unique long value that can act as a key for the item at a given position in the data set.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#hasStableIds()>
pub fn PreferenceGroupAdapter::has_stable_ids(
  self : PreferenceGroupAdapter,
) -> Bool {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    PreferenceViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.has_stable_ids()
}

///|
/// Called when a view created by this adapter has been recycled.
/// signature: (TVH;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#onViewRecycled(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsPreferenceViewHolder] PreferenceGroupAdapter::on_view_recycled(
  self : PreferenceGroupAdapter,
  holder : T,
) -> Unit {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    PreferenceViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.on_view_recycled(holder.as_preference_view_holder())
}

///|
/// Called by the RecyclerView if a ViewHolder created by this Adapter cannot be recycled due to its transient state.
/// signature: (TVH;)Z
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#onFailedToRecycleView(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsPreferenceViewHolder] PreferenceGroupAdapter::on_failed_to_recycle_view(
  self : PreferenceGroupAdapter,
  holder : T,
) -> Bool {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    PreferenceViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.on_failed_to_recycle_view(holder.as_preference_view_holder())
}

///|
/// Called when a view created by this adapter has been attached to a window.
/// signature: (TVH;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#onViewAttachedToWindow(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsPreferenceViewHolder] PreferenceGroupAdapter::on_view_attached_to_window(
  self : PreferenceGroupAdapter,
  holder : T,
) -> Unit {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    PreferenceViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.on_view_attached_to_window(holder.as_preference_view_holder())
}

///|
/// Called when a view created by this adapter has been detached from its window.
/// signature: (TVH;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#onViewDetachedFromWindow(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsPreferenceViewHolder] PreferenceGroupAdapter::on_view_detached_from_window(
  self : PreferenceGroupAdapter,
  holder : T,
) -> Unit {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    PreferenceViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.on_view_detached_from_window(holder.as_preference_view_holder())
}

///|
/// Returns true if one or more observers are attached to this adapter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#hasObservers()>
pub fn PreferenceGroupAdapter::has_observers(
  self : PreferenceGroupAdapter,
) -> Bool {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    PreferenceViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.has_observers()
}

///|
/// Register a new observer to listen for data changes.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#registerAdapterDataObserver(androidx.recyclerview.widget.RecyclerView.AdapterDataObserver)>
pub fn[T : @AndroidxRecyclerviewWidget.IsRecyclerView_AdapterDataObserver] PreferenceGroupAdapter::register_adapter_data_observer(
  self : PreferenceGroupAdapter,
  observer : T,
) -> Unit {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    PreferenceViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.register_adapter_data_observer(observer)
}

///|
/// Unregister an observer currently listening for data changes.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#unregisterAdapterDataObserver(androidx.recyclerview.widget.RecyclerView.AdapterDataObserver)>
pub fn[T : @AndroidxRecyclerviewWidget.IsRecyclerView_AdapterDataObserver] PreferenceGroupAdapter::unregister_adapter_data_observer(
  self : PreferenceGroupAdapter,
  observer : T,
) -> Unit {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    PreferenceViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.unregister_adapter_data_observer(observer)
}

///|
/// Called by RecyclerView when it starts observing this Adapter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#onAttachedToRecyclerView(androidx.recyclerview.widget.RecyclerView)>
pub fn[T : @AndroidxRecyclerviewWidget.IsRecyclerView] PreferenceGroupAdapter::on_attached_to_recycler_view(
  self : PreferenceGroupAdapter,
  recycler_view : T,
) -> Unit {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    PreferenceViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.on_attached_to_recycler_view(recycler_view)
}

///|
/// Called by RecyclerView when it stops observing this Adapter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#onDetachedFromRecyclerView(androidx.recyclerview.widget.RecyclerView)>
pub fn[T : @AndroidxRecyclerviewWidget.IsRecyclerView] PreferenceGroupAdapter::on_detached_from_recycler_view(
  self : PreferenceGroupAdapter,
  recycler_view : T,
) -> Unit {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    PreferenceViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.on_detached_from_recycler_view(recycler_view)
}

///|
/// Notify any registered observers that the data set has changed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyDataSetChanged()>
pub fn PreferenceGroupAdapter::notify_data_set_changed(
  self : PreferenceGroupAdapter,
) -> Unit {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    PreferenceViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.notify_data_set_changed()
}

///|
/// Notify any registered observers that the item at position has changed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemChanged(int)>
pub fn PreferenceGroupAdapter::notify_item_changed(
  self : PreferenceGroupAdapter,
  position : Int32,
) -> Unit {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    PreferenceViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.notify_item_changed(position)
}

///|
/// Notify any registered observers that the item at position has changed with an optional payload object.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemChanged(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PreferenceGroupAdapter::notify_item_changed_object(
  self : PreferenceGroupAdapter,
  position : Int32,
  payload : T?,
) -> Unit {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    PreferenceViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.notify_item_changed_object(position, payload)
}

///|
/// Notify any registered observers that the itemCount items starting at position positionStart have changed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemRangeChanged(int,%20int)>
pub fn PreferenceGroupAdapter::notify_item_range_changed(
  self : PreferenceGroupAdapter,
  position_start : Int32,
  item_count : Int32,
) -> Unit {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    PreferenceViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.notify_item_range_changed(position_start, item_count)
}

///|
/// Notify any registered observers that the itemCount items starting at position positionStart have changed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemRangeChanged(int,%20int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PreferenceGroupAdapter::notify_item_range_changed_object(
  self : PreferenceGroupAdapter,
  position_start : Int32,
  item_count : Int32,
  payload : T?,
) -> Unit {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    PreferenceViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.notify_item_range_changed_object(position_start, item_count, payload)
}

///|
/// Notify any registered observers that the item reflected at position has been newly inserted.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemInserted(int)>
pub fn PreferenceGroupAdapter::notify_item_inserted(
  self : PreferenceGroupAdapter,
  position : Int32,
) -> Unit {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    PreferenceViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.notify_item_inserted(position)
}

///|
/// Notify any registered observers that the item reflected at fromPosition has been moved to toPosition.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemMoved(int,%20int)>
pub fn PreferenceGroupAdapter::notify_item_moved(
  self : PreferenceGroupAdapter,
  from_position : Int32,
  to_position : Int32,
) -> Unit {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    PreferenceViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.notify_item_moved(from_position, to_position)
}

///|
/// Notify any registered observers that the currently reflected itemCount items starting at positionStart have been newly inserted.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemRangeInserted(int,%20int)>
pub fn PreferenceGroupAdapter::notify_item_range_inserted(
  self : PreferenceGroupAdapter,
  position_start : Int32,
  item_count : Int32,
) -> Unit {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    PreferenceViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.notify_item_range_inserted(position_start, item_count)
}

///|
/// Notify any registered observers that the item previously located at position has been removed from the data set.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemRemoved(int)>
pub fn PreferenceGroupAdapter::notify_item_removed(
  self : PreferenceGroupAdapter,
  position : Int32,
) -> Unit {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    PreferenceViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.notify_item_removed(position)
}

///|
/// Notify any registered observers that the itemCount items previously located at positionStart have been removed from the data set.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#notifyItemRangeRemoved(int,%20int)>
pub fn PreferenceGroupAdapter::notify_item_range_removed(
  self : PreferenceGroupAdapter,
  position_start : Int32,
  item_count : Int32,
) -> Unit {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    PreferenceViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.notify_item_range_removed(position_start, item_count)
}

///|
/// Sets the state restoration strategy for the Adapter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#setStateRestorationPolicy(androidx.recyclerview.widget.RecyclerView.Adapter.StateRestorationPolicy)>
pub fn[
  T : @AndroidxRecyclerviewWidget.IsRecyclerView_Adapter_StateRestorationPolicy,
] PreferenceGroupAdapter::set_state_restoration_policy(
  self : PreferenceGroupAdapter,
  strategy : T,
) -> Unit {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    PreferenceViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.set_state_restoration_policy(strategy)
}

///|
/// Returns when this Adapter wants to restore the state.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter#getStateRestorationPolicy()>
pub fn PreferenceGroupAdapter::state_restoration_policy(
  self : PreferenceGroupAdapter,
) -> @AndroidxRecyclerviewWidget.RecyclerView_Adapter_StateRestorationPolicy {
  let super_ : @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
    PreferenceViewHolder,
  ] = @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(self.0)
  super_.state_restoration_policy()
}
