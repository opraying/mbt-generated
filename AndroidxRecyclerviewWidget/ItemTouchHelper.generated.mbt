///|
/// This is a utility class to add swipe to dismiss and drag & drop support to RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper>
/// java: androidx.recyclerview.widget.ItemTouchHelper
pub struct ItemTouchHelper(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ItemTouchHelper with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ItemTouchHelper with fn from_jobject(obj) {
  ItemTouchHelper(obj)
}

///|
pub impl @JniRuntime.JavaObject for ItemTouchHelper with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/ItemTouchHelper")
}

///|
pub impl Eq for ItemTouchHelper with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ItemTouchHelper with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ItemTouchHelper with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ItemTouchHelper with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ItemTouchHelper with Eq::{equal, not_equal}

///|
pub extend ItemTouchHelper with Hash::{hash_combine, hash}

///|
pub extend ItemTouchHelper with Show::{output, to_string}

///|
pub impl @debug.Debug for ItemTouchHelper with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ItemTouchHelper",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ItemTouchHelper with @debug.Debug::{to_repr}

///|
pub(open) trait IsItemTouchHelper {
  fn as_item_touch_helper(Self) -> ItemTouchHelper
}

///|
pub impl IsItemTouchHelper for ItemTouchHelper with fn as_item_touch_helper(
  self,
) {
  self
}

///|
pub extend ItemTouchHelper with IsItemTouchHelper::{as_item_touch_helper}

///|
pub impl IsRecyclerView_ItemDecoration for ItemTouchHelper with fn as_recycler_view_item_decoration(
  self,
) {
  RecyclerView_ItemDecoration::from_jobject(self.0)
}

///|
pub extend ItemTouchHelper with IsRecyclerView_ItemDecoration::{
  as_recycler_view_item_decoration,
}

///|
pub impl IsRecyclerView_OnChildAttachStateChangeListener for ItemTouchHelper with fn as_recycler_view_on_child_attach_state_change_listener(
  self,
) {
  RecyclerView_OnChildAttachStateChangeListener::from_jobject(self.0)
}

///|
pub extend ItemTouchHelper with IsRecyclerView_OnChildAttachStateChangeListener::{
  as_recycler_view_on_child_attach_state_change_listener,
}

///|
pub impl @JavaLang.IsObject for ItemTouchHelper with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ItemTouchHelper with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper#ACTION_STATE_DRAG>
pub const ItemTouchHelper_ACTION_STATE_DRAG : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper#ACTION_STATE_IDLE>
pub const ItemTouchHelper_ACTION_STATE_IDLE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper#ACTION_STATE_SWIPE>
pub const ItemTouchHelper_ACTION_STATE_SWIPE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper#ANIMATION_TYPE_DRAG>
pub const ItemTouchHelper_ANIMATION_TYPE_DRAG : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper#ANIMATION_TYPE_SWIPE_CANCEL>
pub const ItemTouchHelper_ANIMATION_TYPE_SWIPE_CANCEL : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper#ANIMATION_TYPE_SWIPE_SUCCESS>
pub const ItemTouchHelper_ANIMATION_TYPE_SWIPE_SUCCESS : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper#DOWN>
pub const ItemTouchHelper_DOWN : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper#END>
pub const ItemTouchHelper_END : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper#LEFT>
pub const ItemTouchHelper_LEFT : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper#RIGHT>
pub const ItemTouchHelper_RIGHT : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper#START>
pub const ItemTouchHelper_START : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper#UP>
pub const ItemTouchHelper_UP : Int32 = 1

///|
let m_item_touch_helper__attach_to_recycler_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper", b"attachToRecyclerView", b"(Landroidx/recyclerview/widget/RecyclerView;)V",
  false,
)

///|
/// Attaches the ItemTouchHelper to the provided RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper#attachToRecyclerView(androidx.recyclerview.widget.RecyclerView)>
pub fn[T : IsRecyclerView] ItemTouchHelper::attach_to_recycler_view(
  self : ItemTouchHelper,
  recycler_view : T?,
) -> Unit {
  let held0 = match recycler_view {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_recycler_view().as_jobject()
  }
  m_item_touch_helper__attach_to_recycler_view.invoke_void_obj(self.0, held0)
}

///|
let m_item_touch_helper__get_item_offsets_view_recycler_view_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper", b"getItemOffsets", b"(Landroid/graphics/Rect;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper#getItemOffsets(android.graphics.Rect,%20android.view.View,%20androidx.recyclerview.widget.RecyclerView,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[
  T0 : @AndroidGraphics.IsRect,
  T1 : @AndroidView.IsView,
  T2 : IsRecyclerView,
  T3 : IsRecyclerView_State,
] ItemTouchHelper::get_item_offsets_view_recycler_view_state(
  self : ItemTouchHelper,
  out_rect : T0,
  view : T1,
  parent : T2,
  state : T3,
) -> Unit {
  let args = m_item_touch_helper__get_item_offsets_view_recycler_view_state.borrow_args(
    4,
  )
  let held0 = out_rect.as_rect().as_jobject()
  args.set_obj(0, held0)
  let held1 = view.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = parent.as_recycler_view().as_jobject()
  args.set_obj(2, held2)
  let held3 = state.as_recycler_view_state().as_jobject()
  args.set_obj(3, held3)
  m_item_touch_helper__get_item_offsets_view_recycler_view_state.invoke_void(
    self.0,
    args,
  )
  m_item_touch_helper__get_item_offsets_view_recycler_view_state.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_item_touch_helper__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper", b"<init>", b"(Landroidx/recyclerview/widget/ItemTouchHelper$Callback;)V",
  false,
)

///|
/// Creates an ItemTouchHelper that will work with the given Callback.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper#ItemTouchHelper(androidx.recyclerview.widget.ItemTouchHelper.Callback)>
pub fn[T : IsItemTouchHelper_Callback] ItemTouchHelper::new(
  callback : T,
) -> ItemTouchHelper {
  let made = m_item_touch_helper__new.invoke_new_obj(
    callback.as_item_touch_helper_callback().as_jobject(),
  )
  match made {
    Some(obj) => ItemTouchHelper::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ItemTouchHelper::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_item_touch_helper__on_child_view_attached_to_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper", b"onChildViewAttachedToWindow",
  b"(Landroid/view/View;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper#onChildViewAttachedToWindow(android.view.View)>
pub fn[T : @AndroidView.IsView] ItemTouchHelper::on_child_view_attached_to_window(
  self : ItemTouchHelper,
  view : T,
) -> Unit {
  m_item_touch_helper__on_child_view_attached_to_window.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_item_touch_helper__on_child_view_detached_from_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper", b"onChildViewDetachedFromWindow",
  b"(Landroid/view/View;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper#onChildViewDetachedFromWindow(android.view.View)>
pub fn[T : @AndroidView.IsView] ItemTouchHelper::on_child_view_detached_from_window(
  self : ItemTouchHelper,
  view : T,
) -> Unit {
  m_item_touch_helper__on_child_view_detached_from_window.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_item_touch_helper__on_draw_over_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper", b"onDrawOver", b"(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper#onDrawOver(android.graphics.Canvas,%20androidx.recyclerview.widget.RecyclerView,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[
  T0 : @AndroidGraphics.IsCanvas,
  T1 : IsRecyclerView,
  T2 : IsRecyclerView_State,
] ItemTouchHelper::on_draw_over_state(
  self : ItemTouchHelper,
  c : T0,
  parent : T1,
  state : T2,
) -> Unit {
  let args = m_item_touch_helper__on_draw_over_state.borrow_args(3)
  let held0 = c.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = parent.as_recycler_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = state.as_recycler_view_state().as_jobject()
  args.set_obj(2, held2)
  m_item_touch_helper__on_draw_over_state.invoke_void(self.0, args)
  m_item_touch_helper__on_draw_over_state.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_item_touch_helper__on_draw_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper", b"onDraw", b"(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper#onDraw(android.graphics.Canvas,%20androidx.recyclerview.widget.RecyclerView,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[
  T0 : @AndroidGraphics.IsCanvas,
  T1 : IsRecyclerView,
  T2 : IsRecyclerView_State,
] ItemTouchHelper::on_draw_state(
  self : ItemTouchHelper,
  c : T0,
  parent : T1,
  state : T2,
) -> Unit {
  let args = m_item_touch_helper__on_draw_state.borrow_args(3)
  let held0 = c.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = parent.as_recycler_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = state.as_recycler_view_state().as_jobject()
  args.set_obj(2, held2)
  m_item_touch_helper__on_draw_state.invoke_void(self.0, args)
  m_item_touch_helper__on_draw_state.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_item_touch_helper__start_drag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper", b"startDrag", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V",
  false,
)

///|
/// Starts dragging the provided ViewHolder.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper#startDrag(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] ItemTouchHelper::start_drag(
  self : ItemTouchHelper,
  view_holder : T,
) -> Unit {
  m_item_touch_helper__start_drag.invoke_void_obj(
    self.0,
    view_holder.as_recycler_view_view_holder().as_jobject(),
  )
}

///|
let m_item_touch_helper__start_swipe : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper", b"startSwipe", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V",
  false,
)

///|
/// Starts swiping the provided ViewHolder.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper#startSwipe(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] ItemTouchHelper::start_swipe(
  self : ItemTouchHelper,
  view_holder : T,
) -> Unit {
  m_item_touch_helper__start_swipe.invoke_void_obj(
    self.0,
    view_holder.as_recycler_view_view_holder().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ItemTouchHelper::cast(
  obj : T,
) -> ItemTouchHelper? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemDecoration#onDraw(android.graphics.Canvas,%20androidx.recyclerview.widget.RecyclerView)>
pub fn[T0 : @AndroidGraphics.IsCanvas, T1 : IsRecyclerView] ItemTouchHelper::on_draw(
  self : ItemTouchHelper,
  c : T0,
  parent : T1,
) -> Unit {
  self.as_recycler_view_item_decoration().on_draw(c, parent)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemDecoration#onDrawOver(android.graphics.Canvas,%20androidx.recyclerview.widget.RecyclerView)>
pub fn[T0 : @AndroidGraphics.IsCanvas, T1 : IsRecyclerView] ItemTouchHelper::on_draw_over(
  self : ItemTouchHelper,
  c : T0,
  parent : T1,
) -> Unit {
  self.as_recycler_view_item_decoration().on_draw_over(c, parent)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemDecoration#getItemOffsets(android.graphics.Rect,%20int,%20androidx.recyclerview.widget.RecyclerView)>
pub fn[T0 : @AndroidGraphics.IsRect, T2 : IsRecyclerView] ItemTouchHelper::get_item_offsets(
  self : ItemTouchHelper,
  out_rect : T0,
  item_position : Int32,
  parent : T2,
) -> Unit {
  self
  .as_recycler_view_item_decoration()
  .get_item_offsets(out_rect, item_position, parent)
}
