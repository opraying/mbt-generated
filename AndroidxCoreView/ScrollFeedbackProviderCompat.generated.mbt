///|
/// Compat to access `ScrollFeedbackProvider` across different build versions.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ScrollFeedbackProviderCompat>
/// java: androidx.core.view.ScrollFeedbackProviderCompat
pub struct ScrollFeedbackProviderCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ScrollFeedbackProviderCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ScrollFeedbackProviderCompat with fn from_jobject(
  obj,
) {
  ScrollFeedbackProviderCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for ScrollFeedbackProviderCompat with fn static_class_name() {
  Some(b"androidx/core/view/ScrollFeedbackProviderCompat")
}

///|
pub impl Eq for ScrollFeedbackProviderCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ScrollFeedbackProviderCompat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ScrollFeedbackProviderCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ScrollFeedbackProviderCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ScrollFeedbackProviderCompat with Eq::{equal, not_equal}

///|
pub extend ScrollFeedbackProviderCompat with Hash::{hash_combine, hash}

///|
pub extend ScrollFeedbackProviderCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for ScrollFeedbackProviderCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ScrollFeedbackProviderCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ScrollFeedbackProviderCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsScrollFeedbackProviderCompat {
  fn as_scroll_feedback_provider_compat(Self) -> ScrollFeedbackProviderCompat
}

///|
pub impl IsScrollFeedbackProviderCompat for ScrollFeedbackProviderCompat with fn as_scroll_feedback_provider_compat(
  self,
) {
  self
}

///|
pub extend ScrollFeedbackProviderCompat with IsScrollFeedbackProviderCompat::{
  as_scroll_feedback_provider_compat,
}

///|
pub impl @JavaLang.IsObject for ScrollFeedbackProviderCompat with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ScrollFeedbackProviderCompat with @JavaLang.IsObject::{as_object}

///|
let m_scroll_feedback_provider_compat__create_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ScrollFeedbackProviderCompat", b"createProvider", b"(Landroid/view/View;)Landroidx/core/view/ScrollFeedbackProviderCompat;",
  true,
)

///|
/// Creates an instance of `ScrollFeedbackProviderCompat`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ScrollFeedbackProviderCompat#createProvider(android.view.View)>
pub fn[T : @AndroidView.IsView] ScrollFeedbackProviderCompat::create_provider(
  view : T,
) -> ScrollFeedbackProviderCompat {
  let value = m_scroll_feedback_provider_compat__create_provider.invoke_static_obj_obj(
    view.as_view().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ScrollFeedbackProviderCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ScrollFeedbackProviderCompat::from_jobject(obj)
  }
}

///|
let m_scroll_feedback_provider_compat__on_scroll_limit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ScrollFeedbackProviderCompat", b"onScrollLimit", b"(IIIZ)V",
  false,
)

///|
/// Call this when the view has reached the scroll limit.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ScrollFeedbackProviderCompat#onScrollLimit(int,%20int,%20int,%20boolean)>
pub fn ScrollFeedbackProviderCompat::on_scroll_limit(
  self : ScrollFeedbackProviderCompat,
  input_device_id : Int32,
  source : Int32,
  axis : Int32,
  is_start : Bool,
) -> Unit {
  let args = m_scroll_feedback_provider_compat__on_scroll_limit.borrow_args(4)
  args.set_i32(0, input_device_id)
  args.set_i32(1, source)
  args.set_i32(2, axis)
  args.set_bool(3, is_start)
  m_scroll_feedback_provider_compat__on_scroll_limit.invoke_void(self.0, args)
  m_scroll_feedback_provider_compat__on_scroll_limit.release_args()
}

///|
let m_scroll_feedback_provider_compat__on_scroll_progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ScrollFeedbackProviderCompat", b"onScrollProgress", b"(IIII)V",
  false,
)

///|
/// Call this when the view has scrolled.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ScrollFeedbackProviderCompat#onScrollProgress(int,%20int,%20int,%20int)>
pub fn ScrollFeedbackProviderCompat::on_scroll_progress(
  self : ScrollFeedbackProviderCompat,
  input_device_id : Int32,
  source : Int32,
  axis : Int32,
  delta_in_pixels : Int32,
) -> Unit {
  m_scroll_feedback_provider_compat__on_scroll_progress.invoke_void_i32_i32_i32_i32(
    self.0,
    input_device_id,
    source,
    axis,
    delta_in_pixels,
  )
}

///|
let m_scroll_feedback_provider_compat__on_snap_to_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ScrollFeedbackProviderCompat", b"onSnapToItem", b"(III)V",
  false,
)

///|
/// Call this when the view has snapped to an item.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ScrollFeedbackProviderCompat#onSnapToItem(int,%20int,%20int)>
pub fn ScrollFeedbackProviderCompat::on_snap_to_item(
  self : ScrollFeedbackProviderCompat,
  input_device_id : Int32,
  source : Int32,
  axis : Int32,
) -> Unit {
  let args = m_scroll_feedback_provider_compat__on_snap_to_item.borrow_args(3)
  args.set_i32(0, input_device_id)
  args.set_i32(1, source)
  args.set_i32(2, axis)
  m_scroll_feedback_provider_compat__on_snap_to_item.invoke_void(self.0, args)
  m_scroll_feedback_provider_compat__on_snap_to_item.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] ScrollFeedbackProviderCompat::cast(
  obj : T,
) -> ScrollFeedbackProviderCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
