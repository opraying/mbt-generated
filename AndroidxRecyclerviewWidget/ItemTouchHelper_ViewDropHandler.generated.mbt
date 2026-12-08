///|
/// An interface which can be implemented by LayoutManager for better integration with `ItemTouchHelper`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.ViewDropHandler>
/// java: androidx.recyclerview.widget.ItemTouchHelper$ViewDropHandler
pub struct ItemTouchHelper_ViewDropHandler(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ItemTouchHelper_ViewDropHandler with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ItemTouchHelper_ViewDropHandler with fn from_jobject(
  obj,
) {
  ItemTouchHelper_ViewDropHandler(obj)
}

///|
pub impl @JniRuntime.JavaObject for ItemTouchHelper_ViewDropHandler with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/ItemTouchHelper$ViewDropHandler")
}

///|
pub impl Eq for ItemTouchHelper_ViewDropHandler with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ItemTouchHelper_ViewDropHandler with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ItemTouchHelper_ViewDropHandler with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ItemTouchHelper_ViewDropHandler with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ItemTouchHelper_ViewDropHandler with Eq::{equal, not_equal}

///|
pub extend ItemTouchHelper_ViewDropHandler with Hash::{hash_combine, hash}

///|
pub extend ItemTouchHelper_ViewDropHandler with Show::{output, to_string}

///|
pub impl @debug.Debug for ItemTouchHelper_ViewDropHandler with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ItemTouchHelper_ViewDropHandler",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ItemTouchHelper_ViewDropHandler with @debug.Debug::{to_repr}

///|
pub(open) trait IsItemTouchHelper_ViewDropHandler {
  fn as_item_touch_helper_view_drop_handler(Self) -> ItemTouchHelper_ViewDropHandler
}

///|
pub impl IsItemTouchHelper_ViewDropHandler for ItemTouchHelper_ViewDropHandler with fn as_item_touch_helper_view_drop_handler(
  self,
) {
  self
}

///|
pub extend ItemTouchHelper_ViewDropHandler with IsItemTouchHelper_ViewDropHandler::{
  as_item_touch_helper_view_drop_handler,
}

///|
pub impl @JavaLang.IsObject for ItemTouchHelper_ViewDropHandler with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ItemTouchHelper_ViewDropHandler with @JavaLang.IsObject::{as_object}

///|
let m_item_touch_helper_view_drop_handler__prepare_for_drop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper$ViewDropHandler", b"prepareForDrop",
  b"(Landroid/view/View;Landroid/view/View;II)V", false,
)

///|
/// Called by the `ItemTouchHelper` after a View is dropped over another View.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.ViewDropHandler#prepareForDrop(android.view.View,%20android.view.View,%20int,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] ItemTouchHelper_ViewDropHandler::prepare_for_drop(
  self : ItemTouchHelper_ViewDropHandler,
  view : T0,
  target : T1,
  x : Int32,
  y : Int32,
) -> Unit {
  let args = m_item_touch_helper_view_drop_handler__prepare_for_drop.borrow_args(
    4,
  )
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = target.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, x)
  args.set_i32(3, y)
  m_item_touch_helper_view_drop_handler__prepare_for_drop.invoke_void(
    self.0,
    args,
  )
  m_item_touch_helper_view_drop_handler__prepare_for_drop.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] ItemTouchHelper_ViewDropHandler::cast(
  obj : T,
) -> ItemTouchHelper_ViewDropHandler? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.recyclerview.widget.ItemTouchHelper$ViewDropHandler.prepareForDrop`.
pub fn ItemTouchHelper_ViewDropHandler::implement(
  prepare_for_drop : (@AndroidView.View, @AndroidView.View, Int32, Int32) -> Unit raise?,
) -> ItemTouchHelper_ViewDropHandler raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/recyclerview/widget/ItemTouchHelper$ViewDropHandler"],
    (__sig, __args) => {
      if __sig == "prepareForDrop(Landroid/view/View;Landroid/view/View;II)V" &&
        __args.length() >= 4 {
        let __a0 : @AndroidView.View = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            @AndroidView.View::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @AndroidView.View::from_jobject(obj)
        }
        let __a1 : @AndroidView.View = match __args[1] {
          None => {
            @JniRuntime.abort_null()
            @AndroidView.View::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @AndroidView.View::from_jobject(obj)
        }
        let __a2 = @JniRuntime.unbox_int(__args[2])
        let __a3 = @JniRuntime.unbox_int(__args[3])
        prepare_for_drop(__a0, __a1, __a2, __a3)
        None
      } else {
        None
      }
    },
  )
  ItemTouchHelper_ViewDropHandler::from_jobject(__proxy)
}
