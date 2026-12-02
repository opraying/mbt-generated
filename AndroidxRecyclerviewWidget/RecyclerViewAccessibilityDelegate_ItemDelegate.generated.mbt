/// The default implementation of accessibility delegate for the individual items of the RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate.ItemDelegate>
/// java: androidx.recyclerview.widget.RecyclerViewAccessibilityDelegate$ItemDelegate
pub struct RecyclerViewAccessibilityDelegate_ItemDelegate(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for RecyclerViewAccessibilityDelegate_ItemDelegate with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for RecyclerViewAccessibilityDelegate_ItemDelegate with from_jobject(obj) {
  RecyclerViewAccessibilityDelegate_ItemDelegate(obj)
}

pub impl @JniRuntime.JavaObject for RecyclerViewAccessibilityDelegate_ItemDelegate with static_class_name() {
  Some(b"androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate$ItemDelegate")
}

pub impl Eq for RecyclerViewAccessibilityDelegate_ItemDelegate with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for RecyclerViewAccessibilityDelegate_ItemDelegate with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for RecyclerViewAccessibilityDelegate_ItemDelegate with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend RecyclerViewAccessibilityDelegate_ItemDelegate with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend RecyclerViewAccessibilityDelegate_ItemDelegate with Eq::{equal, not_equal}

pub extend RecyclerViewAccessibilityDelegate_ItemDelegate with Hash::{hash_combine, hash}

pub extend RecyclerViewAccessibilityDelegate_ItemDelegate with Show::{output, to_string}

pub impl @debug.Debug for RecyclerViewAccessibilityDelegate_ItemDelegate with to_repr(self) {
  @debug.Repr::opaque_("RecyclerViewAccessibilityDelegate_ItemDelegate", @debug.Repr::literal(self.0.to_string()))
}

pub extend RecyclerViewAccessibilityDelegate_ItemDelegate with @debug.Debug::{to_repr}

pub(open) trait IsRecyclerViewAccessibilityDelegate_ItemDelegate {
  as_recycler_view_accessibility_delegate_item_delegate(Self) -> RecyclerViewAccessibilityDelegate_ItemDelegate
}

pub impl IsRecyclerViewAccessibilityDelegate_ItemDelegate for RecyclerViewAccessibilityDelegate_ItemDelegate with as_recycler_view_accessibility_delegate_item_delegate(self) {
  self
}

pub extend RecyclerViewAccessibilityDelegate_ItemDelegate with IsRecyclerViewAccessibilityDelegate_ItemDelegate::{as_recycler_view_accessibility_delegate_item_delegate}

pub impl @AndroidxCoreView.IsAccessibilityDelegateCompat for RecyclerViewAccessibilityDelegate_ItemDelegate with as_accessibility_delegate_compat(self) {
  @AndroidxCoreView.AccessibilityDelegateCompat::from_jobject(self.0)
}

pub extend RecyclerViewAccessibilityDelegate_ItemDelegate with @AndroidxCoreView.IsAccessibilityDelegateCompat::{as_accessibility_delegate_compat}

pub impl @JavaLang.IsObject for RecyclerViewAccessibilityDelegate_ItemDelegate with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend RecyclerViewAccessibilityDelegate_ItemDelegate with @JavaLang.IsObject::{as_object}

let m_recycler_view_accessibility_delegate_item_delegate__dispatch_populate_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate$ItemDelegate", b"dispatchPopulateAccessibilityEvent", b"(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate.ItemDelegate#dispatchPopulateAccessibilityEvent(android.view.View,%20android.view.accessibility.AccessibilityEvent)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidViewAccessibility.IsAccessibilityEvent] RecyclerViewAccessibilityDelegate_ItemDelegate::dispatch_populate_accessibility_event(self : RecyclerViewAccessibilityDelegate_ItemDelegate, host : T0, event : T1) -> Bool {
  let args = m_recycler_view_accessibility_delegate_item_delegate__dispatch_populate_accessibility_event.borrow_args(2)
  let held0 = host.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = event.as_accessibility_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_recycler_view_accessibility_delegate_item_delegate__dispatch_populate_accessibility_event.invoke_bool(self.0, args)
  m_recycler_view_accessibility_delegate_item_delegate__dispatch_populate_accessibility_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

let m_recycler_view_accessibility_delegate_item_delegate__get_accessibility_node_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate$ItemDelegate", b"getAccessibilityNodeProvider", b"(Landroid/view/View;)Landroidx/core/view/accessibility/AccessibilityNodeProviderCompat;", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate.ItemDelegate#getAccessibilityNodeProvider(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerViewAccessibilityDelegate_ItemDelegate::get_accessibility_node_provider(self : RecyclerViewAccessibilityDelegate_ItemDelegate, host : T) -> @AndroidxCoreViewAccessibility.AccessibilityNodeProviderCompat? {
  let value = m_recycler_view_accessibility_delegate_item_delegate__get_accessibility_node_provider.invoke_obj_obj(self.0, host.as_view().as_jobject())
  match value {
    None => None
    Some(obj) => Some(@AndroidxCoreViewAccessibility.AccessibilityNodeProviderCompat::from_jobject(obj))
  }
}

let m_recycler_view_accessibility_delegate_item_delegate__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate$ItemDelegate", b"<init>", b"(Landroidx/recyclerview/widget/RecyclerViewAccessibilityDelegate;)V", false)
/// Creates an item delegate for the given `RecyclerViewAccessibilityDelegate`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate.ItemDelegate#ItemDelegate(androidx.recyclerview.widget.RecyclerViewAccessibilityDelegate)>
pub fn[T : IsRecyclerViewAccessibilityDelegate] RecyclerViewAccessibilityDelegate_ItemDelegate::new(recycler_view_delegate : T) -> RecyclerViewAccessibilityDelegate_ItemDelegate {
  let made = m_recycler_view_accessibility_delegate_item_delegate__new.invoke_new_obj(recycler_view_delegate.as_recycler_view_accessibility_delegate().as_jobject())
  match made {
    Some(obj) => RecyclerViewAccessibilityDelegate_ItemDelegate::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RecyclerViewAccessibilityDelegate_ItemDelegate::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_recycler_view_accessibility_delegate_item_delegate__on_initialize_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate$ItemDelegate", b"onInitializeAccessibilityEvent", b"(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate.ItemDelegate#onInitializeAccessibilityEvent(android.view.View,%20android.view.accessibility.AccessibilityEvent)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidViewAccessibility.IsAccessibilityEvent] RecyclerViewAccessibilityDelegate_ItemDelegate::on_initialize_accessibility_event(self : RecyclerViewAccessibilityDelegate_ItemDelegate, host : T0, event : T1) -> Unit {
  let args = m_recycler_view_accessibility_delegate_item_delegate__on_initialize_accessibility_event.borrow_args(2)
  let held0 = host.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = event.as_accessibility_event().as_jobject()
  args.set_obj(1, held1)
  m_recycler_view_accessibility_delegate_item_delegate__on_initialize_accessibility_event.invoke_void(self.0, args)
  m_recycler_view_accessibility_delegate_item_delegate__on_initialize_accessibility_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_recycler_view_accessibility_delegate_item_delegate__on_initialize_accessibility_node_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate$ItemDelegate", b"onInitializeAccessibilityNodeInfo", b"(Landroid/view/View;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;)V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate.ItemDelegate#onInitializeAccessibilityNodeInfo(android.view.View,%20androidx.core.view.accessibility.AccessibilityNodeInfoCompat)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidxCoreViewAccessibility.IsAccessibilityNodeInfoCompat] RecyclerViewAccessibilityDelegate_ItemDelegate::on_initialize_accessibility_node_info(self : RecyclerViewAccessibilityDelegate_ItemDelegate, host : T0, info : T1) -> Unit {
  let args = m_recycler_view_accessibility_delegate_item_delegate__on_initialize_accessibility_node_info.borrow_args(2)
  let held0 = host.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = info.as_accessibility_node_info_compat().as_jobject()
  args.set_obj(1, held1)
  m_recycler_view_accessibility_delegate_item_delegate__on_initialize_accessibility_node_info.invoke_void(self.0, args)
  m_recycler_view_accessibility_delegate_item_delegate__on_initialize_accessibility_node_info.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_recycler_view_accessibility_delegate_item_delegate__on_populate_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate$ItemDelegate", b"onPopulateAccessibilityEvent", b"(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate.ItemDelegate#onPopulateAccessibilityEvent(android.view.View,%20android.view.accessibility.AccessibilityEvent)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidViewAccessibility.IsAccessibilityEvent] RecyclerViewAccessibilityDelegate_ItemDelegate::on_populate_accessibility_event(self : RecyclerViewAccessibilityDelegate_ItemDelegate, host : T0, event : T1) -> Unit {
  let args = m_recycler_view_accessibility_delegate_item_delegate__on_populate_accessibility_event.borrow_args(2)
  let held0 = host.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = event.as_accessibility_event().as_jobject()
  args.set_obj(1, held1)
  m_recycler_view_accessibility_delegate_item_delegate__on_populate_accessibility_event.invoke_void(self.0, args)
  m_recycler_view_accessibility_delegate_item_delegate__on_populate_accessibility_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_recycler_view_accessibility_delegate_item_delegate__on_request_send_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate$ItemDelegate", b"onRequestSendAccessibilityEvent", b"(Landroid/view/ViewGroup;Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate.ItemDelegate#onRequestSendAccessibilityEvent(android.view.ViewGroup,%20android.view.View,%20android.view.accessibility.AccessibilityEvent)>
pub fn[T0 : @AndroidView.IsViewGroup, T1 : @AndroidView.IsView, T2 : @AndroidViewAccessibility.IsAccessibilityEvent] RecyclerViewAccessibilityDelegate_ItemDelegate::on_request_send_accessibility_event(self : RecyclerViewAccessibilityDelegate_ItemDelegate, host : T0, child : T1, event : T2) -> Bool {
  let args = m_recycler_view_accessibility_delegate_item_delegate__on_request_send_accessibility_event.borrow_args(3)
  let held0 = host.as_view_group().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = event.as_accessibility_event().as_jobject()
  args.set_obj(2, held2)
  let value = m_recycler_view_accessibility_delegate_item_delegate__on_request_send_accessibility_event.invoke_bool(self.0, args)
  m_recycler_view_accessibility_delegate_item_delegate__on_request_send_accessibility_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

let m_recycler_view_accessibility_delegate_item_delegate__perform_accessibility_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate$ItemDelegate", b"performAccessibilityAction", b"(Landroid/view/View;ILandroid/os/Bundle;)Z", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate.ItemDelegate#performAccessibilityAction(android.view.View,%20int,%20android.os.Bundle)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidOs.IsBundle] RecyclerViewAccessibilityDelegate_ItemDelegate::perform_accessibility_action(self : RecyclerViewAccessibilityDelegate_ItemDelegate, host : T0, action : Int, args_ : T2?) -> Bool {
  let args = m_recycler_view_accessibility_delegate_item_delegate__perform_accessibility_action.borrow_args(3)
  let held0 = host.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, action)
  let held2 = match args_ {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_recycler_view_accessibility_delegate_item_delegate__perform_accessibility_action.invoke_bool(self.0, args)
  m_recycler_view_accessibility_delegate_item_delegate__perform_accessibility_action.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

let m_recycler_view_accessibility_delegate_item_delegate__send_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate$ItemDelegate", b"sendAccessibilityEvent", b"(Landroid/view/View;I)V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate.ItemDelegate#sendAccessibilityEvent(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] RecyclerViewAccessibilityDelegate_ItemDelegate::send_accessibility_event(self : RecyclerViewAccessibilityDelegate_ItemDelegate, host : T, event_type : Int) -> Unit {
  let args = m_recycler_view_accessibility_delegate_item_delegate__send_accessibility_event.borrow_args(2)
  let held0 = host.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, event_type)
  m_recycler_view_accessibility_delegate_item_delegate__send_accessibility_event.invoke_void(self.0, args)
  m_recycler_view_accessibility_delegate_item_delegate__send_accessibility_event.release_args()
  @JniRuntime.keepalive(held0)
}

let m_recycler_view_accessibility_delegate_item_delegate__send_accessibility_event_unchecked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate$ItemDelegate", b"sendAccessibilityEventUnchecked", b"(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate.ItemDelegate#sendAccessibilityEventUnchecked(android.view.View,%20android.view.accessibility.AccessibilityEvent)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidViewAccessibility.IsAccessibilityEvent] RecyclerViewAccessibilityDelegate_ItemDelegate::send_accessibility_event_unchecked(self : RecyclerViewAccessibilityDelegate_ItemDelegate, host : T0, event : T1) -> Unit {
  let args = m_recycler_view_accessibility_delegate_item_delegate__send_accessibility_event_unchecked.borrow_args(2)
  let held0 = host.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = event.as_accessibility_event().as_jobject()
  args.set_obj(1, held1)
  m_recycler_view_accessibility_delegate_item_delegate__send_accessibility_event_unchecked.invoke_void(self.0, args)
  m_recycler_view_accessibility_delegate_item_delegate__send_accessibility_event_unchecked.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

pub fn[T : @JniRuntime.JavaObject] RecyclerViewAccessibilityDelegate_ItemDelegate::cast(obj : T) -> RecyclerViewAccessibilityDelegate_ItemDelegate? {
  @JniRuntime.cast(obj.as_jobject())
}

