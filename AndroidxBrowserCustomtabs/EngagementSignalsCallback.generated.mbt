///|
/// A callback class for custom tabs clients to get messages regarding the user's engagement with the webpage within their custom tabs.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/EngagementSignalsCallback>
/// java: androidx.browser.customtabs.EngagementSignalsCallback
pub struct EngagementSignalsCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EngagementSignalsCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EngagementSignalsCallback with fn from_jobject(
  obj,
) {
  EngagementSignalsCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for EngagementSignalsCallback with fn static_class_name() {
  Some(b"androidx/browser/customtabs/EngagementSignalsCallback")
}

///|
pub impl Eq for EngagementSignalsCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EngagementSignalsCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EngagementSignalsCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EngagementSignalsCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EngagementSignalsCallback with Eq::{equal, not_equal}

///|
pub extend EngagementSignalsCallback with Hash::{hash_combine, hash}

///|
pub extend EngagementSignalsCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for EngagementSignalsCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "EngagementSignalsCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EngagementSignalsCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsEngagementSignalsCallback {
  fn as_engagement_signals_callback(Self) -> EngagementSignalsCallback
}

///|
pub impl IsEngagementSignalsCallback for EngagementSignalsCallback with fn as_engagement_signals_callback(
  self,
) {
  self
}

///|
pub extend EngagementSignalsCallback with IsEngagementSignalsCallback::{
  as_engagement_signals_callback,
}

///|
pub impl @JavaLang.IsObject for EngagementSignalsCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EngagementSignalsCallback with @JavaLang.IsObject::{as_object}

///|
let m_engagement_signals_callback__on_greatest_scroll_percentage_increased : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/EngagementSignalsCallback", b"onGreatestScrollPercentageIncreased",
  b"(ILandroid/os/Bundle;)V", false,
)

///|
/// Called when a user has reached a greater scroll percentage on the page.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/EngagementSignalsCallback#onGreatestScrollPercentageIncreased(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] EngagementSignalsCallback::on_greatest_scroll_percentage_increased(
  self : EngagementSignalsCallback,
  scroll_percentage : Int32,
  extras : T,
) -> Unit {
  m_engagement_signals_callback__on_greatest_scroll_percentage_increased.invoke_void_i32_obj(
    self.0,
    scroll_percentage,
    extras.as_bundle().as_jobject(),
  )
}

///|
let m_engagement_signals_callback__on_session_ended : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/EngagementSignalsCallback", b"onSessionEnded", b"(ZLandroid/os/Bundle;)V",
  false,
)

///|
/// Called when a `CustomTabsSession` is ending or when no further Engagement Signals callbacks are expected to report whether any user action has occurred during the session.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/EngagementSignalsCallback#onSessionEnded(boolean,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] EngagementSignalsCallback::on_session_ended(
  self : EngagementSignalsCallback,
  did_user_interact : Bool,
  extras : T,
) -> Unit {
  let args = m_engagement_signals_callback__on_session_ended.borrow_args(2)
  args.set_bool(0, did_user_interact)
  let held1 = extras.as_bundle().as_jobject()
  args.set_obj(1, held1)
  m_engagement_signals_callback__on_session_ended.invoke_void(self.0, args)
  m_engagement_signals_callback__on_session_ended.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_engagement_signals_callback__on_vertical_scroll_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/EngagementSignalsCallback", b"onVerticalScrollEvent",
  b"(ZLandroid/os/Bundle;)V", false,
)

///|
/// Called when a user scrolls the tab.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/EngagementSignalsCallback#onVerticalScrollEvent(boolean,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] EngagementSignalsCallback::on_vertical_scroll_event(
  self : EngagementSignalsCallback,
  is_direction_up : Bool,
  extras : T,
) -> Unit {
  let args = m_engagement_signals_callback__on_vertical_scroll_event.borrow_args(
    2,
  )
  args.set_bool(0, is_direction_up)
  let held1 = extras.as_bundle().as_jobject()
  args.set_obj(1, held1)
  m_engagement_signals_callback__on_vertical_scroll_event.invoke_void(
    self.0,
    args,
  )
  m_engagement_signals_callback__on_vertical_scroll_event.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] EngagementSignalsCallback::cast(
  obj : T,
) -> EngagementSignalsCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
