///|
/// Interface to listen for the picker scroll state.
/// Docs: <https://developer.android.com/reference/android/widget/NumberPicker.OnScrollListener>
/// java: android.widget.NumberPicker$OnScrollListener
pub struct NumberPicker_OnScrollListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NumberPicker_OnScrollListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NumberPicker_OnScrollListener with fn from_jobject(
  obj,
) {
  NumberPicker_OnScrollListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for NumberPicker_OnScrollListener with fn static_class_name() {
  Some(b"android/widget/NumberPicker$OnScrollListener")
}

///|
pub impl Eq for NumberPicker_OnScrollListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NumberPicker_OnScrollListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NumberPicker_OnScrollListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NumberPicker_OnScrollListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NumberPicker_OnScrollListener with Eq::{equal, not_equal}

///|
pub extend NumberPicker_OnScrollListener with Hash::{hash_combine, hash}

///|
pub extend NumberPicker_OnScrollListener with Show::{output, to_string}

///|
pub impl @debug.Debug for NumberPicker_OnScrollListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NumberPicker_OnScrollListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NumberPicker_OnScrollListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsNumberPicker_OnScrollListener {
  fn as_number_picker_on_scroll_listener(Self) -> NumberPicker_OnScrollListener
}

///|
pub impl IsNumberPicker_OnScrollListener for NumberPicker_OnScrollListener with fn as_number_picker_on_scroll_listener(
  self,
) {
  self
}

///|
pub extend NumberPicker_OnScrollListener with IsNumberPicker_OnScrollListener::{
  as_number_picker_on_scroll_listener,
}

///|
pub impl @JavaLang.IsObject for NumberPicker_OnScrollListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NumberPicker_OnScrollListener with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/widget/NumberPicker.OnScrollListener#SCROLL_STATE_FLING>
pub const NumberPicker_OnScrollListener_SCROLL_STATE_FLING : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/widget/NumberPicker.OnScrollListener#SCROLL_STATE_IDLE>
pub const NumberPicker_OnScrollListener_SCROLL_STATE_IDLE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/widget/NumberPicker.OnScrollListener#SCROLL_STATE_TOUCH_SCROLL>
pub const NumberPicker_OnScrollListener_SCROLL_STATE_TOUCH_SCROLL : Int32 = 1

///|
let m_number_picker_on_scroll_listener__on_scroll_state_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/NumberPicker$OnScrollListener", b"onScrollStateChange", b"(Landroid/widget/NumberPicker;I)V",
  false,
)

///|
/// Callback invoked while the number picker scroll state has changed.
/// Docs: <https://developer.android.com/reference/android/widget/NumberPicker.OnScrollListener#onScrollStateChange(android.widget.NumberPicker,%20int)>
pub fn[T : IsNumberPicker] NumberPicker_OnScrollListener::on_scroll_state_change(
  self : NumberPicker_OnScrollListener,
  view : T,
  scroll_state : Int32,
) -> Unit {
  m_number_picker_on_scroll_listener__on_scroll_state_change.invoke_void_obj_i32(
    self.0,
    view.as_number_picker().as_jobject(),
    scroll_state,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] NumberPicker_OnScrollListener::cast(
  obj : T,
) -> NumberPicker_OnScrollListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.NumberPicker$OnScrollListener.onScrollStateChange`.
pub fn NumberPicker_OnScrollListener::implement(
  on_scroll_state_change : (NumberPicker?, Int32) -> Unit raise?,
) -> NumberPicker_OnScrollListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/NumberPicker$OnScrollListener"],
    (__sig, __args) => {
      if __sig == "onScrollStateChange(Landroid/widget/NumberPicker;I)V" &&
        __args.length() >= 2 {
        let __a0 : NumberPicker? = match __args[0] {
          None => None
          Some(obj) => Some(NumberPicker::from_jobject(obj))
        }
        let __a1 = @JniRuntime.unbox_int(__args[1])
        on_scroll_state_change(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  NumberPicker_OnScrollListener::from_jobject(__proxy)
}
