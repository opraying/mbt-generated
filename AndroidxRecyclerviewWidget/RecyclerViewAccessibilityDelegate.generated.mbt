/// The AccessibilityDelegate used by RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate>
/// java: androidx.recyclerview.widget.RecyclerViewAccessibilityDelegate
pub struct RecyclerViewAccessibilityDelegate(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for RecyclerViewAccessibilityDelegate with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for RecyclerViewAccessibilityDelegate with from_jobject(obj) {
  RecyclerViewAccessibilityDelegate(obj)
}

pub impl @JniRuntime.JavaObject for RecyclerViewAccessibilityDelegate with static_class_name() {
  Some(b"androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate")
}

pub impl Eq for RecyclerViewAccessibilityDelegate with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for RecyclerViewAccessibilityDelegate with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for RecyclerViewAccessibilityDelegate with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend RecyclerViewAccessibilityDelegate with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend RecyclerViewAccessibilityDelegate with Eq::{equal, not_equal}

pub extend RecyclerViewAccessibilityDelegate with Hash::{hash_combine, hash}

pub extend RecyclerViewAccessibilityDelegate with Show::{output, to_string}

pub impl @debug.Debug for RecyclerViewAccessibilityDelegate with to_repr(self) {
  @debug.Repr::opaque_("RecyclerViewAccessibilityDelegate", @debug.Repr::literal(self.0.to_string()))
}

pub extend RecyclerViewAccessibilityDelegate with @debug.Debug::{to_repr}

pub(open) trait IsRecyclerViewAccessibilityDelegate {
  as_recycler_view_accessibility_delegate(Self) -> RecyclerViewAccessibilityDelegate
}

pub impl IsRecyclerViewAccessibilityDelegate for RecyclerViewAccessibilityDelegate with as_recycler_view_accessibility_delegate(self) {
  self
}

pub extend RecyclerViewAccessibilityDelegate with IsRecyclerViewAccessibilityDelegate::{as_recycler_view_accessibility_delegate}

pub impl @AndroidxCoreView.IsAccessibilityDelegateCompat for RecyclerViewAccessibilityDelegate with as_accessibility_delegate_compat(self) {
  @AndroidxCoreView.AccessibilityDelegateCompat::from_jobject(self.0)
}

pub extend RecyclerViewAccessibilityDelegate with @AndroidxCoreView.IsAccessibilityDelegateCompat::{as_accessibility_delegate_compat}

pub impl @JavaLang.IsObject for RecyclerViewAccessibilityDelegate with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend RecyclerViewAccessibilityDelegate with @JavaLang.IsObject::{as_object}

let m_recycler_view_accessibility_delegate__item_delegate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate", b"getItemDelegate", b"()Landroidx/core/view/AccessibilityDelegateCompat;", false)
/// Gets the AccessibilityDelegate for an individual item in the RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate#getItemDelegate()>
pub fn RecyclerViewAccessibilityDelegate::item_delegate(self : RecyclerViewAccessibilityDelegate) -> @AndroidxCoreView.AccessibilityDelegateCompat {
  let value = m_recycler_view_accessibility_delegate__item_delegate.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxCoreView.AccessibilityDelegateCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxCoreView.AccessibilityDelegateCompat::from_jobject(obj)
  }
}

let m_recycler_view_accessibility_delegate__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate", b"<init>", b"(Landroidx/recyclerview/widget/RecyclerView;)V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate#RecyclerViewAccessibilityDelegate(androidx.recyclerview.widget.RecyclerView)>
pub fn[T : IsRecyclerView] RecyclerViewAccessibilityDelegate::new(recycler_view : T) -> RecyclerViewAccessibilityDelegate {
  let made = m_recycler_view_accessibility_delegate__new.invoke_new_obj(recycler_view.as_recycler_view().as_jobject())
  match made {
    Some(obj) => RecyclerViewAccessibilityDelegate::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RecyclerViewAccessibilityDelegate::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_recycler_view_accessibility_delegate__on_initialize_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate", b"onInitializeAccessibilityEvent", b"(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate#onInitializeAccessibilityEvent(android.view.View,%20android.view.accessibility.AccessibilityEvent)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidViewAccessibility.IsAccessibilityEvent] RecyclerViewAccessibilityDelegate::on_initialize_accessibility_event(self : RecyclerViewAccessibilityDelegate, host : T0, event : T1) -> Unit {
  let args = m_recycler_view_accessibility_delegate__on_initialize_accessibility_event.borrow_args(2)
  let held0 = host.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = event.as_accessibility_event().as_jobject()
  args.set_obj(1, held1)
  m_recycler_view_accessibility_delegate__on_initialize_accessibility_event.invoke_void(self.0, args)
  m_recycler_view_accessibility_delegate__on_initialize_accessibility_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_recycler_view_accessibility_delegate__on_initialize_accessibility_node_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate", b"onInitializeAccessibilityNodeInfo", b"(Landroid/view/View;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;)V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate#onInitializeAccessibilityNodeInfo(android.view.View,%20androidx.core.view.accessibility.AccessibilityNodeInfoCompat)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidxCoreViewAccessibility.IsAccessibilityNodeInfoCompat] RecyclerViewAccessibilityDelegate::on_initialize_accessibility_node_info(self : RecyclerViewAccessibilityDelegate, host : T0, info : T1) -> Unit {
  let args = m_recycler_view_accessibility_delegate__on_initialize_accessibility_node_info.borrow_args(2)
  let held0 = host.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = info.as_accessibility_node_info_compat().as_jobject()
  args.set_obj(1, held1)
  m_recycler_view_accessibility_delegate__on_initialize_accessibility_node_info.invoke_void(self.0, args)
  m_recycler_view_accessibility_delegate__on_initialize_accessibility_node_info.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_recycler_view_accessibility_delegate__perform_accessibility_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate", b"performAccessibilityAction", b"(Landroid/view/View;ILandroid/os/Bundle;)Z", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate#performAccessibilityAction(android.view.View,%20int,%20android.os.Bundle)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidOs.IsBundle] RecyclerViewAccessibilityDelegate::perform_accessibility_action(self : RecyclerViewAccessibilityDelegate, host : T0, action : Int, args_ : T2?) -> Bool {
  let args = m_recycler_view_accessibility_delegate__perform_accessibility_action.borrow_args(3)
  let held0 = host.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, action)
  let held2 = match args_ {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_recycler_view_accessibility_delegate__perform_accessibility_action.invoke_bool(self.0, args)
  m_recycler_view_accessibility_delegate__perform_accessibility_action.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

pub fn[T : @JniRuntime.JavaObject] RecyclerViewAccessibilityDelegate::cast(obj : T) -> RecyclerViewAccessibilityDelegate? {
  @JniRuntime.cast(obj.as_jobject())
}

/// Sends an accessibility event of the given type.
/// Docs: <https://developer.android.com/reference/androidx/core/view/AccessibilityDelegateCompat#sendAccessibilityEvent(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] RecyclerViewAccessibilityDelegate::send_accessibility_event(self : RecyclerViewAccessibilityDelegate, host : T, event_type : Int) -> Unit {
  self.as_accessibility_delegate_compat().send_accessibility_event(host, event_type)
}

/// Sends an accessibility event.
/// Docs: <https://developer.android.com/reference/androidx/core/view/AccessibilityDelegateCompat#sendAccessibilityEventUnchecked(android.view.View,%20android.view.accessibility.AccessibilityEvent)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidViewAccessibility.IsAccessibilityEvent] RecyclerViewAccessibilityDelegate::send_accessibility_event_unchecked(self : RecyclerViewAccessibilityDelegate, host : T0, event : T1) -> Unit {
  self.as_accessibility_delegate_compat().send_accessibility_event_unchecked(host, event)
}

/// Dispatches an `AccessibilityEvent` to the host `View` first and then to its children for adding their text content to the event.
/// Docs: <https://developer.android.com/reference/androidx/core/view/AccessibilityDelegateCompat#dispatchPopulateAccessibilityEvent(android.view.View,%20android.view.accessibility.AccessibilityEvent)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidViewAccessibility.IsAccessibilityEvent] RecyclerViewAccessibilityDelegate::dispatch_populate_accessibility_event(self : RecyclerViewAccessibilityDelegate, host : T0, event : T1) -> Bool {
  self.as_accessibility_delegate_compat().dispatch_populate_accessibility_event(host, event)
}

/// Gives a chance to the host View to populate the accessibility event with its text content.
/// Docs: <https://developer.android.com/reference/androidx/core/view/AccessibilityDelegateCompat#onPopulateAccessibilityEvent(android.view.View,%20android.view.accessibility.AccessibilityEvent)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidViewAccessibility.IsAccessibilityEvent] RecyclerViewAccessibilityDelegate::on_populate_accessibility_event(self : RecyclerViewAccessibilityDelegate, host : T0, event : T1) -> Unit {
  self.as_accessibility_delegate_compat().on_populate_accessibility_event(host, event)
}

/// Called when a child of the host View has requested sending an `AccessibilityEvent` and gives an opportunity to the parent (the host) to augment the event.
/// Docs: <https://developer.android.com/reference/androidx/core/view/AccessibilityDelegateCompat#onRequestSendAccessibilityEvent(android.view.ViewGroup,%20android.view.View,%20android.view.accessibility.AccessibilityEvent)>
pub fn[T0 : @AndroidView.IsViewGroup, T1 : @AndroidView.IsView, T2 : @AndroidViewAccessibility.IsAccessibilityEvent] RecyclerViewAccessibilityDelegate::on_request_send_accessibility_event(self : RecyclerViewAccessibilityDelegate, host : T0, child : T1, event : T2) -> Bool {
  self.as_accessibility_delegate_compat().on_request_send_accessibility_event(host, child, event)
}

/// Gets the provider for managing a virtual view hierarchy rooted at this View and reported to `AccessibilityService`s that explore the window content.
/// Docs: <https://developer.android.com/reference/androidx/core/view/AccessibilityDelegateCompat#getAccessibilityNodeProvider(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerViewAccessibilityDelegate::get_accessibility_node_provider(self : RecyclerViewAccessibilityDelegate, host : T) -> @AndroidxCoreViewAccessibility.AccessibilityNodeProviderCompat? {
  self.as_accessibility_delegate_compat().get_accessibility_node_provider(host)
}

