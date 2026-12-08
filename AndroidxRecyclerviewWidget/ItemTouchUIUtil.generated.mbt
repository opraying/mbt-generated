///|
/// Utility class for `ItemTouchHelper` which handles item transformations for different API versions.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchUIUtil>
/// java: androidx.recyclerview.widget.ItemTouchUIUtil
pub struct ItemTouchUIUtil(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ItemTouchUIUtil with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ItemTouchUIUtil with fn from_jobject(obj) {
  ItemTouchUIUtil(obj)
}

///|
pub impl @JniRuntime.JavaObject for ItemTouchUIUtil with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/ItemTouchUIUtil")
}

///|
pub impl Eq for ItemTouchUIUtil with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ItemTouchUIUtil with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ItemTouchUIUtil with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ItemTouchUIUtil with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ItemTouchUIUtil with Eq::{equal, not_equal}

///|
pub extend ItemTouchUIUtil with Hash::{hash_combine, hash}

///|
pub extend ItemTouchUIUtil with Show::{output, to_string}

///|
pub impl @debug.Debug for ItemTouchUIUtil with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ItemTouchUIUtil",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ItemTouchUIUtil with @debug.Debug::{to_repr}

///|
pub(open) trait IsItemTouchUIUtil {
  fn as_item_touch_ui_util(Self) -> ItemTouchUIUtil
}

///|
pub impl IsItemTouchUIUtil for ItemTouchUIUtil with fn as_item_touch_ui_util(
  self,
) {
  self
}

///|
pub extend ItemTouchUIUtil with IsItemTouchUIUtil::{as_item_touch_ui_util}

///|
pub impl @JavaLang.IsObject for ItemTouchUIUtil with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ItemTouchUIUtil with @JavaLang.IsObject::{as_object}

///|
let m_item_touch_ui_util__clear_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchUIUtil", b"clearView", b"(Landroid/view/View;)V",
  false,
)

///|
/// The default implementation for `ItemTouchHelper.Callback#clearView(RecyclerView,` RecyclerView.ViewHolder)}
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchUIUtil#clearView(android.view.View)>
pub fn[T : @AndroidView.IsView] ItemTouchUIUtil::clear_view(
  self : ItemTouchUIUtil,
  view : T,
) -> Unit {
  m_item_touch_ui_util__clear_view.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_item_touch_ui_util__on_draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchUIUtil", b"onDraw", b"(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;FFIZ)V",
  false,
)

///|
/// The default implementation for `ItemTouchHelper.Callback#onChildDraw(Canvas,` RecyclerView, RecyclerView.ViewHolder, float, float, int, boolean)}
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchUIUtil#onDraw(android.graphics.Canvas,%20androidx.recyclerview.widget.RecyclerView,%20android.view.View,%20float,%20float,%20int,%20boolean)>
pub fn[
  T0 : @AndroidGraphics.IsCanvas,
  T1 : IsRecyclerView,
  T2 : @AndroidView.IsView,
] ItemTouchUIUtil::on_draw(
  self : ItemTouchUIUtil,
  c : T0,
  recycler_view : T1,
  view : T2,
  d_x : Float,
  d_y : Float,
  action_state : Int32,
  is_currently_active : Bool,
) -> Unit {
  let args = m_item_touch_ui_util__on_draw.borrow_args(7)
  let held0 = c.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = recycler_view.as_recycler_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = view.as_view().as_jobject()
  args.set_obj(2, held2)
  args.set_f32(3, d_x)
  args.set_f32(4, d_y)
  args.set_i32(5, action_state)
  args.set_bool(6, is_currently_active)
  m_item_touch_ui_util__on_draw.invoke_void(self.0, args)
  m_item_touch_ui_util__on_draw.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_item_touch_ui_util__on_draw_over : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchUIUtil", b"onDrawOver", b"(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;FFIZ)V",
  false,
)

///|
/// The default implementation for `ItemTouchHelper.Callback#onChildDrawOver(Canvas,` RecyclerView, RecyclerView.ViewHolder, float, float, int, boolean)}
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchUIUtil#onDrawOver(android.graphics.Canvas,%20androidx.recyclerview.widget.RecyclerView,%20android.view.View,%20float,%20float,%20int,%20boolean)>
pub fn[
  T0 : @AndroidGraphics.IsCanvas,
  T1 : IsRecyclerView,
  T2 : @AndroidView.IsView,
] ItemTouchUIUtil::on_draw_over(
  self : ItemTouchUIUtil,
  c : T0,
  recycler_view : T1,
  view : T2,
  d_x : Float,
  d_y : Float,
  action_state : Int32,
  is_currently_active : Bool,
) -> Unit {
  let args = m_item_touch_ui_util__on_draw_over.borrow_args(7)
  let held0 = c.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = recycler_view.as_recycler_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = view.as_view().as_jobject()
  args.set_obj(2, held2)
  args.set_f32(3, d_x)
  args.set_f32(4, d_y)
  args.set_i32(5, action_state)
  args.set_bool(6, is_currently_active)
  m_item_touch_ui_util__on_draw_over.invoke_void(self.0, args)
  m_item_touch_ui_util__on_draw_over.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_item_touch_ui_util__on_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchUIUtil", b"onSelected", b"(Landroid/view/View;)V",
  false,
)

///|
/// The default implementation for `ItemTouchHelper.Callback#onSelectedChanged(` RecyclerView.ViewHolder, int)}
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchUIUtil#onSelected(android.view.View)>
pub fn[T : @AndroidView.IsView] ItemTouchUIUtil::on_selected(
  self : ItemTouchUIUtil,
  view : T,
) -> Unit {
  m_item_touch_ui_util__on_selected.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ItemTouchUIUtil::cast(
  obj : T,
) -> ItemTouchUIUtil? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.recyclerview.widget.ItemTouchUIUtil`.
pub fn ItemTouchUIUtil::implement(
  on_draw? : (
    @AndroidGraphics.Canvas?,
    RecyclerView?,
    @AndroidView.View?,
    Float,
    Float,
    Int32,
    Bool,
  ) -> Unit raise?,
  on_draw_over? : (
    @AndroidGraphics.Canvas?,
    RecyclerView?,
    @AndroidView.View?,
    Float,
    Float,
    Int32,
    Bool,
  ) -> Unit raise?,
  clear_view? : (@AndroidView.View?) -> Unit raise?,
  on_selected? : (@AndroidView.View?) -> Unit raise?,
) -> ItemTouchUIUtil raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/recyclerview/widget/ItemTouchUIUtil"],
    (__sig, __args) => {
      if __sig ==
        "onDraw(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;FFIZ)V" &&
        __args.length() >= 7 {
        match on_draw {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidGraphics.Canvas? = match __args[0] {
              None => None
              Some(obj) => Some(@AndroidGraphics.Canvas::from_jobject(obj))
            }
            let __a1 : RecyclerView? = match __args[1] {
              None => None
              Some(obj) => Some(RecyclerView::from_jobject(obj))
            }
            let __a2 : @AndroidView.View? = match __args[2] {
              None => None
              Some(obj) => Some(@AndroidView.View::from_jobject(obj))
            }
            let __a3 = @JniRuntime.unbox_float(__args[3])
            let __a4 = @JniRuntime.unbox_float(__args[4])
            let __a5 = @JniRuntime.unbox_int(__args[5])
            let __a6 = @JniRuntime.unbox_bool(__args[6])
            __cb(__a0, __a1, __a2, __a3, __a4, __a5, __a6)
            None
          }
        }
      } else if __sig ==
        "onDrawOver(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;FFIZ)V" &&
        __args.length() >= 7 {
        match on_draw_over {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidGraphics.Canvas? = match __args[0] {
              None => None
              Some(obj) => Some(@AndroidGraphics.Canvas::from_jobject(obj))
            }
            let __a1 : RecyclerView? = match __args[1] {
              None => None
              Some(obj) => Some(RecyclerView::from_jobject(obj))
            }
            let __a2 : @AndroidView.View? = match __args[2] {
              None => None
              Some(obj) => Some(@AndroidView.View::from_jobject(obj))
            }
            let __a3 = @JniRuntime.unbox_float(__args[3])
            let __a4 = @JniRuntime.unbox_float(__args[4])
            let __a5 = @JniRuntime.unbox_int(__args[5])
            let __a6 = @JniRuntime.unbox_bool(__args[6])
            __cb(__a0, __a1, __a2, __a3, __a4, __a5, __a6)
            None
          }
        }
      } else if __sig == "clearView(Landroid/view/View;)V" &&
        __args.length() >= 1 {
        match clear_view {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidView.View? = match __args[0] {
              None => None
              Some(obj) => Some(@AndroidView.View::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "onSelected(Landroid/view/View;)V" &&
        __args.length() >= 1 {
        match on_selected {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidView.View? = match __args[0] {
              None => None
              Some(obj) => Some(@AndroidView.View::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else {
        None
      }
    },
  )
  ItemTouchUIUtil::from_jobject(__proxy)
}
