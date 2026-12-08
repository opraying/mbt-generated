///|
/// The accessibility delegate used by the `RecyclerView` that displays views for `Preference`s.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceRecyclerViewAccessibilityDelegate>
/// java: androidx.preference.PreferenceRecyclerViewAccessibilityDelegate
pub struct PreferenceRecyclerViewAccessibilityDelegate(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PreferenceRecyclerViewAccessibilityDelegate with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PreferenceRecyclerViewAccessibilityDelegate with fn from_jobject(
  obj,
) {
  PreferenceRecyclerViewAccessibilityDelegate(obj)
}

///|
pub impl @JniRuntime.JavaObject for PreferenceRecyclerViewAccessibilityDelegate with fn static_class_name() {
  Some(b"androidx/preference/PreferenceRecyclerViewAccessibilityDelegate")
}

///|
pub impl Eq for PreferenceRecyclerViewAccessibilityDelegate with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for PreferenceRecyclerViewAccessibilityDelegate with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PreferenceRecyclerViewAccessibilityDelegate with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PreferenceRecyclerViewAccessibilityDelegate with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PreferenceRecyclerViewAccessibilityDelegate with Eq::{
  equal,
  not_equal,
}

///|
pub extend PreferenceRecyclerViewAccessibilityDelegate with Hash::{
  hash_combine,
  hash,
}

///|
pub extend PreferenceRecyclerViewAccessibilityDelegate with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for PreferenceRecyclerViewAccessibilityDelegate with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PreferenceRecyclerViewAccessibilityDelegate",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PreferenceRecyclerViewAccessibilityDelegate with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsPreferenceRecyclerViewAccessibilityDelegate {
  fn as_preference_recycler_view_accessibility_delegate(Self) -> PreferenceRecyclerViewAccessibilityDelegate
}

///|
pub impl IsPreferenceRecyclerViewAccessibilityDelegate for PreferenceRecyclerViewAccessibilityDelegate with fn as_preference_recycler_view_accessibility_delegate(
  self,
) {
  self
}

///|
pub extend PreferenceRecyclerViewAccessibilityDelegate with IsPreferenceRecyclerViewAccessibilityDelegate::{
  as_preference_recycler_view_accessibility_delegate,
}

///|
pub impl @AndroidxCoreView.IsAccessibilityDelegateCompat for PreferenceRecyclerViewAccessibilityDelegate with fn as_accessibility_delegate_compat(
  self,
) {
  @AndroidxCoreView.AccessibilityDelegateCompat::from_jobject(self.0)
}

///|
pub extend PreferenceRecyclerViewAccessibilityDelegate with @AndroidxCoreView.IsAccessibilityDelegateCompat::{
  as_accessibility_delegate_compat,
}

///|
pub impl @AndroidxRecyclerviewWidget.IsRecyclerViewAccessibilityDelegate for PreferenceRecyclerViewAccessibilityDelegate with fn as_recycler_view_accessibility_delegate(
  self,
) {
  @AndroidxRecyclerviewWidget.RecyclerViewAccessibilityDelegate::from_jobject(
    self.0,
  )
}

///|
pub extend PreferenceRecyclerViewAccessibilityDelegate with @AndroidxRecyclerviewWidget.IsRecyclerViewAccessibilityDelegate::{
  as_recycler_view_accessibility_delegate,
}

///|
pub impl @JavaLang.IsObject for PreferenceRecyclerViewAccessibilityDelegate with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PreferenceRecyclerViewAccessibilityDelegate with @JavaLang.IsObject::{
  as_object,
}

///|
let m_preference_recycler_view_accessibility_delegate__item_delegate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceRecyclerViewAccessibilityDelegate", b"getItemDelegate",
  b"()Landroidx/core/view/AccessibilityDelegateCompat;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceRecyclerViewAccessibilityDelegate#getItemDelegate()>
pub fn PreferenceRecyclerViewAccessibilityDelegate::item_delegate(
  self : PreferenceRecyclerViewAccessibilityDelegate,
) -> @AndroidxCoreView.AccessibilityDelegateCompat {
  let value = m_preference_recycler_view_accessibility_delegate__item_delegate.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxCoreView.AccessibilityDelegateCompat::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxCoreView.AccessibilityDelegateCompat::from_jobject(obj)
  }
}

///|
let m_preference_recycler_view_accessibility_delegate__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceRecyclerViewAccessibilityDelegate", b"<init>",
  b"(Landroidx/recyclerview/widget/RecyclerView;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceRecyclerViewAccessibilityDelegate#PreferenceRecyclerViewAccessibilityDelegate(androidx.recyclerview.widget.RecyclerView)>
pub fn[T : @AndroidxRecyclerviewWidget.IsRecyclerView] PreferenceRecyclerViewAccessibilityDelegate::new(
  recycler_view : T,
) -> PreferenceRecyclerViewAccessibilityDelegate {
  let made = m_preference_recycler_view_accessibility_delegate__new.invoke_new_obj(
    recycler_view.as_recycler_view().as_jobject(),
  )
  match made {
    Some(obj) => PreferenceRecyclerViewAccessibilityDelegate::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PreferenceRecyclerViewAccessibilityDelegate::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PreferenceRecyclerViewAccessibilityDelegate::cast(
  obj : T,
) -> PreferenceRecyclerViewAccessibilityDelegate? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate#performAccessibilityAction(android.view.View,%20int,%20android.os.Bundle)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidOs.IsBundle] PreferenceRecyclerViewAccessibilityDelegate::perform_accessibility_action(
  self : PreferenceRecyclerViewAccessibilityDelegate,
  host : T0,
  action : Int32,
  args_ : T2?,
) -> Bool {
  self
  .as_recycler_view_accessibility_delegate()
  .perform_accessibility_action(host, action, args_)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate#onInitializeAccessibilityNodeInfo(android.view.View,%20androidx.core.view.accessibility.AccessibilityNodeInfoCompat)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidxCoreViewAccessibility.IsAccessibilityNodeInfoCompat,
] PreferenceRecyclerViewAccessibilityDelegate::on_initialize_accessibility_node_info(
  self : PreferenceRecyclerViewAccessibilityDelegate,
  host : T0,
  info : T1,
) -> Unit {
  self
  .as_recycler_view_accessibility_delegate()
  .on_initialize_accessibility_node_info(host, info)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate#onInitializeAccessibilityEvent(android.view.View,%20android.view.accessibility.AccessibilityEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidViewAccessibility.IsAccessibilityEvent,
] PreferenceRecyclerViewAccessibilityDelegate::on_initialize_accessibility_event(
  self : PreferenceRecyclerViewAccessibilityDelegate,
  host : T0,
  event : T1,
) -> Unit {
  self
  .as_recycler_view_accessibility_delegate()
  .on_initialize_accessibility_event(host, event)
}

///|
/// Sends an accessibility event of the given type.
/// Docs: <https://developer.android.com/reference/androidx/core/view/AccessibilityDelegateCompat#sendAccessibilityEvent(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] PreferenceRecyclerViewAccessibilityDelegate::send_accessibility_event(
  self : PreferenceRecyclerViewAccessibilityDelegate,
  host : T,
  event_type : Int32,
) -> Unit {
  self
  .as_accessibility_delegate_compat()
  .send_accessibility_event(host, event_type)
}

///|
/// Sends an accessibility event.
/// Docs: <https://developer.android.com/reference/androidx/core/view/AccessibilityDelegateCompat#sendAccessibilityEventUnchecked(android.view.View,%20android.view.accessibility.AccessibilityEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidViewAccessibility.IsAccessibilityEvent,
] PreferenceRecyclerViewAccessibilityDelegate::send_accessibility_event_unchecked(
  self : PreferenceRecyclerViewAccessibilityDelegate,
  host : T0,
  event : T1,
) -> Unit {
  self
  .as_accessibility_delegate_compat()
  .send_accessibility_event_unchecked(host, event)
}

///|
/// Dispatches an `AccessibilityEvent` to the host `View` first and then to its children for adding their text content to the event.
/// Docs: <https://developer.android.com/reference/androidx/core/view/AccessibilityDelegateCompat#dispatchPopulateAccessibilityEvent(android.view.View,%20android.view.accessibility.AccessibilityEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidViewAccessibility.IsAccessibilityEvent,
] PreferenceRecyclerViewAccessibilityDelegate::dispatch_populate_accessibility_event(
  self : PreferenceRecyclerViewAccessibilityDelegate,
  host : T0,
  event : T1,
) -> Bool {
  self
  .as_accessibility_delegate_compat()
  .dispatch_populate_accessibility_event(host, event)
}

///|
/// Gives a chance to the host View to populate the accessibility event with its text content.
/// Docs: <https://developer.android.com/reference/androidx/core/view/AccessibilityDelegateCompat#onPopulateAccessibilityEvent(android.view.View,%20android.view.accessibility.AccessibilityEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidViewAccessibility.IsAccessibilityEvent,
] PreferenceRecyclerViewAccessibilityDelegate::on_populate_accessibility_event(
  self : PreferenceRecyclerViewAccessibilityDelegate,
  host : T0,
  event : T1,
) -> Unit {
  self
  .as_accessibility_delegate_compat()
  .on_populate_accessibility_event(host, event)
}

///|
/// Called when a child of the host View has requested sending an `AccessibilityEvent` and gives an opportunity to the parent (the host) to augment the event.
/// Docs: <https://developer.android.com/reference/androidx/core/view/AccessibilityDelegateCompat#onRequestSendAccessibilityEvent(android.view.ViewGroup,%20android.view.View,%20android.view.accessibility.AccessibilityEvent)>
pub fn[
  T0 : @AndroidView.IsViewGroup,
  T1 : @AndroidView.IsView,
  T2 : @AndroidViewAccessibility.IsAccessibilityEvent,
] PreferenceRecyclerViewAccessibilityDelegate::on_request_send_accessibility_event(
  self : PreferenceRecyclerViewAccessibilityDelegate,
  host : T0,
  child : T1,
  event : T2,
) -> Bool {
  self
  .as_accessibility_delegate_compat()
  .on_request_send_accessibility_event(host, child, event)
}

///|
/// Gets the provider for managing a virtual view hierarchy rooted at this View and reported to `AccessibilityService`s that explore the window content.
/// Docs: <https://developer.android.com/reference/androidx/core/view/AccessibilityDelegateCompat#getAccessibilityNodeProvider(android.view.View)>
pub fn[T : @AndroidView.IsView] PreferenceRecyclerViewAccessibilityDelegate::get_accessibility_node_provider(
  self : PreferenceRecyclerViewAccessibilityDelegate,
  host : T,
) -> @AndroidxCoreViewAccessibility.AccessibilityNodeProviderCompat? {
  self.as_accessibility_delegate_compat().get_accessibility_node_provider(host)
}
