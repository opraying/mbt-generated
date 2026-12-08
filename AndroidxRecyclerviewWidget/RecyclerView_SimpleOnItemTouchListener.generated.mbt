///|
/// An implementation of `RecyclerView.OnItemTouchListener` that has empty method bodies and default return values.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SimpleOnItemTouchListener>
/// java: androidx.recyclerview.widget.RecyclerView$SimpleOnItemTouchListener
pub struct RecyclerView_SimpleOnItemTouchListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecyclerView_SimpleOnItemTouchListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_SimpleOnItemTouchListener with fn from_jobject(
  obj,
) {
  RecyclerView_SimpleOnItemTouchListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_SimpleOnItemTouchListener with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/RecyclerView$SimpleOnItemTouchListener")
}

///|
pub impl Eq for RecyclerView_SimpleOnItemTouchListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for RecyclerView_SimpleOnItemTouchListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecyclerView_SimpleOnItemTouchListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecyclerView_SimpleOnItemTouchListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecyclerView_SimpleOnItemTouchListener with Eq::{equal, not_equal}

///|
pub extend RecyclerView_SimpleOnItemTouchListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend RecyclerView_SimpleOnItemTouchListener with Show::{output, to_string}

///|
pub impl @debug.Debug for RecyclerView_SimpleOnItemTouchListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RecyclerView_SimpleOnItemTouchListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecyclerView_SimpleOnItemTouchListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsRecyclerView_SimpleOnItemTouchListener {
  fn as_recycler_view_simple_on_item_touch_listener(Self) -> RecyclerView_SimpleOnItemTouchListener
}

///|
pub impl IsRecyclerView_SimpleOnItemTouchListener for RecyclerView_SimpleOnItemTouchListener with fn as_recycler_view_simple_on_item_touch_listener(
  self,
) {
  self
}

///|
pub extend RecyclerView_SimpleOnItemTouchListener with IsRecyclerView_SimpleOnItemTouchListener::{
  as_recycler_view_simple_on_item_touch_listener,
}

///|
pub impl IsRecyclerView_OnItemTouchListener for RecyclerView_SimpleOnItemTouchListener with fn as_recycler_view_on_item_touch_listener(
  self,
) {
  RecyclerView_OnItemTouchListener::from_jobject(self.0)
}

///|
pub extend RecyclerView_SimpleOnItemTouchListener with IsRecyclerView_OnItemTouchListener::{
  as_recycler_view_on_item_touch_listener,
}

///|
pub impl @JavaLang.IsObject for RecyclerView_SimpleOnItemTouchListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecyclerView_SimpleOnItemTouchListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_recycler_view_simple_on_item_touch_listener__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$SimpleOnItemTouchListener", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SimpleOnItemTouchListener#SimpleOnItemTouchListener()>
pub fn RecyclerView_SimpleOnItemTouchListener::new() -> RecyclerView_SimpleOnItemTouchListener {
  let made = m_recycler_view_simple_on_item_touch_listener__new.invoke_new_0()
  match made {
    Some(obj) => RecyclerView_SimpleOnItemTouchListener::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RecyclerView_SimpleOnItemTouchListener::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_recycler_view_simple_on_item_touch_listener__on_intercept_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$SimpleOnItemTouchListener", b"onInterceptTouchEvent",
  b"(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/MotionEvent;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SimpleOnItemTouchListener#onInterceptTouchEvent(androidx.recyclerview.widget.RecyclerView,%20android.view.MotionEvent)>
pub fn[T0 : IsRecyclerView, T1 : @AndroidView.IsMotionEvent] RecyclerView_SimpleOnItemTouchListener::on_intercept_touch_event(
  self : RecyclerView_SimpleOnItemTouchListener,
  rv : T0,
  e : T1,
) -> Bool {
  let args = m_recycler_view_simple_on_item_touch_listener__on_intercept_touch_event.borrow_args(
    2,
  )
  let held0 = rv.as_recycler_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = e.as_motion_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_recycler_view_simple_on_item_touch_listener__on_intercept_touch_event.invoke_bool(
    self.0,
    args,
  )
  m_recycler_view_simple_on_item_touch_listener__on_intercept_touch_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_recycler_view_simple_on_item_touch_listener__on_request_disallow_intercept_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$SimpleOnItemTouchListener", b"onRequestDisallowInterceptTouchEvent",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SimpleOnItemTouchListener#onRequestDisallowInterceptTouchEvent(boolean)>
pub fn RecyclerView_SimpleOnItemTouchListener::on_request_disallow_intercept_touch_event(
  self : RecyclerView_SimpleOnItemTouchListener,
  disallow_intercept : Bool,
) -> Unit {
  m_recycler_view_simple_on_item_touch_listener__on_request_disallow_intercept_touch_event.invoke_void_bool(
    self.0,
    disallow_intercept,
  )
}

///|
let m_recycler_view_simple_on_item_touch_listener__on_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$SimpleOnItemTouchListener", b"onTouchEvent",
  b"(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/MotionEvent;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SimpleOnItemTouchListener#onTouchEvent(androidx.recyclerview.widget.RecyclerView,%20android.view.MotionEvent)>
pub fn[T0 : IsRecyclerView, T1 : @AndroidView.IsMotionEvent] RecyclerView_SimpleOnItemTouchListener::on_touch_event(
  self : RecyclerView_SimpleOnItemTouchListener,
  rv : T0,
  e : T1,
) -> Unit {
  m_recycler_view_simple_on_item_touch_listener__on_touch_event.invoke_void_obj_obj(
    self.0,
    rv.as_recycler_view().as_jobject(),
    e.as_motion_event().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] RecyclerView_SimpleOnItemTouchListener::cast(
  obj : T,
) -> RecyclerView_SimpleOnItemTouchListener? {
  @JniRuntime.cast(obj.as_jobject())
}
