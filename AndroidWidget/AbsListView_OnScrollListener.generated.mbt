///|
/// Interface definition for a callback to be invoked when the list or grid has been scrolled.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView.OnScrollListener>
/// java: android.widget.AbsListView$OnScrollListener
pub struct AbsListView_OnScrollListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AbsListView_OnScrollListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AbsListView_OnScrollListener with fn from_jobject(
  obj,
) {
  AbsListView_OnScrollListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for AbsListView_OnScrollListener with fn static_class_name() {
  Some(b"android/widget/AbsListView$OnScrollListener")
}

///|
pub impl Eq for AbsListView_OnScrollListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AbsListView_OnScrollListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AbsListView_OnScrollListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AbsListView_OnScrollListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AbsListView_OnScrollListener with Eq::{equal, not_equal}

///|
pub extend AbsListView_OnScrollListener with Hash::{hash_combine, hash}

///|
pub extend AbsListView_OnScrollListener with Show::{output, to_string}

///|
pub impl @debug.Debug for AbsListView_OnScrollListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AbsListView_OnScrollListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AbsListView_OnScrollListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsAbsListView_OnScrollListener {
  fn as_abs_list_view_on_scroll_listener(Self) -> AbsListView_OnScrollListener
}

///|
pub impl IsAbsListView_OnScrollListener for AbsListView_OnScrollListener with fn as_abs_list_view_on_scroll_listener(
  self,
) {
  self
}

///|
pub extend AbsListView_OnScrollListener with IsAbsListView_OnScrollListener::{
  as_abs_list_view_on_scroll_listener,
}

///|
pub impl @JavaLang.IsObject for AbsListView_OnScrollListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AbsListView_OnScrollListener with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView.OnScrollListener#SCROLL_STATE_FLING>
pub const AbsListView_OnScrollListener_SCROLL_STATE_FLING : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView.OnScrollListener#SCROLL_STATE_IDLE>
pub const AbsListView_OnScrollListener_SCROLL_STATE_IDLE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView.OnScrollListener#SCROLL_STATE_TOUCH_SCROLL>
pub const AbsListView_OnScrollListener_SCROLL_STATE_TOUCH_SCROLL : Int32 = 1

///|
let m_abs_list_view_on_scroll_listener__on_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AbsListView$OnScrollListener", b"onScroll", b"(Landroid/widget/AbsListView;III)V",
  false,
)

///|
/// Callback method to be invoked when the list or grid has been scrolled.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView.OnScrollListener#onScroll(android.widget.AbsListView,%20int,%20int,%20int)>
pub fn[T : IsAbsListView] AbsListView_OnScrollListener::on_scroll(
  self : AbsListView_OnScrollListener,
  view : T,
  first_visible_item : Int32,
  visible_item_count : Int32,
  total_item_count : Int32,
) -> Unit {
  let args = m_abs_list_view_on_scroll_listener__on_scroll.borrow_args(4)
  let held0 = view.as_abs_list_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, first_visible_item)
  args.set_i32(2, visible_item_count)
  args.set_i32(3, total_item_count)
  m_abs_list_view_on_scroll_listener__on_scroll.invoke_void(self.0, args)
  m_abs_list_view_on_scroll_listener__on_scroll.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_abs_list_view_on_scroll_listener__on_scroll_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AbsListView$OnScrollListener", b"onScrollStateChanged", b"(Landroid/widget/AbsListView;I)V",
  false,
)

///|
/// Callback method to be invoked while the list view or grid view is being scrolled.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView.OnScrollListener#onScrollStateChanged(android.widget.AbsListView,%20int)>
pub fn[T : IsAbsListView] AbsListView_OnScrollListener::on_scroll_state_changed(
  self : AbsListView_OnScrollListener,
  view : T,
  scroll_state : Int32,
) -> Unit {
  m_abs_list_view_on_scroll_listener__on_scroll_state_changed.invoke_void_obj_i32(
    self.0,
    view.as_abs_list_view().as_jobject(),
    scroll_state,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AbsListView_OnScrollListener::cast(
  obj : T,
) -> AbsListView_OnScrollListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.AbsListView$OnScrollListener`.
pub fn AbsListView_OnScrollListener::implement(
  on_scroll_state_changed? : (AbsListView?, Int32) -> Unit raise?,
  on_scroll? : (AbsListView?, Int32, Int32, Int32) -> Unit raise?,
) -> AbsListView_OnScrollListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/AbsListView$OnScrollListener"],
    (__sig, __args) => {
      if __sig == "onScrollStateChanged(Landroid/widget/AbsListView;I)V" &&
        __args.length() >= 2 {
        match on_scroll_state_changed {
          None => None
          Some(__cb) => {
            let __a0 : AbsListView? = match __args[0] {
              None => None
              Some(obj) => Some(AbsListView::from_jobject(obj))
            }
            let __a1 = @JniRuntime.unbox_int(__args[1])
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig == "onScroll(Landroid/widget/AbsListView;III)V" &&
        __args.length() >= 4 {
        match on_scroll {
          None => None
          Some(__cb) => {
            let __a0 : AbsListView? = match __args[0] {
              None => None
              Some(obj) => Some(AbsListView::from_jobject(obj))
            }
            let __a1 = @JniRuntime.unbox_int(__args[1])
            let __a2 = @JniRuntime.unbox_int(__args[2])
            let __a3 = @JniRuntime.unbox_int(__args[3])
            __cb(__a0, __a1, __a2, __a3)
            None
          }
        }
      } else {
        None
      }
    },
  )
  AbsListView_OnScrollListener::from_jobject(__proxy)
}
