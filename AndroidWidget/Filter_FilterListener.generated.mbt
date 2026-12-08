///|
/// Listener used to receive a notification upon completion of a filtering operation.
/// Docs: <https://developer.android.com/reference/android/widget/Filter.FilterListener>
/// java: android.widget.Filter$FilterListener
pub struct Filter_FilterListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Filter_FilterListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Filter_FilterListener with fn from_jobject(
  obj,
) {
  Filter_FilterListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for Filter_FilterListener with fn static_class_name() {
  Some(b"android/widget/Filter$FilterListener")
}

///|
pub impl Eq for Filter_FilterListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Filter_FilterListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Filter_FilterListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Filter_FilterListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Filter_FilterListener with Eq::{equal, not_equal}

///|
pub extend Filter_FilterListener with Hash::{hash_combine, hash}

///|
pub extend Filter_FilterListener with Show::{output, to_string}

///|
pub impl @debug.Debug for Filter_FilterListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Filter_FilterListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Filter_FilterListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsFilter_FilterListener {
  fn as_filter_filter_listener(Self) -> Filter_FilterListener
}

///|
pub impl IsFilter_FilterListener for Filter_FilterListener with fn as_filter_filter_listener(
  self,
) {
  self
}

///|
pub extend Filter_FilterListener with IsFilter_FilterListener::{
  as_filter_filter_listener,
}

///|
pub impl @JavaLang.IsObject for Filter_FilterListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Filter_FilterListener with @JavaLang.IsObject::{as_object}

///|
let m_filter_filter_listener__on_filter_complete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Filter$FilterListener", b"onFilterComplete", b"(I)V", false,
)

///|
/// Notifies the end of a filtering operation.
/// Docs: <https://developer.android.com/reference/android/widget/Filter.FilterListener#onFilterComplete(int)>
pub fn Filter_FilterListener::on_filter_complete(
  self : Filter_FilterListener,
  count : Int32,
) -> Unit {
  m_filter_filter_listener__on_filter_complete.invoke_void_i32(self.0, count)
}

///|
pub fn[T : @JniRuntime.JavaObject] Filter_FilterListener::cast(
  obj : T,
) -> Filter_FilterListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.Filter$FilterListener.onFilterComplete`.
pub fn Filter_FilterListener::implement(
  on_filter_complete : (Int32) -> Unit raise?,
) -> Filter_FilterListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/Filter$FilterListener"],
    (__sig, __args) => {
      if __sig == "onFilterComplete(I)V" && __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_int(__args[0])
        on_filter_complete(__a0)
        None
      } else {
        None
      }
    },
  )
  Filter_FilterListener::from_jobject(__proxy)
}
