///|
/// DividerItemDecoration is a `RecyclerView.ItemDecoration` that can be used as a divider between items of a `LinearLayoutManager`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DividerItemDecoration>
/// java: androidx.recyclerview.widget.DividerItemDecoration
pub struct DividerItemDecoration(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DividerItemDecoration with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DividerItemDecoration with fn from_jobject(
  obj,
) {
  DividerItemDecoration(obj)
}

///|
pub impl @JniRuntime.JavaObject for DividerItemDecoration with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/DividerItemDecoration")
}

///|
pub impl Eq for DividerItemDecoration with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DividerItemDecoration with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DividerItemDecoration with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DividerItemDecoration with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DividerItemDecoration with Eq::{equal, not_equal}

///|
pub extend DividerItemDecoration with Hash::{hash_combine, hash}

///|
pub extend DividerItemDecoration with Show::{output, to_string}

///|
pub impl @debug.Debug for DividerItemDecoration with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DividerItemDecoration",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DividerItemDecoration with @debug.Debug::{to_repr}

///|
pub(open) trait IsDividerItemDecoration {
  fn as_divider_item_decoration(Self) -> DividerItemDecoration
}

///|
pub impl IsDividerItemDecoration for DividerItemDecoration with fn as_divider_item_decoration(
  self,
) {
  self
}

///|
pub extend DividerItemDecoration with IsDividerItemDecoration::{
  as_divider_item_decoration,
}

///|
pub impl IsRecyclerView_ItemDecoration for DividerItemDecoration with fn as_recycler_view_item_decoration(
  self,
) {
  RecyclerView_ItemDecoration::from_jobject(self.0)
}

///|
pub extend DividerItemDecoration with IsRecyclerView_ItemDecoration::{
  as_recycler_view_item_decoration,
}

///|
pub impl @JavaLang.IsObject for DividerItemDecoration with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DividerItemDecoration with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DividerItemDecoration#HORIZONTAL>
pub const DividerItemDecoration_HORIZONTAL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DividerItemDecoration#VERTICAL>
pub const DividerItemDecoration_VERTICAL : Int32 = 1

///|
let m_divider_item_decoration__drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/DividerItemDecoration", b"getDrawable", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DividerItemDecoration#getDrawable()>
pub fn DividerItemDecoration::drawable(
  self : DividerItemDecoration,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_divider_item_decoration__drawable.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_divider_item_decoration__get_item_offsets_view_recycler_view_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/DividerItemDecoration", b"getItemOffsets", b"(Landroid/graphics/Rect;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DividerItemDecoration#getItemOffsets(android.graphics.Rect,%20android.view.View,%20androidx.recyclerview.widget.RecyclerView,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[
  T0 : @AndroidGraphics.IsRect,
  T1 : @AndroidView.IsView,
  T2 : IsRecyclerView,
  T3 : IsRecyclerView_State,
] DividerItemDecoration::get_item_offsets_view_recycler_view_state(
  self : DividerItemDecoration,
  out_rect : T0,
  view : T1,
  parent : T2,
  state : T3,
) -> Unit {
  let args = m_divider_item_decoration__get_item_offsets_view_recycler_view_state.borrow_args(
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
  m_divider_item_decoration__get_item_offsets_view_recycler_view_state.invoke_void(
    self.0,
    args,
  )
  m_divider_item_decoration__get_item_offsets_view_recycler_view_state.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_divider_item_decoration__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/DividerItemDecoration", b"<init>", b"(Landroid/content/Context;I)V",
  false,
)

///|
/// Creates a divider `RecyclerView.ItemDecoration` that can be used with a `LinearLayoutManager`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DividerItemDecoration#DividerItemDecoration(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] DividerItemDecoration::new(
  context : T,
  orientation : Int32,
) -> DividerItemDecoration {
  let args = m_divider_item_decoration__new.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, orientation)
  let made = m_divider_item_decoration__new.invoke_new(args)
  m_divider_item_decoration__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => DividerItemDecoration::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DividerItemDecoration::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_divider_item_decoration__on_draw_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/DividerItemDecoration", b"onDraw", b"(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DividerItemDecoration#onDraw(android.graphics.Canvas,%20androidx.recyclerview.widget.RecyclerView,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[
  T0 : @AndroidGraphics.IsCanvas,
  T1 : IsRecyclerView,
  T2 : IsRecyclerView_State,
] DividerItemDecoration::on_draw_state(
  self : DividerItemDecoration,
  c : T0,
  parent : T1,
  state : T2,
) -> Unit {
  let args = m_divider_item_decoration__on_draw_state.borrow_args(3)
  let held0 = c.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = parent.as_recycler_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = state.as_recycler_view_state().as_jobject()
  args.set_obj(2, held2)
  m_divider_item_decoration__on_draw_state.invoke_void(self.0, args)
  m_divider_item_decoration__on_draw_state.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_divider_item_decoration__set_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/DividerItemDecoration", b"setDrawable", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Sets the `Drawable` for this divider.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DividerItemDecoration#setDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] DividerItemDecoration::set_drawable(
  self : DividerItemDecoration,
  drawable : T,
) -> Unit {
  m_divider_item_decoration__set_drawable.invoke_void_obj(
    self.0,
    drawable.as_drawable().as_jobject(),
  )
}

///|
let m_divider_item_decoration__set_orientation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/DividerItemDecoration", b"setOrientation", b"(I)V",
  false,
)

///|
/// Sets the orientation for this divider.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DividerItemDecoration#setOrientation(int)>
pub fn DividerItemDecoration::set_orientation(
  self : DividerItemDecoration,
  orientation : Int32,
) -> Unit {
  m_divider_item_decoration__set_orientation.invoke_void_i32(
    self.0,
    orientation,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] DividerItemDecoration::cast(
  obj : T,
) -> DividerItemDecoration? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemDecoration#onDraw(android.graphics.Canvas,%20androidx.recyclerview.widget.RecyclerView)>
pub fn[T0 : @AndroidGraphics.IsCanvas, T1 : IsRecyclerView] DividerItemDecoration::on_draw(
  self : DividerItemDecoration,
  c : T0,
  parent : T1,
) -> Unit {
  self.as_recycler_view_item_decoration().on_draw(c, parent)
}

///|
/// Draw any appropriate decorations into the Canvas supplied to the RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemDecoration#onDrawOver(android.graphics.Canvas,%20androidx.recyclerview.widget.RecyclerView,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[
  T0 : @AndroidGraphics.IsCanvas,
  T1 : IsRecyclerView,
  T2 : IsRecyclerView_State,
] DividerItemDecoration::on_draw_over_state(
  self : DividerItemDecoration,
  c : T0,
  parent : T1,
  state : T2,
) -> Unit {
  self.as_recycler_view_item_decoration().on_draw_over_state(c, parent, state)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemDecoration#onDrawOver(android.graphics.Canvas,%20androidx.recyclerview.widget.RecyclerView)>
pub fn[T0 : @AndroidGraphics.IsCanvas, T1 : IsRecyclerView] DividerItemDecoration::on_draw_over(
  self : DividerItemDecoration,
  c : T0,
  parent : T1,
) -> Unit {
  self.as_recycler_view_item_decoration().on_draw_over(c, parent)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemDecoration#getItemOffsets(android.graphics.Rect,%20int,%20androidx.recyclerview.widget.RecyclerView)>
pub fn[T0 : @AndroidGraphics.IsRect, T2 : IsRecyclerView] DividerItemDecoration::get_item_offsets(
  self : DividerItemDecoration,
  out_rect : T0,
  item_position : Int32,
  parent : T2,
) -> Unit {
  self
  .as_recycler_view_item_decoration()
  .get_item_offsets(out_rect, item_position, parent)
}
