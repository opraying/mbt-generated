///|
/// `ViewHolder` implementation for handling `Fragment`s.
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/adapter/FragmentViewHolder>
/// java: androidx.viewpager2.adapter.FragmentViewHolder
pub struct FragmentViewHolder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FragmentViewHolder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FragmentViewHolder with fn from_jobject(obj) {
  FragmentViewHolder(obj)
}

///|
pub impl @JniRuntime.JavaObject for FragmentViewHolder with fn static_class_name() {
  Some(b"androidx/viewpager2/adapter/FragmentViewHolder")
}

///|
pub impl Eq for FragmentViewHolder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FragmentViewHolder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FragmentViewHolder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FragmentViewHolder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FragmentViewHolder with Eq::{equal, not_equal}

///|
pub extend FragmentViewHolder with Hash::{hash_combine, hash}

///|
pub extend FragmentViewHolder with Show::{output, to_string}

///|
pub impl @debug.Debug for FragmentViewHolder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FragmentViewHolder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FragmentViewHolder with @debug.Debug::{to_repr}

///|
pub(open) trait IsFragmentViewHolder {
  fn as_fragment_view_holder(Self) -> FragmentViewHolder
}

///|
pub impl IsFragmentViewHolder for FragmentViewHolder with fn as_fragment_view_holder(
  self,
) {
  self
}

///|
pub extend FragmentViewHolder with IsFragmentViewHolder::{
  as_fragment_view_holder,
}

///|
pub impl @AndroidxRecyclerviewWidget.IsRecyclerView_ViewHolder for FragmentViewHolder with fn as_recycler_view_view_holder(
  self,
) {
  @AndroidxRecyclerviewWidget.RecyclerView_ViewHolder::from_jobject(self.0)
}

///|
pub extend FragmentViewHolder with @AndroidxRecyclerviewWidget.IsRecyclerView_ViewHolder::{
  as_recycler_view_view_holder,
}

///|
pub impl @JavaLang.IsObject for FragmentViewHolder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FragmentViewHolder with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] FragmentViewHolder::cast(
  obj : T,
) -> FragmentViewHolder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#getPosition()>
pub fn FragmentViewHolder::position(self : FragmentViewHolder) -> Int32 {
  self.as_recycler_view_view_holder().position()
}

///|
/// Returns the position of the ViewHolder in terms of the latest layout pass.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#getLayoutPosition()>
pub fn FragmentViewHolder::layout_position(self : FragmentViewHolder) -> Int32 {
  self.as_recycler_view_view_holder().layout_position()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#getAdapterPosition()>
pub fn FragmentViewHolder::adapter_position(self : FragmentViewHolder) -> Int32 {
  self.as_recycler_view_view_holder().adapter_position()
}

///|
/// Returns the Adapter position of the item represented by this ViewHolder with respect to the `Adapter` that bound it.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#getBindingAdapterPosition()>
pub fn FragmentViewHolder::binding_adapter_position(
  self : FragmentViewHolder,
) -> Int32 {
  self.as_recycler_view_view_holder().binding_adapter_position()
}

///|
/// Returns the Adapter position of the item represented by this ViewHolder with respect to the `RecyclerView`'s `Adapter`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#getAbsoluteAdapterPosition()>
pub fn FragmentViewHolder::absolute_adapter_position(
  self : FragmentViewHolder,
) -> Int32 {
  self.as_recycler_view_view_holder().absolute_adapter_position()
}

///|
/// Returns the `Adapter` that last bound this `ViewHolder`.
/// signature: ()Landroidx/recyclerview/widget/RecyclerView$Adapter<+Landroidx/recyclerview/widget/RecyclerView$ViewHolder;>;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#getBindingAdapter()>
pub fn FragmentViewHolder::binding_adapter(
  self : FragmentViewHolder,
) -> @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
  @AndroidxRecyclerviewWidget.RecyclerView_ViewHolder,
]? {
  self.as_recycler_view_view_holder().binding_adapter()
}

///|
/// When LayoutManager supports animations, RecyclerView tracks 3 positions for ViewHolders to perform animations.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#getOldPosition()>
pub fn FragmentViewHolder::old_position(self : FragmentViewHolder) -> Int32 {
  self.as_recycler_view_view_holder().old_position()
}

///|
/// Returns The itemId represented by this ViewHolder.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#getItemId()>
pub fn FragmentViewHolder::item_id(self : FragmentViewHolder) -> Int64 {
  self.as_recycler_view_view_holder().item_id()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#getItemViewType()>
pub fn FragmentViewHolder::item_view_type(self : FragmentViewHolder) -> Int32 {
  self.as_recycler_view_view_holder().item_view_type()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#toString()>
pub fn FragmentViewHolder::to_string_(self : FragmentViewHolder) -> String? {
  self.as_recycler_view_view_holder().to_string_()
}

///|
/// Informs the recycler whether this item can be recycled.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#setIsRecyclable(boolean)>
pub fn FragmentViewHolder::set_is_recyclable(
  self : FragmentViewHolder,
  recyclable : Bool,
) -> Unit {
  self.as_recycler_view_view_holder().set_is_recyclable(recyclable)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#isRecyclable()>
pub fn FragmentViewHolder::is_recyclable(self : FragmentViewHolder) -> Bool {
  self.as_recycler_view_view_holder().is_recyclable()
}
