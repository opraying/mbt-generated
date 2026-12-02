/// An ItemDecoration allows the application to add a special drawing and layout offset to specific item views from the adapter's data set.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemDecoration>
/// java: androidx.recyclerview.widget.RecyclerView$ItemDecoration
pub struct RecyclerView_ItemDecoration(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for RecyclerView_ItemDecoration with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for RecyclerView_ItemDecoration with from_jobject(obj) {
  RecyclerView_ItemDecoration(obj)
}

pub impl @JniRuntime.JavaObject for RecyclerView_ItemDecoration with static_class_name() {
  Some(b"androidx/recyclerview/widget/RecyclerView$ItemDecoration")
}

pub impl Eq for RecyclerView_ItemDecoration with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for RecyclerView_ItemDecoration with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for RecyclerView_ItemDecoration with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend RecyclerView_ItemDecoration with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend RecyclerView_ItemDecoration with Eq::{equal, not_equal}

pub extend RecyclerView_ItemDecoration with Hash::{hash_combine, hash}

pub extend RecyclerView_ItemDecoration with Show::{output, to_string}

pub impl @debug.Debug for RecyclerView_ItemDecoration with to_repr(self) {
  @debug.Repr::opaque_("RecyclerView_ItemDecoration", @debug.Repr::literal(self.0.to_string()))
}

pub extend RecyclerView_ItemDecoration with @debug.Debug::{to_repr}

pub(open) trait IsRecyclerView_ItemDecoration {
  as_recycler_view_item_decoration(Self) -> RecyclerView_ItemDecoration
}

pub impl IsRecyclerView_ItemDecoration for RecyclerView_ItemDecoration with as_recycler_view_item_decoration(self) {
  self
}

pub extend RecyclerView_ItemDecoration with IsRecyclerView_ItemDecoration::{as_recycler_view_item_decoration}

pub impl @JavaLang.IsObject for RecyclerView_ItemDecoration with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend RecyclerView_ItemDecoration with @JavaLang.IsObject::{as_object}

let m_recycler_view_item_decoration__get_item_offsets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerView$ItemDecoration", b"getItemOffsets", b"(Landroid/graphics/Rect;ILandroidx/recyclerview/widget/RecyclerView;)V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemDecoration#getItemOffsets(android.graphics.Rect,%20int,%20androidx.recyclerview.widget.RecyclerView)>
pub fn[T0 : @AndroidGraphics.IsRect, T2 : IsRecyclerView] RecyclerView_ItemDecoration::get_item_offsets(self : RecyclerView_ItemDecoration, out_rect : T0, item_position : Int, parent : T2) -> Unit {
  let args = m_recycler_view_item_decoration__get_item_offsets.borrow_args(3)
  let held0 = out_rect.as_rect().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, item_position)
  let held2 = parent.as_recycler_view().as_jobject()
  args.set_obj(2, held2)
  m_recycler_view_item_decoration__get_item_offsets.invoke_void(self.0, args)
  m_recycler_view_item_decoration__get_item_offsets.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

let m_recycler_view_item_decoration__get_item_offsets_view_recycler_view_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerView$ItemDecoration", b"getItemOffsets", b"(Landroid/graphics/Rect;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V", false)
/// Retrieve any offsets for the given item.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemDecoration#getItemOffsets(android.graphics.Rect,%20android.view.View,%20androidx.recyclerview.widget.RecyclerView,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T0 : @AndroidGraphics.IsRect, T1 : @AndroidView.IsView, T2 : IsRecyclerView, T3 : IsRecyclerView_State] RecyclerView_ItemDecoration::get_item_offsets_view_recycler_view_state(self : RecyclerView_ItemDecoration, out_rect : T0, view : T1, parent : T2, state : T3) -> Unit {
  let args = m_recycler_view_item_decoration__get_item_offsets_view_recycler_view_state.borrow_args(4)
  let held0 = out_rect.as_rect().as_jobject()
  args.set_obj(0, held0)
  let held1 = view.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = parent.as_recycler_view().as_jobject()
  args.set_obj(2, held2)
  let held3 = state.as_recycler_view_state().as_jobject()
  args.set_obj(3, held3)
  m_recycler_view_item_decoration__get_item_offsets_view_recycler_view_state.invoke_void(self.0, args)
  m_recycler_view_item_decoration__get_item_offsets_view_recycler_view_state.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

let m_recycler_view_item_decoration__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerView$ItemDecoration", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemDecoration#ItemDecoration()>
pub fn RecyclerView_ItemDecoration::new() -> RecyclerView_ItemDecoration {
  let made = m_recycler_view_item_decoration__new.invoke_new_0()
  match made {
    Some(obj) => RecyclerView_ItemDecoration::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RecyclerView_ItemDecoration::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_recycler_view_item_decoration__on_draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerView$ItemDecoration", b"onDraw", b"(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;)V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemDecoration#onDraw(android.graphics.Canvas,%20androidx.recyclerview.widget.RecyclerView)>
pub fn[T0 : @AndroidGraphics.IsCanvas, T1 : IsRecyclerView] RecyclerView_ItemDecoration::on_draw(self : RecyclerView_ItemDecoration, c : T0, parent : T1) -> Unit {
  let args = m_recycler_view_item_decoration__on_draw.borrow_args(2)
  let held0 = c.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = parent.as_recycler_view().as_jobject()
  args.set_obj(1, held1)
  m_recycler_view_item_decoration__on_draw.invoke_void(self.0, args)
  m_recycler_view_item_decoration__on_draw.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_recycler_view_item_decoration__on_draw_over : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerView$ItemDecoration", b"onDrawOver", b"(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;)V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemDecoration#onDrawOver(android.graphics.Canvas,%20androidx.recyclerview.widget.RecyclerView)>
pub fn[T0 : @AndroidGraphics.IsCanvas, T1 : IsRecyclerView] RecyclerView_ItemDecoration::on_draw_over(self : RecyclerView_ItemDecoration, c : T0, parent : T1) -> Unit {
  let args = m_recycler_view_item_decoration__on_draw_over.borrow_args(2)
  let held0 = c.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = parent.as_recycler_view().as_jobject()
  args.set_obj(1, held1)
  m_recycler_view_item_decoration__on_draw_over.invoke_void(self.0, args)
  m_recycler_view_item_decoration__on_draw_over.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_recycler_view_item_decoration__on_draw_over_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerView$ItemDecoration", b"onDrawOver", b"(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V", false)
/// Draw any appropriate decorations into the Canvas supplied to the RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemDecoration#onDrawOver(android.graphics.Canvas,%20androidx.recyclerview.widget.RecyclerView,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T0 : @AndroidGraphics.IsCanvas, T1 : IsRecyclerView, T2 : IsRecyclerView_State] RecyclerView_ItemDecoration::on_draw_over_state(self : RecyclerView_ItemDecoration, c : T0, parent : T1, state : T2) -> Unit {
  let args = m_recycler_view_item_decoration__on_draw_over_state.borrow_args(3)
  let held0 = c.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = parent.as_recycler_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = state.as_recycler_view_state().as_jobject()
  args.set_obj(2, held2)
  m_recycler_view_item_decoration__on_draw_over_state.invoke_void(self.0, args)
  m_recycler_view_item_decoration__on_draw_over_state.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

let m_recycler_view_item_decoration__on_draw_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerView$ItemDecoration", b"onDraw", b"(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V", false)
/// Draw any appropriate decorations into the Canvas supplied to the RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemDecoration#onDraw(android.graphics.Canvas,%20androidx.recyclerview.widget.RecyclerView,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T0 : @AndroidGraphics.IsCanvas, T1 : IsRecyclerView, T2 : IsRecyclerView_State] RecyclerView_ItemDecoration::on_draw_state(self : RecyclerView_ItemDecoration, c : T0, parent : T1, state : T2) -> Unit {
  let args = m_recycler_view_item_decoration__on_draw_state.borrow_args(3)
  let held0 = c.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = parent.as_recycler_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = state.as_recycler_view_state().as_jobject()
  args.set_obj(2, held2)
  m_recycler_view_item_decoration__on_draw_state.invoke_void(self.0, args)
  m_recycler_view_item_decoration__on_draw_state.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

pub fn[T : @JniRuntime.JavaObject] RecyclerView_ItemDecoration::cast(obj : T) -> RecyclerView_ItemDecoration? {
  @JniRuntime.cast(obj.as_jobject())
}

