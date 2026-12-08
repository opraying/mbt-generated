///|
/// This class can be used by external clients of SimpleCursorAdapter to bind values fom the Cursor to views.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleCursorAdapter.ViewBinder>
/// java: android.widget.SimpleCursorAdapter$ViewBinder
pub struct SimpleCursorAdapter_ViewBinder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SimpleCursorAdapter_ViewBinder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SimpleCursorAdapter_ViewBinder with fn from_jobject(
  obj,
) {
  SimpleCursorAdapter_ViewBinder(obj)
}

///|
pub impl @JniRuntime.JavaObject for SimpleCursorAdapter_ViewBinder with fn static_class_name() {
  Some(b"android/widget/SimpleCursorAdapter$ViewBinder")
}

///|
pub impl Eq for SimpleCursorAdapter_ViewBinder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SimpleCursorAdapter_ViewBinder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SimpleCursorAdapter_ViewBinder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SimpleCursorAdapter_ViewBinder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SimpleCursorAdapter_ViewBinder with Eq::{equal, not_equal}

///|
pub extend SimpleCursorAdapter_ViewBinder with Hash::{hash_combine, hash}

///|
pub extend SimpleCursorAdapter_ViewBinder with Show::{output, to_string}

///|
pub impl @debug.Debug for SimpleCursorAdapter_ViewBinder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SimpleCursorAdapter_ViewBinder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SimpleCursorAdapter_ViewBinder with @debug.Debug::{to_repr}

///|
pub(open) trait IsSimpleCursorAdapter_ViewBinder {
  fn as_simple_cursor_adapter_view_binder(Self) -> SimpleCursorAdapter_ViewBinder
}

///|
pub impl IsSimpleCursorAdapter_ViewBinder for SimpleCursorAdapter_ViewBinder with fn as_simple_cursor_adapter_view_binder(
  self,
) {
  self
}

///|
pub extend SimpleCursorAdapter_ViewBinder with IsSimpleCursorAdapter_ViewBinder::{
  as_simple_cursor_adapter_view_binder,
}

///|
pub impl @JavaLang.IsObject for SimpleCursorAdapter_ViewBinder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SimpleCursorAdapter_ViewBinder with @JavaLang.IsObject::{as_object}

///|
let m_simple_cursor_adapter_view_binder__set_view_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleCursorAdapter$ViewBinder", b"setViewValue", b"(Landroid/view/View;Landroid/database/Cursor;I)Z",
  false,
)

///|
/// Binds the Cursor column defined by the specified index to the specified view.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleCursorAdapter.ViewBinder#setViewValue(android.view.View,%20android.database.Cursor,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidDatabase.IsCursor] SimpleCursorAdapter_ViewBinder::set_view_value(
  self : SimpleCursorAdapter_ViewBinder,
  view : T0,
  cursor : T1,
  column_index : Int32,
) -> Bool {
  let args = m_simple_cursor_adapter_view_binder__set_view_value.borrow_args(3)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = cursor.as_cursor().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, column_index)
  let value = m_simple_cursor_adapter_view_binder__set_view_value.invoke_bool(
    self.0,
    args,
  )
  m_simple_cursor_adapter_view_binder__set_view_value.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SimpleCursorAdapter_ViewBinder::cast(
  obj : T,
) -> SimpleCursorAdapter_ViewBinder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.SimpleCursorAdapter$ViewBinder.setViewValue`.
pub fn SimpleCursorAdapter_ViewBinder::implement(
  set_view_value : (@AndroidView.View?, @AndroidDatabase.Cursor?, Int32) -> Bool raise?,
) -> SimpleCursorAdapter_ViewBinder raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/SimpleCursorAdapter$ViewBinder"],
    (__sig, __args) => {
      if __sig == "setViewValue(Landroid/view/View;Landroid/database/Cursor;I)Z" &&
        __args.length() >= 3 {
        let __a0 : @AndroidView.View? = match __args[0] {
          None => None
          Some(obj) => Some(@AndroidView.View::from_jobject(obj))
        }
        let __a1 : @AndroidDatabase.Cursor? = match __args[1] {
          None => None
          Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
        }
        let __a2 = @JniRuntime.unbox_int(__args[2])
        Some(@JniRuntime.box_bool(set_view_value(__a0, __a1, __a2)))
      } else {
        None
      }
    },
  )
  SimpleCursorAdapter_ViewBinder::from_jobject(__proxy)
}
