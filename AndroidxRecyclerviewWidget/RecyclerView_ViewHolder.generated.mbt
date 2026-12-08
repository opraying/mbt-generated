///|
/// A ViewHolder describes an item view and metadata about its place within the RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder>
/// java: androidx.recyclerview.widget.RecyclerView$ViewHolder
pub struct RecyclerView_ViewHolder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecyclerView_ViewHolder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_ViewHolder with fn from_jobject(
  obj,
) {
  RecyclerView_ViewHolder(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_ViewHolder with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/RecyclerView$ViewHolder")
}

///|
pub impl Eq for RecyclerView_ViewHolder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RecyclerView_ViewHolder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecyclerView_ViewHolder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecyclerView_ViewHolder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecyclerView_ViewHolder with Eq::{equal, not_equal}

///|
pub extend RecyclerView_ViewHolder with Hash::{hash_combine, hash}

///|
pub extend RecyclerView_ViewHolder with Show::{output, to_string}

///|
pub impl @debug.Debug for RecyclerView_ViewHolder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RecyclerView_ViewHolder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecyclerView_ViewHolder with @debug.Debug::{to_repr}

///|
pub(open) trait IsRecyclerView_ViewHolder {
  fn as_recycler_view_view_holder(Self) -> RecyclerView_ViewHolder
}

///|
pub impl IsRecyclerView_ViewHolder for RecyclerView_ViewHolder with fn as_recycler_view_view_holder(
  self,
) {
  self
}

///|
pub extend RecyclerView_ViewHolder with IsRecyclerView_ViewHolder::{
  as_recycler_view_view_holder,
}

///|
pub impl @JavaLang.IsObject for RecyclerView_ViewHolder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecyclerView_ViewHolder with @JavaLang.IsObject::{as_object}

///|
let f_recycler_view_view_holder__item_view : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ViewHolder", b"itemView", b"Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#itemView>
pub fn RecyclerView_ViewHolder::get_item_view(
  self : RecyclerView_ViewHolder,
) -> @AndroidView.View {
  match f_recycler_view_view_holder__item_view.get_obj(self.0) {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.View::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.View::from_jobject(obj)
  }
}

///|
let m_recycler_view_view_holder__absolute_adapter_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ViewHolder", b"getAbsoluteAdapterPosition",
  b"()I", false,
)

///|
/// Returns the Adapter position of the item represented by this ViewHolder with respect to the `RecyclerView`'s `Adapter`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#getAbsoluteAdapterPosition()>
pub fn RecyclerView_ViewHolder::absolute_adapter_position(
  self : RecyclerView_ViewHolder,
) -> Int32 {
  let value = m_recycler_view_view_holder__absolute_adapter_position.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_recycler_view_view_holder__adapter_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ViewHolder", b"getAdapterPosition",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#getAdapterPosition()>
pub fn RecyclerView_ViewHolder::adapter_position(
  self : RecyclerView_ViewHolder,
) -> Int32 {
  let value = m_recycler_view_view_holder__adapter_position.invoke_i32_0(self.0)
  value
}

///|
let m_recycler_view_view_holder__binding_adapter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ViewHolder", b"getBindingAdapter",
  b"()Landroidx/recyclerview/widget/RecyclerView$Adapter;", false,
)

///|
/// Returns the `Adapter` that last bound this `ViewHolder`.
/// signature: ()Landroidx/recyclerview/widget/RecyclerView$Adapter<+Landroidx/recyclerview/widget/RecyclerView$ViewHolder;>;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#getBindingAdapter()>
pub fn RecyclerView_ViewHolder::binding_adapter(
  self : RecyclerView_ViewHolder,
) -> RecyclerView_Adapter[RecyclerView_ViewHolder]? {
  let value = m_recycler_view_view_holder__binding_adapter.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(RecyclerView_Adapter::from_jobject(obj))
  }
}

///|
let m_recycler_view_view_holder__binding_adapter_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ViewHolder", b"getBindingAdapterPosition",
  b"()I", false,
)

///|
/// Returns the Adapter position of the item represented by this ViewHolder with respect to the `Adapter` that bound it.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#getBindingAdapterPosition()>
pub fn RecyclerView_ViewHolder::binding_adapter_position(
  self : RecyclerView_ViewHolder,
) -> Int32 {
  let value = m_recycler_view_view_holder__binding_adapter_position.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_recycler_view_view_holder__is_recyclable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ViewHolder", b"isRecyclable", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#isRecyclable()>
pub fn RecyclerView_ViewHolder::is_recyclable(
  self : RecyclerView_ViewHolder,
) -> Bool {
  let value = m_recycler_view_view_holder__is_recyclable.invoke_bool_0(self.0)
  value
}

///|
let m_recycler_view_view_holder__item_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ViewHolder", b"getItemId", b"()J",
  false,
)

///|
/// Returns The itemId represented by this ViewHolder.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#getItemId()>
pub fn RecyclerView_ViewHolder::item_id(
  self : RecyclerView_ViewHolder,
) -> Int64 {
  let value = m_recycler_view_view_holder__item_id.invoke_i64_0(self.0)
  value
}

///|
let m_recycler_view_view_holder__item_view_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ViewHolder", b"getItemViewType", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#getItemViewType()>
pub fn RecyclerView_ViewHolder::item_view_type(
  self : RecyclerView_ViewHolder,
) -> Int32 {
  let value = m_recycler_view_view_holder__item_view_type.invoke_i32_0(self.0)
  value
}

///|
let m_recycler_view_view_holder__layout_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ViewHolder", b"getLayoutPosition",
  b"()I", false,
)

///|
/// Returns the position of the ViewHolder in terms of the latest layout pass.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#getLayoutPosition()>
pub fn RecyclerView_ViewHolder::layout_position(
  self : RecyclerView_ViewHolder,
) -> Int32 {
  let value = m_recycler_view_view_holder__layout_position.invoke_i32_0(self.0)
  value
}

///|
let m_recycler_view_view_holder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ViewHolder", b"<init>", b"(Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#ViewHolder(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView_ViewHolder::new(
  item_view : T,
) -> RecyclerView_ViewHolder {
  let made = m_recycler_view_view_holder__new.invoke_new_obj(
    item_view.as_view().as_jobject(),
  )
  match made {
    Some(obj) => RecyclerView_ViewHolder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RecyclerView_ViewHolder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_recycler_view_view_holder__old_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ViewHolder", b"getOldPosition", b"()I",
  false,
)

///|
/// When LayoutManager supports animations, RecyclerView tracks 3 positions for ViewHolders to perform animations.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#getOldPosition()>
pub fn RecyclerView_ViewHolder::old_position(
  self : RecyclerView_ViewHolder,
) -> Int32 {
  let value = m_recycler_view_view_holder__old_position.invoke_i32_0(self.0)
  value
}

///|
let m_recycler_view_view_holder__position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ViewHolder", b"getPosition", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#getPosition()>
pub fn RecyclerView_ViewHolder::position(
  self : RecyclerView_ViewHolder,
) -> Int32 {
  let value = m_recycler_view_view_holder__position.invoke_i32_0(self.0)
  value
}

///|
let m_recycler_view_view_holder__set_is_recyclable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ViewHolder", b"setIsRecyclable", b"(Z)V",
  false,
)

///|
/// Informs the recycler whether this item can be recycled.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#setIsRecyclable(boolean)>
pub fn RecyclerView_ViewHolder::set_is_recyclable(
  self : RecyclerView_ViewHolder,
  recyclable : Bool,
) -> Unit {
  m_recycler_view_view_holder__set_is_recyclable.invoke_void_bool(
    self.0,
    recyclable,
  )
}

///|
let m_recycler_view_view_holder__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ViewHolder", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewHolder#toString()>
pub fn RecyclerView_ViewHolder::to_string_(
  self : RecyclerView_ViewHolder,
) -> String? {
  let value = m_recycler_view_view_holder__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] RecyclerView_ViewHolder::cast(
  obj : T,
) -> RecyclerView_ViewHolder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
let m_recycler_view_view_holder_impl_new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"mbt/sub/androidx/recyclerview/widget/RecyclerView$ViewHolder", b"<init>", b"(JLandroid/view/View;)V",
  false,
)

///|
/// A new `mbt.sub.androidx.recyclerview.widget.RecyclerView$ViewHolder`: this abstract class has no abstract methods.
pub fn RecyclerView_ViewHolder::new_subclass(
  item_view : @AndroidView.View,
) -> RecyclerView_ViewHolder raise @JniRuntime.JniError {
  let handle = 0L
  let args = @JniRuntime.Args::make(2)
  args.set_i64(0, handle)
  let held0 = item_view.as_jobject()
  args.set_obj(1, held0)
  let made = m_recycler_view_view_holder_impl_new.invoke_new(args)
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => RecyclerView_ViewHolder::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.JniError::Missing
    }
  }
}

///|
/// `mbt.sub.androidx.recyclerview.widget.RecyclerView$ViewHolder`, for `Class` arguments and manifests.
pub fn RecyclerView_ViewHolder::impl_class_name() -> String {
  "mbt.sub.androidx.recyclerview.widget.RecyclerView$ViewHolder"
}
