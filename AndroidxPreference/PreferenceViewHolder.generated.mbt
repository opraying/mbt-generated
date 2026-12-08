///|
/// A `RecyclerView.ViewHolder` class which caches views associated with the default `Preference` layouts.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceViewHolder>
/// java: androidx.preference.PreferenceViewHolder
pub struct PreferenceViewHolder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PreferenceViewHolder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PreferenceViewHolder with fn from_jobject(
  obj,
) {
  PreferenceViewHolder(obj)
}

///|
pub impl @JniRuntime.JavaObject for PreferenceViewHolder with fn static_class_name() {
  Some(b"androidx/preference/PreferenceViewHolder")
}

///|
pub impl Eq for PreferenceViewHolder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PreferenceViewHolder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PreferenceViewHolder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PreferenceViewHolder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PreferenceViewHolder with Eq::{equal, not_equal}

///|
pub extend PreferenceViewHolder with Hash::{hash_combine, hash}

///|
pub extend PreferenceViewHolder with Show::{output, to_string}

///|
pub impl @debug.Debug for PreferenceViewHolder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PreferenceViewHolder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PreferenceViewHolder with @debug.Debug::{to_repr}

///|
pub(open) trait IsPreferenceViewHolder {
  fn as_preference_view_holder(Self) -> PreferenceViewHolder
}

///|
pub impl IsPreferenceViewHolder for PreferenceViewHolder with fn as_preference_view_holder(
  self,
) {
  self
}

///|
pub extend PreferenceViewHolder with IsPreferenceViewHolder::{
  as_preference_view_holder,
}

///|
pub impl @AndroidxRecyclerviewWidget.IsRecyclerView_ViewHolder for PreferenceViewHolder with fn as_recycler_view_view_holder(
  self,
) {
  @AndroidxRecyclerviewWidget.RecyclerView_ViewHolder::from_jobject(self.0)
}

///|
pub extend PreferenceViewHolder with @AndroidxRecyclerviewWidget.IsRecyclerView_ViewHolder::{
  as_recycler_view_view_holder,
}

///|
pub impl @JavaLang.IsObject for PreferenceViewHolder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PreferenceViewHolder with @JavaLang.IsObject::{as_object}

///|
let m_preference_view_holder__create_instance_for_tests : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceViewHolder", b"createInstanceForTests", b"(Landroid/view/View;)Landroidx/preference/PreferenceViewHolder;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceViewHolder#createInstanceForTests(android.view.View)>
pub fn[T : @AndroidView.IsView] PreferenceViewHolder::create_instance_for_tests(
  item_view : T,
) -> PreferenceViewHolder {
  let value = m_preference_view_holder__create_instance_for_tests.invoke_static_obj_obj(
    item_view.as_view().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PreferenceViewHolder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PreferenceViewHolder::from_jobject(obj)
  }
}

///|
let m_preference_view_holder__find_view_by_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceViewHolder", b"findViewById", b"(I)Landroid/view/View;",
  false,
)

///|
/// Returns a cached reference to a subview managed by this object.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceViewHolder#findViewById(int)>
pub fn PreferenceViewHolder::find_view_by_id(
  self : PreferenceViewHolder,
  id : Int32,
) -> @AndroidView.View? {
  let value = m_preference_view_holder__find_view_by_id.invoke_obj_i32(
    self.0,
    id,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_preference_view_holder__is_divider_allowed_above : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceViewHolder", b"isDividerAllowedAbove", b"()Z",
  false,
)

///|
/// Dividers are only drawn between items if both items allow it, or above the first and below the last item if that item allows it.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceViewHolder#isDividerAllowedAbove()>
pub fn PreferenceViewHolder::is_divider_allowed_above(
  self : PreferenceViewHolder,
) -> Bool {
  let value = m_preference_view_holder__is_divider_allowed_above.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_preference_view_holder__is_divider_allowed_below : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceViewHolder", b"isDividerAllowedBelow", b"()Z",
  false,
)

///|
/// Dividers are only drawn between items if both items allow it, or above the first and below the last item if that item allows it.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceViewHolder#isDividerAllowedBelow()>
pub fn PreferenceViewHolder::is_divider_allowed_below(
  self : PreferenceViewHolder,
) -> Bool {
  let value = m_preference_view_holder__is_divider_allowed_below.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_preference_view_holder__set_divider_allowed_above : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceViewHolder", b"setDividerAllowedAbove", b"(Z)V",
  false,
)

///|
/// Dividers are only drawn between items if both items allow it, or above the first and below the last item if that item allows it.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceViewHolder#setDividerAllowedAbove(boolean)>
pub fn PreferenceViewHolder::set_divider_allowed_above(
  self : PreferenceViewHolder,
  allowed : Bool,
) -> Unit {
  m_preference_view_holder__set_divider_allowed_above.invoke_void_bool(
    self.0,
    allowed,
  )
}

///|
let m_preference_view_holder__set_divider_allowed_below : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceViewHolder", b"setDividerAllowedBelow", b"(Z)V",
  false,
)

///|
/// Dividers are only drawn between items if both items allow it, or above the first and below the last item if that item allows it.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceViewHolder#setDividerAllowedBelow(boolean)>
pub fn PreferenceViewHolder::set_divider_allowed_below(
  self : PreferenceViewHolder,
  allowed : Bool,
) -> Unit {
  m_preference_view_holder__set_divider_allowed_below.invoke_void_bool(
    self.0,
    allowed,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] PreferenceViewHolder::cast(
  obj : T,
) -> PreferenceViewHolder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#getPosition()>
pub fn PreferenceViewHolder::position(self : PreferenceViewHolder) -> Int32 {
  self.as_recycler_view_view_holder().position()
}

///|
/// Returns the position of the ViewHolder in terms of the latest layout pass.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#getLayoutPosition()>
pub fn PreferenceViewHolder::layout_position(
  self : PreferenceViewHolder,
) -> Int32 {
  self.as_recycler_view_view_holder().layout_position()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#getAdapterPosition()>
pub fn PreferenceViewHolder::adapter_position(
  self : PreferenceViewHolder,
) -> Int32 {
  self.as_recycler_view_view_holder().adapter_position()
}

///|
/// Returns the Adapter position of the item represented by this ViewHolder with respect to the `Adapter` that bound it.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#getBindingAdapterPosition()>
pub fn PreferenceViewHolder::binding_adapter_position(
  self : PreferenceViewHolder,
) -> Int32 {
  self.as_recycler_view_view_holder().binding_adapter_position()
}

///|
/// Returns the Adapter position of the item represented by this ViewHolder with respect to the `RecyclerView`'s `Adapter`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#getAbsoluteAdapterPosition()>
pub fn PreferenceViewHolder::absolute_adapter_position(
  self : PreferenceViewHolder,
) -> Int32 {
  self.as_recycler_view_view_holder().absolute_adapter_position()
}

///|
/// Returns the `Adapter` that last bound this `ViewHolder`.
/// signature: ()Landroidx/recyclerview/widget/RecyclerView$Adapter<+Landroidx/recyclerview/widget/RecyclerView$ViewHolder;>;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#getBindingAdapter()>
pub fn PreferenceViewHolder::binding_adapter(
  self : PreferenceViewHolder,
) -> @AndroidxRecyclerviewWidget.RecyclerView_Adapter[
  @AndroidxRecyclerviewWidget.RecyclerView_ViewHolder,
]? {
  self.as_recycler_view_view_holder().binding_adapter()
}

///|
/// When LayoutManager supports animations, RecyclerView tracks 3 positions for ViewHolders to perform animations.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#getOldPosition()>
pub fn PreferenceViewHolder::old_position(self : PreferenceViewHolder) -> Int32 {
  self.as_recycler_view_view_holder().old_position()
}

///|
/// Returns The itemId represented by this ViewHolder.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#getItemId()>
pub fn PreferenceViewHolder::item_id(self : PreferenceViewHolder) -> Int64 {
  self.as_recycler_view_view_holder().item_id()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#getItemViewType()>
pub fn PreferenceViewHolder::item_view_type(
  self : PreferenceViewHolder,
) -> Int32 {
  self.as_recycler_view_view_holder().item_view_type()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#toString()>
pub fn PreferenceViewHolder::to_string_(self : PreferenceViewHolder) -> String? {
  self.as_recycler_view_view_holder().to_string_()
}

///|
/// Informs the recycler whether this item can be recycled.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#setIsRecyclable(boolean)>
pub fn PreferenceViewHolder::set_is_recyclable(
  self : PreferenceViewHolder,
  recyclable : Bool,
) -> Unit {
  self.as_recycler_view_view_holder().set_is_recyclable(recyclable)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#isRecyclable()>
pub fn PreferenceViewHolder::is_recyclable(self : PreferenceViewHolder) -> Bool {
  self.as_recycler_view_view_holder().is_recyclable()
}
