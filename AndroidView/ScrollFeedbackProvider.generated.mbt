///|
/// Provides feedback to the user for scroll events on a `View`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ScrollFeedbackProvider>
/// java: android.view.ScrollFeedbackProvider
pub struct ScrollFeedbackProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ScrollFeedbackProvider with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ScrollFeedbackProvider with fn from_jobject(
  obj,
) {
  ScrollFeedbackProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for ScrollFeedbackProvider with fn static_class_name() {
  Some(b"android/view/ScrollFeedbackProvider")
}

///|
pub impl Eq for ScrollFeedbackProvider with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ScrollFeedbackProvider with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ScrollFeedbackProvider with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ScrollFeedbackProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ScrollFeedbackProvider with Eq::{equal, not_equal}

///|
pub extend ScrollFeedbackProvider with Hash::{hash_combine, hash}

///|
pub extend ScrollFeedbackProvider with Show::{output, to_string}

///|
pub impl @debug.Debug for ScrollFeedbackProvider with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ScrollFeedbackProvider",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ScrollFeedbackProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsScrollFeedbackProvider {
  fn as_scroll_feedback_provider(Self) -> ScrollFeedbackProvider
}

///|
pub impl IsScrollFeedbackProvider for ScrollFeedbackProvider with fn as_scroll_feedback_provider(
  self,
) {
  self
}

///|
pub extend ScrollFeedbackProvider with IsScrollFeedbackProvider::{
  as_scroll_feedback_provider,
}

///|
pub impl @JavaLang.IsObject for ScrollFeedbackProvider with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ScrollFeedbackProvider with @JavaLang.IsObject::{as_object}

///|
let m_scroll_feedback_provider__create_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScrollFeedbackProvider", b"createProvider", b"(Landroid/view/View;)Landroid/view/ScrollFeedbackProvider;",
  true,
)

///|
/// Creates a `ScrollFeedbackProvider` implementation for this device.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ScrollFeedbackProvider#createProvider(android.view.View)>
pub fn[T : IsView] ScrollFeedbackProvider::create_provider(
  view : T,
) -> ScrollFeedbackProvider raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_scroll_feedback_provider__create_provider.invoke_static_obj_obj(
    view.as_view().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ScrollFeedbackProvider::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ScrollFeedbackProvider::from_jobject(obj)
  }
}

///|
pub fn ScrollFeedbackProvider::create_provider_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_scroll_feedback_provider__on_scroll_limit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScrollFeedbackProvider", b"onScrollLimit", b"(IIIZ)V", false,
)

///|
/// Call this when the view has reached the scroll limit.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ScrollFeedbackProvider#onScrollLimit(int,%20int,%20int,%20boolean)>
pub fn ScrollFeedbackProvider::on_scroll_limit(
  self : ScrollFeedbackProvider,
  input_device_id : Int32,
  source : Int32,
  axis : Int32,
  is_start : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_scroll_feedback_provider__on_scroll_limit.borrow_args(4)
  args.set_i32(0, input_device_id)
  args.set_i32(1, source)
  args.set_i32(2, axis)
  args.set_bool(3, is_start)
  m_scroll_feedback_provider__on_scroll_limit.invoke_void(self.0, args)
  m_scroll_feedback_provider__on_scroll_limit.release_args()
}

///|
pub fn ScrollFeedbackProvider::on_scroll_limit_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_scroll_feedback_provider__on_scroll_progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScrollFeedbackProvider", b"onScrollProgress", b"(IIII)V", false,
)

///|
/// Call this when the view has scrolled.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ScrollFeedbackProvider#onScrollProgress(int,%20int,%20int,%20int)>
pub fn ScrollFeedbackProvider::on_scroll_progress(
  self : ScrollFeedbackProvider,
  input_device_id : Int32,
  source : Int32,
  axis : Int32,
  delta_in_pixels : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_scroll_feedback_provider__on_scroll_progress.invoke_void_i32_i32_i32_i32(
    self.0,
    input_device_id,
    source,
    axis,
    delta_in_pixels,
  )
}

///|
pub fn ScrollFeedbackProvider::on_scroll_progress_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_scroll_feedback_provider__on_snap_to_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScrollFeedbackProvider", b"onSnapToItem", b"(III)V", false,
)

///|
/// Call this when the view has snapped to an item.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ScrollFeedbackProvider#onSnapToItem(int,%20int,%20int)>
pub fn ScrollFeedbackProvider::on_snap_to_item(
  self : ScrollFeedbackProvider,
  input_device_id : Int32,
  source : Int32,
  axis : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_scroll_feedback_provider__on_snap_to_item.borrow_args(3)
  args.set_i32(0, input_device_id)
  args.set_i32(1, source)
  args.set_i32(2, axis)
  m_scroll_feedback_provider__on_snap_to_item.invoke_void(self.0, args)
  m_scroll_feedback_provider__on_snap_to_item.release_args()
}

///|
pub fn ScrollFeedbackProvider::on_snap_to_item_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] ScrollFeedbackProvider::cast(
  obj : T,
) -> ScrollFeedbackProvider? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.ScrollFeedbackProvider`.
pub fn ScrollFeedbackProvider::implement(
  on_snap_to_item? : (Int32, Int32, Int32) -> Unit raise?,
  on_scroll_limit? : (Int32, Int32, Int32, Bool) -> Unit raise?,
  on_scroll_progress? : (Int32, Int32, Int32, Int32) -> Unit raise?,
) -> ScrollFeedbackProvider raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/ScrollFeedbackProvider"],
    (__sig, __args) => {
      if __sig == "onSnapToItem(III)V" && __args.length() >= 3 {
        match on_snap_to_item {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            let __a1 = @JniRuntime.unbox_int(__args[1])
            let __a2 = @JniRuntime.unbox_int(__args[2])
            __cb(__a0, __a1, __a2)
            None
          }
        }
      } else if __sig == "onScrollLimit(IIIZ)V" && __args.length() >= 4 {
        match on_scroll_limit {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            let __a1 = @JniRuntime.unbox_int(__args[1])
            let __a2 = @JniRuntime.unbox_int(__args[2])
            let __a3 = @JniRuntime.unbox_bool(__args[3])
            __cb(__a0, __a1, __a2, __a3)
            None
          }
        }
      } else if __sig == "onScrollProgress(IIII)V" && __args.length() >= 4 {
        match on_scroll_progress {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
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
  ScrollFeedbackProvider::from_jobject(__proxy)
}
