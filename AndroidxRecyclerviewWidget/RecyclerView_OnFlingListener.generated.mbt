///|
/// This class defines the behavior of fling if the developer wishes to handle it.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.OnFlingListener>
/// java: androidx.recyclerview.widget.RecyclerView$OnFlingListener
pub struct RecyclerView_OnFlingListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecyclerView_OnFlingListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_OnFlingListener with fn from_jobject(
  obj,
) {
  RecyclerView_OnFlingListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_OnFlingListener with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/RecyclerView$OnFlingListener")
}

///|
pub impl Eq for RecyclerView_OnFlingListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RecyclerView_OnFlingListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecyclerView_OnFlingListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecyclerView_OnFlingListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecyclerView_OnFlingListener with Eq::{equal, not_equal}

///|
pub extend RecyclerView_OnFlingListener with Hash::{hash_combine, hash}

///|
pub extend RecyclerView_OnFlingListener with Show::{output, to_string}

///|
pub impl @debug.Debug for RecyclerView_OnFlingListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RecyclerView_OnFlingListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecyclerView_OnFlingListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsRecyclerView_OnFlingListener {
  fn as_recycler_view_on_fling_listener(Self) -> RecyclerView_OnFlingListener
}

///|
pub impl IsRecyclerView_OnFlingListener for RecyclerView_OnFlingListener with fn as_recycler_view_on_fling_listener(
  self,
) {
  self
}

///|
pub extend RecyclerView_OnFlingListener with IsRecyclerView_OnFlingListener::{
  as_recycler_view_on_fling_listener,
}

///|
pub impl @JavaLang.IsObject for RecyclerView_OnFlingListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecyclerView_OnFlingListener with @JavaLang.IsObject::{as_object}

///|
let m_recycler_view_on_fling_listener__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$OnFlingListener", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.OnFlingListener#OnFlingListener()>
pub fn RecyclerView_OnFlingListener::new() -> RecyclerView_OnFlingListener {
  let made = m_recycler_view_on_fling_listener__new.invoke_new_0()
  match made {
    Some(obj) => RecyclerView_OnFlingListener::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RecyclerView_OnFlingListener::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_recycler_view_on_fling_listener__on_fling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$OnFlingListener", b"onFling", b"(II)Z",
  false,
)

///|
/// Override this to handle a fling given the velocities in both x and y directions.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.OnFlingListener#onFling(int,%20int)>
pub fn RecyclerView_OnFlingListener::on_fling(
  self : RecyclerView_OnFlingListener,
  velocity_x : Int32,
  velocity_y : Int32,
) -> Bool {
  let args = m_recycler_view_on_fling_listener__on_fling.borrow_args(2)
  args.set_i32(0, velocity_x)
  args.set_i32(1, velocity_y)
  let value = m_recycler_view_on_fling_listener__on_fling.invoke_bool(
    self.0,
    args,
  )
  m_recycler_view_on_fling_listener__on_fling.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] RecyclerView_OnFlingListener::cast(
  obj : T,
) -> RecyclerView_OnFlingListener? {
  @JniRuntime.cast(obj.as_jobject())
}
