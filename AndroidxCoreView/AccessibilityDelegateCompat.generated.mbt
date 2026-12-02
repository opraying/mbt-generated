/// Helper for accessing `AccessibilityDelegate`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/AccessibilityDelegateCompat>
/// java: androidx.core.view.AccessibilityDelegateCompat
pub struct AccessibilityDelegateCompat(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for AccessibilityDelegateCompat with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for AccessibilityDelegateCompat with from_jobject(obj) {
  AccessibilityDelegateCompat(obj)
}

pub impl @JniRuntime.JavaObject for AccessibilityDelegateCompat with static_class_name() {
  Some(b"androidx/core/view/AccessibilityDelegateCompat")
}

pub impl Eq for AccessibilityDelegateCompat with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for AccessibilityDelegateCompat with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for AccessibilityDelegateCompat with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend AccessibilityDelegateCompat with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend AccessibilityDelegateCompat with Eq::{equal, not_equal}

pub extend AccessibilityDelegateCompat with Hash::{hash_combine, hash}

pub extend AccessibilityDelegateCompat with Show::{output, to_string}

pub impl @debug.Debug for AccessibilityDelegateCompat with to_repr(self) {
  @debug.Repr::opaque_("AccessibilityDelegateCompat", @debug.Repr::literal(self.0.to_string()))
}

pub extend AccessibilityDelegateCompat with @debug.Debug::{to_repr}

pub(open) trait IsAccessibilityDelegateCompat {
  as_accessibility_delegate_compat(Self) -> AccessibilityDelegateCompat
}

pub impl IsAccessibilityDelegateCompat for AccessibilityDelegateCompat with as_accessibility_delegate_compat(self) {
  self
}

pub extend AccessibilityDelegateCompat with IsAccessibilityDelegateCompat::{as_accessibility_delegate_compat}

pub impl @JavaLang.IsObject for AccessibilityDelegateCompat with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend AccessibilityDelegateCompat with @JavaLang.IsObject::{as_object}

let m_accessibility_delegate_compat__dispatch_populate_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/AccessibilityDelegateCompat", b"dispatchPopulateAccessibilityEvent", b"(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z", false)
/// Dispatches an `AccessibilityEvent` to the host `View` first and then to its children for adding their text content to the event.
/// Docs: <https://developer.android.com/reference/androidx/core/view/AccessibilityDelegateCompat#dispatchPopulateAccessibilityEvent(android.view.View,%20android.view.accessibility.AccessibilityEvent)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidViewAccessibility.IsAccessibilityEvent] AccessibilityDelegateCompat::dispatch_populate_accessibility_event(self : AccessibilityDelegateCompat, host : T0, event : T1) -> Bool {
  let args = m_accessibility_delegate_compat__dispatch_populate_accessibility_event.borrow_args(2)
  let held0 = host.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = event.as_accessibility_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_accessibility_delegate_compat__dispatch_populate_accessibility_event.invoke_bool(self.0, args)
  m_accessibility_delegate_compat__dispatch_populate_accessibility_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

let m_accessibility_delegate_compat__get_accessibility_node_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/AccessibilityDelegateCompat", b"getAccessibilityNodeProvider", b"(Landroid/view/View;)Landroidx/core/view/accessibility/AccessibilityNodeProviderCompat;", false)
/// Gets the provider for managing a virtual view hierarchy rooted at this View and reported to `AccessibilityService`s that explore the window content.
/// Docs: <https://developer.android.com/reference/androidx/core/view/AccessibilityDelegateCompat#getAccessibilityNodeProvider(android.view.View)>
pub fn[T : @AndroidView.IsView] AccessibilityDelegateCompat::get_accessibility_node_provider(self : AccessibilityDelegateCompat, host : T) -> @AndroidxCoreViewAccessibility.AccessibilityNodeProviderCompat? {
  let value = m_accessibility_delegate_compat__get_accessibility_node_provider.invoke_obj_obj(self.0, host.as_view().as_jobject())
  match value {
    None => None
    Some(obj) => Some(@AndroidxCoreViewAccessibility.AccessibilityNodeProviderCompat::from_jobject(obj))
  }
}

let m_accessibility_delegate_compat__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/AccessibilityDelegateCompat", b"<init>", b"()V", false)
/// Creates a new instance.
/// Docs: <https://developer.android.com/reference/androidx/core/view/AccessibilityDelegateCompat#AccessibilityDelegateCompat()>
pub fn AccessibilityDelegateCompat::new() -> AccessibilityDelegateCompat {
  let made = m_accessibility_delegate_compat__new.invoke_new_0()
  match made {
    Some(obj) => AccessibilityDelegateCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AccessibilityDelegateCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_accessibility_delegate_compat__new_accessibility_delegate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/AccessibilityDelegateCompat", b"<init>", b"(Landroid/view/View$AccessibilityDelegate;)V", false)
/// Docs: <https://developer.android.com/reference/androidx/core/view/AccessibilityDelegateCompat#AccessibilityDelegateCompat(android.view.View.AccessibilityDelegate)>
pub fn[T : @AndroidView.IsView_AccessibilityDelegate] AccessibilityDelegateCompat::new_accessibility_delegate(original_delegate : T) -> AccessibilityDelegateCompat {
  let made = m_accessibility_delegate_compat__new_accessibility_delegate.invoke_new_obj(original_delegate.as_view_accessibility_delegate().as_jobject())
  match made {
    Some(obj) => AccessibilityDelegateCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AccessibilityDelegateCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_accessibility_delegate_compat__on_initialize_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/AccessibilityDelegateCompat", b"onInitializeAccessibilityEvent", b"(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V", false)
/// Initializes an `AccessibilityEvent` with information about the the host View which is the event source.
/// Docs: <https://developer.android.com/reference/androidx/core/view/AccessibilityDelegateCompat#onInitializeAccessibilityEvent(android.view.View,%20android.view.accessibility.AccessibilityEvent)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidViewAccessibility.IsAccessibilityEvent] AccessibilityDelegateCompat::on_initialize_accessibility_event(self : AccessibilityDelegateCompat, host : T0, event : T1) -> Unit {
  let args = m_accessibility_delegate_compat__on_initialize_accessibility_event.borrow_args(2)
  let held0 = host.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = event.as_accessibility_event().as_jobject()
  args.set_obj(1, held1)
  m_accessibility_delegate_compat__on_initialize_accessibility_event.invoke_void(self.0, args)
  m_accessibility_delegate_compat__on_initialize_accessibility_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_accessibility_delegate_compat__on_initialize_accessibility_node_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/AccessibilityDelegateCompat", b"onInitializeAccessibilityNodeInfo", b"(Landroid/view/View;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;)V", false)
/// Initializes an `AccessibilityNodeInfoCompat` with information about the host view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/AccessibilityDelegateCompat#onInitializeAccessibilityNodeInfo(android.view.View,%20androidx.core.view.accessibility.AccessibilityNodeInfoCompat)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidxCoreViewAccessibility.IsAccessibilityNodeInfoCompat] AccessibilityDelegateCompat::on_initialize_accessibility_node_info(self : AccessibilityDelegateCompat, host : T0, info : T1) -> Unit {
  let args = m_accessibility_delegate_compat__on_initialize_accessibility_node_info.borrow_args(2)
  let held0 = host.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = info.as_accessibility_node_info_compat().as_jobject()
  args.set_obj(1, held1)
  m_accessibility_delegate_compat__on_initialize_accessibility_node_info.invoke_void(self.0, args)
  m_accessibility_delegate_compat__on_initialize_accessibility_node_info.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_accessibility_delegate_compat__on_populate_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/AccessibilityDelegateCompat", b"onPopulateAccessibilityEvent", b"(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V", false)
/// Gives a chance to the host View to populate the accessibility event with its text content.
/// Docs: <https://developer.android.com/reference/androidx/core/view/AccessibilityDelegateCompat#onPopulateAccessibilityEvent(android.view.View,%20android.view.accessibility.AccessibilityEvent)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidViewAccessibility.IsAccessibilityEvent] AccessibilityDelegateCompat::on_populate_accessibility_event(self : AccessibilityDelegateCompat, host : T0, event : T1) -> Unit {
  let args = m_accessibility_delegate_compat__on_populate_accessibility_event.borrow_args(2)
  let held0 = host.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = event.as_accessibility_event().as_jobject()
  args.set_obj(1, held1)
  m_accessibility_delegate_compat__on_populate_accessibility_event.invoke_void(self.0, args)
  m_accessibility_delegate_compat__on_populate_accessibility_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_accessibility_delegate_compat__on_request_send_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/AccessibilityDelegateCompat", b"onRequestSendAccessibilityEvent", b"(Landroid/view/ViewGroup;Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z", false)
/// Called when a child of the host View has requested sending an `AccessibilityEvent` and gives an opportunity to the parent (the host) to augment the event.
/// Docs: <https://developer.android.com/reference/androidx/core/view/AccessibilityDelegateCompat#onRequestSendAccessibilityEvent(android.view.ViewGroup,%20android.view.View,%20android.view.accessibility.AccessibilityEvent)>
pub fn[T0 : @AndroidView.IsViewGroup, T1 : @AndroidView.IsView, T2 : @AndroidViewAccessibility.IsAccessibilityEvent] AccessibilityDelegateCompat::on_request_send_accessibility_event(self : AccessibilityDelegateCompat, host : T0, child : T1, event : T2) -> Bool {
  let args = m_accessibility_delegate_compat__on_request_send_accessibility_event.borrow_args(3)
  let held0 = host.as_view_group().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = event.as_accessibility_event().as_jobject()
  args.set_obj(2, held2)
  let value = m_accessibility_delegate_compat__on_request_send_accessibility_event.invoke_bool(self.0, args)
  m_accessibility_delegate_compat__on_request_send_accessibility_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

let m_accessibility_delegate_compat__perform_accessibility_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/AccessibilityDelegateCompat", b"performAccessibilityAction", b"(Landroid/view/View;ILandroid/os/Bundle;)Z", false)
/// Performs the specified accessibility action on the view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/AccessibilityDelegateCompat#performAccessibilityAction(android.view.View,%20int,%20android.os.Bundle)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidOs.IsBundle] AccessibilityDelegateCompat::perform_accessibility_action(self : AccessibilityDelegateCompat, host : T0, action : Int, args_ : T2?) -> Bool {
  let args = m_accessibility_delegate_compat__perform_accessibility_action.borrow_args(3)
  let held0 = host.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, action)
  let held2 = match args_ {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_accessibility_delegate_compat__perform_accessibility_action.invoke_bool(self.0, args)
  m_accessibility_delegate_compat__perform_accessibility_action.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

let m_accessibility_delegate_compat__send_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/AccessibilityDelegateCompat", b"sendAccessibilityEvent", b"(Landroid/view/View;I)V", false)
/// Sends an accessibility event of the given type.
/// Docs: <https://developer.android.com/reference/androidx/core/view/AccessibilityDelegateCompat#sendAccessibilityEvent(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] AccessibilityDelegateCompat::send_accessibility_event(self : AccessibilityDelegateCompat, host : T, event_type : Int) -> Unit {
  let args = m_accessibility_delegate_compat__send_accessibility_event.borrow_args(2)
  let held0 = host.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, event_type)
  m_accessibility_delegate_compat__send_accessibility_event.invoke_void(self.0, args)
  m_accessibility_delegate_compat__send_accessibility_event.release_args()
  @JniRuntime.keepalive(held0)
}

let m_accessibility_delegate_compat__send_accessibility_event_unchecked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/AccessibilityDelegateCompat", b"sendAccessibilityEventUnchecked", b"(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V", false)
/// Sends an accessibility event.
/// Docs: <https://developer.android.com/reference/androidx/core/view/AccessibilityDelegateCompat#sendAccessibilityEventUnchecked(android.view.View,%20android.view.accessibility.AccessibilityEvent)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidViewAccessibility.IsAccessibilityEvent] AccessibilityDelegateCompat::send_accessibility_event_unchecked(self : AccessibilityDelegateCompat, host : T0, event : T1) -> Unit {
  let args = m_accessibility_delegate_compat__send_accessibility_event_unchecked.borrow_args(2)
  let held0 = host.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = event.as_accessibility_event().as_jobject()
  args.set_obj(1, held1)
  m_accessibility_delegate_compat__send_accessibility_event_unchecked.invoke_void(self.0, args)
  m_accessibility_delegate_compat__send_accessibility_event_unchecked.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

pub fn[T : @JniRuntime.JavaObject] AccessibilityDelegateCompat::cast(obj : T) -> AccessibilityDelegateCompat? {
  @JniRuntime.cast(obj.as_jobject())
}

