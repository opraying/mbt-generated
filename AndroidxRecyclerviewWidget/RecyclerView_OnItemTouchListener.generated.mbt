///|
/// An OnItemTouchListener allows the application to intercept touch events in progress at the view hierarchy level of the RecyclerView before those touch events are considered for RecyclerView's
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.OnItemTouchListener>
/// java: androidx.recyclerview.widget.RecyclerView$OnItemTouchListener
pub struct RecyclerView_OnItemTouchListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecyclerView_OnItemTouchListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_OnItemTouchListener with fn from_jobject(
  obj,
) {
  RecyclerView_OnItemTouchListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_OnItemTouchListener with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/RecyclerView$OnItemTouchListener")
}

///|
pub impl Eq for RecyclerView_OnItemTouchListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RecyclerView_OnItemTouchListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecyclerView_OnItemTouchListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecyclerView_OnItemTouchListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecyclerView_OnItemTouchListener with Eq::{equal, not_equal}

///|
pub extend RecyclerView_OnItemTouchListener with Hash::{hash_combine, hash}

///|
pub extend RecyclerView_OnItemTouchListener with Show::{output, to_string}

///|
pub impl @debug.Debug for RecyclerView_OnItemTouchListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RecyclerView_OnItemTouchListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecyclerView_OnItemTouchListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsRecyclerView_OnItemTouchListener {
  fn as_recycler_view_on_item_touch_listener(Self) -> RecyclerView_OnItemTouchListener
}

///|
pub impl IsRecyclerView_OnItemTouchListener for RecyclerView_OnItemTouchListener with fn as_recycler_view_on_item_touch_listener(
  self,
) {
  self
}

///|
pub extend RecyclerView_OnItemTouchListener with IsRecyclerView_OnItemTouchListener::{
  as_recycler_view_on_item_touch_listener,
}

///|
pub impl @JavaLang.IsObject for RecyclerView_OnItemTouchListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecyclerView_OnItemTouchListener with @JavaLang.IsObject::{as_object}

///|
let m_recycler_view_on_item_touch_listener__on_intercept_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$OnItemTouchListener", b"onInterceptTouchEvent",
  b"(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/MotionEvent;)Z", false,
)

///|
/// Silently observe and/or take over touch events sent to the RecyclerView before they are handled by either the RecyclerView itself or its child views.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.OnItemTouchListener#onInterceptTouchEvent(androidx.recyclerview.widget.RecyclerView,%20android.view.MotionEvent)>
pub fn[T0 : IsRecyclerView, T1 : @AndroidView.IsMotionEvent] RecyclerView_OnItemTouchListener::on_intercept_touch_event(
  self : RecyclerView_OnItemTouchListener,
  rv : T0,
  e : T1,
) -> Bool {
  let args = m_recycler_view_on_item_touch_listener__on_intercept_touch_event.borrow_args(
    2,
  )
  let held0 = rv.as_recycler_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = e.as_motion_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_recycler_view_on_item_touch_listener__on_intercept_touch_event.invoke_bool(
    self.0,
    args,
  )
  m_recycler_view_on_item_touch_listener__on_intercept_touch_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_recycler_view_on_item_touch_listener__on_request_disallow_intercept_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$OnItemTouchListener", b"onRequestDisallowInterceptTouchEvent",
  b"(Z)V", false,
)

///|
/// Called when a child of RecyclerView does not want RecyclerView and its ancestors to intercept touch events with `ViewGroup#onInterceptTouchEvent(MotionEvent)`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.OnItemTouchListener#onRequestDisallowInterceptTouchEvent(boolean)>
pub fn RecyclerView_OnItemTouchListener::on_request_disallow_intercept_touch_event(
  self : RecyclerView_OnItemTouchListener,
  disallow_intercept : Bool,
) -> Unit {
  m_recycler_view_on_item_touch_listener__on_request_disallow_intercept_touch_event.invoke_void_bool(
    self.0,
    disallow_intercept,
  )
}

///|
let m_recycler_view_on_item_touch_listener__on_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$OnItemTouchListener", b"onTouchEvent",
  b"(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/MotionEvent;)V", false,
)

///|
/// Process a touch event as part of a gesture that was claimed by returning true from a previous call to `#onInterceptTouchEvent`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.OnItemTouchListener#onTouchEvent(androidx.recyclerview.widget.RecyclerView,%20android.view.MotionEvent)>
pub fn[T0 : IsRecyclerView, T1 : @AndroidView.IsMotionEvent] RecyclerView_OnItemTouchListener::on_touch_event(
  self : RecyclerView_OnItemTouchListener,
  rv : T0,
  e : T1,
) -> Unit {
  m_recycler_view_on_item_touch_listener__on_touch_event.invoke_void_obj_obj(
    self.0,
    rv.as_recycler_view().as_jobject(),
    e.as_motion_event().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] RecyclerView_OnItemTouchListener::cast(
  obj : T,
) -> RecyclerView_OnItemTouchListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.recyclerview.widget.RecyclerView$OnItemTouchListener`.
pub fn RecyclerView_OnItemTouchListener::implement(
  on_intercept_touch_event? : (RecyclerView, @AndroidView.MotionEvent) -> Bool raise?,
  on_touch_event? : (RecyclerView, @AndroidView.MotionEvent) -> Unit raise?,
  on_request_disallow_intercept_touch_event? : (Bool) -> Unit raise?,
) -> RecyclerView_OnItemTouchListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/recyclerview/widget/RecyclerView$OnItemTouchListener"],
    (__sig, __args) => {
      if __sig ==
        "onInterceptTouchEvent(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/MotionEvent;)Z" &&
        __args.length() >= 2 {
        match on_intercept_touch_event {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : RecyclerView = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                RecyclerView::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => RecyclerView::from_jobject(obj)
            }
            let __a1 : @AndroidView.MotionEvent = match __args[1] {
              None => {
                @JniRuntime.abort_null()
                @AndroidView.MotionEvent::from_jobject(
                  @JniRuntime.null_object(),
                )
              }
              Some(obj) => @AndroidView.MotionEvent::from_jobject(obj)
            }
            Some(@JniRuntime.box_bool(__cb(__a0, __a1)))
          }
        }
      } else if __sig ==
        "onTouchEvent(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/MotionEvent;)V" &&
        __args.length() >= 2 {
        match on_touch_event {
          None => None
          Some(__cb) => {
            let __a0 : RecyclerView = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                RecyclerView::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => RecyclerView::from_jobject(obj)
            }
            let __a1 : @AndroidView.MotionEvent = match __args[1] {
              None => {
                @JniRuntime.abort_null()
                @AndroidView.MotionEvent::from_jobject(
                  @JniRuntime.null_object(),
                )
              }
              Some(obj) => @AndroidView.MotionEvent::from_jobject(obj)
            }
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig == "onRequestDisallowInterceptTouchEvent(Z)V" &&
        __args.length() >= 1 {
        match on_request_disallow_intercept_touch_event {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_bool(__args[0])
            __cb(__a0)
            None
          }
        }
      } else {
        None
      }
    },
  )
  RecyclerView_OnItemTouchListener::from_jobject(__proxy)
}
