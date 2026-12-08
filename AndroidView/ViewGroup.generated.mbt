///|
/// A ViewGroup is a special view that can contain other views (called children.) The view group is the base class for layouts and views containers.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup>
/// java: android.view.ViewGroup
pub struct ViewGroup(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewGroup with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewGroup with fn from_jobject(obj) {
  ViewGroup(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewGroup with fn static_class_name() {
  Some(b"android/view/ViewGroup")
}

///|
pub impl Eq for ViewGroup with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewGroup with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewGroup with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewGroup with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewGroup with Eq::{equal, not_equal}

///|
pub extend ViewGroup with Hash::{hash_combine, hash}

///|
pub extend ViewGroup with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewGroup with fn to_repr(self) {
  @debug.Repr::opaque_("ViewGroup", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ViewGroup with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewGroup {
  fn as_view_group(Self) -> ViewGroup
}

///|
pub impl IsViewGroup for ViewGroup with fn as_view_group(self) {
  self
}

///|
pub extend ViewGroup with IsViewGroup::{as_view_group}

///|
pub impl @AndroidGraphicsDrawable.IsDrawable_Callback for ViewGroup with fn as_drawable_callback(
  self,
) {
  @AndroidGraphicsDrawable.Drawable_Callback::from_jobject(self.0)
}

///|
pub extend ViewGroup with @AndroidGraphicsDrawable.IsDrawable_Callback::{
  as_drawable_callback,
}

///|
pub impl IsKeyEvent_Callback for ViewGroup with fn as_key_event_callback(self) {
  KeyEvent_Callback::from_jobject(self.0)
}

///|
pub extend ViewGroup with IsKeyEvent_Callback::{as_key_event_callback}

///|
pub impl IsView for ViewGroup with fn as_view(self) {
  View::from_jobject(self.0)
}

///|
pub extend ViewGroup with IsView::{as_view}

///|
pub impl IsViewManager for ViewGroup with fn as_view_manager(self) {
  ViewManager::from_jobject(self.0)
}

///|
pub extend ViewGroup with IsViewManager::{as_view_manager}

///|
pub impl IsViewParent for ViewGroup with fn as_view_parent(self) {
  ViewParent::from_jobject(self.0)
}

///|
pub extend ViewGroup with IsViewParent::{as_view_parent}

///|
pub fn ViewGroup::as_accessibility_event_source(
  self : ViewGroup,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl @JavaLang.IsObject for ViewGroup with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewGroup with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#CLIP_TO_PADDING_MASK>
pub const ViewGroup_CLIP_TO_PADDING_MASK : Int32 = 34

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#FOCUS_AFTER_DESCENDANTS>
pub const ViewGroup_FOCUS_AFTER_DESCENDANTS : Int32 = 262144

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#FOCUS_BEFORE_DESCENDANTS>
pub const ViewGroup_FOCUS_BEFORE_DESCENDANTS : Int32 = 131072

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#FOCUS_BLOCK_DESCENDANTS>
pub const ViewGroup_FOCUS_BLOCK_DESCENDANTS : Int32 = 393216

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#LAYOUT_MODE_CLIP_BOUNDS>
pub const ViewGroup_LAYOUT_MODE_CLIP_BOUNDS : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#LAYOUT_MODE_OPTICAL_BOUNDS>
pub const ViewGroup_LAYOUT_MODE_OPTICAL_BOUNDS : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#PERSISTENT_ALL_CACHES>
pub const ViewGroup_PERSISTENT_ALL_CACHES : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#PERSISTENT_ANIMATION_CACHE>
pub const ViewGroup_PERSISTENT_ANIMATION_CACHE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#PERSISTENT_NO_CACHE>
pub const ViewGroup_PERSISTENT_NO_CACHE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#PERSISTENT_SCROLLING_CACHE>
pub const ViewGroup_PERSISTENT_SCROLLING_CACHE : Int32 = 2

///|
let m_view_group__accessibility_class_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"getAccessibilityClassName", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getAccessibilityClassName()>
pub fn ViewGroup::accessibility_class_name(
  self : ViewGroup,
) -> @JavaLang.CharSequence? {
  let value = m_view_group__accessibility_class_name.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_view_group__add_children_for_accessibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"addChildrenForAccessibility", b"(Ljava/util/ArrayList;)V",
  false,
)

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addChildrenForAccessibility(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] ViewGroup::add_children_for_accessibility(
  self : ViewGroup,
  out_children : T,
) -> Unit {
  m_view_group__add_children_for_accessibility.invoke_void_obj(
    self.0,
    out_children.as_array_list().as_jobject(),
  )
}

///|
let m_view_group__add_extra_data_to_accessibility_node_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"addExtraDataToAccessibilityNodeInfo", b"(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addExtraDataToAccessibilityNodeInfo(android.view.accessibility.AccessibilityNodeInfo,%20java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ViewGroup::add_extra_data_to_accessibility_node_info(
  self : ViewGroup,
  info : @JniRuntime.JObject,
  extra_data_key : String,
  arguments : T?,
) -> Unit {
  let args = m_view_group__add_extra_data_to_accessibility_node_info.borrow_args(
    3,
  )
  let held0 = info.as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, extra_data_key)
  let held2 = match arguments {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  m_view_group__add_extra_data_to_accessibility_node_info.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_view_group__add_extra_data_to_accessibility_node_info.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_view_group__add_focusables_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"addFocusables", b"(Ljava/util/ArrayList;II)V", false,
)

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;II)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addFocusables(java.util.ArrayList,%20int,%20int)>
pub fn[T : @JavaUtil.IsArrayList] ViewGroup::add_focusables_int(
  self : ViewGroup,
  views : T,
  direction : Int32,
  focusable_mode : Int32,
) -> Unit {
  m_view_group__add_focusables_int.invoke_void_obj_i32_i32(
    self.0,
    views.as_array_list().as_jobject(),
    direction,
    focusable_mode,
  )
}

///|
let m_view_group__add_keyboard_navigation_clusters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"addKeyboardNavigationClusters", b"(Ljava/util/Collection;I)V",
  false,
)

///|
/// signature: (Ljava/util/Collection<Landroid/view/View;>;I)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addKeyboardNavigationClusters(java.util.Collection,%20int)>
pub fn[T : @JavaUtil.IsCollection] ViewGroup::add_keyboard_navigation_clusters(
  self : ViewGroup,
  views : T,
  direction : Int32,
) -> Unit {
  m_view_group__add_keyboard_navigation_clusters.invoke_void_obj_i32(
    self.0,
    views.as_collection().as_jobject(),
    direction,
  )
}

///|
let m_view_group__add_states_from_children : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"addStatesFromChildren", b"()Z", false,
)

///|
/// Returns whether this ViewGroup's drawable states also include its children's drawable states.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addStatesFromChildren()>
pub fn ViewGroup::add_states_from_children(self : ViewGroup) -> Bool {
  let value = m_view_group__add_states_from_children.invoke_bool_0(self.0)
  value
}

///|
let m_view_group__add_touchables : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"addTouchables", b"(Ljava/util/ArrayList;)V", false,
)

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addTouchables(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] ViewGroup::add_touchables(
  self : ViewGroup,
  views : T,
) -> Unit {
  m_view_group__add_touchables.invoke_void_obj(
    self.0,
    views.as_array_list().as_jobject(),
  )
}

///|
let m_view_group__add_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"addView", b"(Landroid/view/View;)V", false,
)

///|
/// Adds a child view. If no layout parameters are already set on the child, the default parameters for this ViewGroup are set on the child.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addView(android.view.View)>
pub fn[T : IsView] ViewGroup::add_view(self : ViewGroup, child : T) -> Unit {
  m_view_group__add_view.invoke_void_obj(self.0, child.as_view().as_jobject())
}

///|
let m_view_group__add_view_in_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"addViewInLayout", b"(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)Z",
  false,
)

///|
/// Adds a view during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addViewInLayout(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : IsView, T2 : IsViewGroup_LayoutParams] ViewGroup::add_view_in_layout(
  self : ViewGroup,
  child : T0,
  index : Int32,
  params : T2,
) -> Bool {
  let args = m_view_group__add_view_in_layout.borrow_args(3)
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  let held2 = params.as_view_group_layout_params().as_jobject()
  args.set_obj(2, held2)
  let value = m_view_group__add_view_in_layout.invoke_bool(self.0, args)
  m_view_group__add_view_in_layout.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_view_group__add_view_in_layout_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"addViewInLayout", b"(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;Z)Z",
  false,
)

///|
/// Adds a view during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addViewInLayout(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams,%20boolean)>
pub fn[T0 : IsView, T2 : IsViewGroup_LayoutParams] ViewGroup::add_view_in_layout_bool(
  self : ViewGroup,
  child : T0,
  index : Int32,
  params : T2,
  prevent_request_layout : Bool,
) -> Bool {
  let args = m_view_group__add_view_in_layout_bool.borrow_args(4)
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  let held2 = params.as_view_group_layout_params().as_jobject()
  args.set_obj(2, held2)
  args.set_bool(3, prevent_request_layout)
  let value = m_view_group__add_view_in_layout_bool.invoke_bool(self.0, args)
  m_view_group__add_view_in_layout_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_view_group__add_view_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"addView", b"(Landroid/view/View;I)V", false,
)

///|
/// Adds a child view. If no layout parameters are already set on the child, the default parameters for this ViewGroup are set on the child.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addView(android.view.View,%20int)>
pub fn[T : IsView] ViewGroup::add_view_int(
  self : ViewGroup,
  child : T,
  index : Int32,
) -> Unit {
  m_view_group__add_view_int.invoke_void_obj_i32(
    self.0,
    child.as_view().as_jobject(),
    index,
  )
}

///|
let m_view_group__add_view_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"addView", b"(Landroid/view/View;II)V", false,
)

///|
/// Adds a child view with this ViewGroup's default layout parameters and the specified width and height.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addView(android.view.View,%20int,%20int)>
pub fn[T : IsView] ViewGroup::add_view_int_int(
  self : ViewGroup,
  child : T,
  width : Int32,
  height : Int32,
) -> Unit {
  m_view_group__add_view_int_int.invoke_void_obj_i32_i32(
    self.0,
    child.as_view().as_jobject(),
    width,
    height,
  )
}

///|
let m_view_group__add_view_int_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"addView", b"(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Adds a child view with the specified layout parameters.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addView(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : IsView, T2 : IsViewGroup_LayoutParams] ViewGroup::add_view_int_layout_params(
  self : ViewGroup,
  child : T0,
  index : Int32,
  params : T2,
) -> Unit {
  let args = m_view_group__add_view_int_layout_params.borrow_args(3)
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  let held2 = params.as_view_group_layout_params().as_jobject()
  args.set_obj(2, held2)
  m_view_group__add_view_int_layout_params.invoke_void(self.0, args)
  m_view_group__add_view_int_layout_params.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_view_group__add_view_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"addView", b"(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Adds a child view with the specified layout parameters.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : IsView, T1 : IsViewGroup_LayoutParams] ViewGroup::add_view_layout_params(
  self : ViewGroup,
  child : T0,
  params : T1,
) -> Unit {
  m_view_group__add_view_layout_params.invoke_void_obj_obj(
    self.0,
    child.as_view().as_jobject(),
    params.as_view_group_layout_params().as_jobject(),
  )
}

///|
let m_view_group__attach_layout_animation_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"attachLayoutAnimationParameters", b"(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;II)V",
  false,
)

///|
/// Subclasses should override this method to set layout animation parameters on the supplied child.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#attachLayoutAnimationParameters(android.view.View,%20android.view.ViewGroup.LayoutParams,%20int,%20int)>
pub fn[T0 : IsView, T1 : IsViewGroup_LayoutParams] ViewGroup::attach_layout_animation_parameters(
  self : ViewGroup,
  child : T0,
  params : T1,
  index : Int32,
  count : Int32,
) -> Unit {
  let args = m_view_group__attach_layout_animation_parameters.borrow_args(4)
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = params.as_view_group_layout_params().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, index)
  args.set_i32(3, count)
  m_view_group__attach_layout_animation_parameters.invoke_void(self.0, args)
  m_view_group__attach_layout_animation_parameters.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_group__attach_view_to_parent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"attachViewToParent", b"(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Attaches a view to this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#attachViewToParent(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : IsView, T2 : IsViewGroup_LayoutParams] ViewGroup::attach_view_to_parent(
  self : ViewGroup,
  child : T0,
  index : Int32,
  params : T2,
) -> Unit {
  let args = m_view_group__attach_view_to_parent.borrow_args(3)
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  let held2 = params.as_view_group_layout_params().as_jobject()
  args.set_obj(2, held2)
  m_view_group__attach_view_to_parent.invoke_void(self.0, args)
  m_view_group__attach_view_to_parent.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_view_group__bring_child_to_front : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"bringChildToFront", b"(Landroid/view/View;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#bringChildToFront(android.view.View)>
pub fn[T : IsView] ViewGroup::bring_child_to_front(
  self : ViewGroup,
  child : T,
) -> Unit {
  m_view_group__bring_child_to_front.invoke_void_obj(
    self.0,
    child.as_view().as_jobject(),
  )
}

///|
let m_view_group__can_animate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"canAnimate", b"()Z", false,
)

///|
/// Indicates whether the view group has the ability to animate its children after the first layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#canAnimate()>
pub fn ViewGroup::can_animate(self : ViewGroup) -> Bool {
  let value = m_view_group__can_animate.invoke_bool_0(self.0)
  value
}

///|
let m_view_group__check_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"checkLayoutParams", b"(Landroid/view/ViewGroup$LayoutParams;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#checkLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : IsViewGroup_LayoutParams] ViewGroup::check_layout_params(
  self : ViewGroup,
  p : T,
) -> Bool {
  let value = m_view_group__check_layout_params.invoke_bool_obj(
    self.0,
    p.as_view_group_layout_params().as_jobject(),
  )
  value
}

///|
let m_view_group__child_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"getChildCount", b"()I", false,
)

///|
/// Returns the number of children in the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildCount()>
pub fn ViewGroup::child_count(self : ViewGroup) -> Int32 {
  let value = m_view_group__child_count.invoke_i32_0(self.0)
  value
}

///|
let m_view_group__child_drawable_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"childDrawableStateChanged", b"(Landroid/view/View;)V",
  false,
)

///|
/// If `#addStatesFromChildren` is true, refreshes this group's drawable state (to include the states from its children).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#childDrawableStateChanged(android.view.View)>
pub fn[T : IsView] ViewGroup::child_drawable_state_changed(
  self : ViewGroup,
  child : T,
) -> Unit {
  m_view_group__child_drawable_state_changed.invoke_void_obj(
    self.0,
    child.as_view().as_jobject(),
  )
}

///|
let m_view_group__child_has_transient_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"childHasTransientStateChanged", b"(Landroid/view/View;Z)V",
  false,
)

///|
/// Called when a child view has changed whether or not it is tracking transient state.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#childHasTransientStateChanged(android.view.View,%20boolean)>
pub fn[T : IsView] ViewGroup::child_has_transient_state_changed(
  self : ViewGroup,
  child : T,
  child_has_transient_state : Bool,
) -> Unit {
  let args = m_view_group__child_has_transient_state_changed.borrow_args(2)
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, child_has_transient_state)
  m_view_group__child_has_transient_state_changed.invoke_void(self.0, args)
  m_view_group__child_has_transient_state_changed.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_group__cleanup_layout_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"cleanupLayoutState", b"(Landroid/view/View;)V", false,
)

///|
/// Prevents the specified child to be laid out during the next layout pass.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#cleanupLayoutState(android.view.View)>
pub fn[T : IsView] ViewGroup::cleanup_layout_state(
  self : ViewGroup,
  child : T,
) -> Unit {
  m_view_group__cleanup_layout_state.invoke_void_obj(
    self.0,
    child.as_view().as_jobject(),
  )
}

///|
let m_view_group__clear_child_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"clearChildFocus", b"(Landroid/view/View;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#clearChildFocus(android.view.View)>
pub fn[T : IsView] ViewGroup::clear_child_focus(
  self : ViewGroup,
  child : T,
) -> Unit {
  m_view_group__clear_child_focus.invoke_void_obj(
    self.0,
    child.as_view().as_jobject(),
  )
}

///|
let m_view_group__clear_disappearing_children : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"clearDisappearingChildren", b"()V", false,
)

///|
/// Removes any pending animations for views that have been removed.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#clearDisappearingChildren()>
pub fn ViewGroup::clear_disappearing_children(self : ViewGroup) -> Unit {
  m_view_group__clear_disappearing_children.invoke_void_0(self.0)
}

///|
let m_view_group__clear_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"clearFocus", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#clearFocus()>
pub fn ViewGroup::clear_focus(self : ViewGroup) -> Unit {
  m_view_group__clear_focus.invoke_void_0(self.0)
}

///|
let m_view_group__clip_children : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"getClipChildren", b"()Z", false,
)

///|
/// Returns whether this group's children are clipped to their bounds before drawing.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getClipChildren()>
pub fn ViewGroup::clip_children(self : ViewGroup) -> Bool {
  let value = m_view_group__clip_children.invoke_bool_0(self.0)
  value
}

///|
let m_view_group__clip_to_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"getClipToPadding", b"()Z", false,
)

///|
/// Returns whether this ViewGroup will clip its children to its padding, and resize (but not clip) any EdgeEffect to the padded region, if padding is present.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getClipToPadding()>
pub fn ViewGroup::clip_to_padding(self : ViewGroup) -> Bool {
  let value = m_view_group__clip_to_padding.invoke_bool_0(self.0)
  value
}

///|
let m_view_group__debug : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"debug", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#debug(int)>
pub fn ViewGroup::debug(self : ViewGroup, depth : Int32) -> Unit {
  m_view_group__debug.invoke_void_i32(self.0, depth)
}

///|
let m_view_group__descendant_focusability : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"getDescendantFocusability", b"()I", false,
)

///|
/// Gets the descendant focusability of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getDescendantFocusability()>
pub fn ViewGroup::descendant_focusability(self : ViewGroup) -> Int32 {
  let value = m_view_group__descendant_focusability.invoke_i32_0(self.0)
  value
}

///|
let m_view_group__detach_all_views_from_parent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"detachAllViewsFromParent", b"()V", false,
)

///|
/// Detaches all views from the parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachAllViewsFromParent()>
pub fn ViewGroup::detach_all_views_from_parent(self : ViewGroup) -> Unit {
  m_view_group__detach_all_views_from_parent.invoke_void_0(self.0)
}

///|
let m_view_group__detach_view_from_parent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"detachViewFromParent", b"(Landroid/view/View;)V",
  false,
)

///|
/// Detaches a view from its parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachViewFromParent(android.view.View)>
pub fn[T : IsView] ViewGroup::detach_view_from_parent(
  self : ViewGroup,
  child : T,
) -> Unit {
  m_view_group__detach_view_from_parent.invoke_void_obj(
    self.0,
    child.as_view().as_jobject(),
  )
}

///|
let m_view_group__detach_view_from_parent_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"detachViewFromParent", b"(I)V", false,
)

///|
/// Detaches a view from its parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachViewFromParent(int)>
pub fn ViewGroup::detach_view_from_parent_int(
  self : ViewGroup,
  index : Int32,
) -> Unit {
  m_view_group__detach_view_from_parent_int.invoke_void_i32(self.0, index)
}

///|
let m_view_group__detach_views_from_parent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"detachViewsFromParent", b"(II)V", false,
)

///|
/// Detaches a range of views from their parents.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachViewsFromParent(int,%20int)>
pub fn ViewGroup::detach_views_from_parent(
  self : ViewGroup,
  start : Int32,
  count : Int32,
) -> Unit {
  m_view_group__detach_views_from_parent.invoke_void_i32_i32(
    self.0,
    start,
    count,
  )
}

///|
let m_view_group__dispatch_apply_window_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchApplyWindowInsets", b"(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchApplyWindowInsets(android.view.WindowInsets)>
pub fn[T : IsWindowInsets] ViewGroup::dispatch_apply_window_insets(
  self : ViewGroup,
  insets : T,
) -> WindowInsets? {
  let value = m_view_group__dispatch_apply_window_insets.invoke_obj_obj(
    self.0,
    insets.as_window_insets().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(WindowInsets::from_jobject(obj))
  }
}

///|
let m_view_group__dispatch_captured_pointer_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchCapturedPointerEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchCapturedPointerEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] ViewGroup::dispatch_captured_pointer_event(
  self : ViewGroup,
  event : T,
) -> Bool {
  let value = m_view_group__dispatch_captured_pointer_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_view_group__dispatch_configuration_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchConfigurationChanged", b"(Landroid/content/res/Configuration;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] ViewGroup::dispatch_configuration_changed(
  self : ViewGroup,
  new_config : T,
) -> Unit {
  m_view_group__dispatch_configuration_changed.invoke_void_obj(
    self.0,
    new_config.as_configuration().as_jobject(),
  )
}

///|
let m_view_group__dispatch_create_view_translation_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchCreateViewTranslationRequest", b"(Ljava/util/Map;[ILandroid/view/translation/TranslationCapability;Ljava/util/List;)V",
  false,
)

///|
/// The implementation calls `#dispatchCreateViewTranslationRequest` for all the child views.
/// signature: (Ljava/util/Map<Landroid/view/autofill/AutofillId;[J>;[ILandroid/view/translation/TranslationCapability;Ljava/util/List<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchCreateViewTranslationRequest(java.util.Map,%20int[],%20android.view.translation.TranslationCapability,%20java.util.List)>
pub fn[
  T0 : @JavaUtil.IsMap,
  T2 : @AndroidViewTranslation.IsTranslationCapability,
  T3 : @JavaUtil.IsList,
] ViewGroup::dispatch_create_view_translation_request(
  self : ViewGroup,
  view_ids : T0,
  supported_formats : @JniRuntime.JIntArray,
  capability : T2?,
  requests : T3,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_view_group__dispatch_create_view_translation_request.borrow_args(
    4,
  )
  let held0 = view_ids.as_map().as_jobject()
  args.set_obj(0, held0)
  let held1 = supported_formats.as_jobject()
  args.set_obj(1, held1)
  let held2 = match capability {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_translation_capability().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = requests.as_list().as_jobject()
  args.set_obj(3, held3)
  m_view_group__dispatch_create_view_translation_request.invoke_void(
    self.0,
    args,
  )
  m_view_group__dispatch_create_view_translation_request.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
pub fn ViewGroup::dispatch_create_view_translation_request_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_view_group__dispatch_display_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchDisplayHint", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchDisplayHint(int)>
pub fn ViewGroup::dispatch_display_hint(self : ViewGroup, hint : Int32) -> Unit {
  m_view_group__dispatch_display_hint.invoke_void_i32(self.0, hint)
}

///|
let m_view_group__dispatch_drag_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchDragEvent", b"(Landroid/view/DragEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchDragEvent(android.view.DragEvent)>
pub fn[T : IsDragEvent] ViewGroup::dispatch_drag_event(
  self : ViewGroup,
  event : T,
) -> Bool {
  let value = m_view_group__dispatch_drag_event.invoke_bool_obj(
    self.0,
    event.as_drag_event().as_jobject(),
  )
  value
}

///|
let m_view_group__dispatch_draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchDraw", b"(Landroid/graphics/Canvas;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchDraw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] ViewGroup::dispatch_draw(
  self : ViewGroup,
  canvas : T,
) -> Unit {
  m_view_group__dispatch_draw.invoke_void_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
}

///|
let m_view_group__dispatch_drawable_hotspot_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchDrawableHotspotChanged", b"(FF)V", false,
)

///|
/// Dispatches drawable hotspot changes to child views that meet at least one of the following criteria: Returns `false` from both `View#isClickable()` and `View#isLongClickable()` Requests
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchDrawableHotspotChanged(float,%20float)>
pub fn ViewGroup::dispatch_drawable_hotspot_changed(
  self : ViewGroup,
  x : Float,
  y : Float,
) -> Unit {
  m_view_group__dispatch_drawable_hotspot_changed.invoke_void_f32_f32(
    self.0,
    x,
    y,
  )
}

///|
let m_view_group__dispatch_finish_temporary_detach : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchFinishTemporaryDetach", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchFinishTemporaryDetach()>
pub fn ViewGroup::dispatch_finish_temporary_detach(self : ViewGroup) -> Unit {
  m_view_group__dispatch_finish_temporary_detach.invoke_void_0(self.0)
}

///|
let m_view_group__dispatch_freeze_self_only : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchFreezeSelfOnly", b"(Landroid/util/SparseArray;)V",
  false,
)

///|
/// Perform dispatching of a `#saveHierarchyState(android.util.SparseArray)` freeze()} to only this view, not to its children.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchFreezeSelfOnly(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] ViewGroup::dispatch_freeze_self_only(
  self : ViewGroup,
  container : T,
) -> Unit {
  m_view_group__dispatch_freeze_self_only.invoke_void_obj(
    self.0,
    container.as_sparse_array().as_jobject(),
  )
}

///|
let m_view_group__dispatch_generic_focused_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchGenericFocusedEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchGenericFocusedEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] ViewGroup::dispatch_generic_focused_event(
  self : ViewGroup,
  event : T,
) -> Bool {
  let value = m_view_group__dispatch_generic_focused_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_view_group__dispatch_generic_pointer_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchGenericPointerEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchGenericPointerEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] ViewGroup::dispatch_generic_pointer_event(
  self : ViewGroup,
  event : T,
) -> Bool {
  let value = m_view_group__dispatch_generic_pointer_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_view_group__dispatch_hover_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchHoverEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchHoverEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] ViewGroup::dispatch_hover_event(
  self : ViewGroup,
  event : T,
) -> Bool {
  let value = m_view_group__dispatch_hover_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_view_group__dispatch_key_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchKeyEvent", b"(Landroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchKeyEvent(android.view.KeyEvent)>
pub fn[T : IsKeyEvent] ViewGroup::dispatch_key_event(
  self : ViewGroup,
  event : T,
) -> Bool {
  let value = m_view_group__dispatch_key_event.invoke_bool_obj(
    self.0,
    event.as_key_event().as_jobject(),
  )
  value
}

///|
let m_view_group__dispatch_key_event_pre_ime : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchKeyEventPreIme", b"(Landroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchKeyEventPreIme(android.view.KeyEvent)>
pub fn[T : IsKeyEvent] ViewGroup::dispatch_key_event_pre_ime(
  self : ViewGroup,
  event : T,
) -> Bool {
  let value = m_view_group__dispatch_key_event_pre_ime.invoke_bool_obj(
    self.0,
    event.as_key_event().as_jobject(),
  )
  value
}

///|
let m_view_group__dispatch_key_shortcut_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchKeyShortcutEvent", b"(Landroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchKeyShortcutEvent(android.view.KeyEvent)>
pub fn[T : IsKeyEvent] ViewGroup::dispatch_key_shortcut_event(
  self : ViewGroup,
  event : T,
) -> Bool {
  let value = m_view_group__dispatch_key_shortcut_event.invoke_bool_obj(
    self.0,
    event.as_key_event().as_jobject(),
  )
  value
}

///|
let m_view_group__dispatch_pointer_capture_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchPointerCaptureChanged", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchPointerCaptureChanged(boolean)>
pub fn ViewGroup::dispatch_pointer_capture_changed(
  self : ViewGroup,
  has_capture : Bool,
) -> Unit {
  m_view_group__dispatch_pointer_capture_changed.invoke_void_bool(
    self.0,
    has_capture,
  )
}

///|
let m_view_group__dispatch_provide_autofill_structure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchProvideAutofillStructure", b"(Landroid/view/ViewStructure;I)V",
  false,
)

///|
/// This implementation adds in all child views of the view group, in addition to calling the default `View` implementation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchProvideAutofillStructure(android.view.ViewStructure,%20int)>
pub fn[T : IsViewStructure] ViewGroup::dispatch_provide_autofill_structure(
  self : ViewGroup,
  structure : T,
  flags : Int32,
) -> Unit {
  m_view_group__dispatch_provide_autofill_structure.invoke_void_obj_i32(
    self.0,
    structure.as_view_structure().as_jobject(),
    flags,
  )
}

///|
let m_view_group__dispatch_provide_structure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchProvideStructure", b"(Landroid/view/ViewStructure;)V",
  false,
)

///|
/// Dispatch creation of `ViewStructure` down the hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchProvideStructure(android.view.ViewStructure)>
pub fn[T : IsViewStructure] ViewGroup::dispatch_provide_structure(
  self : ViewGroup,
  structure : T,
) -> Unit {
  m_view_group__dispatch_provide_structure.invoke_void_obj(
    self.0,
    structure.as_view_structure().as_jobject(),
  )
}

///|
let m_view_group__dispatch_restore_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchRestoreInstanceState", b"(Landroid/util/SparseArray;)V",
  false,
)

///|
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchRestoreInstanceState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] ViewGroup::dispatch_restore_instance_state(
  self : ViewGroup,
  container : T,
) -> Unit {
  m_view_group__dispatch_restore_instance_state.invoke_void_obj(
    self.0,
    container.as_sparse_array().as_jobject(),
  )
}

///|
let m_view_group__dispatch_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchSaveInstanceState", b"(Landroid/util/SparseArray;)V",
  false,
)

///|
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSaveInstanceState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] ViewGroup::dispatch_save_instance_state(
  self : ViewGroup,
  container : T,
) -> Unit {
  m_view_group__dispatch_save_instance_state.invoke_void_obj(
    self.0,
    container.as_sparse_array().as_jobject(),
  )
}

///|
let m_view_group__dispatch_scroll_capture_search : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchScrollCaptureSearch", b"(Landroid/graphics/Rect;Landroid/graphics/Point;Ljava/util/function/Consumer;)V",
  false,
)

///|
/// Handle the scroll capture search request by checking this view if applicable, then to each child view.
/// signature: (Landroid/graphics/Rect;Landroid/graphics/Point;Ljava/util/function/Consumer<Landroid/view/ScrollCaptureTarget;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchScrollCaptureSearch(android.graphics.Rect,%20android.graphics.Point,%20java.util.function.Consumer)>
pub fn[
  T0 : @AndroidGraphics.IsRect,
  T1 : @AndroidGraphics.IsPoint,
  T2 : @JavaUtilFunction.IsConsumer,
] ViewGroup::dispatch_scroll_capture_search(
  self : ViewGroup,
  local_visible_rect : T0,
  window_offset : T1,
  targets : T2,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_view_group__dispatch_scroll_capture_search.borrow_args(3)
  let held0 = local_visible_rect.as_rect().as_jobject()
  args.set_obj(0, held0)
  let held1 = window_offset.as_point().as_jobject()
  args.set_obj(1, held1)
  let held2 = targets.as_consumer().as_jobject()
  args.set_obj(2, held2)
  m_view_group__dispatch_scroll_capture_search.invoke_void(self.0, args)
  m_view_group__dispatch_scroll_capture_search.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn ViewGroup::dispatch_scroll_capture_search_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_view_group__dispatch_set_activated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchSetActivated", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSetActivated(boolean)>
pub fn ViewGroup::dispatch_set_activated(
  self : ViewGroup,
  activated : Bool,
) -> Unit {
  m_view_group__dispatch_set_activated.invoke_void_bool(self.0, activated)
}

///|
let m_view_group__dispatch_set_pressed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchSetPressed", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSetPressed(boolean)>
pub fn ViewGroup::dispatch_set_pressed(
  self : ViewGroup,
  pressed : Bool,
) -> Unit {
  m_view_group__dispatch_set_pressed.invoke_void_bool(self.0, pressed)
}

///|
let m_view_group__dispatch_set_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchSetSelected", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSetSelected(boolean)>
pub fn ViewGroup::dispatch_set_selected(
  self : ViewGroup,
  selected : Bool,
) -> Unit {
  m_view_group__dispatch_set_selected.invoke_void_bool(self.0, selected)
}

///|
let m_view_group__dispatch_start_temporary_detach : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchStartTemporaryDetach", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchStartTemporaryDetach()>
pub fn ViewGroup::dispatch_start_temporary_detach(self : ViewGroup) -> Unit {
  m_view_group__dispatch_start_temporary_detach.invoke_void_0(self.0)
}

///|
let m_view_group__dispatch_system_ui_visibility_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchSystemUiVisibilityChanged", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSystemUiVisibilityChanged(int)>
pub fn ViewGroup::dispatch_system_ui_visibility_changed(
  self : ViewGroup,
  visible : Int32,
) -> Unit {
  m_view_group__dispatch_system_ui_visibility_changed.invoke_void_i32(
    self.0,
    visible,
  )
}

///|
let m_view_group__dispatch_thaw_self_only : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchThawSelfOnly", b"(Landroid/util/SparseArray;)V",
  false,
)

///|
/// Perform dispatching of a `#restoreHierarchyState(android.util.SparseArray)` to only this view, not to its children.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchThawSelfOnly(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] ViewGroup::dispatch_thaw_self_only(
  self : ViewGroup,
  container : T,
) -> Unit {
  m_view_group__dispatch_thaw_self_only.invoke_void_obj(
    self.0,
    container.as_sparse_array().as_jobject(),
  )
}

///|
let m_view_group__dispatch_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchTouchEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchTouchEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] ViewGroup::dispatch_touch_event(
  self : ViewGroup,
  ev : T,
) -> Bool {
  let value = m_view_group__dispatch_touch_event.invoke_bool_obj(
    self.0,
    ev.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_view_group__dispatch_trackball_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchTrackballEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchTrackballEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] ViewGroup::dispatch_trackball_event(
  self : ViewGroup,
  event : T,
) -> Bool {
  let value = m_view_group__dispatch_trackball_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_view_group__dispatch_unhandled_move : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchUnhandledMove", b"(Landroid/view/View;I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchUnhandledMove(android.view.View,%20int)>
pub fn[T : IsView] ViewGroup::dispatch_unhandled_move(
  self : ViewGroup,
  focused : T,
  direction : Int32,
) -> Bool {
  let args = m_view_group__dispatch_unhandled_move.borrow_args(2)
  let held0 = focused.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, direction)
  let value = m_view_group__dispatch_unhandled_move.invoke_bool(self.0, args)
  m_view_group__dispatch_unhandled_move.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_view_group__dispatch_visibility_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchVisibilityChanged", b"(Landroid/view/View;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchVisibilityChanged(android.view.View,%20int)>
pub fn[T : IsView] ViewGroup::dispatch_visibility_changed(
  self : ViewGroup,
  changed_view : T,
  visibility : Int32,
) -> Unit {
  m_view_group__dispatch_visibility_changed.invoke_void_obj_i32(
    self.0,
    changed_view.as_view().as_jobject(),
    visibility,
  )
}

///|
let m_view_group__dispatch_window_focus_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchWindowFocusChanged", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowFocusChanged(boolean)>
pub fn ViewGroup::dispatch_window_focus_changed(
  self : ViewGroup,
  has_focus : Bool,
) -> Unit {
  m_view_group__dispatch_window_focus_changed.invoke_void_bool(
    self.0,
    has_focus,
  )
}

///|
let m_view_group__dispatch_window_insets_animation_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchWindowInsetsAnimationEnd", b"(Landroid/view/WindowInsetsAnimation;)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowInsetsAnimationEnd(android.view.WindowInsetsAnimation)>
pub fn[T : IsWindowInsetsAnimation] ViewGroup::dispatch_window_insets_animation_end(
  self : ViewGroup,
  animation : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_view_group__dispatch_window_insets_animation_end.invoke_void_obj(
    self.0,
    animation.as_window_insets_animation().as_jobject(),
  )
}

///|
pub fn ViewGroup::dispatch_window_insets_animation_end_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_view_group__dispatch_window_insets_animation_prepare : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchWindowInsetsAnimationPrepare", b"(Landroid/view/WindowInsetsAnimation;)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowInsetsAnimationPrepare(android.view.WindowInsetsAnimation)>
pub fn[T : IsWindowInsetsAnimation] ViewGroup::dispatch_window_insets_animation_prepare(
  self : ViewGroup,
  animation : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_view_group__dispatch_window_insets_animation_prepare.invoke_void_obj(
    self.0,
    animation.as_window_insets_animation().as_jobject(),
  )
}

///|
pub fn ViewGroup::dispatch_window_insets_animation_prepare_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_view_group__dispatch_window_insets_animation_progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchWindowInsetsAnimationProgress", b"(Landroid/view/WindowInsets;Ljava/util/List;)Landroid/view/WindowInsets;",
  false,
)

///|
/// signature: (Landroid/view/WindowInsets;Ljava/util/List<Landroid/view/WindowInsetsAnimation;>;)Landroid/view/WindowInsets;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowInsetsAnimationProgress(android.view.WindowInsets,%20java.util.List)>
pub fn[T0 : IsWindowInsets, T1 : @JavaUtil.IsList] ViewGroup::dispatch_window_insets_animation_progress(
  self : ViewGroup,
  insets : T0,
  running_animations : T1,
) -> WindowInsets raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_view_group__dispatch_window_insets_animation_progress.invoke_obj_obj_obj(
    self.0,
    insets.as_window_insets().as_jobject(),
    running_animations.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsets::from_jobject(obj)
  }
}

///|
pub fn ViewGroup::dispatch_window_insets_animation_progress_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_view_group__dispatch_window_insets_animation_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchWindowInsetsAnimationStart", b"(Landroid/view/WindowInsetsAnimation;Landroid/view/WindowInsetsAnimation$Bounds;)Landroid/view/WindowInsetsAnimation$Bounds;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowInsetsAnimationStart(android.view.WindowInsetsAnimation,%20android.view.WindowInsetsAnimation.Bounds)>
pub fn[T0 : IsWindowInsetsAnimation, T1 : IsWindowInsetsAnimation_Bounds] ViewGroup::dispatch_window_insets_animation_start(
  self : ViewGroup,
  animation : T0,
  bounds : T1,
) -> WindowInsetsAnimation_Bounds raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_view_group__dispatch_window_insets_animation_start.invoke_obj_obj_obj(
    self.0,
    animation.as_window_insets_animation().as_jobject(),
    bounds.as_window_insets_animation_bounds().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsAnimation_Bounds::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsetsAnimation_Bounds::from_jobject(obj)
  }
}

///|
pub fn ViewGroup::dispatch_window_insets_animation_start_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_view_group__dispatch_window_system_ui_visiblity_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchWindowSystemUiVisiblityChanged", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowSystemUiVisiblityChanged(int)>
pub fn ViewGroup::dispatch_window_system_ui_visiblity_changed(
  self : ViewGroup,
  visible : Int32,
) -> Unit {
  m_view_group__dispatch_window_system_ui_visiblity_changed.invoke_void_i32(
    self.0,
    visible,
  )
}

///|
let m_view_group__dispatch_window_visibility_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchWindowVisibilityChanged", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowVisibilityChanged(int)>
pub fn ViewGroup::dispatch_window_visibility_changed(
  self : ViewGroup,
  visibility : Int32,
) -> Unit {
  m_view_group__dispatch_window_visibility_changed.invoke_void_i32(
    self.0,
    visibility,
  )
}

///|
let m_view_group__draw_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"drawChild", b"(Landroid/graphics/Canvas;Landroid/view/View;J)Z",
  false,
)

///|
/// Draw one child of this View Group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#drawChild(android.graphics.Canvas,%20android.view.View,%20long)>
pub fn[T0 : @AndroidGraphics.IsCanvas, T1 : IsView] ViewGroup::draw_child(
  self : ViewGroup,
  canvas : T0,
  child : T1,
  drawing_time : Int64,
) -> Bool {
  let args = m_view_group__draw_child.borrow_args(3)
  let held0 = canvas.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i64(2, drawing_time)
  let value = m_view_group__draw_child.invoke_bool(self.0, args)
  m_view_group__draw_child.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_view_group__drawable_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"drawableStateChanged", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#drawableStateChanged()>
pub fn ViewGroup::drawable_state_changed(self : ViewGroup) -> Unit {
  m_view_group__drawable_state_changed.invoke_void_0(self.0)
}

///|
let m_view_group__end_view_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"endViewTransition", b"(Landroid/view/View;)V", false,
)

///|
/// This method should always be called following an earlier call to `#startViewTransition(View)`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#endViewTransition(android.view.View)>
pub fn[T : IsView] ViewGroup::end_view_transition(
  self : ViewGroup,
  view : T,
) -> Unit {
  m_view_group__end_view_transition.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_view_group__find_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"findFocus", b"()Landroid/view/View;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#findFocus()>
pub fn ViewGroup::find_focus(self : ViewGroup) -> View? {
  let value = m_view_group__find_focus.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(View::from_jobject(obj))
  }
}

///|
let m_view_group__find_on_back_invoked_dispatcher_for_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"findOnBackInvokedDispatcherForChild", b"(Landroid/view/View;Landroid/view/View;)Landroid/window/OnBackInvokedDispatcher;",
  false,
)

///|
/// Walk up the View hierarchy to find the nearest `OnBackInvokedDispatcher`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#findOnBackInvokedDispatcherForChild(android.view.View,%20android.view.View)>
pub fn[T0 : IsView, T1 : IsView] ViewGroup::find_on_back_invoked_dispatcher_for_child(
  self : ViewGroup,
  child : T0,
  requester : T1,
) -> @AndroidWindow.OnBackInvokedDispatcher? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_view_group__find_on_back_invoked_dispatcher_for_child.invoke_obj_obj_obj(
    self.0,
    child.as_view().as_jobject(),
    requester.as_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidWindow.OnBackInvokedDispatcher::from_jobject(obj))
  }
}

///|
pub fn ViewGroup::find_on_back_invoked_dispatcher_for_child_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_view_group__find_views_with_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"findViewsWithText", b"(Ljava/util/ArrayList;Ljava/lang/CharSequence;I)V",
  false,
)

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;Ljava/lang/CharSequence;I)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#findViewsWithText(java.util.ArrayList,%20java.lang.CharSequence,%20int)>
pub fn[T0 : @JavaUtil.IsArrayList, T1 : @JavaLang.ToCharSequence] ViewGroup::find_views_with_text(
  self : ViewGroup,
  out_views : T0,
  text : T1,
  flags : Int32,
) -> Unit {
  let args = m_view_group__find_views_with_text.borrow_args(3)
  let held0 = out_views.as_array_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = text.to_char_sequence()
  args.set_obj(1, held1)
  args.set_i32(2, flags)
  m_view_group__find_views_with_text.invoke_void(self.0, args)
  m_view_group__find_views_with_text.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_group__focus_search_view_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"focusSearch", b"(Landroid/view/View;I)Landroid/view/View;",
  false,
)

///|
/// Find the nearest view in the specified direction that wants to take focus.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#focusSearch(android.view.View,%20int)>
pub fn[T : IsView] ViewGroup::focus_search_view_int(
  self : ViewGroup,
  focused : T,
  direction : Int32,
) -> View? {
  let args = m_view_group__focus_search_view_int.borrow_args(2)
  let held0 = focused.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, direction)
  let value = m_view_group__focus_search_view_int.invoke_obj(self.0, args)
  m_view_group__focus_search_view_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(View::from_jobject(obj))
  }
}

///|
let m_view_group__focusable_view_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"focusableViewAvailable", b"(Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#focusableViewAvailable(android.view.View)>
pub fn[T : IsView] ViewGroup::focusable_view_available(
  self : ViewGroup,
  v : T,
) -> Unit {
  m_view_group__focusable_view_available.invoke_void_obj(
    self.0,
    v.as_view().as_jobject(),
  )
}

///|
let m_view_group__focused_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"getFocusedChild", b"()Landroid/view/View;", false,
)

///|
/// Returns the focused child of this view, if any.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getFocusedChild()>
pub fn ViewGroup::focused_child(self : ViewGroup) -> View? {
  let value = m_view_group__focused_child.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(View::from_jobject(obj))
  }
}

///|
let m_view_group__gather_transparent_region : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"gatherTransparentRegion", b"(Landroid/graphics/Region;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#gatherTransparentRegion(android.graphics.Region)>
pub fn[T : @AndroidGraphics.IsRegion] ViewGroup::gather_transparent_region(
  self : ViewGroup,
  region : T,
) -> Bool {
  let value = m_view_group__gather_transparent_region.invoke_bool_obj(
    self.0,
    region.as_region().as_jobject(),
  )
  value
}

///|
let m_view_group__generate_default_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"generateDefaultLayoutParams", b"()Landroid/view/ViewGroup$LayoutParams;",
  false,
)

///|
/// Returns a set of default layout parameters.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#generateDefaultLayoutParams()>
pub fn ViewGroup::generate_default_layout_params(
  self : ViewGroup,
) -> ViewGroup_LayoutParams? {
  let value = m_view_group__generate_default_layout_params.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ViewGroup_LayoutParams::from_jobject(obj))
  }
}

///|
let m_view_group__generate_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"generateLayoutParams", b"(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;",
  false,
)

///|
/// Returns a new set of layout parameters based on the supplied attributes set.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#generateLayoutParams(android.util.AttributeSet)>
pub fn[T : @AndroidUtil.IsAttributeSet] ViewGroup::generate_layout_params(
  self : ViewGroup,
  attrs : T,
) -> ViewGroup_LayoutParams? {
  let value = m_view_group__generate_layout_params.invoke_obj_obj(
    self.0,
    attrs.as_attribute_set().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ViewGroup_LayoutParams::from_jobject(obj))
  }
}

///|
let m_view_group__generate_layout_params_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"generateLayoutParams", b"(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;",
  false,
)

///|
/// Returns a safe set of layout parameters based on the supplied layout params.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#generateLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : IsViewGroup_LayoutParams] ViewGroup::generate_layout_params_layout_params(
  self : ViewGroup,
  p : T,
) -> ViewGroup_LayoutParams? {
  let value = m_view_group__generate_layout_params_layout_params.invoke_obj_obj(
    self.0,
    p.as_view_group_layout_params().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ViewGroup_LayoutParams::from_jobject(obj))
  }
}

///|
let m_view_group__get_child_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"getChildAt", b"(I)Landroid/view/View;", false,
)

///|
/// Returns the view at the specified position in the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildAt(int)>
pub fn ViewGroup::get_child_at(self : ViewGroup, index : Int32) -> View? {
  let value = m_view_group__get_child_at.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(View::from_jobject(obj))
  }
}

///|
let m_view_group__get_child_drawing_order : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"getChildDrawingOrder", b"(II)I", false,
)

///|
/// Converts drawing order position to container position.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildDrawingOrder(int,%20int)>
pub fn ViewGroup::get_child_drawing_order(
  self : ViewGroup,
  child_count : Int32,
  drawing_position : Int32,
) -> Int32 {
  let value = m_view_group__get_child_drawing_order.invoke_i32_i32_i32(
    self.0,
    child_count,
    drawing_position,
  )
  value
}

///|
let m_view_group__get_child_drawing_order_ret_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"getChildDrawingOrder", b"(I)I", false,
)

///|
/// Converts drawing order position to container position.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildDrawingOrder(int)>
pub fn ViewGroup::get_child_drawing_order_ret_int(
  self : ViewGroup,
  drawing_position : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_view_group__get_child_drawing_order_ret_int.invoke_i32_i32(
    self.0,
    drawing_position,
  )
  value
}

///|
pub fn ViewGroup::get_child_drawing_order_ret_int_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view_group__get_child_measure_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"getChildMeasureSpec", b"(III)I", true,
)

///|
/// Does the hard part of measureChildren: figuring out the MeasureSpec to pass to a particular child.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildMeasureSpec(int,%20int,%20int)>
pub fn ViewGroup::get_child_measure_spec(
  spec : Int32,
  padding : Int32,
  child_dimension : Int32,
) -> Int32 {
  let args = m_view_group__get_child_measure_spec.borrow_args(3)
  args.set_i32(0, spec)
  args.set_i32(1, padding)
  args.set_i32(2, child_dimension)
  let value = m_view_group__get_child_measure_spec.invoke_static_i32(args)
  m_view_group__get_child_measure_spec.release_args()
  value
}

///|
let m_view_group__get_child_static_transformation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"getChildStaticTransformation", b"(Landroid/view/View;Landroid/view/animation/Transformation;)Z",
  false,
)

///|
/// Sets t to be the static transformation of the child, if set, returning a boolean to indicate whether a static transform was set.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildStaticTransformation(android.view.View,%20android.view.animation.Transformation)>
pub fn[T : IsView] ViewGroup::get_child_static_transformation(
  self : ViewGroup,
  child : T,
  t : @JniRuntime.JObject,
) -> Bool {
  let args = m_view_group__get_child_static_transformation.borrow_args(2)
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = t.as_jobject()
  args.set_obj(1, held1)
  let value = m_view_group__get_child_static_transformation.invoke_bool(
    self.0,
    args,
  )
  m_view_group__get_child_static_transformation.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_view_group__get_child_visible_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"getChildVisibleRect", b"(Landroid/view/View;Landroid/graphics/Rect;Landroid/graphics/Point;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildVisibleRect(android.view.View,%20android.graphics.Rect,%20android.graphics.Point)>
pub fn[T0 : IsView, T1 : @AndroidGraphics.IsRect, T2 : @AndroidGraphics.IsPoint] ViewGroup::get_child_visible_rect(
  self : ViewGroup,
  child : T0,
  r : T1,
  offset : T2,
) -> Bool {
  let args = m_view_group__get_child_visible_rect.borrow_args(3)
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = r.as_rect().as_jobject()
  args.set_obj(1, held1)
  let held2 = offset.as_point().as_jobject()
  args.set_obj(2, held2)
  let value = m_view_group__get_child_visible_rect.invoke_bool(self.0, args)
  m_view_group__get_child_visible_rect.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_view_group__has_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"hasFocus", b"()Z", false,
)

///|
/// Returns true if this view has or contains focus
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#hasFocus()>
pub fn ViewGroup::has_focus(self : ViewGroup) -> Bool {
  let value = m_view_group__has_focus.invoke_bool_0(self.0)
  value
}

///|
let m_view_group__has_transient_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"hasTransientState", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#hasTransientState()>
pub fn ViewGroup::has_transient_state(self : ViewGroup) -> Bool {
  let value = m_view_group__has_transient_state.invoke_bool_0(self.0)
  value
}

///|
let m_view_group__index_of_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"indexOfChild", b"(Landroid/view/View;)I", false,
)

///|
/// Returns the position in the group of the specified child view.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#indexOfChild(android.view.View)>
pub fn[T : IsView] ViewGroup::index_of_child(
  self : ViewGroup,
  child : T,
) -> Int32 {
  let value = m_view_group__index_of_child.invoke_i32_obj(
    self.0,
    child.as_view().as_jobject(),
  )
  value
}

///|
let m_view_group__invalidate_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"invalidateChild", b"(Landroid/view/View;Landroid/graphics/Rect;)V",
  false,
)

///|
/// Don't call or override this method.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#invalidateChild(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : IsView, T1 : @AndroidGraphics.IsRect] ViewGroup::invalidate_child(
  self : ViewGroup,
  child : T0,
  dirty : T1,
) -> Unit {
  m_view_group__invalidate_child.invoke_void_obj_obj(
    self.0,
    child.as_view().as_jobject(),
    dirty.as_rect().as_jobject(),
  )
}

///|
let m_view_group__invalidate_child_in_parent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"invalidateChildInParent", b"([ILandroid/graphics/Rect;)Landroid/view/ViewParent;",
  false,
)

///|
/// Don't call or override this method.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#invalidateChildInParent(int[],%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ViewGroup::invalidate_child_in_parent(
  self : ViewGroup,
  location : @JniRuntime.JIntArray,
  dirty : T,
) -> ViewParent? {
  let value = m_view_group__invalidate_child_in_parent.invoke_obj_obj_obj(
    self.0,
    location.as_jobject(),
    dirty.as_rect().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ViewParent::from_jobject(obj))
  }
}

///|
let m_view_group__is_always_drawn_with_cache_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"isAlwaysDrawnWithCacheEnabled", b"()Z", false,
)

///|
/// Indicates whether this ViewGroup will always try to draw its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isAlwaysDrawnWithCacheEnabled()>
pub fn ViewGroup::is_always_drawn_with_cache_enabled(self : ViewGroup) -> Bool {
  let value = m_view_group__is_always_drawn_with_cache_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_view_group__is_animation_cache_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"isAnimationCacheEnabled", b"()Z", false,
)

///|
/// Indicates whether the children's drawing cache is used during a layout animation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isAnimationCacheEnabled()>
pub fn ViewGroup::is_animation_cache_enabled(self : ViewGroup) -> Bool {
  let value = m_view_group__is_animation_cache_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_view_group__is_children_drawing_order_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"isChildrenDrawingOrderEnabled", b"()Z", false,
)

///|
/// Indicates whether the ViewGroup is drawing its children in the order defined by `#getChildDrawingOrder(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isChildrenDrawingOrderEnabled()>
pub fn ViewGroup::is_children_drawing_order_enabled(self : ViewGroup) -> Bool {
  let value = m_view_group__is_children_drawing_order_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_view_group__is_children_drawn_with_cache_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"isChildrenDrawnWithCacheEnabled", b"()Z", false,
)

///|
/// Indicates whether the ViewGroup is currently drawing its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isChildrenDrawnWithCacheEnabled()>
pub fn ViewGroup::is_children_drawn_with_cache_enabled(
  self : ViewGroup,
) -> Bool {
  let value = m_view_group__is_children_drawn_with_cache_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_view_group__is_layout_suppressed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"isLayoutSuppressed", b"()Z", false,
)

///|
/// Returns whether layout calls on this container are currently being suppressed, due to an earlier call to `#suppressLayout(boolean)`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isLayoutSuppressed()>
pub fn ViewGroup::is_layout_suppressed(
  self : ViewGroup,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_view_group__is_layout_suppressed.invoke_bool_0(self.0)
  value
}

///|
pub fn ViewGroup::is_layout_suppressed_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view_group__is_motion_event_splitting_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"isMotionEventSplittingEnabled", b"()Z", false,
)

///|
/// Returns true if MotionEvents dispatched to this ViewGroup can be split to multiple children.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isMotionEventSplittingEnabled()>
pub fn ViewGroup::is_motion_event_splitting_enabled(self : ViewGroup) -> Bool {
  let value = m_view_group__is_motion_event_splitting_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_view_group__is_transition_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"isTransitionGroup", b"()Z", false,
)

///|
/// Returns true if this ViewGroup should be considered as a single entity for removal when executing an Activity transition.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isTransitionGroup()>
pub fn ViewGroup::is_transition_group(self : ViewGroup) -> Bool {
  let value = m_view_group__is_transition_group.invoke_bool_0(self.0)
  value
}

///|
let m_view_group__jump_drawables_to_current_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"jumpDrawablesToCurrentState", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#jumpDrawablesToCurrentState()>
pub fn ViewGroup::jump_drawables_to_current_state(self : ViewGroup) -> Unit {
  m_view_group__jump_drawables_to_current_state.invoke_void_0(self.0)
}

///|
let m_view_group__layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"layout", b"(IIII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#layout(int,%20int,%20int,%20int)>
pub fn ViewGroup::layout(
  self : ViewGroup,
  l : Int32,
  t : Int32,
  r : Int32,
  b : Int32,
) -> Unit {
  m_view_group__layout.invoke_void_i32_i32_i32_i32(self.0, l, t, r, b)
}

///|
let m_view_group__layout_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"getLayoutAnimation", b"()Landroid/view/animation/LayoutAnimationController;",
  false,
)

///|
/// Returns the layout animation controller used to animate the group's children.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getLayoutAnimation()>
pub fn ViewGroup::layout_animation(self : ViewGroup) -> @JniRuntime.JObject? {
  let value = m_view_group__layout_animation.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_view_group__layout_animation_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"getLayoutAnimationListener", b"()Landroid/view/animation/Animation$AnimationListener;",
  false,
)

///|
/// Returns the animation listener to which layout animation events are sent.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getLayoutAnimationListener()>
pub fn ViewGroup::layout_animation_listener(
  self : ViewGroup,
) -> @JniRuntime.JObject? {
  let value = m_view_group__layout_animation_listener.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_view_group__layout_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"getLayoutMode", b"()I", false,
)

///|
/// Returns the basis of alignment during layout operations on this ViewGroup: either `#LAYOUT_MODE_CLIP_BOUNDS` or `#LAYOUT_MODE_OPTICAL_BOUNDS`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getLayoutMode()>
pub fn ViewGroup::layout_mode(self : ViewGroup) -> Int32 {
  let value = m_view_group__layout_mode.invoke_i32_0(self.0)
  value
}

///|
let m_view_group__layout_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"getLayoutTransition", b"()Landroid/animation/LayoutTransition;",
  false,
)

///|
/// Gets the LayoutTransition object for this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getLayoutTransition()>
pub fn ViewGroup::layout_transition(self : ViewGroup) -> @JniRuntime.JObject? {
  let value = m_view_group__layout_transition.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_view_group__measure_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"measureChild", b"(Landroid/view/View;II)V", false,
)

///|
/// Ask one of the children of this view to measure itself, taking into account both the MeasureSpec requirements for this view and its padding.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#measureChild(android.view.View,%20int,%20int)>
pub fn[T : IsView] ViewGroup::measure_child(
  self : ViewGroup,
  child : T,
  parent_width_measure_spec : Int32,
  parent_height_measure_spec : Int32,
) -> Unit {
  m_view_group__measure_child.invoke_void_obj_i32_i32(
    self.0,
    child.as_view().as_jobject(),
    parent_width_measure_spec,
    parent_height_measure_spec,
  )
}

///|
let m_view_group__measure_child_with_margins : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"measureChildWithMargins", b"(Landroid/view/View;IIII)V",
  false,
)

///|
/// Ask one of the children of this view to measure itself, taking into account both the MeasureSpec requirements for this view and its padding and margins.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#measureChildWithMargins(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : IsView] ViewGroup::measure_child_with_margins(
  self : ViewGroup,
  child : T,
  parent_width_measure_spec : Int32,
  width_used : Int32,
  parent_height_measure_spec : Int32,
  height_used : Int32,
) -> Unit {
  let args = m_view_group__measure_child_with_margins.borrow_args(5)
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, parent_width_measure_spec)
  args.set_i32(2, width_used)
  args.set_i32(3, parent_height_measure_spec)
  args.set_i32(4, height_used)
  m_view_group__measure_child_with_margins.invoke_void(self.0, args)
  m_view_group__measure_child_with_margins.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_group__measure_children : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"measureChildren", b"(II)V", false,
)

///|
/// Ask all of the children of this view to measure themselves, taking into account both the MeasureSpec requirements for this view and its padding.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#measureChildren(int,%20int)>
pub fn ViewGroup::measure_children(
  self : ViewGroup,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  m_view_group__measure_children.invoke_void_i32_i32(
    self.0,
    width_measure_spec,
    height_measure_spec,
  )
}

///|
let m_view_group__nested_scroll_axes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"getNestedScrollAxes", b"()I", false,
)

///|
/// Return the current axes of nested scrolling for this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getNestedScrollAxes()>
pub fn ViewGroup::nested_scroll_axes(self : ViewGroup) -> Int32 {
  let value = m_view_group__nested_scroll_axes.invoke_i32_0(self.0)
  value
}

///|
let m_view_group__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"<init>", b"(Landroid/content/Context;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#ViewGroup(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] ViewGroup::new(context : T) -> ViewGroup {
  let made = m_view_group__new.invoke_new_obj(context.as_context().as_jobject())
  match made {
    Some(obj) => ViewGroup::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ViewGroup::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_view_group__new_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#ViewGroup(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] ViewGroup::new_attribute_set(
  context : T0,
  attrs : T1,
) -> ViewGroup {
  let args = m_view_group__new_attribute_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_view_group__new_attribute_set.invoke_new(args)
  m_view_group__new_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ViewGroup::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ViewGroup::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_view_group__new_attribute_set_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#ViewGroup(android.content.Context,%20android.util.AttributeSet,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] ViewGroup::new_attribute_set_int(
  context : T0,
  attrs : T1,
  def_style_attr : Int32,
) -> ViewGroup {
  let args = m_view_group__new_attribute_set_int.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  let made = m_view_group__new_attribute_set_int.invoke_new(args)
  m_view_group__new_attribute_set_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ViewGroup::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ViewGroup::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_view_group__new_attribute_set_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#ViewGroup(android.content.Context,%20android.util.AttributeSet,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] ViewGroup::new_attribute_set_int_int(
  context : T0,
  attrs : T1,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> ViewGroup {
  let args = m_view_group__new_attribute_set_int_int.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  args.set_i32(3, def_style_res)
  let made = m_view_group__new_attribute_set_int_int.invoke_new(args)
  m_view_group__new_attribute_set_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ViewGroup::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ViewGroup::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_view_group__notify_subtree_accessibility_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"notifySubtreeAccessibilityStateChanged", b"(Landroid/view/View;Landroid/view/View;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#notifySubtreeAccessibilityStateChanged(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : IsView, T1 : IsView] ViewGroup::notify_subtree_accessibility_state_changed(
  self : ViewGroup,
  child : T0,
  source : T1,
  change_type : Int32,
) -> Unit {
  let args = m_view_group__notify_subtree_accessibility_state_changed.borrow_args(
    3,
  )
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = source.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, change_type)
  m_view_group__notify_subtree_accessibility_state_changed.invoke_void(
    self.0,
    args,
  )
  m_view_group__notify_subtree_accessibility_state_changed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_group__offset_descendant_rect_to_my_coords : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"offsetDescendantRectToMyCoords", b"(Landroid/view/View;Landroid/graphics/Rect;)V",
  false,
)

///|
/// Offset a rectangle that is in a descendant's coordinate space into our coordinate space.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#offsetDescendantRectToMyCoords(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : IsView, T1 : @AndroidGraphics.IsRect] ViewGroup::offset_descendant_rect_to_my_coords(
  self : ViewGroup,
  descendant : T0,
  rect : T1,
) -> Unit {
  m_view_group__offset_descendant_rect_to_my_coords.invoke_void_obj_obj(
    self.0,
    descendant.as_view().as_jobject(),
    rect.as_rect().as_jobject(),
  )
}

///|
let m_view_group__offset_rect_into_descendant_coords : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"offsetRectIntoDescendantCoords", b"(Landroid/view/View;Landroid/graphics/Rect;)V",
  false,
)

///|
/// Offset a rectangle that is in our coordinate space into an ancestor's coordinate space.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#offsetRectIntoDescendantCoords(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : IsView, T1 : @AndroidGraphics.IsRect] ViewGroup::offset_rect_into_descendant_coords(
  self : ViewGroup,
  descendant : T0,
  rect : T1,
) -> Unit {
  m_view_group__offset_rect_into_descendant_coords.invoke_void_obj_obj(
    self.0,
    descendant.as_view().as_jobject(),
    rect.as_rect().as_jobject(),
  )
}

///|
let m_view_group__on_attached_to_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"onAttachedToWindow", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onAttachedToWindow()>
pub fn ViewGroup::on_attached_to_window(self : ViewGroup) -> Unit {
  m_view_group__on_attached_to_window.invoke_void_0(self.0)
}

///|
let m_view_group__on_create_drawable_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"onCreateDrawableState", b"(I)[I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onCreateDrawableState(int)>
pub fn ViewGroup::on_create_drawable_state(
  self : ViewGroup,
  extra_space : Int32,
) -> @JniRuntime.JIntArray? {
  let value = m_view_group__on_create_drawable_state.invoke_obj_i32(
    self.0,
    extra_space,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let m_view_group__on_descendant_invalidated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"onDescendantInvalidated", b"(Landroid/view/View;Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onDescendantInvalidated(android.view.View,%20android.view.View)>
pub fn[T0 : IsView, T1 : IsView] ViewGroup::on_descendant_invalidated(
  self : ViewGroup,
  child : T0,
  target : T1,
) -> Unit {
  m_view_group__on_descendant_invalidated.invoke_void_obj_obj(
    self.0,
    child.as_view().as_jobject(),
    target.as_view().as_jobject(),
  )
}

///|
let m_view_group__on_detached_from_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"onDetachedFromWindow", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onDetachedFromWindow()>
pub fn ViewGroup::on_detached_from_window(self : ViewGroup) -> Unit {
  m_view_group__on_detached_from_window.invoke_void_0(self.0)
}

///|
let m_view_group__on_intercept_hover_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"onInterceptHoverEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Implement this method to intercept hover events before they are handled by child views.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onInterceptHoverEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] ViewGroup::on_intercept_hover_event(
  self : ViewGroup,
  event : T,
) -> Bool {
  let value = m_view_group__on_intercept_hover_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_view_group__on_intercept_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"onInterceptTouchEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Implement this method to intercept all touch screen motion events.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onInterceptTouchEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] ViewGroup::on_intercept_touch_event(
  self : ViewGroup,
  ev : T,
) -> Bool {
  let value = m_view_group__on_intercept_touch_event.invoke_bool_obj(
    self.0,
    ev.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_view_group__on_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"onLayout", b"(ZIIII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onLayout(boolean,%20int,%20int,%20int,%20int)>
pub fn ViewGroup::on_layout(
  self : ViewGroup,
  changed : Bool,
  l : Int32,
  t : Int32,
  r : Int32,
  b : Int32,
) -> Unit {
  let args = m_view_group__on_layout.borrow_args(5)
  args.set_bool(0, changed)
  args.set_i32(1, l)
  args.set_i32(2, t)
  args.set_i32(3, r)
  args.set_i32(4, b)
  m_view_group__on_layout.invoke_void(self.0, args)
  m_view_group__on_layout.release_args()
}

///|
let m_view_group__on_nested_fling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"onNestedFling", b"(Landroid/view/View;FFZ)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedFling(android.view.View,%20float,%20float,%20boolean)>
pub fn[T : IsView] ViewGroup::on_nested_fling(
  self : ViewGroup,
  target : T,
  velocity_x : Float,
  velocity_y : Float,
  consumed : Bool,
) -> Bool {
  let args = m_view_group__on_nested_fling.borrow_args(4)
  let held0 = target.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, velocity_x)
  args.set_f32(2, velocity_y)
  args.set_bool(3, consumed)
  let value = m_view_group__on_nested_fling.invoke_bool(self.0, args)
  m_view_group__on_nested_fling.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_view_group__on_nested_pre_fling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"onNestedPreFling", b"(Landroid/view/View;FF)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedPreFling(android.view.View,%20float,%20float)>
pub fn[T : IsView] ViewGroup::on_nested_pre_fling(
  self : ViewGroup,
  target : T,
  velocity_x : Float,
  velocity_y : Float,
) -> Bool {
  let args = m_view_group__on_nested_pre_fling.borrow_args(3)
  let held0 = target.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, velocity_x)
  args.set_f32(2, velocity_y)
  let value = m_view_group__on_nested_pre_fling.invoke_bool(self.0, args)
  m_view_group__on_nested_pre_fling.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_view_group__on_nested_pre_perform_accessibility_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"onNestedPrePerformAccessibilityAction", b"(Landroid/view/View;ILandroid/os/Bundle;)Z",
  false,
)

///|
/// Subclasses should always call super.onNestedPrePerformAccessibilityAction
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedPrePerformAccessibilityAction(android.view.View,%20int,%20android.os.Bundle)>
pub fn[T0 : IsView, T2 : @AndroidOs.IsBundle] ViewGroup::on_nested_pre_perform_accessibility_action(
  self : ViewGroup,
  target : T0,
  action : Int32,
  args_ : T2,
) -> Bool {
  let args = m_view_group__on_nested_pre_perform_accessibility_action.borrow_args(
    3,
  )
  let held0 = target.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, action)
  let held2 = args_.as_bundle().as_jobject()
  args.set_obj(2, held2)
  let value = m_view_group__on_nested_pre_perform_accessibility_action.invoke_bool(
    self.0,
    args,
  )
  m_view_group__on_nested_pre_perform_accessibility_action.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_view_group__on_nested_pre_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"onNestedPreScroll", b"(Landroid/view/View;II[I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedPreScroll(android.view.View,%20int,%20int,%20int[])>
pub fn[T : IsView] ViewGroup::on_nested_pre_scroll(
  self : ViewGroup,
  target : T,
  dx : Int32,
  dy : Int32,
  consumed : @JniRuntime.JIntArray,
) -> Unit {
  let args = m_view_group__on_nested_pre_scroll.borrow_args(4)
  let held0 = target.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, dx)
  args.set_i32(2, dy)
  let held3 = consumed.as_jobject()
  args.set_obj(3, held3)
  m_view_group__on_nested_pre_scroll.invoke_void(self.0, args)
  m_view_group__on_nested_pre_scroll.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
let m_view_group__on_nested_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"onNestedScroll", b"(Landroid/view/View;IIII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedScroll(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : IsView] ViewGroup::on_nested_scroll(
  self : ViewGroup,
  target : T,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
) -> Unit {
  let args = m_view_group__on_nested_scroll.borrow_args(5)
  let held0 = target.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, dx_consumed)
  args.set_i32(2, dy_consumed)
  args.set_i32(3, dx_unconsumed)
  args.set_i32(4, dy_unconsumed)
  m_view_group__on_nested_scroll.invoke_void(self.0, args)
  m_view_group__on_nested_scroll.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_group__on_nested_scroll_accepted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"onNestedScrollAccepted", b"(Landroid/view/View;Landroid/view/View;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedScrollAccepted(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : IsView, T1 : IsView] ViewGroup::on_nested_scroll_accepted(
  self : ViewGroup,
  child : T0,
  target : T1,
  axes : Int32,
) -> Unit {
  let args = m_view_group__on_nested_scroll_accepted.borrow_args(3)
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = target.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, axes)
  m_view_group__on_nested_scroll_accepted.invoke_void(self.0, args)
  m_view_group__on_nested_scroll_accepted.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_group__on_request_focus_in_descendants : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"onRequestFocusInDescendants", b"(ILandroid/graphics/Rect;)Z",
  false,
)

///|
/// Look for a descendant to call `View#requestFocus` on.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onRequestFocusInDescendants(int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ViewGroup::on_request_focus_in_descendants(
  self : ViewGroup,
  direction : Int32,
  previously_focused_rect : T,
) -> Bool {
  let args = m_view_group__on_request_focus_in_descendants.borrow_args(2)
  args.set_i32(0, direction)
  let held1 = previously_focused_rect.as_rect().as_jobject()
  args.set_obj(1, held1)
  let value = m_view_group__on_request_focus_in_descendants.invoke_bool(
    self.0,
    args,
  )
  m_view_group__on_request_focus_in_descendants.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_view_group__on_request_send_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"onRequestSendAccessibilityEvent", b"(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z",
  false,
)

///|
/// Called when a child has requested sending an `AccessibilityEvent` and gives an opportunity to its parent to augment the event.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onRequestSendAccessibilityEvent(android.view.View,%20android.view.accessibility.AccessibilityEvent)>
pub fn[T : IsView] ViewGroup::on_request_send_accessibility_event(
  self : ViewGroup,
  child : T,
  event : @JniRuntime.JObject,
) -> Bool {
  let args = m_view_group__on_request_send_accessibility_event.borrow_args(2)
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = event.as_jobject()
  args.set_obj(1, held1)
  let value = m_view_group__on_request_send_accessibility_event.invoke_bool(
    self.0,
    args,
  )
  m_view_group__on_request_send_accessibility_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_view_group__on_resolve_pointer_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"onResolvePointerIcon", b"(Landroid/view/MotionEvent;I)Landroid/view/PointerIcon;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onResolvePointerIcon(android.view.MotionEvent,%20int)>
pub fn[T : IsMotionEvent] ViewGroup::on_resolve_pointer_icon(
  self : ViewGroup,
  event : T,
  pointer_index : Int32,
) -> PointerIcon? {
  let args = m_view_group__on_resolve_pointer_icon.borrow_args(2)
  let held0 = event.as_motion_event().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, pointer_index)
  let value = m_view_group__on_resolve_pointer_icon.invoke_obj(self.0, args)
  m_view_group__on_resolve_pointer_icon.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(PointerIcon::from_jobject(obj))
  }
}

///|
let m_view_group__on_start_nested_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"onStartNestedScroll", b"(Landroid/view/View;Landroid/view/View;I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onStartNestedScroll(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : IsView, T1 : IsView] ViewGroup::on_start_nested_scroll(
  self : ViewGroup,
  child : T0,
  target : T1,
  nested_scroll_axes : Int32,
) -> Bool {
  let args = m_view_group__on_start_nested_scroll.borrow_args(3)
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = target.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, nested_scroll_axes)
  let value = m_view_group__on_start_nested_scroll.invoke_bool(self.0, args)
  m_view_group__on_start_nested_scroll.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_view_group__on_stop_nested_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"onStopNestedScroll", b"(Landroid/view/View;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onStopNestedScroll(android.view.View)>
pub fn[T : IsView] ViewGroup::on_stop_nested_scroll(
  self : ViewGroup,
  child : T,
) -> Unit {
  m_view_group__on_stop_nested_scroll.invoke_void_obj(
    self.0,
    child.as_view().as_jobject(),
  )
}

///|
let m_view_group__on_view_added : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"onViewAdded", b"(Landroid/view/View;)V", false,
)

///|
/// Called when a new child is added to this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onViewAdded(android.view.View)>
pub fn[T : IsView] ViewGroup::on_view_added(
  self : ViewGroup,
  child : T,
) -> Unit {
  m_view_group__on_view_added.invoke_void_obj(
    self.0,
    child.as_view().as_jobject(),
  )
}

///|
let m_view_group__on_view_removed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"onViewRemoved", b"(Landroid/view/View;)V", false,
)

///|
/// Called when a child view is removed from this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onViewRemoved(android.view.View)>
pub fn[T : IsView] ViewGroup::on_view_removed(
  self : ViewGroup,
  child : T,
) -> Unit {
  m_view_group__on_view_removed.invoke_void_obj(
    self.0,
    child.as_view().as_jobject(),
  )
}

///|
let m_view_group__overlay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"getOverlay", b"()Landroid/view/ViewGroupOverlay;",
  false,
)

///|
/// Returns the ViewGroupOverlay for this view group, creating it if it does not yet exist.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getOverlay()>
pub fn ViewGroup::overlay(self : ViewGroup) -> ViewGroupOverlay? {
  let value = m_view_group__overlay.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ViewGroupOverlay::from_jobject(obj))
  }
}

///|
let m_view_group__persistent_drawing_cache : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"getPersistentDrawingCache", b"()I", false,
)

///|
/// Returns an integer indicating what types of drawing caches are kept in memory.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getPersistentDrawingCache()>
pub fn ViewGroup::persistent_drawing_cache(self : ViewGroup) -> Int32 {
  let value = m_view_group__persistent_drawing_cache.invoke_i32_0(self.0)
  value
}

///|
let m_view_group__recompute_view_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"recomputeViewAttributes", b"(Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#recomputeViewAttributes(android.view.View)>
pub fn[T : IsView] ViewGroup::recompute_view_attributes(
  self : ViewGroup,
  child : T,
) -> Unit {
  m_view_group__recompute_view_attributes.invoke_void_obj(
    self.0,
    child.as_view().as_jobject(),
  )
}

///|
let m_view_group__remove_all_views : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"removeAllViews", b"()V", false,
)

///|
/// Call this method to remove all child views from the ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeAllViews()>
pub fn ViewGroup::remove_all_views(self : ViewGroup) -> Unit {
  m_view_group__remove_all_views.invoke_void_0(self.0)
}

///|
let m_view_group__remove_all_views_in_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"removeAllViewsInLayout", b"()V", false,
)

///|
/// Called by a ViewGroup subclass to remove child views from itself, when it must first know its size on screen before it can calculate how many child views it will render.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeAllViewsInLayout()>
pub fn ViewGroup::remove_all_views_in_layout(self : ViewGroup) -> Unit {
  m_view_group__remove_all_views_in_layout.invoke_void_0(self.0)
}

///|
let m_view_group__remove_detached_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"removeDetachedView", b"(Landroid/view/View;Z)V", false,
)

///|
/// Finishes the removal of a detached view.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeDetachedView(android.view.View,%20boolean)>
pub fn[T : IsView] ViewGroup::remove_detached_view(
  self : ViewGroup,
  child : T,
  animate : Bool,
) -> Unit {
  let args = m_view_group__remove_detached_view.borrow_args(2)
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, animate)
  m_view_group__remove_detached_view.invoke_void(self.0, args)
  m_view_group__remove_detached_view.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_group__remove_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"removeView", b"(Landroid/view/View;)V", false,
)

///|
/// Note: do not invoke this method from `#draw(android.graphics.Canvas)`, `#onDraw(android.graphics.Canvas)`, `#dispatchDraw(android.graphics.Canvas)` or any related method.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeView(android.view.View)>
pub fn[T : IsView] ViewGroup::remove_view(self : ViewGroup, view : T) -> Unit {
  m_view_group__remove_view.invoke_void_obj(self.0, view.as_view().as_jobject())
}

///|
let m_view_group__remove_view_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"removeViewAt", b"(I)V", false,
)

///|
/// Removes the view at the specified position in the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeViewAt(int)>
pub fn ViewGroup::remove_view_at(self : ViewGroup, index : Int32) -> Unit {
  m_view_group__remove_view_at.invoke_void_i32(self.0, index)
}

///|
let m_view_group__remove_view_in_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"removeViewInLayout", b"(Landroid/view/View;)V", false,
)

///|
/// Removes a view during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeViewInLayout(android.view.View)>
pub fn[T : IsView] ViewGroup::remove_view_in_layout(
  self : ViewGroup,
  view : T,
) -> Unit {
  m_view_group__remove_view_in_layout.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_view_group__remove_views : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"removeViews", b"(II)V", false,
)

///|
/// Removes the specified range of views from the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeViews(int,%20int)>
pub fn ViewGroup::remove_views(
  self : ViewGroup,
  start : Int32,
  count : Int32,
) -> Unit {
  m_view_group__remove_views.invoke_void_i32_i32(self.0, start, count)
}

///|
let m_view_group__remove_views_in_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"removeViewsInLayout", b"(II)V", false,
)

///|
/// Removes a range of views during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeViewsInLayout(int,%20int)>
pub fn ViewGroup::remove_views_in_layout(
  self : ViewGroup,
  start : Int32,
  count : Int32,
) -> Unit {
  m_view_group__remove_views_in_layout.invoke_void_i32_i32(self.0, start, count)
}

///|
let m_view_group__request_child_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"requestChildFocus", b"(Landroid/view/View;Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestChildFocus(android.view.View,%20android.view.View)>
pub fn[T0 : IsView, T1 : IsView] ViewGroup::request_child_focus(
  self : ViewGroup,
  child : T0,
  focused : T1,
) -> Unit {
  m_view_group__request_child_focus.invoke_void_obj_obj(
    self.0,
    child.as_view().as_jobject(),
    focused.as_view().as_jobject(),
  )
}

///|
let m_view_group__request_child_rectangle_on_screen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"requestChildRectangleOnScreen", b"(Landroid/view/View;Landroid/graphics/Rect;Z)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestChildRectangleOnScreen(android.view.View,%20android.graphics.Rect,%20boolean)>
pub fn[T0 : IsView, T1 : @AndroidGraphics.IsRect] ViewGroup::request_child_rectangle_on_screen(
  self : ViewGroup,
  child : T0,
  rectangle : T1,
  immediate : Bool,
) -> Bool {
  let args = m_view_group__request_child_rectangle_on_screen.borrow_args(3)
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = rectangle.as_rect().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, immediate)
  let value = m_view_group__request_child_rectangle_on_screen.invoke_bool(
    self.0,
    args,
  )
  m_view_group__request_child_rectangle_on_screen.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_view_group__request_disallow_intercept_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"requestDisallowInterceptTouchEvent", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestDisallowInterceptTouchEvent(boolean)>
pub fn ViewGroup::request_disallow_intercept_touch_event(
  self : ViewGroup,
  disallow_intercept : Bool,
) -> Unit {
  m_view_group__request_disallow_intercept_touch_event.invoke_void_bool(
    self.0,
    disallow_intercept,
  )
}

///|
let m_view_group__request_focus_int_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"requestFocus", b"(ILandroid/graphics/Rect;)Z", false,
)

///|
/// Looks for a view to give focus to respecting the setting specified by `#getDescendantFocusability()`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestFocus(int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ViewGroup::request_focus_int_rect(
  self : ViewGroup,
  direction : Int32,
  previously_focused_rect : T,
) -> Bool {
  let args = m_view_group__request_focus_int_rect.borrow_args(2)
  args.set_i32(0, direction)
  let held1 = previously_focused_rect.as_rect().as_jobject()
  args.set_obj(1, held1)
  let value = m_view_group__request_focus_int_rect.invoke_bool(self.0, args)
  m_view_group__request_focus_int_rect.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_view_group__request_send_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"requestSendAccessibilityEvent", b"(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestSendAccessibilityEvent(android.view.View,%20android.view.accessibility.AccessibilityEvent)>
pub fn[T : IsView] ViewGroup::request_send_accessibility_event(
  self : ViewGroup,
  child : T,
  event : @JniRuntime.JObject,
) -> Bool {
  let args = m_view_group__request_send_accessibility_event.borrow_args(2)
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = event.as_jobject()
  args.set_obj(1, held1)
  let value = m_view_group__request_send_accessibility_event.invoke_bool(
    self.0,
    args,
  )
  m_view_group__request_send_accessibility_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_view_group__request_transparent_region : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"requestTransparentRegion", b"(Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestTransparentRegion(android.view.View)>
pub fn[T : IsView] ViewGroup::request_transparent_region(
  self : ViewGroup,
  child : T,
) -> Unit {
  m_view_group__request_transparent_region.invoke_void_obj(
    self.0,
    child.as_view().as_jobject(),
  )
}

///|
let m_view_group__restore_default_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"restoreDefaultFocus", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#restoreDefaultFocus()>
pub fn ViewGroup::restore_default_focus(self : ViewGroup) -> Bool {
  let value = m_view_group__restore_default_focus.invoke_bool_0(self.0)
  value
}

///|
let m_view_group__schedule_layout_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"scheduleLayoutAnimation", b"()V", false,
)

///|
/// Schedules the layout animation to be played after the next layout pass of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#scheduleLayoutAnimation()>
pub fn ViewGroup::schedule_layout_animation(self : ViewGroup) -> Unit {
  m_view_group__schedule_layout_animation.invoke_void_0(self.0)
}

///|
let m_view_group__set_add_states_from_children : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"setAddStatesFromChildren", b"(Z)V", false,
)

///|
/// Sets whether this ViewGroup's drawable states also include its children's drawable states.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setAddStatesFromChildren(boolean)>
pub fn ViewGroup::set_add_states_from_children(
  self : ViewGroup,
  adds_states : Bool,
) -> Unit {
  m_view_group__set_add_states_from_children.invoke_void_bool(
    self.0,
    adds_states,
  )
}

///|
let m_view_group__set_always_drawn_with_cache_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"setAlwaysDrawnWithCacheEnabled", b"(Z)V", false,
)

///|
/// Indicates whether this ViewGroup will always try to draw its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setAlwaysDrawnWithCacheEnabled(boolean)>
pub fn ViewGroup::set_always_drawn_with_cache_enabled(
  self : ViewGroup,
  always : Bool,
) -> Unit {
  m_view_group__set_always_drawn_with_cache_enabled.invoke_void_bool(
    self.0,
    always,
  )
}

///|
let m_view_group__set_animation_cache_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"setAnimationCacheEnabled", b"(Z)V", false,
)

///|
/// Enables or disables the children's drawing cache during a layout animation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setAnimationCacheEnabled(boolean)>
pub fn ViewGroup::set_animation_cache_enabled(
  self : ViewGroup,
  enabled : Bool,
) -> Unit {
  m_view_group__set_animation_cache_enabled.invoke_void_bool(self.0, enabled)
}

///|
let m_view_group__set_children_drawing_cache_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"setChildrenDrawingCacheEnabled", b"(Z)V", false,
)

///|
/// Enables or disables the drawing cache for each child of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setChildrenDrawingCacheEnabled(boolean)>
pub fn ViewGroup::set_children_drawing_cache_enabled(
  self : ViewGroup,
  enabled : Bool,
) -> Unit {
  m_view_group__set_children_drawing_cache_enabled.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
let m_view_group__set_children_drawing_order_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"setChildrenDrawingOrderEnabled", b"(Z)V", false,
)

///|
/// Tells the ViewGroup whether to draw its children in the order defined by the method `#getChildDrawingOrder(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setChildrenDrawingOrderEnabled(boolean)>
pub fn ViewGroup::set_children_drawing_order_enabled(
  self : ViewGroup,
  enabled : Bool,
) -> Unit {
  m_view_group__set_children_drawing_order_enabled.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
let m_view_group__set_children_drawn_with_cache_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"setChildrenDrawnWithCacheEnabled", b"(Z)V", false,
)

///|
/// Tells the ViewGroup to draw its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setChildrenDrawnWithCacheEnabled(boolean)>
pub fn ViewGroup::set_children_drawn_with_cache_enabled(
  self : ViewGroup,
  enabled : Bool,
) -> Unit {
  m_view_group__set_children_drawn_with_cache_enabled.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
let m_view_group__set_clip_children : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"setClipChildren", b"(Z)V", false,
)

///|
/// By default, children are clipped to their bounds before drawing.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setClipChildren(boolean)>
pub fn ViewGroup::set_clip_children(
  self : ViewGroup,
  clip_children : Bool,
) -> Unit {
  m_view_group__set_clip_children.invoke_void_bool(self.0, clip_children)
}

///|
let m_view_group__set_clip_to_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"setClipToPadding", b"(Z)V", false,
)

///|
/// Sets whether this ViewGroup will clip its children to its padding and resize (but not clip) any EdgeEffect to the padded region, if padding is present.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setClipToPadding(boolean)>
pub fn ViewGroup::set_clip_to_padding(
  self : ViewGroup,
  clip_to_padding : Bool,
) -> Unit {
  m_view_group__set_clip_to_padding.invoke_void_bool(self.0, clip_to_padding)
}

///|
let m_view_group__set_descendant_focusability : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"setDescendantFocusability", b"(I)V", false,
)

///|
/// Set the descendant focusability of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setDescendantFocusability(int)>
pub fn ViewGroup::set_descendant_focusability(
  self : ViewGroup,
  focusability : Int32,
) -> Unit {
  m_view_group__set_descendant_focusability.invoke_void_i32(
    self.0,
    focusability,
  )
}

///|
let m_view_group__set_layout_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"setLayoutAnimation", b"(Landroid/view/animation/LayoutAnimationController;)V",
  false,
)

///|
/// Sets the layout animation controller used to animate the group's children after the first layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setLayoutAnimation(android.view.animation.LayoutAnimationController)>
pub fn ViewGroup::set_layout_animation(
  self : ViewGroup,
  controller : @JniRuntime.JObject,
) -> Unit {
  m_view_group__set_layout_animation.invoke_void_obj(
    self.0,
    controller.as_jobject(),
  )
}

///|
let m_view_group__set_layout_animation_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"setLayoutAnimationListener", b"(Landroid/view/animation/Animation$AnimationListener;)V",
  false,
)

///|
/// Specifies the animation listener to which layout animation events must be sent.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setLayoutAnimationListener(android.view.animation.Animation.AnimationListener)>
pub fn ViewGroup::set_layout_animation_listener(
  self : ViewGroup,
  animation_listener : @JniRuntime.JObject,
) -> Unit {
  m_view_group__set_layout_animation_listener.invoke_void_obj(
    self.0,
    animation_listener.as_jobject(),
  )
}

///|
let m_view_group__set_layout_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"setLayoutMode", b"(I)V", false,
)

///|
/// Sets the basis of alignment during the layout of this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setLayoutMode(int)>
pub fn ViewGroup::set_layout_mode(
  self : ViewGroup,
  layout_mode : Int32,
) -> Unit {
  m_view_group__set_layout_mode.invoke_void_i32(self.0, layout_mode)
}

///|
let m_view_group__set_layout_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"setLayoutTransition", b"(Landroid/animation/LayoutTransition;)V",
  false,
)

///|
/// Sets the LayoutTransition object for this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setLayoutTransition(android.animation.LayoutTransition)>
pub fn ViewGroup::set_layout_transition(
  self : ViewGroup,
  transition : @JniRuntime.JObject,
) -> Unit {
  m_view_group__set_layout_transition.invoke_void_obj(
    self.0,
    transition.as_jobject(),
  )
}

///|
let m_view_group__set_motion_event_splitting_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"setMotionEventSplittingEnabled", b"(Z)V", false,
)

///|
/// Enable or disable the splitting of MotionEvents to multiple children during touch event dispatch.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setMotionEventSplittingEnabled(boolean)>
pub fn ViewGroup::set_motion_event_splitting_enabled(
  self : ViewGroup,
  split : Bool,
) -> Unit {
  m_view_group__set_motion_event_splitting_enabled.invoke_void_bool(
    self.0,
    split,
  )
}

///|
let m_view_group__set_on_hierarchy_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"setOnHierarchyChangeListener", b"(Landroid/view/ViewGroup$OnHierarchyChangeListener;)V",
  false,
)

///|
/// Register a callback to be invoked when a child is added to or removed from this view.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setOnHierarchyChangeListener(android.view.ViewGroup.OnHierarchyChangeListener)>
pub fn[T : IsViewGroup_OnHierarchyChangeListener] ViewGroup::set_on_hierarchy_change_listener(
  self : ViewGroup,
  listener : T,
) -> Unit {
  m_view_group__set_on_hierarchy_change_listener.invoke_void_obj(
    self.0,
    listener.as_view_group_on_hierarchy_change_listener().as_jobject(),
  )
}

///|
let m_view_group__set_persistent_drawing_cache : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"setPersistentDrawingCache", b"(I)V", false,
)

///|
/// Indicates what types of drawing caches should be kept in memory after they have been created.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setPersistentDrawingCache(int)>
pub fn ViewGroup::set_persistent_drawing_cache(
  self : ViewGroup,
  drawing_cache_to_keep : Int32,
) -> Unit {
  m_view_group__set_persistent_drawing_cache.invoke_void_i32(
    self.0,
    drawing_cache_to_keep,
  )
}

///|
let m_view_group__set_static_transformations_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"setStaticTransformationsEnabled", b"(Z)V", false,
)

///|
/// When this property is set to true, this ViewGroup supports static transformations on children; this causes `#getChildStaticTransformation(View, android.view.animation.Transformation)`
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setStaticTransformationsEnabled(boolean)>
pub fn ViewGroup::set_static_transformations_enabled(
  self : ViewGroup,
  enabled : Bool,
) -> Unit {
  m_view_group__set_static_transformations_enabled.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
let m_view_group__set_touchscreen_blocks_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"setTouchscreenBlocksFocus", b"(Z)V", false,
)

///|
/// Set whether this ViewGroup should ignore focus requests for itself and its children.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setTouchscreenBlocksFocus(boolean)>
pub fn ViewGroup::set_touchscreen_blocks_focus(
  self : ViewGroup,
  touchscreen_blocks_focus : Bool,
) -> Unit {
  m_view_group__set_touchscreen_blocks_focus.invoke_void_bool(
    self.0,
    touchscreen_blocks_focus,
  )
}

///|
let m_view_group__set_transition_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"setTransitionGroup", b"(Z)V", false,
)

///|
/// Changes whether or not this ViewGroup should be treated as a single entity during Activity Transitions.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setTransitionGroup(boolean)>
pub fn ViewGroup::set_transition_group(
  self : ViewGroup,
  is_transition_group : Bool,
) -> Unit {
  m_view_group__set_transition_group.invoke_void_bool(
    self.0,
    is_transition_group,
  )
}

///|
let m_view_group__set_window_insets_animation_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"setWindowInsetsAnimationCallback", b"(Landroid/view/WindowInsetsAnimation$Callback;)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setWindowInsetsAnimationCallback(android.view.WindowInsetsAnimation.Callback)>
pub fn[T : IsWindowInsetsAnimation_Callback] ViewGroup::set_window_insets_animation_callback(
  self : ViewGroup,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_window_insets_animation_callback().as_jobject()
  }
  m_view_group__set_window_insets_animation_callback.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
pub fn ViewGroup::set_window_insets_animation_callback_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_view_group__should_delay_child_pressed_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"shouldDelayChildPressedState", b"()Z", false,
)

///|
/// Return true if the pressed state should be delayed for children or descendants of this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#shouldDelayChildPressedState()>
pub fn ViewGroup::should_delay_child_pressed_state(self : ViewGroup) -> Bool {
  let value = m_view_group__should_delay_child_pressed_state.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_view_group__show_context_menu_for_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"showContextMenuForChild", b"(Landroid/view/View;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#showContextMenuForChild(android.view.View)>
pub fn[T : IsView] ViewGroup::show_context_menu_for_child(
  self : ViewGroup,
  original_view : T,
) -> Bool {
  let value = m_view_group__show_context_menu_for_child.invoke_bool_obj(
    self.0,
    original_view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_group__show_context_menu_for_child_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"showContextMenuForChild", b"(Landroid/view/View;FF)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#showContextMenuForChild(android.view.View,%20float,%20float)>
pub fn[T : IsView] ViewGroup::show_context_menu_for_child_float_float(
  self : ViewGroup,
  original_view : T,
  x : Float,
  y : Float,
) -> Bool {
  let args = m_view_group__show_context_menu_for_child_float_float.borrow_args(
    3,
  )
  let held0 = original_view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, x)
  args.set_f32(2, y)
  let value = m_view_group__show_context_menu_for_child_float_float.invoke_bool(
    self.0,
    args,
  )
  m_view_group__show_context_menu_for_child_float_float.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_view_group__start_action_mode_for_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"startActionModeForChild", b"(Landroid/view/View;Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#startActionModeForChild(android.view.View,%20android.view.ActionMode.Callback)>
pub fn[T0 : IsView, T1 : IsActionMode_Callback] ViewGroup::start_action_mode_for_child(
  self : ViewGroup,
  original_view : T0,
  callback : T1,
) -> ActionMode? {
  let value = m_view_group__start_action_mode_for_child.invoke_obj_obj_obj(
    self.0,
    original_view.as_view().as_jobject(),
    callback.as_action_mode_callback().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ActionMode::from_jobject(obj))
  }
}

///|
let m_view_group__start_action_mode_for_child_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"startActionModeForChild", b"(Landroid/view/View;Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#startActionModeForChild(android.view.View,%20android.view.ActionMode.Callback,%20int)>
pub fn[T0 : IsView, T1 : IsActionMode_Callback] ViewGroup::start_action_mode_for_child_int(
  self : ViewGroup,
  original_view : T0,
  callback : T1,
  type_ : Int32,
) -> ActionMode? {
  let args = m_view_group__start_action_mode_for_child_int.borrow_args(3)
  let held0 = original_view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = callback.as_action_mode_callback().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, type_)
  let value = m_view_group__start_action_mode_for_child_int.invoke_obj(
    self.0,
    args,
  )
  m_view_group__start_action_mode_for_child_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(ActionMode::from_jobject(obj))
  }
}

///|
let m_view_group__start_layout_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"startLayoutAnimation", b"()V", false,
)

///|
/// Runs the layout animation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#startLayoutAnimation()>
pub fn ViewGroup::start_layout_animation(self : ViewGroup) -> Unit {
  m_view_group__start_layout_animation.invoke_void_0(self.0)
}

///|
let m_view_group__start_view_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"startViewTransition", b"(Landroid/view/View;)V", false,
)

///|
/// This method tells the ViewGroup that the given View object, which should have this ViewGroup as its parent, should be kept around (re-displayed when the ViewGroup draws its children)
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#startViewTransition(android.view.View)>
pub fn[T : IsView] ViewGroup::start_view_transition(
  self : ViewGroup,
  view : T,
) -> Unit {
  m_view_group__start_view_transition.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_view_group__suppress_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"suppressLayout", b"(Z)V", false,
)

///|
/// Tells this ViewGroup to suppress all layout() calls until layout suppression is disabled with a later call to suppressLayout(false).
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#suppressLayout(boolean)>
pub fn ViewGroup::suppress_layout(
  self : ViewGroup,
  suppress : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_view_group__suppress_layout.invoke_void_bool(self.0, suppress)
}

///|
pub fn ViewGroup::suppress_layout_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view_group__touchscreen_blocks_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"getTouchscreenBlocksFocus", b"()Z", false,
)

///|
/// Check whether this ViewGroup should ignore focus requests for itself and its children.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getTouchscreenBlocksFocus()>
pub fn ViewGroup::touchscreen_blocks_focus(self : ViewGroup) -> Bool {
  let value = m_view_group__touchscreen_blocks_focus.invoke_bool_0(self.0)
  value
}

///|
let m_view_group__update_view_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"updateViewLayout", b"(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#updateViewLayout(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : IsView, T1 : IsViewGroup_LayoutParams] ViewGroup::update_view_layout(
  self : ViewGroup,
  view : T0,
  params : T1,
) -> Unit {
  m_view_group__update_view_layout.invoke_void_obj_obj(
    self.0,
    view.as_view().as_jobject(),
    params.as_view_group_layout_params().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewGroup::cast(obj : T) -> ViewGroup? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the ordered list of resource ID that are considered when resolving attribute values for this `View`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAttributeResolutionStack(int)>
pub fn ViewGroup::get_attribute_resolution_stack(
  self : ViewGroup,
  attribute : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_view().get_attribute_resolution_stack(attribute)
}

///|
/// Returns the mapping of attribute resource ID to source resource ID where the attribute value was set.
/// signature: ()Ljava/util/Map<Ljava/lang/Integer;Ljava/lang/Integer;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAttributeSourceResourceMap()>
pub fn ViewGroup::attribute_source_resource_map(
  self : ViewGroup,
) -> @JavaUtil.Map[@JavaLang.Integer, @JavaLang.Integer] raise @JniRuntime.JniError {
  self.as_view().attribute_source_resource_map()
}

///|
/// Returns the resource ID for the style specified using `style="..."` in the `AttributeSet`'s backing XML element or `Resources#ID_NULL` otherwise if not specified or otherwise not applicable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getExplicitStyle()>
pub fn ViewGroup::explicit_style(
  self : ViewGroup,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().explicit_style()
}

///|
/// Returns `true` when the View is attached and the system developer setting to show the layout bounds is enabled or `false` otherwise.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isShowingLayoutBounds()>
pub fn ViewGroup::is_showing_layout_bounds(
  self : ViewGroup,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_showing_layout_bounds()
}

///|
/// Stores debugging information about attributes.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#saveAttributeDataForStyleable(android.content.Context,%20int[],%20android.util.AttributeSet,%20android.content.res.TypedArray,%20int,%20int)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T2 : @AndroidUtil.IsAttributeSet,
  T3 : @AndroidContentRes.IsTypedArray,
] ViewGroup::save_attribute_data_for_styleable(
  self : ViewGroup,
  context : T0,
  styleable : @JniRuntime.JIntArray,
  attrs : T2?,
  t : T3,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .save_attribute_data_for_styleable(
    context, styleable, attrs, t, def_style_attr, def_style_res,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#toString()>
pub fn ViewGroup::to_string_(self : ViewGroup) -> String? {
  self.as_view().to_string_()
}

///|
/// Returns the size of the vertical faded edges used to indicate that more content in this view is visible.
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalFadingEdgeLength()>
pub fn ViewGroup::vertical_fading_edge_length(self : ViewGroup) -> Int32 {
  self.as_view().vertical_fading_edge_length()
}

///|
/// Set the size of the faded edge used to indicate that more content in this view is available.
/// Docs: <https://developer.android.com/reference/android/view/View#setFadingEdgeLength(int)>
pub fn ViewGroup::set_fading_edge_length(
  self : ViewGroup,
  length : Int32,
) -> Unit {
  self.as_view().set_fading_edge_length(length)
}

///|
/// Clears the request and callback previously set through `View#setPendingCredentialRequest`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#clearPendingCredentialRequest()>
pub fn ViewGroup::clear_pending_credential_request(
  self : ViewGroup,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().clear_pending_credential_request()
}

///|
/// Sets a `CredentialManager` request to retrieve credentials, when the user focuses on this given view.
/// signature: (Landroid/credentials/GetCredentialRequest;Landroid/os/OutcomeReceiver<Landroid/credentials/GetCredentialResponse;Landroid/credentials/GetCredentialException;>;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPendingCredentialRequest(android.credentials.GetCredentialRequest,%20android.os.OutcomeReceiver)>
pub fn[
  T0 : @AndroidCredentials.IsGetCredentialRequest,
  T1 : @AndroidOs.IsOutcomeReceiver,
] ViewGroup::set_pending_credential_request(
  self : ViewGroup,
  request : T0,
  callback : T1,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_pending_credential_request(request, callback)
}

///|
/// Returns the size of the horizontal faded edges used to indicate that more content in this view is visible.
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalFadingEdgeLength()>
pub fn ViewGroup::horizontal_fading_edge_length(self : ViewGroup) -> Int32 {
  self.as_view().horizontal_fading_edge_length()
}

///|
/// Returns the width of the vertical scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarWidth()>
pub fn ViewGroup::vertical_scrollbar_width(self : ViewGroup) -> Int32 {
  self.as_view().vertical_scrollbar_width()
}

///|
/// Returns the height of the horizontal scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarHeight()>
pub fn ViewGroup::horizontal_scrollbar_height(self : ViewGroup) -> Int32 {
  self.as_view().horizontal_scrollbar_height()
}

///|
/// Defines the vertical scrollbar thumb drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarThumbDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ViewGroup::set_vertical_scrollbar_thumb_drawable(
  self : ViewGroup,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_vertical_scrollbar_thumb_drawable(drawable)
}

///|
/// Defines the vertical scrollbar track drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarTrackDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ViewGroup::set_vertical_scrollbar_track_drawable(
  self : ViewGroup,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_vertical_scrollbar_track_drawable(drawable)
}

///|
/// Defines the horizontal thumb drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollbarThumbDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ViewGroup::set_horizontal_scrollbar_thumb_drawable(
  self : ViewGroup,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_horizontal_scrollbar_thumb_drawable(drawable)
}

///|
/// Defines the horizontal track drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollbarTrackDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ViewGroup::set_horizontal_scrollbar_track_drawable(
  self : ViewGroup,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_horizontal_scrollbar_track_drawable(drawable)
}

///|
/// Returns the currently configured Drawable for the thumb of the vertical scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarThumbDrawable()>
pub fn ViewGroup::vertical_scrollbar_thumb_drawable(
  self : ViewGroup,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().vertical_scrollbar_thumb_drawable()
}

///|
/// Returns the currently configured Drawable for the track of the vertical scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarTrackDrawable()>
pub fn ViewGroup::vertical_scrollbar_track_drawable(
  self : ViewGroup,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().vertical_scrollbar_track_drawable()
}

///|
/// Returns the currently configured Drawable for the thumb of the horizontal scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarThumbDrawable()>
pub fn ViewGroup::horizontal_scrollbar_thumb_drawable(
  self : ViewGroup,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().horizontal_scrollbar_thumb_drawable()
}

///|
/// Returns the currently configured Drawable for the track of the horizontal scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarTrackDrawable()>
pub fn ViewGroup::horizontal_scrollbar_track_drawable(
  self : ViewGroup,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().horizontal_scrollbar_track_drawable()
}

///|
/// Set the position of the vertical scroll bar.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarPosition(int)>
pub fn ViewGroup::set_vertical_scrollbar_position(
  self : ViewGroup,
  position : Int32,
) -> Unit {
  self.as_view().set_vertical_scrollbar_position(position)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarPosition()>
pub fn ViewGroup::vertical_scrollbar_position(self : ViewGroup) -> Int32 {
  self.as_view().vertical_scrollbar_position()
}

///|
/// Sets the state of all scroll indicators.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollIndicators(int)>
pub fn ViewGroup::set_scroll_indicators(
  self : ViewGroup,
  indicators : Int32,
) -> Unit {
  self.as_view().set_scroll_indicators(indicators)
}

///|
/// Sets the state of the scroll indicators specified by the mask.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollIndicators(int,%20int)>
pub fn ViewGroup::set_scroll_indicators_int(
  self : ViewGroup,
  indicators : Int32,
  mask : Int32,
) -> Unit {
  self.as_view().set_scroll_indicators_int(indicators, mask)
}

///|
/// Returns a bitmask representing the enabled scroll indicators.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollIndicators()>
pub fn ViewGroup::scroll_indicators(self : ViewGroup) -> Int32 {
  self.as_view().scroll_indicators()
}

///|
/// Register a callback to be invoked when the scroll X or Y positions of this view change.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnScrollChangeListener(android.view.View.OnScrollChangeListener)>
pub fn[T : IsView_OnScrollChangeListener] ViewGroup::set_on_scroll_change_listener(
  self : ViewGroup,
  l : T,
) -> Unit {
  self.as_view().set_on_scroll_change_listener(l)
}

///|
/// Register a callback to be invoked when focus of this view changed.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnFocusChangeListener(android.view.View.OnFocusChangeListener)>
pub fn[T : IsView_OnFocusChangeListener] ViewGroup::set_on_focus_change_listener(
  self : ViewGroup,
  l : T,
) -> Unit {
  self.as_view().set_on_focus_change_listener(l)
}

///|
/// Add a listener that will be called when the bounds of the view change due to layout processing.
/// Docs: <https://developer.android.com/reference/android/view/View#addOnLayoutChangeListener(android.view.View.OnLayoutChangeListener)>
pub fn[T : IsView_OnLayoutChangeListener] ViewGroup::add_on_layout_change_listener(
  self : ViewGroup,
  listener : T,
) -> Unit {
  self.as_view().add_on_layout_change_listener(listener)
}

///|
/// Remove a listener for layout changes.
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnLayoutChangeListener(android.view.View.OnLayoutChangeListener)>
pub fn[T : IsView_OnLayoutChangeListener] ViewGroup::remove_on_layout_change_listener(
  self : ViewGroup,
  listener : T,
) -> Unit {
  self.as_view().remove_on_layout_change_listener(listener)
}

///|
/// Add a listener for attach state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#addOnAttachStateChangeListener(android.view.View.OnAttachStateChangeListener)>
pub fn[T : IsView_OnAttachStateChangeListener] ViewGroup::add_on_attach_state_change_listener(
  self : ViewGroup,
  listener : T,
) -> Unit {
  self.as_view().add_on_attach_state_change_listener(listener)
}

///|
/// Remove a listener for attach state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnAttachStateChangeListener(android.view.View.OnAttachStateChangeListener)>
pub fn[T : IsView_OnAttachStateChangeListener] ViewGroup::remove_on_attach_state_change_listener(
  self : ViewGroup,
  listener : T,
) -> Unit {
  self.as_view().remove_on_attach_state_change_listener(listener)
}

///|
/// Returns the focus-change callback registered for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getOnFocusChangeListener()>
pub fn ViewGroup::on_focus_change_listener(
  self : ViewGroup,
) -> View_OnFocusChangeListener? {
  self.as_view().on_focus_change_listener()
}

///|
/// Register a callback to be invoked when this view is clicked.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnClickListener(android.view.View.OnClickListener)>
pub fn[T : IsView_OnClickListener] ViewGroup::set_on_click_listener(
  self : ViewGroup,
  l : T?,
) -> Unit {
  self.as_view().set_on_click_listener(l)
}

///|
/// Return whether this view has an attached OnClickListener.
/// Docs: <https://developer.android.com/reference/android/view/View#hasOnClickListeners()>
pub fn ViewGroup::has_on_click_listeners(self : ViewGroup) -> Bool {
  self.as_view().has_on_click_listeners()
}

///|
/// Register a callback to be invoked when this view is clicked and held.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnLongClickListener(android.view.View.OnLongClickListener)>
pub fn[T : IsView_OnLongClickListener] ViewGroup::set_on_long_click_listener(
  self : ViewGroup,
  l : T?,
) -> Unit {
  self.as_view().set_on_long_click_listener(l)
}

///|
/// Return whether this view has an attached OnLongClickListener.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#hasOnLongClickListeners()>
pub fn ViewGroup::has_on_long_click_listeners(
  self : ViewGroup,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().has_on_long_click_listeners()
}

///|
/// Register a callback to be invoked when this view is context clicked.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnContextClickListener(android.view.View.OnContextClickListener)>
pub fn[T : IsView_OnContextClickListener] ViewGroup::set_on_context_click_listener(
  self : ViewGroup,
  l : T?,
) -> Unit {
  self.as_view().set_on_context_click_listener(l)
}

///|
/// Register a callback to be invoked when the context menu for this view is being built.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnCreateContextMenuListener(android.view.View.OnCreateContextMenuListener)>
pub fn[T : IsView_OnCreateContextMenuListener] ViewGroup::set_on_create_context_menu_listener(
  self : ViewGroup,
  l : T,
) -> Unit {
  self.as_view().set_on_create_context_menu_listener(l)
}

///|
/// Call this view's OnClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performClick()>
pub fn ViewGroup::perform_click(self : ViewGroup) -> Bool {
  self.as_view().perform_click()
}

///|
/// Directly call any attached OnClickListener.
/// Docs: <https://developer.android.com/reference/android/view/View#callOnClick()>
pub fn ViewGroup::call_on_click(self : ViewGroup) -> Bool {
  self.as_view().call_on_click()
}

///|
/// Calls this view's OnLongClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performLongClick()>
pub fn ViewGroup::perform_long_click(self : ViewGroup) -> Bool {
  self.as_view().perform_long_click()
}

///|
/// Calls this view's OnLongClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performLongClick(float,%20float)>
pub fn ViewGroup::perform_long_click_float_float(
  self : ViewGroup,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().perform_long_click_float_float(x, y)
}

///|
/// Call this view's OnContextClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performContextClick(float,%20float)>
pub fn ViewGroup::perform_context_click_float_float(
  self : ViewGroup,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().perform_context_click_float_float(x, y)
}

///|
/// Call this view's OnContextClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performContextClick()>
pub fn ViewGroup::perform_context_click(self : ViewGroup) -> Bool {
  self.as_view().perform_context_click()
}

///|
/// Shows the context menu for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#showContextMenu()>
pub fn ViewGroup::show_context_menu(self : ViewGroup) -> Bool {
  self.as_view().show_context_menu()
}

///|
/// Shows the context menu for this view anchored to the specified view-relative coordinate.
/// Docs: <https://developer.android.com/reference/android/view/View#showContextMenu(float,%20float)>
pub fn ViewGroup::show_context_menu_float_float(
  self : ViewGroup,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().show_context_menu_float_float(x, y)
}

///|
/// Start an action mode with the default type `ActionMode#TYPE_PRIMARY`.
/// Docs: <https://developer.android.com/reference/android/view/View#startActionMode(android.view.ActionMode.Callback)>
pub fn[T : IsActionMode_Callback] ViewGroup::start_action_mode(
  self : ViewGroup,
  callback : T,
) -> ActionMode? {
  self.as_view().start_action_mode(callback)
}

///|
/// Start an action mode with the given type.
/// Docs: <https://developer.android.com/reference/android/view/View#startActionMode(android.view.ActionMode.Callback,%20int)>
pub fn[T : IsActionMode_Callback] ViewGroup::start_action_mode_int(
  self : ViewGroup,
  callback : T,
  type_ : Int32,
) -> ActionMode? {
  self.as_view().start_action_mode_int(callback, type_)
}

///|
/// Register a callback to be invoked when a hardware key is pressed in this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnKeyListener(android.view.View.OnKeyListener)>
pub fn[T : IsView_OnKeyListener] ViewGroup::set_on_key_listener(
  self : ViewGroup,
  l : T,
) -> Unit {
  self.as_view().set_on_key_listener(l)
}

///|
/// Register a callback to be invoked when a touch event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnTouchListener(android.view.View.OnTouchListener)>
pub fn[T : IsView_OnTouchListener] ViewGroup::set_on_touch_listener(
  self : ViewGroup,
  l : T,
) -> Unit {
  self.as_view().set_on_touch_listener(l)
}

///|
/// Register a callback to be invoked when a generic motion event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnGenericMotionListener(android.view.View.OnGenericMotionListener)>
pub fn[T : IsView_OnGenericMotionListener] ViewGroup::set_on_generic_motion_listener(
  self : ViewGroup,
  l : T,
) -> Unit {
  self.as_view().set_on_generic_motion_listener(l)
}

///|
/// Register a callback to be invoked when a hover event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnHoverListener(android.view.View.OnHoverListener)>
pub fn[T : IsView_OnHoverListener] ViewGroup::set_on_hover_listener(
  self : ViewGroup,
  l : T,
) -> Unit {
  self.as_view().set_on_hover_listener(l)
}

///|
/// Register a drag event listener callback object for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnDragListener(android.view.View.OnDragListener)>
pub fn[T : IsView_OnDragListener] ViewGroup::set_on_drag_listener(
  self : ViewGroup,
  l : T,
) -> Unit {
  self.as_view().set_on_drag_listener(l)
}

///|
/// Sets this view's preference for reveal behavior when it gains focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setRevealOnFocusHint(boolean)>
pub fn ViewGroup::set_reveal_on_focus_hint(
  self : ViewGroup,
  reveal_on_focus : Bool,
) -> Unit {
  self.as_view().set_reveal_on_focus_hint(reveal_on_focus)
}

///|
/// Returns this view's preference for reveal behavior when it gains focus.
/// Docs: <https://developer.android.com/reference/android/view/View#getRevealOnFocusHint()>
pub fn ViewGroup::reveal_on_focus_hint(self : ViewGroup) -> Bool {
  self.as_view().reveal_on_focus_hint()
}

///|
/// Request that a rectangle of this view be visible on the screen, scrolling if necessary just enough.
/// Docs: <https://developer.android.com/reference/android/view/View#requestRectangleOnScreen(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ViewGroup::request_rectangle_on_screen(
  self : ViewGroup,
  rectangle : T,
) -> Bool {
  self.as_view().request_rectangle_on_screen(rectangle)
}

///|
/// Request that a rectangle of this view be visible on the screen, scrolling if necessary just enough.
/// Docs: <https://developer.android.com/reference/android/view/View#requestRectangleOnScreen(android.graphics.Rect,%20boolean)>
pub fn[T : @AndroidGraphics.IsRect] ViewGroup::request_rectangle_on_screen_bool(
  self : ViewGroup,
  rectangle : T,
  immediate : Bool,
) -> Bool {
  self.as_view().request_rectangle_on_screen_bool(rectangle, immediate)
}

///|
/// Returns true if this view is focusable or if it contains a reachable View for which `#hasFocusable()` returns `true`.
/// Docs: <https://developer.android.com/reference/android/view/View#hasFocusable()>
pub fn ViewGroup::has_focusable(self : ViewGroup) -> Bool {
  self.as_view().has_focusable()
}

///|
/// Returns true if this view is focusable or if it contains a reachable View for which `#hasExplicitFocusable()` returns `true`.
/// Docs: <https://developer.android.com/reference/android/view/View#hasExplicitFocusable()>
pub fn ViewGroup::has_explicit_focusable(self : ViewGroup) -> Bool {
  self.as_view().has_explicit_focusable()
}

///|
/// Called by the view system when the focus state of this view changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onFocusChanged(boolean,%20int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ViewGroup::on_focus_changed(
  self : ViewGroup,
  gain_focus : Bool,
  direction : Int32,
  previously_focused_rect : T?,
) -> Unit {
  self
  .as_view()
  .on_focus_changed(gain_focus, direction, previously_focused_rect)
}

///|
/// Visually distinct portion of a window with window-like semantics are considered panes for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityPaneTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ViewGroup::set_accessibility_pane_title(
  self : ViewGroup,
  accessibility_pane_title : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_pane_title(accessibility_pane_title)
}

///|
/// Get the title of the pane for purposes of accessibility.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityPaneTitle()>
pub fn ViewGroup::accessibility_pane_title(
  self : ViewGroup,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  self.as_view().accessibility_pane_title()
}

///|
/// Sends an accessibility event of the given type.
/// Docs: <https://developer.android.com/reference/android/view/View#sendAccessibilityEvent(int)>
pub fn ViewGroup::send_accessibility_event(
  self : ViewGroup,
  event_type : Int32,
) -> Unit {
  self.as_view().send_accessibility_event(event_type)
}

///|
/// Convenience method for sending a `AccessibilityEvent#TYPE_ANNOUNCEMENT` `AccessibilityEvent` to suggest that an accessibility service announce the specified text to its users.
/// Docs: <https://developer.android.com/reference/android/view/View#announceForAccessibility(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ViewGroup::announce_for_accessibility(
  self : ViewGroup,
  text : T,
) -> Unit {
  self.as_view().announce_for_accessibility(text)
}

///|
/// This method behaves exactly as `#sendAccessibilityEvent(int)` but takes as an argument an empty `AccessibilityEvent` and does not perform a check whether accessibility is enabled.
/// Docs: <https://developer.android.com/reference/android/view/View#sendAccessibilityEventUnchecked(android.view.accessibility.AccessibilityEvent)>
pub fn ViewGroup::send_accessibility_event_unchecked(
  self : ViewGroup,
  event : @JniRuntime.JObject,
) -> Unit {
  self.as_view().send_accessibility_event_unchecked(event)
}

///|
/// Dispatches an `AccessibilityEvent` to the `View` to add the text content of the view and its children.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchPopulateAccessibilityEvent(android.view.accessibility.AccessibilityEvent)>
pub fn ViewGroup::dispatch_populate_accessibility_event(
  self : ViewGroup,
  event : @JniRuntime.JObject,
) -> Bool {
  self.as_view().dispatch_populate_accessibility_event(event)
}

///|
/// Called from `#dispatchPopulateAccessibilityEvent(AccessibilityEvent)` giving a chance to this View to populate the accessibility event with its text content.
/// Docs: <https://developer.android.com/reference/android/view/View#onPopulateAccessibilityEvent(android.view.accessibility.AccessibilityEvent)>
pub fn ViewGroup::on_populate_accessibility_event(
  self : ViewGroup,
  event : @JniRuntime.JObject,
) -> Unit {
  self.as_view().on_populate_accessibility_event(event)
}

///|
/// Initializes an `AccessibilityEvent` with information about this View which is the event source.
/// Docs: <https://developer.android.com/reference/android/view/View#onInitializeAccessibilityEvent(android.view.accessibility.AccessibilityEvent)>
pub fn ViewGroup::on_initialize_accessibility_event(
  self : ViewGroup,
  event : @JniRuntime.JObject,
) -> Unit {
  self.as_view().on_initialize_accessibility_event(event)
}

///|
/// Returns an `AccessibilityNodeInfo` representing this view from the point of view of an `android.accessibilityservice.AccessibilityService`.
/// Docs: <https://developer.android.com/reference/android/view/View#createAccessibilityNodeInfo()>
pub fn ViewGroup::create_accessibility_node_info(
  self : ViewGroup,
) -> @JniRuntime.JObject? {
  self.as_view().create_accessibility_node_info()
}

///|
/// Initializes an `AccessibilityNodeInfo` with information about this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onInitializeAccessibilityNodeInfo(android.view.accessibility.AccessibilityNodeInfo)>
pub fn ViewGroup::on_initialize_accessibility_node_info(
  self : ViewGroup,
  info : @JniRuntime.JObject,
) -> Unit {
  self.as_view().on_initialize_accessibility_node_info(info)
}

///|
/// Called when assist structure is being retrieved from a view as part of `android.app.Activity#onProvideAssistData Activity.onProvideAssistData`.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideStructure(android.view.ViewStructure)>
pub fn[T : IsViewStructure] ViewGroup::on_provide_structure(
  self : ViewGroup,
  structure : T,
) -> Unit {
  self.as_view().on_provide_structure(structure)
}

///|
/// Populates a `ViewStructure` to fullfil an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideAutofillStructure(android.view.ViewStructure,%20int)>
pub fn[T : IsViewStructure] ViewGroup::on_provide_autofill_structure(
  self : ViewGroup,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view().on_provide_autofill_structure(structure, flags)
}

///|
/// Populates a `ViewStructure` for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideContentCaptureStructure(android.view.ViewStructure,%20int)>
pub fn[T : IsViewStructure] ViewGroup::on_provide_content_capture_structure(
  self : ViewGroup,
  structure : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().on_provide_content_capture_structure(structure, flags)
}

///|
/// Called when assist structure is being retrieved from a view as part of `android.app.Activity#onProvideAssistData Activity.onProvideAssistData` to generate additional virtual structure
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideVirtualStructure(android.view.ViewStructure)>
pub fn[T : IsViewStructure] ViewGroup::on_provide_virtual_structure(
  self : ViewGroup,
  structure : T,
) -> Unit {
  self.as_view().on_provide_virtual_structure(structure)
}

///|
/// Populates a `ViewStructure` containing virtual children to fullfil an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideAutofillVirtualStructure(android.view.ViewStructure,%20int)>
pub fn[T : IsViewStructure] ViewGroup::on_provide_autofill_virtual_structure(
  self : ViewGroup,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view().on_provide_autofill_virtual_structure(structure, flags)
}

///|
/// Sets the listener to be `#performReceiveContent used` to handle insertion of content into this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOnReceiveContentListener(java.lang.String[],%20android.view.OnReceiveContentListener)>
pub fn[T : IsOnReceiveContentListener] ViewGroup::set_on_receive_content_listener(
  self : ViewGroup,
  mime_types : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  listener : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_on_receive_content_listener(mime_types, listener)
}

///|
/// Receives the given content.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#performReceiveContent(android.view.ContentInfo)>
pub fn[T : IsContentInfo] ViewGroup::perform_receive_content(
  self : ViewGroup,
  payload : T,
) -> ContentInfo? raise @JniRuntime.JniError {
  self.as_view().perform_receive_content(payload)
}

///|
/// Implements the default behavior for receiving content for this type of view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onReceiveContent(android.view.ContentInfo)>
pub fn[T : IsContentInfo] ViewGroup::on_receive_content(
  self : ViewGroup,
  payload : T,
) -> ContentInfo? raise @JniRuntime.JniError {
  self.as_view().on_receive_content(payload)
}

///|
/// Returns the MIME types accepted by `#performReceiveContent` for this view, as configured via `#setOnReceiveContentListener`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getReceiveContentMimeTypes()>
pub fn ViewGroup::receive_content_mime_types(
  self : ViewGroup,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? raise @JniRuntime.JniError {
  self.as_view().receive_content_mime_types()
}

///|
/// Automatically fills the content of this view with the `value`.
/// Docs: <https://developer.android.com/reference/android/view/View#autofill(android.view.autofill.AutofillValue)>
pub fn[T : @AndroidViewAutofill.IsAutofillValue] ViewGroup::autofill_autofill_value(
  self : ViewGroup,
  value : T,
) -> Unit {
  self.as_view().autofill_autofill_value(value)
}

///|
/// Automatically fills the content of the virtual children within this view.
/// signature: (Landroid/util/SparseArray<Landroid/view/autofill/AutofillValue;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#autofill(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] ViewGroup::autofill(
  self : ViewGroup,
  values : T,
) -> Unit {
  self.as_view().autofill(values)
}

///|
/// Gets the unique, logical identifier of this view in the activity, for autofill purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillId()>
pub fn ViewGroup::autofill_id(
  self : ViewGroup,
) -> @AndroidViewAutofill.AutofillId? {
  self.as_view().autofill_id()
}

///|
/// Returns the `GetCredentialRequest` associated with the view.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPendingCredentialRequest()>
pub fn ViewGroup::pending_credential_request(
  self : ViewGroup,
) -> @AndroidCredentials.GetCredentialRequest? raise @JniRuntime.JniError {
  self.as_view().pending_credential_request()
}

///|
/// Returns the callback that has previously been set up on this view through the `#setPendingCredentialRequest` API.
/// signature: ()Landroid/os/OutcomeReceiver<Landroid/credentials/GetCredentialResponse;Landroid/credentials/GetCredentialException;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPendingCredentialCallback()>
pub fn ViewGroup::pending_credential_callback(
  self : ViewGroup,
) -> @AndroidOs.OutcomeReceiver[
  @AndroidCredentials.GetCredentialResponse,
  @AndroidCredentials.GetCredentialException,
]? raise @JniRuntime.JniError {
  self.as_view().pending_credential_callback()
}

///|
/// Sets the unique, logical identifier of this view in the activity, for autofill purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAutofillId(android.view.autofill.AutofillId)>
pub fn[T : @AndroidViewAutofill.IsAutofillId] ViewGroup::set_autofill_id(
  self : ViewGroup,
  id : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_autofill_id(id)
}

///|
/// Describes the autofill type of this view, so an `android.service.autofill.AutofillService` can create the proper `AutofillValue` when autofilling the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillType()>
pub fn ViewGroup::autofill_type(self : ViewGroup) -> Int32 {
  self.as_view().autofill_type()
}

///|
/// Gets the hints that help an `android.service.autofill.AutofillService` determine how to autofill the view with the user's data.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillHints()>
pub fn ViewGroup::autofill_hints(
  self : ViewGroup,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_view().autofill_hints()
}

///|
/// Gets the `View`'s current autofill value.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillValue()>
pub fn ViewGroup::autofill_value(
  self : ViewGroup,
) -> @AndroidViewAutofill.AutofillValue? {
  self.as_view().autofill_value()
}

///|
/// Gets the mode for determining whether this view is important for autofill.
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForAutofill()>
pub fn ViewGroup::important_for_autofill(self : ViewGroup) -> Int32 {
  self.as_view().important_for_autofill()
}

///|
/// Sets the mode for determining whether this view is considered important for autofill.
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForAutofill(int)>
pub fn ViewGroup::set_important_for_autofill(
  self : ViewGroup,
  mode : Int32,
) -> Unit {
  self.as_view().set_important_for_autofill(mode)
}

///|
/// Hints the Android System whether the `android.app.assist.AssistStructure.ViewNode` associated with this view is considered important for autofill purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForAutofill()>
pub fn ViewGroup::is_important_for_autofill(self : ViewGroup) -> Bool {
  self.as_view().is_important_for_autofill()
}

///|
/// Sets content sensitivity mode to determine whether this view displays sensitive content (e.g.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setContentSensitivity(int)>
pub fn ViewGroup::set_content_sensitivity(
  self : ViewGroup,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_content_sensitivity(mode)
}

///|
/// Gets content sensitivity mode to determine whether this view displays sensitive content.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getContentSensitivity()>
pub fn ViewGroup::content_sensitivity(
  self : ViewGroup,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().content_sensitivity()
}

///|
/// Returns whether this view displays sensitive content, based on the value explicitly set by `#setContentSensitivity(int)`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isContentSensitive()>
pub fn ViewGroup::is_content_sensitive(
  self : ViewGroup,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_content_sensitive()
}

///|
/// Gets the mode for determining whether this view is important for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForContentCapture()>
pub fn ViewGroup::important_for_content_capture(
  self : ViewGroup,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().important_for_content_capture()
}

///|
/// Sets the mode for determining whether this view is considered important for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForContentCapture(int)>
pub fn ViewGroup::set_important_for_content_capture(
  self : ViewGroup,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_important_for_content_capture(mode)
}

///|
/// Hints the Android System whether this view is considered important for content capture, based on the value explicitly set by `#setImportantForContentCapture(int)` and heuristics when
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForContentCapture()>
pub fn ViewGroup::is_important_for_content_capture(
  self : ViewGroup,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_important_for_content_capture()
}

///|
/// Sets the (optional) `ContentCaptureSession` associated with this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setContentCaptureSession(android.view.contentcapture.ContentCaptureSession)>
pub fn[T : @AndroidViewContentcapture.IsContentCaptureSession] ViewGroup::set_content_capture_session(
  self : ViewGroup,
  content_capture_session : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_content_capture_session(content_capture_session)
}

///|
/// Gets the session used to notify content capture events.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getContentCaptureSession()>
pub fn ViewGroup::content_capture_session(
  self : ViewGroup,
) -> @AndroidViewContentcapture.ContentCaptureSession? raise @JniRuntime.JniError {
  self.as_view().content_capture_session()
}

///|
/// Computes whether this virtual autofill view is visible to the user.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isVisibleToUserForAutofill(int)>
pub fn ViewGroup::is_visible_to_user_for_autofill(
  self : ViewGroup,
  virtual_id : Int32,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_visible_to_user_for_autofill(virtual_id)
}

///|
/// Returns the delegate for implementing accessibility support via composition.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityDelegate()>
pub fn ViewGroup::accessibility_delegate(
  self : ViewGroup,
) -> View_AccessibilityDelegate? raise @JniRuntime.JniError {
  self.as_view().accessibility_delegate()
}

///|
/// Sets a delegate for implementing accessibility support via composition (as opposed to inheritance).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityDelegate(android.view.View.AccessibilityDelegate)>
pub fn[T : IsView_AccessibilityDelegate] ViewGroup::set_accessibility_delegate(
  self : ViewGroup,
  delegate : T?,
) -> Unit {
  self.as_view().set_accessibility_delegate(delegate)
}

///|
/// Gets the provider for managing a virtual view hierarchy rooted at this View and reported to `android.accessibilityservice.AccessibilityService`s that explore the window content.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityNodeProvider()>
pub fn ViewGroup::accessibility_node_provider(
  self : ViewGroup,
) -> @JniRuntime.JObject? {
  self.as_view().accessibility_node_provider()
}

///|
/// Returns the `View`'s state description.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getStateDescription()>
pub fn ViewGroup::state_description(
  self : ViewGroup,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  self.as_view().state_description()
}

///|
/// Returns the `View`'s content description.
/// Docs: <https://developer.android.com/reference/android/view/View#getContentDescription()>
pub fn ViewGroup::content_description(
  self : ViewGroup,
) -> @JavaLang.CharSequence? {
  self.as_view().content_description()
}

///|
/// Sets the `View`'s state description.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setStateDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ViewGroup::set_state_description(
  self : ViewGroup,
  state_description : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_state_description(state_description)
}

///|
/// Sets the `View`'s content description.
/// Docs: <https://developer.android.com/reference/android/view/View#setContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ViewGroup::set_content_description(
  self : ViewGroup,
  content_description : T,
) -> Unit {
  self.as_view().set_content_description(content_description)
}

///|
/// Sets the id of a view that screen readers are requested to visit after this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityTraversalBefore(int)>
pub fn ViewGroup::set_accessibility_traversal_before(
  self : ViewGroup,
  before_id : Int32,
) -> Unit {
  self.as_view().set_accessibility_traversal_before(before_id)
}

///|
/// Gets the id of a view before which this one is visited in accessibility traversal.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityTraversalBefore()>
pub fn ViewGroup::accessibility_traversal_before(self : ViewGroup) -> Int32 {
  self.as_view().accessibility_traversal_before()
}

///|
/// Sets the id of a view that screen readers are requested to visit before this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityTraversalAfter(int)>
pub fn ViewGroup::set_accessibility_traversal_after(
  self : ViewGroup,
  after_id : Int32,
) -> Unit {
  self.as_view().set_accessibility_traversal_after(after_id)
}

///|
/// Gets the id of a view after which this one is visited in accessibility traversal.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityTraversalAfter()>
pub fn ViewGroup::accessibility_traversal_after(self : ViewGroup) -> Int32 {
  self.as_view().accessibility_traversal_after()
}

///|
/// Gets the id of a view for which this view serves as a label for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getLabelFor()>
pub fn ViewGroup::label_for(self : ViewGroup) -> Int32 {
  self.as_view().label_for()
}

///|
/// Sets the id of a view for which this view serves as a label for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#setLabelFor(int)>
pub fn ViewGroup::set_label_for(self : ViewGroup, id : Int32) -> Unit {
  self.as_view().set_label_for(id)
}

///|
/// Returns true if this view has focus
/// Docs: <https://developer.android.com/reference/android/view/View#isFocused()>
pub fn ViewGroup::is_focused(self : ViewGroup) -> Bool {
  self.as_view().is_focused()
}

///|
/// Indicates whether this view is one of the set of scrollable containers in its window.
/// Docs: <https://developer.android.com/reference/android/view/View#isScrollContainer()>
pub fn ViewGroup::is_scroll_container(self : ViewGroup) -> Bool {
  self.as_view().is_scroll_container()
}

///|
/// Change whether this view is one of the set of scrollable containers in its window.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollContainer(boolean)>
pub fn ViewGroup::set_scroll_container(
  self : ViewGroup,
  is_scroll_container : Bool,
) -> Unit {
  self.as_view().set_scroll_container(is_scroll_container)
}

///|
/// Returns the quality of the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCacheQuality()>
pub fn ViewGroup::drawing_cache_quality(self : ViewGroup) -> Int32 {
  self.as_view().drawing_cache_quality()
}

///|
/// Set the drawing cache quality of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheQuality(int)>
pub fn ViewGroup::set_drawing_cache_quality(
  self : ViewGroup,
  quality : Int32,
) -> Unit {
  self.as_view().set_drawing_cache_quality(quality)
}

///|
/// Returns whether the screen should remain on, corresponding to the current value of `#KEEP_SCREEN_ON`.
/// Docs: <https://developer.android.com/reference/android/view/View#getKeepScreenOn()>
pub fn ViewGroup::keep_screen_on(self : ViewGroup) -> Bool {
  self.as_view().keep_screen_on()
}

///|
/// Controls whether the screen should remain on, modifying the value of `#KEEP_SCREEN_ON`.
/// Docs: <https://developer.android.com/reference/android/view/View#setKeepScreenOn(boolean)>
pub fn ViewGroup::set_keep_screen_on(
  self : ViewGroup,
  keep_screen_on : Bool,
) -> Unit {
  self.as_view().set_keep_screen_on(keep_screen_on)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_LEFT`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusLeftId()>
pub fn ViewGroup::next_focus_left_id(self : ViewGroup) -> Int32 {
  self.as_view().next_focus_left_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_LEFT`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusLeftId(int)>
pub fn ViewGroup::set_next_focus_left_id(
  self : ViewGroup,
  next_focus_left_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_left_id(next_focus_left_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_RIGHT`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusRightId()>
pub fn ViewGroup::next_focus_right_id(self : ViewGroup) -> Int32 {
  self.as_view().next_focus_right_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_RIGHT`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusRightId(int)>
pub fn ViewGroup::set_next_focus_right_id(
  self : ViewGroup,
  next_focus_right_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_right_id(next_focus_right_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_UP`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusUpId()>
pub fn ViewGroup::next_focus_up_id(self : ViewGroup) -> Int32 {
  self.as_view().next_focus_up_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_UP`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusUpId(int)>
pub fn ViewGroup::set_next_focus_up_id(
  self : ViewGroup,
  next_focus_up_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_up_id(next_focus_up_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_DOWN`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusDownId()>
pub fn ViewGroup::next_focus_down_id(self : ViewGroup) -> Int32 {
  self.as_view().next_focus_down_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_DOWN`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusDownId(int)>
pub fn ViewGroup::set_next_focus_down_id(
  self : ViewGroup,
  next_focus_down_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_down_id(next_focus_down_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_FORWARD`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusForwardId()>
pub fn ViewGroup::next_focus_forward_id(self : ViewGroup) -> Int32 {
  self.as_view().next_focus_forward_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_FORWARD`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusForwardId(int)>
pub fn ViewGroup::set_next_focus_forward_id(
  self : ViewGroup,
  next_focus_forward_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_forward_id(next_focus_forward_id)
}

///|
/// Gets the id of the root of the next keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextClusterForwardId()>
pub fn ViewGroup::next_cluster_forward_id(self : ViewGroup) -> Int32 {
  self.as_view().next_cluster_forward_id()
}

///|
/// Sets the id of the view to use as the root of the next keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextClusterForwardId(int)>
pub fn ViewGroup::set_next_cluster_forward_id(
  self : ViewGroup,
  next_cluster_forward_id : Int32,
) -> Unit {
  self.as_view().set_next_cluster_forward_id(next_cluster_forward_id)
}

///|
/// Returns the visibility of this view and all of its ancestors
/// Docs: <https://developer.android.com/reference/android/view/View#isShown()>
pub fn ViewGroup::is_shown(self : ViewGroup) -> Bool {
  self.as_view().is_shown()
}

///|
/// Called by the view hierarchy when the content insets for a window have changed, to allow it to adjust its content to fit within those windows.
/// Docs: <https://developer.android.com/reference/android/view/View#fitSystemWindows(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ViewGroup::fit_system_windows(
  self : ViewGroup,
  insets : T,
) -> Bool {
  self.as_view().fit_system_windows(insets)
}

///|
/// Called when the view should apply `WindowInsets` according to its internal policy.
/// Docs: <https://developer.android.com/reference/android/view/View#onApplyWindowInsets(android.view.WindowInsets)>
pub fn[T : IsWindowInsets] ViewGroup::on_apply_window_insets(
  self : ViewGroup,
  insets : T,
) -> WindowInsets? {
  self.as_view().on_apply_window_insets(insets)
}

///|
/// Set an `OnApplyWindowInsetsListener` to take over the policy for applying window insets to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnApplyWindowInsetsListener(android.view.View.OnApplyWindowInsetsListener)>
pub fn[T : IsView_OnApplyWindowInsetsListener] ViewGroup::set_on_apply_window_insets_listener(
  self : ViewGroup,
  listener : T,
) -> Unit {
  self.as_view().set_on_apply_window_insets_listener(listener)
}

///|
/// Sets a list of areas within this view's post-layout coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: (Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setSystemGestureExclusionRects(java.util.List)>
pub fn[T : @JavaUtil.IsList] ViewGroup::set_system_gesture_exclusion_rects(
  self : ViewGroup,
  rects : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_system_gesture_exclusion_rects(rects)
}

///|
/// Retrieve the list of areas within this view's post-layout coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: ()Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getSystemGestureExclusionRects()>
pub fn ViewGroup::system_gesture_exclusion_rects(
  self : ViewGroup,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  self.as_view().system_gesture_exclusion_rects()
}

///|
/// Set a preference to keep the bounds of this view clear from floating windows above this view's window.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPreferKeepClear(boolean)>
pub fn ViewGroup::set_prefer_keep_clear(
  self : ViewGroup,
  prefer_keep_clear : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_prefer_keep_clear(prefer_keep_clear)
}

///|
/// Retrieve the preference for this view to be kept clear.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isPreferKeepClear()>
pub fn ViewGroup::is_prefer_keep_clear(
  self : ViewGroup,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_prefer_keep_clear()
}

///|
/// Set a preference to keep the provided rects clear from floating windows above this view's window.
/// signature: (Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPreferKeepClearRects(java.util.List)>
pub fn[T : @JavaUtil.IsList] ViewGroup::set_prefer_keep_clear_rects(
  self : ViewGroup,
  rects : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_prefer_keep_clear_rects(rects)
}

///|
/// signature: ()Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPreferKeepClearRects()>
pub fn ViewGroup::prefer_keep_clear_rects(
  self : ViewGroup,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  self.as_view().prefer_keep_clear_rects()
}

///|
/// Set the amount of offset applied to this view's stylus handwriting bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingBoundsOffsets(float,%20float,%20float,%20float)>
pub fn ViewGroup::set_handwriting_bounds_offsets(
  self : ViewGroup,
  offset_left : Float,
  offset_top : Float,
  offset_right : Float,
  offset_bottom : Float,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .set_handwriting_bounds_offsets(
    offset_left, offset_top, offset_right, offset_bottom,
  )
}

///|
/// Return the amount of offset applied to the left edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetLeft()>
pub fn ViewGroup::handwriting_bounds_offset_left(
  self : ViewGroup,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_left()
}

///|
/// Return the amount of offset applied to the top edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetTop()>
pub fn ViewGroup::handwriting_bounds_offset_top(
  self : ViewGroup,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_top()
}

///|
/// Return the amount of offset applied to the right edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetRight()>
pub fn ViewGroup::handwriting_bounds_offset_right(
  self : ViewGroup,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_right()
}

///|
/// Return the amount of offset applied to the bottom edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetBottom()>
pub fn ViewGroup::handwriting_bounds_offset_bottom(
  self : ViewGroup,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_bottom()
}

///|
/// Sets a callback which should be called when a stylus `MotionEvent` occurs within this view's bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingDelegatorCallback(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] ViewGroup::set_handwriting_delegator_callback(
  self : ViewGroup,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_handwriting_delegator_callback(callback)
}

///|
/// Returns the callback set by `#setHandwritingDelegatorCallback` which should be called when a stylus `MotionEvent` occurs within this view's bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingDelegatorCallback()>
pub fn ViewGroup::handwriting_delegator_callback(
  self : ViewGroup,
) -> @JavaLang.Runnable? raise @JniRuntime.JniError {
  self.as_view().handwriting_delegator_callback()
}

///|
/// Specifies that this view may act as a handwriting initiation delegator for a delegate editor view from the specified package.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowedHandwritingDelegatePackage(java.lang.String)>
pub fn ViewGroup::set_allowed_handwriting_delegate_package(
  self : ViewGroup,
  allowed_package_name : String?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allowed_handwriting_delegate_package(allowed_package_name)
}

///|
/// Returns the allowed package for delegate editor views for which this view may act as a handwriting delegator, as set by `#setAllowedHandwritingDelegatePackage`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAllowedHandwritingDelegatePackageName()>
pub fn ViewGroup::allowed_handwriting_delegate_package_name(
  self : ViewGroup,
) -> String? raise @JniRuntime.JniError {
  self.as_view().allowed_handwriting_delegate_package_name()
}

///|
/// Sets this view to be a handwriting delegate.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setIsHandwritingDelegate(boolean)>
pub fn ViewGroup::set_is_handwriting_delegate(
  self : ViewGroup,
  is_handwriting_delegate : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_is_handwriting_delegate(is_handwriting_delegate)
}

///|
/// Returns whether this view has been set as a handwriting delegate by #setIsHandwritingDelegate}.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isHandwritingDelegate()>
pub fn ViewGroup::is_handwriting_delegate(
  self : ViewGroup,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_handwriting_delegate()
}

///|
/// Specifies that a view from the specified package may act as a handwriting delegator for this delegate editor view.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowedHandwritingDelegatorPackage(java.lang.String)>
pub fn ViewGroup::set_allowed_handwriting_delegator_package(
  self : ViewGroup,
  allowed_package_name : String?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allowed_handwriting_delegator_package(allowed_package_name)
}

///|
/// Returns the allowed package for views which may act as a handwriting delegator for this delegate editor view, as set by `#setAllowedHandwritingDelegatorPackage`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAllowedHandwritingDelegatorPackageName()>
pub fn ViewGroup::allowed_handwriting_delegator_package_name(
  self : ViewGroup,
) -> String? raise @JniRuntime.JniError {
  self.as_view().allowed_handwriting_delegator_package_name()
}

///|
/// Sets flags configuring the handwriting delegation behavior for this delegate editor view.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingDelegateFlags(int)>
pub fn ViewGroup::set_handwriting_delegate_flags(
  self : ViewGroup,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_handwriting_delegate_flags(flags)
}

///|
/// Returns flags configuring the handwriting delegation behavior for this delegate editor view, as set by `#setHandwritingDelegateFlags`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingDelegateFlags()>
pub fn ViewGroup::handwriting_delegate_flags(
  self : ViewGroup,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().handwriting_delegate_flags()
}

///|
/// Gets the coordinates of this view in the coordinate space of the `Surface` that contains the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationInSurface(int[])>
pub fn ViewGroup::get_location_in_surface(
  self : ViewGroup,
  location : @JniRuntime.JIntArray,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().get_location_in_surface(location)
}

///|
/// Provide original WindowInsets that are dispatched to the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getRootWindowInsets()>
pub fn ViewGroup::root_window_insets(self : ViewGroup) -> WindowInsets? {
  self.as_view().root_window_insets()
}

///|
/// Retrieves the single `WindowInsetsController` of the window this view is attached to.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowInsetsController()>
pub fn ViewGroup::window_insets_controller(
  self : ViewGroup,
) -> WindowInsetsController? raise @JniRuntime.JniError {
  self.as_view().window_insets_controller()
}

///|
/// Walk up the View hierarchy to find the nearest `OnBackInvokedDispatcher`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#findOnBackInvokedDispatcher()>
pub fn ViewGroup::find_on_back_invoked_dispatcher(
  self : ViewGroup,
) -> @AndroidWindow.OnBackInvokedDispatcher? raise @JniRuntime.JniError {
  self.as_view().find_on_back_invoked_dispatcher()
}

///|
/// Compute insets that should be consumed by this view and the ones that should propagate to those under it.
/// Docs: <https://developer.android.com/reference/android/view/View#computeSystemWindowInsets(android.view.WindowInsets,%20android.graphics.Rect)>
pub fn[T0 : IsWindowInsets, T1 : @AndroidGraphics.IsRect] ViewGroup::compute_system_window_insets(
  self : ViewGroup,
  in_ : T0,
  out_local_insets : T1,
) -> WindowInsets? {
  self.as_view().compute_system_window_insets(in_, out_local_insets)
}

///|
/// Sets whether or not this view should account for system screen decorations such as the status bar and inset its content; that is, controlling whether the default implementation of `#fitSystemWindows(Rect)`
/// Docs: <https://developer.android.com/reference/android/view/View#setFitsSystemWindows(boolean)>
pub fn ViewGroup::set_fits_system_windows(
  self : ViewGroup,
  fit_system_windows : Bool,
) -> Unit {
  self.as_view().set_fits_system_windows(fit_system_windows)
}

///|
/// Check for state of `#setFitsSystemWindows(boolean)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getFitsSystemWindows()>
pub fn ViewGroup::fits_system_windows(self : ViewGroup) -> Bool {
  self.as_view().fits_system_windows()
}

///|
/// Ask that a new dispatch of `#fitSystemWindows(Rect)` be performed.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFitSystemWindows()>
pub fn ViewGroup::request_fit_system_windows(self : ViewGroup) -> Unit {
  self.as_view().request_fit_system_windows()
}

///|
/// Ask that a new dispatch of `#onApplyWindowInsets(WindowInsets)` be performed.
/// Docs: <https://developer.android.com/reference/android/view/View#requestApplyInsets()>
pub fn ViewGroup::request_apply_insets(self : ViewGroup) -> Unit {
  self.as_view().request_apply_insets()
}

///|
/// Returns the visibility status for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getVisibility()>
pub fn ViewGroup::visibility(self : ViewGroup) -> Int32 {
  self.as_view().visibility()
}

///|
/// Set the visibility state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setVisibility(int)>
pub fn ViewGroup::set_visibility(self : ViewGroup, visibility : Int32) -> Unit {
  self.as_view().set_visibility(visibility)
}

///|
/// Returns the enabled status for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isEnabled()>
pub fn ViewGroup::is_enabled(self : ViewGroup) -> Bool {
  self.as_view().is_enabled()
}

///|
/// Set the enabled state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setEnabled(boolean)>
pub fn ViewGroup::set_enabled(self : ViewGroup, enabled : Bool) -> Unit {
  self.as_view().set_enabled(enabled)
}

///|
/// Set whether this view can receive the focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusable(boolean)>
pub fn ViewGroup::set_focusable(self : ViewGroup, focusable : Bool) -> Unit {
  self.as_view().set_focusable(focusable)
}

///|
/// Sets whether this view can receive focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusable(int)>
pub fn ViewGroup::set_focusable_int(
  self : ViewGroup,
  focusable : Int32,
) -> Unit {
  self.as_view().set_focusable_int(focusable)
}

///|
/// Set whether this view can receive focus while in touch mode.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusableInTouchMode(boolean)>
pub fn ViewGroup::set_focusable_in_touch_mode(
  self : ViewGroup,
  focusable_in_touch_mode : Bool,
) -> Unit {
  self.as_view().set_focusable_in_touch_mode(focusable_in_touch_mode)
}

///|
/// Sets the hints that help an `android.service.autofill.AutofillService` determine how to autofill the view with the user's data.
/// Docs: <https://developer.android.com/reference/android/view/View#setAutofillHints(java.lang.String[])>
pub fn ViewGroup::set_autofill_hints(
  self : ViewGroup,
  autofill_hints : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  self.as_view().set_autofill_hints(autofill_hints)
}

///|
/// Set whether this view should have sound effects enabled for events such as clicking and touching.
/// Docs: <https://developer.android.com/reference/android/view/View#setSoundEffectsEnabled(boolean)>
pub fn ViewGroup::set_sound_effects_enabled(
  self : ViewGroup,
  sound_effects_enabled : Bool,
) -> Unit {
  self.as_view().set_sound_effects_enabled(sound_effects_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isSoundEffectsEnabled()>
pub fn ViewGroup::is_sound_effects_enabled(self : ViewGroup) -> Bool {
  self.as_view().is_sound_effects_enabled()
}

///|
/// Set whether this view should have haptic feedback for events such as long presses.
/// Docs: <https://developer.android.com/reference/android/view/View#setHapticFeedbackEnabled(boolean)>
pub fn ViewGroup::set_haptic_feedback_enabled(
  self : ViewGroup,
  haptic_feedback_enabled : Bool,
) -> Unit {
  self.as_view().set_haptic_feedback_enabled(haptic_feedback_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isHapticFeedbackEnabled()>
pub fn ViewGroup::is_haptic_feedback_enabled(self : ViewGroup) -> Bool {
  self.as_view().is_haptic_feedback_enabled()
}

///|
/// Set the layout direction for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayoutDirection(int)>
pub fn ViewGroup::set_layout_direction(
  self : ViewGroup,
  layout_direction : Int32,
) -> Unit {
  self.as_view().set_layout_direction(layout_direction)
}

///|
/// Returns the resolved layout direction for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayoutDirection()>
pub fn ViewGroup::layout_direction(self : ViewGroup) -> Int32 {
  self.as_view().layout_direction()
}

///|
/// Set whether this view is currently tracking transient state that the framework should attempt to preserve when possible.
/// Docs: <https://developer.android.com/reference/android/view/View#setHasTransientState(boolean)>
pub fn ViewGroup::set_has_transient_state(
  self : ViewGroup,
  has_transient_state : Bool,
) -> Unit {
  self.as_view().set_has_transient_state(has_transient_state)
}

///|
/// Returns true if this view is currently attached to a window.
/// Docs: <https://developer.android.com/reference/android/view/View#isAttachedToWindow()>
pub fn ViewGroup::is_attached_to_window(self : ViewGroup) -> Bool {
  self.as_view().is_attached_to_window()
}

///|
/// Returns true if this view has been through at least one layout since it was last attached to or detached from a window.
/// Docs: <https://developer.android.com/reference/android/view/View#isLaidOut()>
pub fn ViewGroup::is_laid_out(self : ViewGroup) -> Bool {
  self.as_view().is_laid_out()
}

///|
/// If this view doesn't do any drawing on its own, set this flag to allow further optimizations.
/// Docs: <https://developer.android.com/reference/android/view/View#setWillNotDraw(boolean)>
pub fn ViewGroup::set_will_not_draw(
  self : ViewGroup,
  will_not_draw : Bool,
) -> Unit {
  self.as_view().set_will_not_draw(will_not_draw)
}

///|
/// Returns whether or not this View draws on its own.
/// Docs: <https://developer.android.com/reference/android/view/View#willNotDraw()>
pub fn ViewGroup::will_not_draw(self : ViewGroup) -> Bool {
  self.as_view().will_not_draw()
}

///|
/// When a View's drawing cache is enabled, drawing is redirected to an offscreen bitmap.
/// Docs: <https://developer.android.com/reference/android/view/View#setWillNotCacheDrawing(boolean)>
pub fn ViewGroup::set_will_not_cache_drawing(
  self : ViewGroup,
  will_not_cache_drawing : Bool,
) -> Unit {
  self.as_view().set_will_not_cache_drawing(will_not_cache_drawing)
}

///|
/// Returns whether or not this View can cache its drawing or not.
/// Docs: <https://developer.android.com/reference/android/view/View#willNotCacheDrawing()>
pub fn ViewGroup::will_not_cache_drawing(self : ViewGroup) -> Bool {
  self.as_view().will_not_cache_drawing()
}

///|
/// Indicates whether this view reacts to click events or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isClickable()>
pub fn ViewGroup::is_clickable(self : ViewGroup) -> Bool {
  self.as_view().is_clickable()
}

///|
/// Enables or disables click events for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setClickable(boolean)>
pub fn ViewGroup::set_clickable(self : ViewGroup, clickable : Bool) -> Unit {
  self.as_view().set_clickable(clickable)
}

///|
/// Enables or disables click events for this view when disabled.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowClickWhenDisabled(boolean)>
pub fn ViewGroup::set_allow_click_when_disabled(
  self : ViewGroup,
  clickable_when_disabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allow_click_when_disabled(clickable_when_disabled)
}

///|
/// Indicates whether this view reacts to long click events or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isLongClickable()>
pub fn ViewGroup::is_long_clickable(self : ViewGroup) -> Bool {
  self.as_view().is_long_clickable()
}

///|
/// Enables or disables long click events for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLongClickable(boolean)>
pub fn ViewGroup::set_long_clickable(
  self : ViewGroup,
  long_clickable : Bool,
) -> Unit {
  self.as_view().set_long_clickable(long_clickable)
}

///|
/// Indicates whether this view reacts to context clicks or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isContextClickable()>
pub fn ViewGroup::is_context_clickable(self : ViewGroup) -> Bool {
  self.as_view().is_context_clickable()
}

///|
/// Enables or disables context clicking for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setContextClickable(boolean)>
pub fn ViewGroup::set_context_clickable(
  self : ViewGroup,
  context_clickable : Bool,
) -> Unit {
  self.as_view().set_context_clickable(context_clickable)
}

///|
/// Sets the pressed state for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setPressed(boolean)>
pub fn ViewGroup::set_pressed(self : ViewGroup, pressed : Bool) -> Unit {
  self.as_view().set_pressed(pressed)
}

///|
/// Indicates whether the view is currently in pressed state.
/// Docs: <https://developer.android.com/reference/android/view/View#isPressed()>
pub fn ViewGroup::is_pressed(self : ViewGroup) -> Bool {
  self.as_view().is_pressed()
}

///|
/// Indicates whether this view will save its state (that is, whether its `#onSaveInstanceState` method will be called).
/// Docs: <https://developer.android.com/reference/android/view/View#isSaveEnabled()>
pub fn ViewGroup::is_save_enabled(self : ViewGroup) -> Bool {
  self.as_view().is_save_enabled()
}

///|
/// Controls whether the saving of this view's state is enabled (that is, whether its `#onSaveInstanceState` method will be called).
/// Docs: <https://developer.android.com/reference/android/view/View#setSaveEnabled(boolean)>
pub fn ViewGroup::set_save_enabled(self : ViewGroup, enabled : Bool) -> Unit {
  self.as_view().set_save_enabled(enabled)
}

///|
/// Gets whether the framework should discard touches when the view's window is obscured by another visible window at the touched location.
/// Docs: <https://developer.android.com/reference/android/view/View#getFilterTouchesWhenObscured()>
pub fn ViewGroup::filter_touches_when_obscured(self : ViewGroup) -> Bool {
  self.as_view().filter_touches_when_obscured()
}

///|
/// Sets whether the framework should discard touches when the view's window is obscured by another visible window at the touched location.
/// Docs: <https://developer.android.com/reference/android/view/View#setFilterTouchesWhenObscured(boolean)>
pub fn ViewGroup::set_filter_touches_when_obscured(
  self : ViewGroup,
  enabled : Bool,
) -> Unit {
  self.as_view().set_filter_touches_when_obscured(enabled)
}

///|
/// Indicates whether the entire hierarchy under this view will save its state when a state saving traversal occurs from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#isSaveFromParentEnabled()>
pub fn ViewGroup::is_save_from_parent_enabled(self : ViewGroup) -> Bool {
  self.as_view().is_save_from_parent_enabled()
}

///|
/// Controls whether the entire hierarchy under this view will save its state when a state saving traversal occurs from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setSaveFromParentEnabled(boolean)>
pub fn ViewGroup::set_save_from_parent_enabled(
  self : ViewGroup,
  enabled : Bool,
) -> Unit {
  self.as_view().set_save_from_parent_enabled(enabled)
}

///|
/// Returns whether this View is currently able to take focus.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusable()>
pub fn ViewGroup::is_focusable(self : ViewGroup) -> Bool {
  self.as_view().is_focusable()
}

///|
/// Returns the focusable setting for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusable()>
pub fn ViewGroup::focusable(self : ViewGroup) -> Int32 {
  self.as_view().focusable()
}

///|
/// When a view is focusable, it may not want to take focus when in touch mode.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusableInTouchMode()>
pub fn ViewGroup::is_focusable_in_touch_mode(self : ViewGroup) -> Bool {
  self.as_view().is_focusable_in_touch_mode()
}

///|
/// Returns whether the view should be treated as a focusable unit by screen reader accessibility tools.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isScreenReaderFocusable()>
pub fn ViewGroup::is_screen_reader_focusable(
  self : ViewGroup,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_screen_reader_focusable()
}

///|
/// Sets whether this View should be a focusable element for screen readers and include non-focusable Views from its subtree when providing feedback.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScreenReaderFocusable(boolean)>
pub fn ViewGroup::set_screen_reader_focusable(
  self : ViewGroup,
  screen_reader_focusable : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_screen_reader_focusable(screen_reader_focusable)
}

///|
/// Gets whether this view is a heading for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityHeading()>
pub fn ViewGroup::is_accessibility_heading(
  self : ViewGroup,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_accessibility_heading()
}

///|
/// Set if view is a heading for a section of content for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityHeading(boolean)>
pub fn ViewGroup::set_accessibility_heading(
  self : ViewGroup,
  is_heading : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_heading(is_heading)
}

///|
/// Find the nearest view in the specified direction that can take focus.
/// Docs: <https://developer.android.com/reference/android/view/View#focusSearch(int)>
pub fn ViewGroup::focus_search(self : ViewGroup, direction : Int32) -> View? {
  self.as_view().focus_search(direction)
}

///|
/// Returns whether this View is a root of a keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#isKeyboardNavigationCluster()>
pub fn ViewGroup::is_keyboard_navigation_cluster(self : ViewGroup) -> Bool {
  self.as_view().is_keyboard_navigation_cluster()
}

///|
/// Set whether this view is a root of a keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#setKeyboardNavigationCluster(boolean)>
pub fn ViewGroup::set_keyboard_navigation_cluster(
  self : ViewGroup,
  is_cluster : Bool,
) -> Unit {
  self.as_view().set_keyboard_navigation_cluster(is_cluster)
}

///|
/// Returns whether this View should receive focus when the focus is restored for the view hierarchy containing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusedByDefault()>
pub fn ViewGroup::is_focused_by_default(self : ViewGroup) -> Bool {
  self.as_view().is_focused_by_default()
}

///|
/// Sets whether this View should receive focus when the focus is restored for the view hierarchy containing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusedByDefault(boolean)>
pub fn ViewGroup::set_focused_by_default(
  self : ViewGroup,
  is_focused_by_default : Bool,
) -> Unit {
  self.as_view().set_focused_by_default(is_focused_by_default)
}

///|
/// Find the nearest keyboard navigation cluster in the specified direction.
/// Docs: <https://developer.android.com/reference/android/view/View#keyboardNavigationClusterSearch(android.view.View,%20int)>
pub fn[T : IsView] ViewGroup::keyboard_navigation_cluster_search(
  self : ViewGroup,
  current_cluster : T,
  direction : Int32,
) -> View? {
  self.as_view().keyboard_navigation_cluster_search(current_cluster, direction)
}

///|
/// Sets whether this View should use a default focus highlight when it gets focused but doesn't have `android.R.attr#state_focused` defined in its background.
/// Docs: <https://developer.android.com/reference/android/view/View#setDefaultFocusHighlightEnabled(boolean)>
pub fn ViewGroup::set_default_focus_highlight_enabled(
  self : ViewGroup,
  default_focus_highlight_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_default_focus_highlight_enabled(default_focus_highlight_enabled)
}

///|
/// Returns whether this View should use a default focus highlight when it gets focused but doesn't have `android.R.attr#state_focused` defined in its background.
/// Docs: <https://developer.android.com/reference/android/view/View#getDefaultFocusHighlightEnabled()>
pub fn ViewGroup::default_focus_highlight_enabled(self : ViewGroup) -> Bool {
  self.as_view().default_focus_highlight_enabled()
}

///|
/// Find and return all focusable views that are descendants of this view, possibly including this view if it is focusable itself.
/// signature: (I)Ljava/util/ArrayList<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusables(int)>
pub fn ViewGroup::get_focusables(
  self : ViewGroup,
  direction : Int32,
) -> @JavaUtil.ArrayList[View]? {
  self.as_view().get_focusables(direction)
}

///|
/// Add any focusable views that are descendants of this view (possibly including this view if it is focusable itself) to views.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;I)V
/// Docs: <https://developer.android.com/reference/android/view/View#addFocusables(java.util.ArrayList,%20int)>
pub fn[T : @JavaUtil.IsArrayList] ViewGroup::add_focusables(
  self : ViewGroup,
  views : T,
  direction : Int32,
) -> Unit {
  self.as_view().add_focusables(views, direction)
}

///|
/// Find and return all touchable views that are descendants of this view, possibly including this view if it is touchable itself.
/// signature: ()Ljava/util/ArrayList<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/android/view/View#getTouchables()>
pub fn ViewGroup::touchables(self : ViewGroup) -> @JavaUtil.ArrayList[View]? {
  self.as_view().touchables()
}

///|
/// Returns whether this View is accessibility focused.
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityFocused()>
pub fn ViewGroup::is_accessibility_focused(self : ViewGroup) -> Bool {
  self.as_view().is_accessibility_focused()
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus()>
pub fn ViewGroup::request_focus(self : ViewGroup) -> Bool {
  self.as_view().request_focus()
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants and give it a hint about what direction focus is heading.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus(int)>
pub fn ViewGroup::request_focus_int(
  self : ViewGroup,
  direction : Int32,
) -> Bool {
  self.as_view().request_focus_int(direction)
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocusFromTouch()>
pub fn ViewGroup::request_focus_from_touch(self : ViewGroup) -> Bool {
  self.as_view().request_focus_from_touch()
}

///|
/// Gets the mode for determining whether this View is important for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForAccessibility()>
pub fn ViewGroup::important_for_accessibility(self : ViewGroup) -> Int32 {
  self.as_view().important_for_accessibility()
}

///|
/// Sets the live region mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityLiveRegion(int)>
pub fn ViewGroup::set_accessibility_live_region(
  self : ViewGroup,
  mode : Int32,
) -> Unit {
  self.as_view().set_accessibility_live_region(mode)
}

///|
/// Gets the live region mode for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityLiveRegion()>
pub fn ViewGroup::accessibility_live_region(self : ViewGroup) -> Int32 {
  self.as_view().accessibility_live_region()
}

///|
/// Sets how to determine whether this view is important for accessibility which is if it fires accessibility events and if it is reported to accessibility services that query the screen.
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForAccessibility(int)>
pub fn ViewGroup::set_important_for_accessibility(
  self : ViewGroup,
  mode : Int32,
) -> Unit {
  self.as_view().set_important_for_accessibility(mode)
}

///|
/// Computes whether this view should be exposed for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForAccessibility()>
pub fn ViewGroup::is_important_for_accessibility(self : ViewGroup) -> Bool {
  self.as_view().is_important_for_accessibility()
}

///|
/// Gets the parent for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getParentForAccessibility()>
pub fn ViewGroup::parent_for_accessibility(self : ViewGroup) -> ViewParent? {
  self.as_view().parent_for_accessibility()
}

///|
/// Whether this view should restrict accessibility service access only to services that have the `android.accessibilityservice.AccessibilityServiceInfo#isAccessibilityTool` property set
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityDataSensitive()>
pub fn ViewGroup::is_accessibility_data_sensitive(
  self : ViewGroup,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_accessibility_data_sensitive()
}

///|
/// Specifies whether this view should only allow interactions from `android.accessibilityservice.AccessibilityService`s with the `android.accessibilityservice.AccessibilityServiceInfo#isAccessibilityTool`
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityDataSensitive(int)>
pub fn ViewGroup::set_accessibility_data_sensitive(
  self : ViewGroup,
  accessibility_data_sensitive : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_data_sensitive(accessibility_data_sensitive)
}

///|
/// Changes the visibility of this View without triggering any other changes.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionVisibility(int)>
pub fn ViewGroup::set_transition_visibility(
  self : ViewGroup,
  visibility : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_transition_visibility(visibility)
}

///|
/// Report an accessibility action to this view's parents for delegated processing.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPrePerformAccessibilityAction(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ViewGroup::dispatch_nested_pre_perform_accessibility_action(
  self : ViewGroup,
  action : Int32,
  arguments : T?,
) -> Bool {
  self
  .as_view()
  .dispatch_nested_pre_perform_accessibility_action(action, arguments)
}

///|
/// Performs the specified accessibility action on the view.
/// Docs: <https://developer.android.com/reference/android/view/View#performAccessibilityAction(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ViewGroup::perform_accessibility_action(
  self : ViewGroup,
  action : Int32,
  arguments : T?,
) -> Bool {
  self.as_view().perform_accessibility_action(action, arguments)
}

///|
/// Tells whether the `View` is in the state between `#onStartTemporaryDetach()` and `#onFinishTemporaryDetach()`.
/// Docs: <https://developer.android.com/reference/android/view/View#isTemporarilyDetached()>
pub fn ViewGroup::is_temporarily_detached(self : ViewGroup) -> Bool {
  self.as_view().is_temporarily_detached()
}

///|
/// This is called when a container is going to temporarily detach a child, with `ViewGroup#detachViewFromParent(View) ViewGroup.detachViewFromParent`.
/// Docs: <https://developer.android.com/reference/android/view/View#onStartTemporaryDetach()>
pub fn ViewGroup::on_start_temporary_detach(self : ViewGroup) -> Unit {
  self.as_view().on_start_temporary_detach()
}

///|
/// Called after `#onStartTemporaryDetach` when the container is done changing the view.
/// Docs: <https://developer.android.com/reference/android/view/View#onFinishTemporaryDetach()>
pub fn ViewGroup::on_finish_temporary_detach(self : ViewGroup) -> Unit {
  self.as_view().on_finish_temporary_detach()
}

///|
/// Return the global `KeyEvent.DispatcherState KeyEvent.DispatcherState` for this view's window.
/// Docs: <https://developer.android.com/reference/android/view/View#getKeyDispatcherState()>
pub fn ViewGroup::key_dispatcher_state(
  self : ViewGroup,
) -> KeyEvent_DispatcherState? {
  self.as_view().key_dispatcher_state()
}

///|
/// Filter the touch event to apply security policies.
/// Docs: <https://developer.android.com/reference/android/view/View#onFilterTouchEventForSecurity(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] ViewGroup::on_filter_touch_event_for_security(
  self : ViewGroup,
  event : T,
) -> Bool {
  self.as_view().on_filter_touch_event_for_security(event)
}

///|
/// Dispatch a generic motion event.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] ViewGroup::dispatch_generic_motion_event(
  self : ViewGroup,
  event : T,
) -> Bool {
  self.as_view().dispatch_generic_motion_event(event)
}

///|
/// Called when the window containing this view gains or loses focus.
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowFocusChanged(boolean)>
pub fn ViewGroup::on_window_focus_changed(
  self : ViewGroup,
  has_window_focus : Bool,
) -> Unit {
  self.as_view().on_window_focus_changed(has_window_focus)
}

///|
/// Returns true if this view is in a window that currently has window focus.
/// Docs: <https://developer.android.com/reference/android/view/View#hasWindowFocus()>
pub fn ViewGroup::has_window_focus(self : ViewGroup) -> Bool {
  self.as_view().has_window_focus()
}

///|
/// Called when the visibility of the view or an ancestor of the view has changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onVisibilityChanged(android.view.View,%20int)>
pub fn[T : IsView] ViewGroup::on_visibility_changed(
  self : ViewGroup,
  changed_view : T,
  visibility : Int32,
) -> Unit {
  self.as_view().on_visibility_changed(changed_view, visibility)
}

///|
/// Gives this view a hint about whether is displayed or not.
/// Docs: <https://developer.android.com/reference/android/view/View#onDisplayHint(int)>
pub fn ViewGroup::on_display_hint(self : ViewGroup, hint : Int32) -> Unit {
  self.as_view().on_display_hint(hint)
}

///|
/// Called when the window containing has change its visibility (between `#GONE`, `#INVISIBLE`, and `#VISIBLE`).
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowVisibilityChanged(int)>
pub fn ViewGroup::on_window_visibility_changed(
  self : ViewGroup,
  visibility : Int32,
) -> Unit {
  self.as_view().on_window_visibility_changed(visibility)
}

///|
/// Called when the user-visibility of this View is potentially affected by a change to this view itself, an ancestor view or the window this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#onVisibilityAggregated(boolean)>
pub fn ViewGroup::on_visibility_aggregated(
  self : ViewGroup,
  is_visible : Bool,
) -> Unit {
  self.as_view().on_visibility_aggregated(is_visible)
}

///|
/// Returns the current visibility of the window this view is attached to (either `#GONE`, `#INVISIBLE`, or `#VISIBLE`).
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowVisibility()>
pub fn ViewGroup::window_visibility(self : ViewGroup) -> Int32 {
  self.as_view().window_visibility()
}

///|
/// Retrieve the overall visible display size in which the window this view is attached to has been positioned in.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowVisibleDisplayFrame(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ViewGroup::get_window_visible_display_frame(
  self : ViewGroup,
  out_rect : T,
) -> Unit {
  self.as_view().get_window_visible_display_frame(out_rect)
}

///|
/// Called when the current configuration of the resources being used by the application have changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] ViewGroup::on_configuration_changed(
  self : ViewGroup,
  new_config : T,
) -> Unit {
  self.as_view().on_configuration_changed(new_config)
}

///|
/// Returns the touch mode state associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isInTouchMode()>
pub fn ViewGroup::is_in_touch_mode(self : ViewGroup) -> Bool {
  self.as_view().is_in_touch_mode()
}

///|
/// Returns the context the view is running in, through which it can access the current theme, resources, etc.
/// Docs: <https://developer.android.com/reference/android/view/View#getContext()>
pub fn ViewGroup::context(self : ViewGroup) -> @AndroidContent.Context {
  self.as_view().context()
}

///|
/// Handle a key event before it is processed by any input method associated with the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyPreIme(int,%20android.view.KeyEvent)>
pub fn[T : IsKeyEvent] ViewGroup::on_key_pre_ime(
  self : ViewGroup,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_pre_ime(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyDown(int, KeyEvent)` KeyEvent.Callback.onKeyDown()}: perform press of the view when `KeyEvent#KEYCODE_DPAD_CENTER` or `KeyEvent#KEYCODE_ENTER` is
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyDown(int,%20android.view.KeyEvent)>
pub fn[T : IsKeyEvent] ViewGroup::on_key_down(
  self : ViewGroup,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_down(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyLongPress(int, KeyEvent)` KeyEvent.Callback.onKeyLongPress()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyLongPress(int,%20android.view.KeyEvent)>
pub fn[T : IsKeyEvent] ViewGroup::on_key_long_press(
  self : ViewGroup,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_long_press(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyUp(int, KeyEvent)` KeyEvent.Callback.onKeyUp()}: perform clicking of the view when `KeyEvent#KEYCODE_DPAD_CENTER`, `KeyEvent#KEYCODE_ENTER` or
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyUp(int,%20android.view.KeyEvent)>
pub fn[T : IsKeyEvent] ViewGroup::on_key_up(
  self : ViewGroup,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_up(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyMultiple(int, int, KeyEvent)` KeyEvent.Callback.onKeyMultiple()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyMultiple(int,%20int,%20android.view.KeyEvent)>
pub fn[T : IsKeyEvent] ViewGroup::on_key_multiple(
  self : ViewGroup,
  key_code : Int32,
  repeat_count : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_multiple(key_code, repeat_count, event)
}

///|
/// Called on the focused view when a key shortcut event is not handled.
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyShortcut(int,%20android.view.KeyEvent)>
pub fn[T : IsKeyEvent] ViewGroup::on_key_shortcut(
  self : ViewGroup,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_shortcut(key_code, event)
}

///|
/// Check whether the called view is a text editor, in which case it would make sense to automatically display a soft input window for it.
/// Docs: <https://developer.android.com/reference/android/view/View#onCheckIsTextEditor()>
pub fn ViewGroup::on_check_is_text_editor(self : ViewGroup) -> Bool {
  self.as_view().on_check_is_text_editor()
}

///|
/// Create a new InputConnection for an InputMethod to interact with the view.
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateInputConnection(android.view.inputmethod.EditorInfo)>
pub fn ViewGroup::on_create_input_connection(
  self : ViewGroup,
  out_attrs : @JniRuntime.JObject,
) -> @JniRuntime.JObject? {
  self.as_view().on_create_input_connection(out_attrs)
}

///|
/// Called by the `android.view.inputmethod.InputMethodManager` when a view who is not the current input connection target is trying to make a call on the manager.
/// Docs: <https://developer.android.com/reference/android/view/View#checkInputConnectionProxy(android.view.View)>
pub fn[T : IsView] ViewGroup::check_input_connection_proxy(
  self : ViewGroup,
  view : T,
) -> Bool {
  self.as_view().check_input_connection_proxy(view)
}

///|
/// Show the context menu for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#createContextMenu(android.view.ContextMenu)>
pub fn[T : IsContextMenu] ViewGroup::create_context_menu(
  self : ViewGroup,
  menu : T,
) -> Unit {
  self.as_view().create_context_menu(menu)
}

///|
/// Views should implement this if they have extra information to associate with the context menu.
/// Docs: <https://developer.android.com/reference/android/view/View#getContextMenuInfo()>
pub fn ViewGroup::context_menu_info(
  self : ViewGroup,
) -> ContextMenu_ContextMenuInfo? {
  self.as_view().context_menu_info()
}

///|
/// Views should implement this if the view itself is going to add items to the context menu.
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateContextMenu(android.view.ContextMenu)>
pub fn[T : IsContextMenu] ViewGroup::on_create_context_menu(
  self : ViewGroup,
  menu : T,
) -> Unit {
  self.as_view().on_create_context_menu(menu)
}

///|
/// Implement this method to handle trackball motion events.
/// Docs: <https://developer.android.com/reference/android/view/View#onTrackballEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] ViewGroup::on_trackball_event(
  self : ViewGroup,
  event : T,
) -> Bool {
  self.as_view().on_trackball_event(event)
}

///|
/// Implement this method to handle generic motion events.
/// Docs: <https://developer.android.com/reference/android/view/View#onGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] ViewGroup::on_generic_motion_event(
  self : ViewGroup,
  event : T,
) -> Bool {
  self.as_view().on_generic_motion_event(event)
}

///|
/// Implement this method to handle hover events.
/// Docs: <https://developer.android.com/reference/android/view/View#onHoverEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] ViewGroup::on_hover_event(
  self : ViewGroup,
  event : T,
) -> Bool {
  self.as_view().on_hover_event(event)
}

///|
/// Returns true if the view is currently hovered.
/// Docs: <https://developer.android.com/reference/android/view/View#isHovered()>
pub fn ViewGroup::is_hovered(self : ViewGroup) -> Bool {
  self.as_view().is_hovered()
}

///|
/// Sets whether the view is currently hovered.
/// Docs: <https://developer.android.com/reference/android/view/View#setHovered(boolean)>
pub fn ViewGroup::set_hovered(self : ViewGroup, hovered : Bool) -> Unit {
  self.as_view().set_hovered(hovered)
}

///|
/// Implement this method to handle hover state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onHoverChanged(boolean)>
pub fn ViewGroup::on_hover_changed(self : ViewGroup, hovered : Bool) -> Unit {
  self.as_view().on_hover_changed(hovered)
}

///|
/// Implement this method to handle touch screen motion events.
/// Docs: <https://developer.android.com/reference/android/view/View#onTouchEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] ViewGroup::on_touch_event(
  self : ViewGroup,
  event : T,
) -> Bool {
  self.as_view().on_touch_event(event)
}

///|
/// Cancels a pending long press.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelLongPress()>
pub fn ViewGroup::cancel_long_press(self : ViewGroup) -> Unit {
  self.as_view().cancel_long_press()
}

///|
/// Sets the TouchDelegate for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#setTouchDelegate(android.view.TouchDelegate)>
pub fn[T : IsTouchDelegate] ViewGroup::set_touch_delegate(
  self : ViewGroup,
  delegate : T,
) -> Unit {
  self.as_view().set_touch_delegate(delegate)
}

///|
/// Gets the TouchDelegate for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getTouchDelegate()>
pub fn ViewGroup::touch_delegate(self : ViewGroup) -> TouchDelegate? {
  self.as_view().touch_delegate()
}

///|
/// Request unbuffered dispatch of the given stream of MotionEvents to this View.
/// Docs: <https://developer.android.com/reference/android/view/View#requestUnbufferedDispatch(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] ViewGroup::request_unbuffered_dispatch(
  self : ViewGroup,
  event : T,
) -> Unit {
  self.as_view().request_unbuffered_dispatch(event)
}

///|
/// Request unbuffered dispatch of the given event source class to this view.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#requestUnbufferedDispatch(int)>
pub fn ViewGroup::request_unbuffered_dispatch_int(
  self : ViewGroup,
  source : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().request_unbuffered_dispatch_int(source)
}

///|
/// Change the view's z order in the tree, so it's on top of other sibling views.
/// Docs: <https://developer.android.com/reference/android/view/View#bringToFront()>
pub fn ViewGroup::bring_to_front(self : ViewGroup) -> Unit {
  self.as_view().bring_to_front()
}

///|
/// This is called in response to an internal scroll in this view (i.e., the view scrolled its own contents).
/// Docs: <https://developer.android.com/reference/android/view/View#onScrollChanged(int,%20int,%20int,%20int)>
pub fn ViewGroup::on_scroll_changed(
  self : ViewGroup,
  l : Int32,
  t : Int32,
  oldl : Int32,
  oldt : Int32,
) -> Unit {
  self.as_view().on_scroll_changed(l, t, oldl, oldt)
}

///|
/// This is called during layout when the size of this view has changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onSizeChanged(int,%20int,%20int,%20int)>
pub fn ViewGroup::on_size_changed(
  self : ViewGroup,
  w : Int32,
  h : Int32,
  oldw : Int32,
  oldh : Int32,
) -> Unit {
  self.as_view().on_size_changed(w, h, oldw, oldh)
}

///|
/// Gets the parent of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getParent()>
pub fn ViewGroup::parent(self : ViewGroup) -> ViewParent? {
  self.as_view().parent()
}

///|
/// Set the horizontal scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollX(int)>
pub fn ViewGroup::set_scroll_x(self : ViewGroup, value : Int32) -> Unit {
  self.as_view().set_scroll_x(value)
}

///|
/// Set the vertical scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollY(int)>
pub fn ViewGroup::set_scroll_y(self : ViewGroup, value : Int32) -> Unit {
  self.as_view().set_scroll_y(value)
}

///|
/// Return the scrolled left position of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollX()>
pub fn ViewGroup::scroll_x(self : ViewGroup) -> Int32 {
  self.as_view().scroll_x()
}

///|
/// Return the scrolled top position of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollY()>
pub fn ViewGroup::scroll_y(self : ViewGroup) -> Int32 {
  self.as_view().scroll_y()
}

///|
/// Return the width of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getWidth()>
pub fn ViewGroup::width(self : ViewGroup) -> Int32 {
  self.as_view().width()
}

///|
/// Return the height of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getHeight()>
pub fn ViewGroup::height(self : ViewGroup) -> Int32 {
  self.as_view().height()
}

///|
/// Return the visible drawing bounds of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ViewGroup::get_drawing_rect(
  self : ViewGroup,
  out_rect : T,
) -> Unit {
  self.as_view().get_drawing_rect(out_rect)
}

///|
/// Like `#getMeasuredWidthAndState()`, but only returns the raw width component (that is the result is masked by `#MEASURED_SIZE_MASK`).
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredWidth()>
pub fn ViewGroup::measured_width(self : ViewGroup) -> Int32 {
  self.as_view().measured_width()
}

///|
/// Return the full width measurement information for this view as computed by the most recent call to `#measure(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredWidthAndState()>
pub fn ViewGroup::measured_width_and_state(self : ViewGroup) -> Int32 {
  self.as_view().measured_width_and_state()
}

///|
/// Like `#getMeasuredHeightAndState()`, but only returns the raw height component (that is the result is masked by `#MEASURED_SIZE_MASK`).
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredHeight()>
pub fn ViewGroup::measured_height(self : ViewGroup) -> Int32 {
  self.as_view().measured_height()
}

///|
/// Return the full height measurement information for this view as computed by the most recent call to `#measure(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredHeightAndState()>
pub fn ViewGroup::measured_height_and_state(self : ViewGroup) -> Int32 {
  self.as_view().measured_height_and_state()
}

///|
/// Return only the state bits of `#getMeasuredWidthAndState()` and `#getMeasuredHeightAndState()`, combined into one integer.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredState()>
pub fn ViewGroup::measured_state(self : ViewGroup) -> Int32 {
  self.as_view().measured_state()
}

///|
/// The transform matrix of this view, which is calculated based on the current rotation, scale, and pivot properties.
/// Docs: <https://developer.android.com/reference/android/view/View#getMatrix()>
pub fn ViewGroup::matrix(self : ViewGroup) -> @AndroidGraphics.Matrix? {
  self.as_view().matrix()
}

///|
/// Gets the distance along the Z axis from the camera to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getCameraDistance()>
pub fn ViewGroup::camera_distance(self : ViewGroup) -> Float {
  self.as_view().camera_distance()
}

///|
/// Sets the distance along the Z axis (orthogonal to the X/Y plane on which views are drawn) from the camera to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setCameraDistance(float)>
pub fn ViewGroup::set_camera_distance(
  self : ViewGroup,
  distance : Float,
) -> Unit {
  self.as_view().set_camera_distance(distance)
}

///|
/// The degrees that the view is rotated around the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotation()>
pub fn ViewGroup::rotation(self : ViewGroup) -> Float {
  self.as_view().rotation()
}

///|
/// Sets the degrees that the view is rotated around the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotation(float)>
pub fn ViewGroup::set_rotation(self : ViewGroup, rotation : Float) -> Unit {
  self.as_view().set_rotation(rotation)
}

///|
/// The degrees that the view is rotated around the vertical axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotationY()>
pub fn ViewGroup::rotation_y(self : ViewGroup) -> Float {
  self.as_view().rotation_y()
}

///|
/// Sets the degrees that the view is rotated around the vertical axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotationY(float)>
pub fn ViewGroup::set_rotation_y(self : ViewGroup, rotation_y : Float) -> Unit {
  self.as_view().set_rotation_y(rotation_y)
}

///|
/// The degrees that the view is rotated around the horizontal axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotationX()>
pub fn ViewGroup::rotation_x(self : ViewGroup) -> Float {
  self.as_view().rotation_x()
}

///|
/// Sets the degrees that the view is rotated around the horizontal axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotationX(float)>
pub fn ViewGroup::set_rotation_x(self : ViewGroup, rotation_x : Float) -> Unit {
  self.as_view().set_rotation_x(rotation_x)
}

///|
/// The amount that the view is scaled in x around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#getScaleX()>
pub fn ViewGroup::scale_x(self : ViewGroup) -> Float {
  self.as_view().scale_x()
}

///|
/// Sets the amount that the view is scaled in x around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#setScaleX(float)>
pub fn ViewGroup::set_scale_x(self : ViewGroup, scale_x : Float) -> Unit {
  self.as_view().set_scale_x(scale_x)
}

///|
/// The amount that the view is scaled in y around the pivot point, as a proportion of the view's unscaled height.
/// Docs: <https://developer.android.com/reference/android/view/View#getScaleY()>
pub fn ViewGroup::scale_y(self : ViewGroup) -> Float {
  self.as_view().scale_y()
}

///|
/// Sets the amount that the view is scaled in Y around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#setScaleY(float)>
pub fn ViewGroup::set_scale_y(self : ViewGroup, scale_y : Float) -> Unit {
  self.as_view().set_scale_y(scale_y)
}

///|
/// The x location of the point around which the view is `#setRotation(float) rotated` and `#setScaleX(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#getPivotX()>
pub fn ViewGroup::pivot_x(self : ViewGroup) -> Float {
  self.as_view().pivot_x()
}

///|
/// Sets the x location of the point around which the view is `#setRotation(float) rotated` and `#setScaleX(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#setPivotX(float)>
pub fn ViewGroup::set_pivot_x(self : ViewGroup, pivot_x : Float) -> Unit {
  self.as_view().set_pivot_x(pivot_x)
}

///|
/// The y location of the point around which the view is `#setRotation(float) rotated` and `#setScaleY(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#getPivotY()>
pub fn ViewGroup::pivot_y(self : ViewGroup) -> Float {
  self.as_view().pivot_y()
}

///|
/// Sets the y location of the point around which the view is `#setRotation(float) rotated` and `#setScaleY(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#setPivotY(float)>
pub fn ViewGroup::set_pivot_y(self : ViewGroup, pivot_y : Float) -> Unit {
  self.as_view().set_pivot_y(pivot_y)
}

///|
/// Returns whether or not a pivot has been set by a call to `#setPivotX(float)` or `#setPivotY(float)`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isPivotSet()>
pub fn ViewGroup::is_pivot_set(
  self : ViewGroup,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_pivot_set()
}

///|
/// Clears any pivot previously set by a call to `#setPivotX(float)` or `#setPivotY(float)`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#resetPivot()>
pub fn ViewGroup::reset_pivot(
  self : ViewGroup,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().reset_pivot()
}

///|
/// The opacity of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getAlpha()>
pub fn ViewGroup::alpha(self : ViewGroup) -> Float {
  self.as_view().alpha()
}

///|
/// Sets the behavior for overlapping rendering for this view (see #hasOverlappingRendering()} for more details on this behavior).
/// Docs: <https://developer.android.com/reference/android/view/View#forceHasOverlappingRendering(boolean)>
pub fn ViewGroup::force_has_overlapping_rendering(
  self : ViewGroup,
  has_overlapping_rendering : Bool,
) -> Unit {
  self.as_view().force_has_overlapping_rendering(has_overlapping_rendering)
}

///|
/// Returns the value for overlapping rendering that is used internally.
/// Docs: <https://developer.android.com/reference/android/view/View#getHasOverlappingRendering()>
pub fn ViewGroup::get_has_overlapping_rendering(self : ViewGroup) -> Bool {
  self.as_view().get_has_overlapping_rendering()
}

///|
/// Returns whether this View has content which overlaps.
/// Docs: <https://developer.android.com/reference/android/view/View#hasOverlappingRendering()>
pub fn ViewGroup::has_overlapping_rendering(self : ViewGroup) -> Bool {
  self.as_view().has_overlapping_rendering()
}

///|
/// Sets the opacity of the view to a value from 0 to 1, where 0 means the view is completely transparent and 1 means the view is completely opaque.
/// Docs: <https://developer.android.com/reference/android/view/View#setAlpha(float)>
pub fn ViewGroup::set_alpha(self : ViewGroup, alpha : Float) -> Unit {
  self.as_view().set_alpha(alpha)
}

///|
/// This property is intended only for use by the Fade transition, which animates it to produce a visual translucency that does not side-effect (or get affected by) the real alpha property.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionAlpha(float)>
pub fn ViewGroup::set_transition_alpha(
  self : ViewGroup,
  alpha : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_transition_alpha(alpha)
}

///|
/// This property is intended only for use by the Fade transition, which animates it to produce a visual translucency that does not side-effect (or get affected by) the real alpha property.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getTransitionAlpha()>
pub fn ViewGroup::transition_alpha(
  self : ViewGroup,
) -> Float raise @JniRuntime.JniError {
  self.as_view().transition_alpha()
}

///|
/// Sets whether or not to allow force dark to apply to this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setForceDarkAllowed(boolean)>
pub fn ViewGroup::set_force_dark_allowed(
  self : ViewGroup,
  allow : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_force_dark_allowed(allow)
}

///|
/// See `#setForceDarkAllowed(boolean)`
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isForceDarkAllowed()>
pub fn ViewGroup::is_force_dark_allowed(
  self : ViewGroup,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_force_dark_allowed()
}

///|
/// Top position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getTop()>
pub fn ViewGroup::top(self : ViewGroup) -> Int32 {
  self.as_view().top()
}

///|
/// Sets the top position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setTop(int)>
pub fn ViewGroup::set_top(self : ViewGroup, top : Int32) -> Unit {
  self.as_view().set_top(top)
}

///|
/// Bottom position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottom()>
pub fn ViewGroup::bottom(self : ViewGroup) -> Int32 {
  self.as_view().bottom()
}

///|
/// True if this view has changed since the last time being drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#isDirty()>
pub fn ViewGroup::is_dirty(self : ViewGroup) -> Bool {
  self.as_view().is_dirty()
}

///|
/// Sets the bottom position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setBottom(int)>
pub fn ViewGroup::set_bottom(self : ViewGroup, bottom : Int32) -> Unit {
  self.as_view().set_bottom(bottom)
}

///|
/// Left position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeft()>
pub fn ViewGroup::left(self : ViewGroup) -> Int32 {
  self.as_view().left()
}

///|
/// Sets the left position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setLeft(int)>
pub fn ViewGroup::set_left(self : ViewGroup, left : Int32) -> Unit {
  self.as_view().set_left(left)
}

///|
/// Right position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getRight()>
pub fn ViewGroup::right(self : ViewGroup) -> Int32 {
  self.as_view().right()
}

///|
/// Sets the right position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setRight(int)>
pub fn ViewGroup::set_right(self : ViewGroup, right : Int32) -> Unit {
  self.as_view().set_right(right)
}

///|
/// The visual x position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getX()>
pub fn ViewGroup::x(self : ViewGroup) -> Float {
  self.as_view().x()
}

///|
/// Sets the visual x position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setX(float)>
pub fn ViewGroup::set_x(self : ViewGroup, x : Float) -> Unit {
  self.as_view().set_x(x)
}

///|
/// The visual y position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getY()>
pub fn ViewGroup::y(self : ViewGroup) -> Float {
  self.as_view().y()
}

///|
/// Sets the visual y position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setY(float)>
pub fn ViewGroup::set_y(self : ViewGroup, y : Float) -> Unit {
  self.as_view().set_y(y)
}

///|
/// The visual z position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getZ()>
pub fn ViewGroup::z(self : ViewGroup) -> Float {
  self.as_view().z()
}

///|
/// Sets the visual z position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setZ(float)>
pub fn ViewGroup::set_z(self : ViewGroup, z : Float) -> Unit {
  self.as_view().set_z(z)
}

///|
/// The base elevation of this view relative to its parent, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getElevation()>
pub fn ViewGroup::elevation(self : ViewGroup) -> Float {
  self.as_view().elevation()
}

///|
/// Sets the base elevation of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setElevation(float)>
pub fn ViewGroup::set_elevation(self : ViewGroup, elevation : Float) -> Unit {
  self.as_view().set_elevation(elevation)
}

///|
/// The horizontal location of this view relative to its `#getLeft() left` position.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationX()>
pub fn ViewGroup::translation_x(self : ViewGroup) -> Float {
  self.as_view().translation_x()
}

///|
/// Sets the horizontal location of this view relative to its `#getLeft() left` position.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationX(float)>
pub fn ViewGroup::set_translation_x(
  self : ViewGroup,
  translation_x : Float,
) -> Unit {
  self.as_view().set_translation_x(translation_x)
}

///|
/// The vertical location of this view relative to its `#getTop() top` position.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationY()>
pub fn ViewGroup::translation_y(self : ViewGroup) -> Float {
  self.as_view().translation_y()
}

///|
/// Sets the vertical location of this view relative to its `#getTop() top` position.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationY(float)>
pub fn ViewGroup::set_translation_y(
  self : ViewGroup,
  translation_y : Float,
) -> Unit {
  self.as_view().set_translation_y(translation_y)
}

///|
/// The depth location of this view relative to its `#getElevation() elevation`.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationZ()>
pub fn ViewGroup::translation_z(self : ViewGroup) -> Float {
  self.as_view().translation_z()
}

///|
/// Sets the depth location of this view relative to its `#getElevation() elevation`.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationZ(float)>
pub fn ViewGroup::set_translation_z(
  self : ViewGroup,
  translation_z : Float,
) -> Unit {
  self.as_view().set_translation_z(translation_z)
}

///|
/// Changes the transformation matrix on the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAnimationMatrix(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] ViewGroup::set_animation_matrix(
  self : ViewGroup,
  matrix : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_animation_matrix(matrix)
}

///|
/// Return the current transformation matrix of the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAnimationMatrix()>
pub fn ViewGroup::animation_matrix(
  self : ViewGroup,
) -> @AndroidGraphics.Matrix? raise @JniRuntime.JniError {
  self.as_view().animation_matrix()
}

///|
/// Returns the current StateListAnimator if exists.
/// Docs: <https://developer.android.com/reference/android/view/View#getStateListAnimator()>
pub fn ViewGroup::state_list_animator(self : ViewGroup) -> @JniRuntime.JObject? {
  self.as_view().state_list_animator()
}

///|
/// Attaches the provided StateListAnimator to this View.
/// Docs: <https://developer.android.com/reference/android/view/View#setStateListAnimator(android.animation.StateListAnimator)>
pub fn ViewGroup::set_state_list_animator(
  self : ViewGroup,
  state_list_animator : @JniRuntime.JObject,
) -> Unit {
  self.as_view().set_state_list_animator(state_list_animator)
}

///|
/// Returns whether the Outline should be used to clip the contents of the View.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipToOutline()>
pub fn ViewGroup::clip_to_outline(self : ViewGroup) -> Bool {
  self.as_view().clip_to_outline()
}

///|
/// Sets whether the View's Outline should be used to clip the contents of the View.
/// Docs: <https://developer.android.com/reference/android/view/View#setClipToOutline(boolean)>
pub fn ViewGroup::set_clip_to_outline(
  self : ViewGroup,
  clip_to_outline : Bool,
) -> Unit {
  self.as_view().set_clip_to_outline(clip_to_outline)
}

///|
/// Sets the `ViewOutlineProvider` of the view, which generates the Outline that defines the shape of the shadow it casts, and enables outline clipping.
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineProvider(android.view.ViewOutlineProvider)>
pub fn[T : IsViewOutlineProvider] ViewGroup::set_outline_provider(
  self : ViewGroup,
  provider : T,
) -> Unit {
  self.as_view().set_outline_provider(provider)
}

///|
/// Returns the current `ViewOutlineProvider` of the view, which generates the Outline that defines the shape of the shadow it casts, and enables outline clipping.
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineProvider()>
pub fn ViewGroup::outline_provider(self : ViewGroup) -> ViewOutlineProvider? {
  self.as_view().outline_provider()
}

///|
/// Called to rebuild this View's Outline from its `ViewOutlineProvider outline provider`
/// Docs: <https://developer.android.com/reference/android/view/View#invalidateOutline()>
pub fn ViewGroup::invalidate_outline(self : ViewGroup) -> Unit {
  self.as_view().invalidate_outline()
}

///|
/// Sets the color of the spot shadow that is drawn when the view has a positive Z or elevation value.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineSpotShadowColor(int)>
pub fn ViewGroup::set_outline_spot_shadow_color(
  self : ViewGroup,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_outline_spot_shadow_color(color)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineSpotShadowColor()>
pub fn ViewGroup::outline_spot_shadow_color(
  self : ViewGroup,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().outline_spot_shadow_color()
}

///|
/// Sets the color of the ambient shadow that is drawn when the view has a positive Z or elevation value.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineAmbientShadowColor(int)>
pub fn ViewGroup::set_outline_ambient_shadow_color(
  self : ViewGroup,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_outline_ambient_shadow_color(color)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineAmbientShadowColor()>
pub fn ViewGroup::outline_ambient_shadow_color(
  self : ViewGroup,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().outline_ambient_shadow_color()
}

///|
/// Hit rectangle in parent's coordinates
/// Docs: <https://developer.android.com/reference/android/view/View#getHitRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ViewGroup::get_hit_rect(
  self : ViewGroup,
  out_rect : T,
) -> Unit {
  self.as_view().get_hit_rect(out_rect)
}

///|
/// When a view has focus and the user navigates away from it, the next view is searched for starting from the rectangle filled in by this method.
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusedRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ViewGroup::get_focused_rect(
  self : ViewGroup,
  r : T,
) -> Unit {
  self.as_view().get_focused_rect(r)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view in the coordinate space of the view's root view.
/// Docs: <https://developer.android.com/reference/android/view/View#getGlobalVisibleRect(android.graphics.Rect,%20android.graphics.Point)>
pub fn[T0 : @AndroidGraphics.IsRect, T1 : @AndroidGraphics.IsPoint] ViewGroup::get_global_visible_rect_point(
  self : ViewGroup,
  r : T0,
  global_offset : T1,
) -> Bool {
  self.as_view().get_global_visible_rect_point(r, global_offset)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view in the coordinate space of the view's root view.
/// Docs: <https://developer.android.com/reference/android/view/View#getGlobalVisibleRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ViewGroup::get_global_visible_rect(
  self : ViewGroup,
  r : T,
) -> Bool {
  self.as_view().get_global_visible_rect(r)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view relative to the top left corner of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocalVisibleRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ViewGroup::get_local_visible_rect(
  self : ViewGroup,
  r : T,
) -> Bool {
  self.as_view().get_local_visible_rect(r)
}

///|
/// Offset this view's vertical location by the specified number of pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#offsetTopAndBottom(int)>
pub fn ViewGroup::offset_top_and_bottom(
  self : ViewGroup,
  offset : Int32,
) -> Unit {
  self.as_view().offset_top_and_bottom(offset)
}

///|
/// Offset this view's horizontal location by the specified amount of pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#offsetLeftAndRight(int)>
pub fn ViewGroup::offset_left_and_right(
  self : ViewGroup,
  offset : Int32,
) -> Unit {
  self.as_view().offset_left_and_right(offset)
}

///|
/// Get the LayoutParams associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayoutParams()>
pub fn ViewGroup::layout_params(self : ViewGroup) -> ViewGroup_LayoutParams? {
  self.as_view().layout_params()
}

///|
/// Set the layout parameters associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : IsViewGroup_LayoutParams] ViewGroup::set_layout_params(
  self : ViewGroup,
  params : T,
) -> Unit {
  self.as_view().set_layout_params(params)
}

///|
/// Set the scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#scrollTo(int,%20int)>
pub fn ViewGroup::scroll_to(self : ViewGroup, x : Int32, y : Int32) -> Unit {
  self.as_view().scroll_to(x, y)
}

///|
/// Move the scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#scrollBy(int,%20int)>
pub fn ViewGroup::scroll_by(self : ViewGroup, x : Int32, y : Int32) -> Unit {
  self.as_view().scroll_by(x, y)
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars()>
pub fn ViewGroup::awaken_scroll_bars(self : ViewGroup) -> Bool {
  self.as_view().awaken_scroll_bars()
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars(int)>
pub fn ViewGroup::awaken_scroll_bars_int(
  self : ViewGroup,
  start_delay : Int32,
) -> Bool {
  self.as_view().awaken_scroll_bars_int(start_delay)
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars(int,%20boolean)>
pub fn ViewGroup::awaken_scroll_bars_int_bool(
  self : ViewGroup,
  start_delay : Int32,
  invalidate : Bool,
) -> Bool {
  self.as_view().awaken_scroll_bars_int_bool(start_delay, invalidate)
}

///|
/// Mark the area defined by dirty as needing to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ViewGroup::invalidate_rect(
  self : ViewGroup,
  dirty : T,
) -> Unit {
  self.as_view().invalidate_rect(dirty)
}

///|
/// Mark the area defined by the rect (l,t,r,b) as needing to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate(int,%20int,%20int,%20int)>
pub fn ViewGroup::invalidate_int_int_int_int(
  self : ViewGroup,
  l : Int32,
  t : Int32,
  r : Int32,
  b : Int32,
) -> Unit {
  self.as_view().invalidate_int_int_int_int(l, t, r, b)
}

///|
/// Invalidate the whole view.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate()>
pub fn ViewGroup::invalidate(self : ViewGroup) -> Unit {
  self.as_view().invalidate()
}

///|
/// Indicates whether this View is opaque.
/// Docs: <https://developer.android.com/reference/android/view/View#isOpaque()>
pub fn ViewGroup::is_opaque(self : ViewGroup) -> Bool {
  self.as_view().is_opaque()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getHandler()>
pub fn ViewGroup::handler(self : ViewGroup) -> @AndroidOs.Handler? {
  self.as_view().handler()
}

///|
/// Causes the Runnable to be added to the message queue.
/// Docs: <https://developer.android.com/reference/android/view/View#post(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] ViewGroup::post(
  self : ViewGroup,
  action : T,
) -> Bool {
  self.as_view().post(action)
}

///|
/// Causes the Runnable to be added to the message queue, to be run after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/view/View#postDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] ViewGroup::post_delayed(
  self : ViewGroup,
  action : T,
  delay_millis : Int64,
) -> Bool {
  self.as_view().post_delayed(action, delay_millis)
}

///|
/// Causes the Runnable to execute on the next animation time step.
/// Docs: <https://developer.android.com/reference/android/view/View#postOnAnimation(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] ViewGroup::post_on_animation(
  self : ViewGroup,
  action : T,
) -> Unit {
  self.as_view().post_on_animation(action)
}

///|
/// Causes the Runnable to execute on the next animation time step, after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/view/View#postOnAnimationDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] ViewGroup::post_on_animation_delayed(
  self : ViewGroup,
  action : T,
  delay_millis : Int64,
) -> Unit {
  self.as_view().post_on_animation_delayed(action, delay_millis)
}

///|
/// Removes the specified Runnable from the message queue.
/// Docs: <https://developer.android.com/reference/android/view/View#removeCallbacks(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] ViewGroup::remove_callbacks(
  self : ViewGroup,
  action : T,
) -> Bool {
  self.as_view().remove_callbacks(action)
}

///|
/// Cause an invalidate to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidate()>
pub fn ViewGroup::post_invalidate(self : ViewGroup) -> Unit {
  self.as_view().post_invalidate()
}

///|
/// Cause an invalidate of the specified area to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidate(int,%20int,%20int,%20int)>
pub fn ViewGroup::post_invalidate_int_int_int_int(
  self : ViewGroup,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self.as_view().post_invalidate_int_int_int_int(left, top, right, bottom)
}

///|
/// Cause an invalidate to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateDelayed(long)>
pub fn ViewGroup::post_invalidate_delayed(
  self : ViewGroup,
  delay_milliseconds : Int64,
) -> Unit {
  self.as_view().post_invalidate_delayed(delay_milliseconds)
}

///|
/// Cause an invalidate of the specified area to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateDelayed(long,%20int,%20int,%20int,%20int)>
pub fn ViewGroup::post_invalidate_delayed_int_int_int_int(
  self : ViewGroup,
  delay_milliseconds : Int64,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self
  .as_view()
  .post_invalidate_delayed_int_int_int_int(
    delay_milliseconds, left, top, right, bottom,
  )
}

///|
/// Cause an invalidate to happen on the next animation time step, typically the next display frame.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateOnAnimation()>
pub fn ViewGroup::post_invalidate_on_animation(self : ViewGroup) -> Unit {
  self.as_view().post_invalidate_on_animation()
}

///|
/// Cause an invalidate of the specified area to happen on the next animation time step, typically the next display frame.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateOnAnimation(int,%20int,%20int,%20int)>
pub fn ViewGroup::post_invalidate_on_animation_int_int_int_int(
  self : ViewGroup,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self
  .as_view()
  .post_invalidate_on_animation_int_int_int_int(left, top, right, bottom)
}

///|
/// Called by a parent to request that a child update its values for mScrollX and mScrollY if necessary.
/// Docs: <https://developer.android.com/reference/android/view/View#computeScroll()>
pub fn ViewGroup::compute_scroll(self : ViewGroup) -> Unit {
  self.as_view().compute_scroll()
}

///|
/// Indicate whether the horizontal edges are faded when the view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#isHorizontalFadingEdgeEnabled()>
pub fn ViewGroup::is_horizontal_fading_edge_enabled(self : ViewGroup) -> Bool {
  self.as_view().is_horizontal_fading_edge_enabled()
}

///|
/// Define whether the horizontal edges should be faded when this view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalFadingEdgeEnabled(boolean)>
pub fn ViewGroup::set_horizontal_fading_edge_enabled(
  self : ViewGroup,
  horizontal_fading_edge_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_horizontal_fading_edge_enabled(horizontal_fading_edge_enabled)
}

///|
/// Indicate whether the vertical edges are faded when the view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#isVerticalFadingEdgeEnabled()>
pub fn ViewGroup::is_vertical_fading_edge_enabled(self : ViewGroup) -> Bool {
  self.as_view().is_vertical_fading_edge_enabled()
}

///|
/// Define whether the vertical edges should be faded when this view is scrolled vertically.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalFadingEdgeEnabled(boolean)>
pub fn ViewGroup::set_vertical_fading_edge_enabled(
  self : ViewGroup,
  vertical_fading_edge_enabled : Bool,
) -> Unit {
  self.as_view().set_vertical_fading_edge_enabled(vertical_fading_edge_enabled)
}

///|
/// Returns the strength, or intensity, of the top faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getTopFadingEdgeStrength()>
pub fn ViewGroup::top_fading_edge_strength(self : ViewGroup) -> Float {
  self.as_view().top_fading_edge_strength()
}

///|
/// Returns the strength, or intensity, of the bottom faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottomFadingEdgeStrength()>
pub fn ViewGroup::bottom_fading_edge_strength(self : ViewGroup) -> Float {
  self.as_view().bottom_fading_edge_strength()
}

///|
/// Returns the strength, or intensity, of the left faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeftFadingEdgeStrength()>
pub fn ViewGroup::left_fading_edge_strength(self : ViewGroup) -> Float {
  self.as_view().left_fading_edge_strength()
}

///|
/// Returns the strength, or intensity, of the right faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getRightFadingEdgeStrength()>
pub fn ViewGroup::right_fading_edge_strength(self : ViewGroup) -> Float {
  self.as_view().right_fading_edge_strength()
}

///|
/// Indicate whether the horizontal scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isHorizontalScrollBarEnabled()>
pub fn ViewGroup::is_horizontal_scroll_bar_enabled(self : ViewGroup) -> Bool {
  self.as_view().is_horizontal_scroll_bar_enabled()
}

///|
/// Define whether the horizontal scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollBarEnabled(boolean)>
pub fn ViewGroup::set_horizontal_scroll_bar_enabled(
  self : ViewGroup,
  horizontal_scroll_bar_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_horizontal_scroll_bar_enabled(horizontal_scroll_bar_enabled)
}

///|
/// Indicate whether the vertical scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isVerticalScrollBarEnabled()>
pub fn ViewGroup::is_vertical_scroll_bar_enabled(self : ViewGroup) -> Bool {
  self.as_view().is_vertical_scroll_bar_enabled()
}

///|
/// Define whether the vertical scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollBarEnabled(boolean)>
pub fn ViewGroup::set_vertical_scroll_bar_enabled(
  self : ViewGroup,
  vertical_scroll_bar_enabled : Bool,
) -> Unit {
  self.as_view().set_vertical_scroll_bar_enabled(vertical_scroll_bar_enabled)
}

///|
/// Define whether scrollbars will fade when the view is not scrolling.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollbarFadingEnabled(boolean)>
pub fn ViewGroup::set_scrollbar_fading_enabled(
  self : ViewGroup,
  fade_scrollbars : Bool,
) -> Unit {
  self.as_view().set_scrollbar_fading_enabled(fade_scrollbars)
}

///|
/// Returns true if scrollbars will fade when this view is not scrolling
/// Docs: <https://developer.android.com/reference/android/view/View#isScrollbarFadingEnabled()>
pub fn ViewGroup::is_scrollbar_fading_enabled(self : ViewGroup) -> Bool {
  self.as_view().is_scrollbar_fading_enabled()
}

///|
/// Returns the delay before scrollbars fade.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarDefaultDelayBeforeFade()>
pub fn ViewGroup::scroll_bar_default_delay_before_fade(
  self : ViewGroup,
) -> Int32 {
  self.as_view().scroll_bar_default_delay_before_fade()
}

///|
/// Define the delay before scrollbars fade.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarDefaultDelayBeforeFade(int)>
pub fn ViewGroup::set_scroll_bar_default_delay_before_fade(
  self : ViewGroup,
  scroll_bar_default_delay_before_fade : Int32,
) -> Unit {
  self
  .as_view()
  .set_scroll_bar_default_delay_before_fade(
    scroll_bar_default_delay_before_fade,
  )
}

///|
/// Returns the scrollbar fade duration.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarFadeDuration()>
pub fn ViewGroup::scroll_bar_fade_duration(self : ViewGroup) -> Int32 {
  self.as_view().scroll_bar_fade_duration()
}

///|
/// Define the scrollbar fade duration.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarFadeDuration(int)>
pub fn ViewGroup::set_scroll_bar_fade_duration(
  self : ViewGroup,
  scroll_bar_fade_duration : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_fade_duration(scroll_bar_fade_duration)
}

///|
/// Returns the scrollbar size.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarSize()>
pub fn ViewGroup::scroll_bar_size(self : ViewGroup) -> Int32 {
  self.as_view().scroll_bar_size()
}

///|
/// Define the scrollbar size.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarSize(int)>
pub fn ViewGroup::set_scroll_bar_size(
  self : ViewGroup,
  scroll_bar_size : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_size(scroll_bar_size)
}

///|
/// Specify the style of the scrollbars.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarStyle(int)>
pub fn ViewGroup::set_scroll_bar_style(self : ViewGroup, style : Int32) -> Unit {
  self.as_view().set_scroll_bar_style(style)
}

///|
/// Returns the current scrollbar style.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarStyle()>
pub fn ViewGroup::scroll_bar_style(self : ViewGroup) -> Int32 {
  self.as_view().scroll_bar_style()
}

///|
/// Compute the horizontal range that the horizontal scrollbar represents.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollRange()>
pub fn ViewGroup::compute_horizontal_scroll_range(self : ViewGroup) -> Int32 {
  self.as_view().compute_horizontal_scroll_range()
}

///|
/// Compute the horizontal offset of the horizontal scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollOffset()>
pub fn ViewGroup::compute_horizontal_scroll_offset(self : ViewGroup) -> Int32 {
  self.as_view().compute_horizontal_scroll_offset()
}

///|
/// Compute the horizontal extent of the horizontal scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollExtent()>
pub fn ViewGroup::compute_horizontal_scroll_extent(self : ViewGroup) -> Int32 {
  self.as_view().compute_horizontal_scroll_extent()
}

///|
/// Compute the vertical range that the vertical scrollbar represents.
/// Docs: <https://developer.android.com/reference/android/view/View#computeVerticalScrollRange()>
pub fn ViewGroup::compute_vertical_scroll_range(self : ViewGroup) -> Int32 {
  self.as_view().compute_vertical_scroll_range()
}

///|
/// Compute the vertical offset of the vertical scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeVerticalScrollOffset()>
pub fn ViewGroup::compute_vertical_scroll_offset(self : ViewGroup) -> Int32 {
  self.as_view().compute_vertical_scroll_offset()
}

///|
/// Compute the vertical extent of the vertical scrollbar's thumb within the vertical range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeVerticalScrollExtent()>
pub fn ViewGroup::compute_vertical_scroll_extent(self : ViewGroup) -> Int32 {
  self.as_view().compute_vertical_scroll_extent()
}

///|
/// Check if this view can be scrolled horizontally in a certain direction.
/// Docs: <https://developer.android.com/reference/android/view/View#canScrollHorizontally(int)>
pub fn ViewGroup::can_scroll_horizontally(
  self : ViewGroup,
  direction : Int32,
) -> Bool {
  self.as_view().can_scroll_horizontally(direction)
}

///|
/// Check if this view can be scrolled vertically in a certain direction.
/// Docs: <https://developer.android.com/reference/android/view/View#canScrollVertically(int)>
pub fn ViewGroup::can_scroll_vertically(
  self : ViewGroup,
  direction : Int32,
) -> Bool {
  self.as_view().can_scroll_vertically(direction)
}

///|
/// Request the drawing of the horizontal and the vertical scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#onDrawScrollBars(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] ViewGroup::on_draw_scroll_bars(
  self : ViewGroup,
  canvas : T,
) -> Unit {
  self.as_view().on_draw_scroll_bars(canvas)
}

///|
/// Implement this to do your drawing.
/// Docs: <https://developer.android.com/reference/android/view/View#onDraw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] ViewGroup::on_draw(
  self : ViewGroup,
  canvas : T,
) -> Unit {
  self.as_view().on_draw(canvas)
}

///|
/// This method is called whenever the state of the screen this view is attached to changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onScreenStateChanged(int)>
pub fn ViewGroup::on_screen_state_changed(
  self : ViewGroup,
  screen_state : Int32,
) -> Unit {
  self.as_view().on_screen_state_changed(screen_state)
}

///|
/// Called when any RTL property (layout direction or text direction or text alignment) has been changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onRtlPropertiesChanged(int)>
pub fn ViewGroup::on_rtl_properties_changed(
  self : ViewGroup,
  layout_direction : Int32,
) -> Unit {
  self.as_view().on_rtl_properties_changed(layout_direction)
}

///|
/// Check if layout direction resolution can be done.
/// Docs: <https://developer.android.com/reference/android/view/View#canResolveLayoutDirection()>
pub fn ViewGroup::can_resolve_layout_direction(self : ViewGroup) -> Bool {
  self.as_view().can_resolve_layout_direction()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isLayoutDirectionResolved()>
pub fn ViewGroup::is_layout_direction_resolved(self : ViewGroup) -> Bool {
  self.as_view().is_layout_direction_resolved()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowAttachCount()>
pub fn ViewGroup::window_attach_count(self : ViewGroup) -> Int32 {
  self.as_view().window_attach_count()
}

///|
/// Retrieve a unique token identifying the window this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowToken()>
pub fn ViewGroup::window_token(self : ViewGroup) -> @AndroidOs.IBinder? {
  self.as_view().window_token()
}

///|
/// Retrieve the `WindowId` for the window this view is currently attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowId()>
pub fn ViewGroup::window_id(self : ViewGroup) -> WindowId? {
  self.as_view().window_id()
}

///|
/// Retrieve a unique token identifying the top-level "real" window of the window that this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getApplicationWindowToken()>
pub fn ViewGroup::application_window_token(
  self : ViewGroup,
) -> @AndroidOs.IBinder? {
  self.as_view().application_window_token()
}

///|
/// Gets the logical display to which the view's window has been attached.
/// Docs: <https://developer.android.com/reference/android/view/View#getDisplay()>
pub fn ViewGroup::display(self : ViewGroup) -> Display? {
  self.as_view().display()
}

///|
/// Cancel any deferred high-level input events that were previously posted to the event queue.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelPendingInputEvents()>
pub fn ViewGroup::cancel_pending_input_events(self : ViewGroup) -> Unit {
  self.as_view().cancel_pending_input_events()
}

///|
/// Called as the result of a call to `#cancelPendingInputEvents()` on this view or a parent view.
/// Docs: <https://developer.android.com/reference/android/view/View#onCancelPendingInputEvents()>
pub fn ViewGroup::on_cancel_pending_input_events(self : ViewGroup) -> Unit {
  self.as_view().on_cancel_pending_input_events()
}

///|
/// Store this view hierarchy's frozen state into the given container.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#saveHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] ViewGroup::save_hierarchy_state(
  self : ViewGroup,
  container : T,
) -> Unit {
  self.as_view().save_hierarchy_state(container)
}

///|
/// Hook allowing a view to generate a representation of its internal state that can later be used to create a new instance with that same state.
/// Docs: <https://developer.android.com/reference/android/view/View#onSaveInstanceState()>
pub fn ViewGroup::on_save_instance_state(
  self : ViewGroup,
) -> @AndroidOs.Parcelable? {
  self.as_view().on_save_instance_state()
}

///|
/// Restore this view hierarchy's frozen state from the given container.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#restoreHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] ViewGroup::restore_hierarchy_state(
  self : ViewGroup,
  container : T,
) -> Unit {
  self.as_view().restore_hierarchy_state(container)
}

///|
/// Hook allowing a view to re-apply a representation of its internal state that had previously been generated by `#onSaveInstanceState`.
/// Docs: <https://developer.android.com/reference/android/view/View#onRestoreInstanceState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] ViewGroup::on_restore_instance_state(
  self : ViewGroup,
  state : T,
) -> Unit {
  self.as_view().on_restore_instance_state(state)
}

///|
/// Return the time at which the drawing of the view hierarchy started.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingTime()>
pub fn ViewGroup::drawing_time(self : ViewGroup) -> Int64 {
  self.as_view().drawing_time()
}

///|
/// Enables or disables the duplication of the parent's state into this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setDuplicateParentStateEnabled(boolean)>
pub fn ViewGroup::set_duplicate_parent_state_enabled(
  self : ViewGroup,
  enabled : Bool,
) -> Unit {
  self.as_view().set_duplicate_parent_state_enabled(enabled)
}

///|
/// Indicates whether this duplicates its drawable state from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#isDuplicateParentStateEnabled()>
pub fn ViewGroup::is_duplicate_parent_state_enabled(self : ViewGroup) -> Bool {
  self.as_view().is_duplicate_parent_state_enabled()
}

///|
/// Specifies the type of layer backing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayerType(int,%20android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] ViewGroup::set_layer_type(
  self : ViewGroup,
  layer_type : Int32,
  paint : T?,
) -> Unit {
  self.as_view().set_layer_type(layer_type, paint)
}

///|
/// Configure the `android.graphics.RenderEffect` to apply to this View.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setRenderEffect(android.graphics.RenderEffect)>
pub fn[T : @AndroidGraphics.IsRenderEffect] ViewGroup::set_render_effect(
  self : ViewGroup,
  render_effect : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_render_effect(render_effect)
}

///|
/// Updates the `Paint` object used with the current layer (used only if the current layer type is not set to `#LAYER_TYPE_NONE`).
/// Docs: <https://developer.android.com/reference/android/view/View#setLayerPaint(android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] ViewGroup::set_layer_paint(
  self : ViewGroup,
  paint : T?,
) -> Unit {
  self.as_view().set_layer_paint(paint)
}

///|
/// Indicates what type of layer is currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayerType()>
pub fn ViewGroup::layer_type(self : ViewGroup) -> Int32 {
  self.as_view().layer_type()
}

///|
/// Forces this view's layer to be created and this view to be rendered into its layer.
/// Docs: <https://developer.android.com/reference/android/view/View#buildLayer()>
pub fn ViewGroup::build_layer(self : ViewGroup) -> Unit {
  self.as_view().build_layer()
}

///|
/// Enables or disables the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheEnabled(boolean)>
pub fn ViewGroup::set_drawing_cache_enabled(
  self : ViewGroup,
  enabled : Bool,
) -> Unit {
  self.as_view().set_drawing_cache_enabled(enabled)
}

///|
/// Indicates whether the drawing cache is enabled for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isDrawingCacheEnabled()>
pub fn ViewGroup::is_drawing_cache_enabled(self : ViewGroup) -> Bool {
  self.as_view().is_drawing_cache_enabled()
}

///|
/// Calling this method is equivalent to calling getDrawingCache(false).
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCache()>
pub fn ViewGroup::drawing_cache(self : ViewGroup) -> @AndroidGraphics.Bitmap? {
  self.as_view().drawing_cache()
}

///|
/// Returns the bitmap in which this view drawing is cached.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCache(boolean)>
pub fn ViewGroup::get_drawing_cache(
  self : ViewGroup,
  auto_scale : Bool,
) -> @AndroidGraphics.Bitmap? {
  self.as_view().get_drawing_cache(auto_scale)
}

///|
/// Frees the resources used by the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#destroyDrawingCache()>
pub fn ViewGroup::destroy_drawing_cache(self : ViewGroup) -> Unit {
  self.as_view().destroy_drawing_cache()
}

///|
/// Setting a solid background color for the drawing cache's bitmaps will improve performance and memory usage.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheBackgroundColor(int)>
pub fn ViewGroup::set_drawing_cache_background_color(
  self : ViewGroup,
  color : Int32,
) -> Unit {
  self.as_view().set_drawing_cache_background_color(color)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCacheBackgroundColor()>
pub fn ViewGroup::drawing_cache_background_color(self : ViewGroup) -> Int32 {
  self.as_view().drawing_cache_background_color()
}

///|
/// Calling this method is equivalent to calling buildDrawingCache(false).
/// Docs: <https://developer.android.com/reference/android/view/View#buildDrawingCache()>
pub fn ViewGroup::build_drawing_cache(self : ViewGroup) -> Unit {
  self.as_view().build_drawing_cache()
}

///|
/// Forces the drawing cache to be built if the drawing cache is invalid.
/// Docs: <https://developer.android.com/reference/android/view/View#buildDrawingCache(boolean)>
pub fn ViewGroup::build_drawing_cache_bool(
  self : ViewGroup,
  auto_scale : Bool,
) -> Unit {
  self.as_view().build_drawing_cache_bool(auto_scale)
}

///|
/// Indicates whether this View is currently in edit mode.
/// Docs: <https://developer.android.com/reference/android/view/View#isInEditMode()>
pub fn ViewGroup::is_in_edit_mode(self : ViewGroup) -> Bool {
  self.as_view().is_in_edit_mode()
}

///|
/// If the View draws content inside its padding and enables fading edges, it needs to support padding offsets.
/// Docs: <https://developer.android.com/reference/android/view/View#isPaddingOffsetRequired()>
pub fn ViewGroup::is_padding_offset_required(self : ViewGroup) -> Bool {
  self.as_view().is_padding_offset_required()
}

///|
/// Amount by which to extend the left fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeftPaddingOffset()>
pub fn ViewGroup::left_padding_offset(self : ViewGroup) -> Int32 {
  self.as_view().left_padding_offset()
}

///|
/// Amount by which to extend the right fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getRightPaddingOffset()>
pub fn ViewGroup::right_padding_offset(self : ViewGroup) -> Int32 {
  self.as_view().right_padding_offset()
}

///|
/// Amount by which to extend the top fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getTopPaddingOffset()>
pub fn ViewGroup::top_padding_offset(self : ViewGroup) -> Int32 {
  self.as_view().top_padding_offset()
}

///|
/// Amount by which to extend the bottom fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottomPaddingOffset()>
pub fn ViewGroup::bottom_padding_offset(self : ViewGroup) -> Int32 {
  self.as_view().bottom_padding_offset()
}

///|
/// Indicates whether this view is attached to a hardware accelerated window or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isHardwareAccelerated()>
pub fn ViewGroup::is_hardware_accelerated(self : ViewGroup) -> Bool {
  self.as_view().is_hardware_accelerated()
}

///|
/// Sets a rectangular area on this view to which the view will be clipped when it is drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#setClipBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ViewGroup::set_clip_bounds(
  self : ViewGroup,
  clip_bounds : T,
) -> Unit {
  self.as_view().set_clip_bounds(clip_bounds)
}

///|
/// Returns a copy of the current `#setClipBounds(Rect) clipBounds`.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipBounds()>
pub fn ViewGroup::clip_bounds(self : ViewGroup) -> @AndroidGraphics.Rect? {
  self.as_view().clip_bounds()
}

///|
/// Populates an output rectangle with the clip bounds of the view, returning `true` if successful or `false` if the view's clip bounds are `null`.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ViewGroup::get_clip_bounds(
  self : ViewGroup,
  out_rect : T,
) -> Bool {
  self.as_view().get_clip_bounds(out_rect)
}

///|
/// Manually render this view (and all of its children) to the given Canvas.
/// Docs: <https://developer.android.com/reference/android/view/View#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] ViewGroup::draw(
  self : ViewGroup,
  canvas : T,
) -> Unit {
  self.as_view().draw(canvas)
}

///|
/// Override this if your view is known to always be drawn on top of a solid color background, and needs to draw fading edges.
/// Docs: <https://developer.android.com/reference/android/view/View#getSolidColor()>
pub fn ViewGroup::solid_color(self : ViewGroup) -> Int32 {
  self.as_view().solid_color()
}

///|
/// Indicates whether or not this view's layout will be requested during the next hierarchy layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#isLayoutRequested()>
pub fn ViewGroup::is_layout_requested(self : ViewGroup) -> Bool {
  self.as_view().is_layout_requested()
}

///|
/// Assign a size and position to this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setLeftTopRightBottom(int,%20int,%20int,%20int)>
pub fn ViewGroup::set_left_top_right_bottom(
  self : ViewGroup,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_left_top_right_bottom(left, top, right, bottom)
}

///|
/// Finalize inflating a view from XML.
/// Docs: <https://developer.android.com/reference/android/view/View#onFinishInflate()>
pub fn ViewGroup::on_finish_inflate(self : ViewGroup) -> Unit {
  self.as_view().on_finish_inflate()
}

///|
/// Returns the resources associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getResources()>
pub fn ViewGroup::resources(self : ViewGroup) -> @AndroidContentRes.Resources {
  self.as_view().resources()
}

///|
/// Invalidates the specified Drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidateDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ViewGroup::invalidate_drawable(
  self : ViewGroup,
  drawable : T,
) -> Unit {
  self.as_view().invalidate_drawable(drawable)
}

///|
/// Schedules an action on a drawable to occur at a specified time.
/// Docs: <https://developer.android.com/reference/android/view/View#scheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable,%20long)>
pub fn[T0 : @AndroidGraphicsDrawable.IsDrawable, T1 : @JavaLang.IsRunnable] ViewGroup::schedule_drawable(
  self : ViewGroup,
  who : T0,
  what : T1,
  when : Int64,
) -> Unit {
  self.as_view().schedule_drawable(who, what, when)
}

///|
/// Cancels a scheduled action on a drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#unscheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable)>
pub fn[T0 : @AndroidGraphicsDrawable.IsDrawable, T1 : @JavaLang.IsRunnable] ViewGroup::unschedule_drawable_runnable(
  self : ViewGroup,
  who : T0,
  what : T1,
) -> Unit {
  self.as_view().unschedule_drawable_runnable(who, what)
}

///|
/// Unschedule any events associated with the given Drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#unscheduleDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ViewGroup::unschedule_drawable(
  self : ViewGroup,
  who : T,
) -> Unit {
  self.as_view().unschedule_drawable(who)
}

///|
/// If your view subclass is displaying its own Drawable objects, it should override this function and return true for any Drawable it is displaying.
/// Docs: <https://developer.android.com/reference/android/view/View#verifyDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ViewGroup::verify_drawable(
  self : ViewGroup,
  who : T,
) -> Bool {
  self.as_view().verify_drawable(who)
}

///|
/// This function is called whenever the view hotspot changes and needs to be propagated to drawables or child views managed by the view.
/// Docs: <https://developer.android.com/reference/android/view/View#drawableHotspotChanged(float,%20float)>
pub fn ViewGroup::drawable_hotspot_changed(
  self : ViewGroup,
  x : Float,
  y : Float,
) -> Unit {
  self.as_view().drawable_hotspot_changed(x, y)
}

///|
/// Call this to force a view to update its drawable state.
/// Docs: <https://developer.android.com/reference/android/view/View#refreshDrawableState()>
pub fn ViewGroup::refresh_drawable_state(self : ViewGroup) -> Unit {
  self.as_view().refresh_drawable_state()
}

///|
/// Return an array of resource IDs of the drawable states representing the current state of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawableState()>
pub fn ViewGroup::drawable_state(self : ViewGroup) -> @JniRuntime.JIntArray? {
  self.as_view().drawable_state()
}

///|
/// Sets the background color for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundColor(int)>
pub fn ViewGroup::set_background_color(self : ViewGroup, color : Int32) -> Unit {
  self.as_view().set_background_color(color)
}

///|
/// Set the background to a given resource.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundResource(int)>
pub fn ViewGroup::set_background_resource(
  self : ViewGroup,
  resid : Int32,
) -> Unit {
  self.as_view().set_background_resource(resid)
}

///|
/// Set the background to a given Drawable, or remove the background.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackground(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ViewGroup::set_background(
  self : ViewGroup,
  background : T,
) -> Unit {
  self.as_view().set_background(background)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ViewGroup::set_background_drawable(
  self : ViewGroup,
  background : T,
) -> Unit {
  self.as_view().set_background_drawable(background)
}

///|
/// Gets the background drawable
/// Docs: <https://developer.android.com/reference/android/view/View#getBackground()>
pub fn ViewGroup::background(
  self : ViewGroup,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_view().background()
}

///|
/// Applies a tint to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] ViewGroup::set_background_tint_list(
  self : ViewGroup,
  tint : T?,
) -> Unit {
  self.as_view().set_background_tint_list(tint)
}

///|
/// Return the tint applied to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintList()>
pub fn ViewGroup::background_tint_list(
  self : ViewGroup,
) -> @AndroidContentRes.ColorStateList? {
  self.as_view().background_tint_list()
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setBackgroundTintList(ColorStateList)`} to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] ViewGroup::set_background_tint_mode(
  self : ViewGroup,
  tint_mode : T?,
) -> Unit {
  self.as_view().set_background_tint_mode(tint_mode)
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setBackgroundTintList(ColorStateList)`} to the background drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] ViewGroup::set_background_tint_blend_mode(
  self : ViewGroup,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_background_tint_blend_mode(blend_mode)
}

///|
/// Return the blending mode used to apply the tint to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintMode()>
pub fn ViewGroup::background_tint_mode(
  self : ViewGroup,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self.as_view().background_tint_mode()
}

///|
/// Return the blending mode used to apply the tint to the background drawable, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintBlendMode()>
pub fn ViewGroup::background_tint_blend_mode(
  self : ViewGroup,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_view().background_tint_blend_mode()
}

///|
/// Returns the drawable used as the foreground of this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getForeground()>
pub fn ViewGroup::foreground(
  self : ViewGroup,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_view().foreground()
}

///|
/// Supply a Drawable that is to be rendered on top of all of the content in the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setForeground(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ViewGroup::set_foreground(
  self : ViewGroup,
  foreground : T,
) -> Unit {
  self.as_view().set_foreground(foreground)
}

///|
/// Describes how the foreground is positioned.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundGravity()>
pub fn ViewGroup::foreground_gravity(self : ViewGroup) -> Int32 {
  self.as_view().foreground_gravity()
}

///|
/// Describes how the foreground is positioned.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundGravity(int)>
pub fn ViewGroup::set_foreground_gravity(
  self : ViewGroup,
  gravity : Int32,
) -> Unit {
  self.as_view().set_foreground_gravity(gravity)
}

///|
/// Applies a tint to the foreground drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] ViewGroup::set_foreground_tint_list(
  self : ViewGroup,
  tint : T?,
) -> Unit {
  self.as_view().set_foreground_tint_list(tint)
}

///|
/// Return the tint applied to the foreground drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintList()>
pub fn ViewGroup::foreground_tint_list(
  self : ViewGroup,
) -> @AndroidContentRes.ColorStateList? {
  self.as_view().foreground_tint_list()
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setForegroundTintList(ColorStateList)`} to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] ViewGroup::set_foreground_tint_mode(
  self : ViewGroup,
  tint_mode : T?,
) -> Unit {
  self.as_view().set_foreground_tint_mode(tint_mode)
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setForegroundTintList(ColorStateList)`} to the background drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] ViewGroup::set_foreground_tint_blend_mode(
  self : ViewGroup,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_foreground_tint_blend_mode(blend_mode)
}

///|
/// Return the blending mode used to apply the tint to the foreground drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintMode()>
pub fn ViewGroup::foreground_tint_mode(
  self : ViewGroup,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self.as_view().foreground_tint_mode()
}

///|
/// Return the blending mode used to apply the tint to the foreground drawable, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintBlendMode()>
pub fn ViewGroup::foreground_tint_blend_mode(
  self : ViewGroup,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_view().foreground_tint_blend_mode()
}

///|
/// Draw any foreground content for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onDrawForeground(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] ViewGroup::on_draw_foreground(
  self : ViewGroup,
  canvas : T,
) -> Unit {
  self.as_view().on_draw_foreground(canvas)
}

///|
/// Sets the padding. The view may add on the space required to display the scrollbars, depending on the style and visibility of the scrollbars.
/// Docs: <https://developer.android.com/reference/android/view/View#setPadding(int,%20int,%20int,%20int)>
pub fn ViewGroup::set_padding(
  self : ViewGroup,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self.as_view().set_padding(left, top, right, bottom)
}

///|
/// Sets the relative padding.
/// Docs: <https://developer.android.com/reference/android/view/View#setPaddingRelative(int,%20int,%20int,%20int)>
pub fn ViewGroup::set_padding_relative(
  self : ViewGroup,
  start : Int32,
  top : Int32,
  end : Int32,
  bottom : Int32,
) -> Unit {
  self.as_view().set_padding_relative(start, top, end, bottom)
}

///|
/// A `View` can be inflated from an XML layout.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getSourceLayoutResId()>
pub fn ViewGroup::source_layout_res_id(
  self : ViewGroup,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().source_layout_res_id()
}

///|
/// Returns the top padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingTop()>
pub fn ViewGroup::padding_top(self : ViewGroup) -> Int32 {
  self.as_view().padding_top()
}

///|
/// Returns the bottom padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingBottom()>
pub fn ViewGroup::padding_bottom(self : ViewGroup) -> Int32 {
  self.as_view().padding_bottom()
}

///|
/// Returns the left padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingLeft()>
pub fn ViewGroup::padding_left(self : ViewGroup) -> Int32 {
  self.as_view().padding_left()
}

///|
/// Returns the start padding of this view depending on its resolved layout direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingStart()>
pub fn ViewGroup::padding_start(self : ViewGroup) -> Int32 {
  self.as_view().padding_start()
}

///|
/// Returns the right padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingRight()>
pub fn ViewGroup::padding_right(self : ViewGroup) -> Int32 {
  self.as_view().padding_right()
}

///|
/// Returns the end padding of this view depending on its resolved layout direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingEnd()>
pub fn ViewGroup::padding_end(self : ViewGroup) -> Int32 {
  self.as_view().padding_end()
}

///|
/// Return if the padding has been set through relative values `#setPaddingRelative(int, int, int, int)` or through
/// Docs: <https://developer.android.com/reference/android/view/View#isPaddingRelative()>
pub fn ViewGroup::is_padding_relative(self : ViewGroup) -> Bool {
  self.as_view().is_padding_relative()
}

///|
/// Changes the selection state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setSelected(boolean)>
pub fn ViewGroup::set_selected(self : ViewGroup, selected : Bool) -> Unit {
  self.as_view().set_selected(selected)
}

///|
/// Indicates the selection state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isSelected()>
pub fn ViewGroup::is_selected(self : ViewGroup) -> Bool {
  self.as_view().is_selected()
}

///|
/// Changes the activated state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setActivated(boolean)>
pub fn ViewGroup::set_activated(self : ViewGroup, activated : Bool) -> Unit {
  self.as_view().set_activated(activated)
}

///|
/// Indicates the activation state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isActivated()>
pub fn ViewGroup::is_activated(self : ViewGroup) -> Bool {
  self.as_view().is_activated()
}

///|
/// Returns the ViewTreeObserver for this view's hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getViewTreeObserver()>
pub fn ViewGroup::view_tree_observer(self : ViewGroup) -> ViewTreeObserver? {
  self.as_view().view_tree_observer()
}

///|
/// Finds the topmost view in the current view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getRootView()>
pub fn ViewGroup::root_view(self : ViewGroup) -> View? {
  self.as_view().root_view()
}

///|
/// Modifies the input matrix such that it maps view-local coordinates to on-screen coordinates.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#transformMatrixToGlobal(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] ViewGroup::transform_matrix_to_global(
  self : ViewGroup,
  matrix : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().transform_matrix_to_global(matrix)
}

///|
/// Modifies the input matrix such that it maps on-screen coordinates to view-local coordinates.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#transformMatrixToLocal(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] ViewGroup::transform_matrix_to_local(
  self : ViewGroup,
  matrix : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().transform_matrix_to_local(matrix)
}

///|
/// Gets the coordinates of this view in the coordinate space of the device screen, irrespective of system decorations and whether the system is in multi-window mode.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationOnScreen(int[])>
pub fn ViewGroup::get_location_on_screen(
  self : ViewGroup,
  out_location : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view().get_location_on_screen(out_location)
}

///|
/// Gets the coordinates of this view in the coordinate space of the window that contains the view, irrespective of system decorations.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationInWindow(int[])>
pub fn ViewGroup::get_location_in_window(
  self : ViewGroup,
  out_location : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view().get_location_in_window(out_location)
}

///|
/// Finds the first descendant view with the given ID, the view itself if the ID matches `#getId()`, or `null` if the ID is invalid (< 0) or there is no matching view in the hierarchy.
/// signature: <T:Landroid/view/View;>(I)TT;
/// Docs: <https://developer.android.com/reference/android/view/View#findViewById(int)>
pub fn ViewGroup::find_view_by_id(self : ViewGroup, id : Int32) -> View? {
  self.as_view().find_view_by_id(id)
}

///|
/// Finds the first descendant view with the given ID, the view itself if the ID matches `#getId()`, or throws an IllegalArgumentException if the ID is invalid or there is no matching view
/// signature: <T:Landroid/view/View;>(I)TT;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#requireViewById(int)>
pub fn ViewGroup::require_view_by_id(
  self : ViewGroup,
  id : Int32,
) -> View raise @JniRuntime.JniError {
  self.as_view().require_view_by_id(id)
}

///|
/// Look for a child view with the given tag.
/// signature: <T:Landroid/view/View;>(Ljava/lang/Object;)TT;
/// Docs: <https://developer.android.com/reference/android/view/View#findViewWithTag(java.lang.Object)>
pub fn[W : @JavaLang.IsObject] ViewGroup::find_view_with_tag(
  self : ViewGroup,
  tag : W,
) -> View? {
  self.as_view().find_view_with_tag(tag)
}

///|
/// Sets the identifier for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setId(int)>
pub fn ViewGroup::set_id(self : ViewGroup, id : Int32) -> Unit {
  self.as_view().set_id(id)
}

///|
/// Returns this view's identifier.
/// Docs: <https://developer.android.com/reference/android/view/View#getId()>
pub fn ViewGroup::id(self : ViewGroup) -> Int32 {
  self.as_view().id()
}

///|
/// Get the identifier used for this view by the drawing system.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getUniqueDrawingId()>
pub fn ViewGroup::unique_drawing_id(
  self : ViewGroup,
) -> Int64 raise @JniRuntime.JniError {
  self.as_view().unique_drawing_id()
}

///|
/// Returns this view's tag.
/// Docs: <https://developer.android.com/reference/android/view/View#getTag()>
pub fn ViewGroup::tag(self : ViewGroup) -> @JavaLang.Object? {
  self.as_view().tag()
}

///|
/// Sets the tag associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setTag(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ViewGroup::set_tag(
  self : ViewGroup,
  tag : T,
) -> Unit {
  self.as_view().set_tag(tag)
}

///|
/// Returns the tag associated with this view and the specified key.
/// Docs: <https://developer.android.com/reference/android/view/View#getTag(int)>
pub fn ViewGroup::get_tag(self : ViewGroup, key : Int32) -> @JavaLang.Object? {
  self.as_view().get_tag(key)
}

///|
/// Sets a tag associated with this view and a key.
/// Docs: <https://developer.android.com/reference/android/view/View#setTag(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ViewGroup::set_tag_int_object(
  self : ViewGroup,
  key : Int32,
  tag : T,
) -> Unit {
  self.as_view().set_tag_int_object(key, tag)
}

///|
/// Return the offset of the widget's text baseline from the widget's top boundary.
/// Docs: <https://developer.android.com/reference/android/view/View#getBaseline()>
pub fn ViewGroup::baseline(self : ViewGroup) -> Int32 {
  self.as_view().baseline()
}

///|
/// Returns whether the view hierarchy is currently undergoing a layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#isInLayout()>
pub fn ViewGroup::is_in_layout(self : ViewGroup) -> Bool {
  self.as_view().is_in_layout()
}

///|
/// Call this when something has changed which has invalidated the layout of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#requestLayout()>
pub fn ViewGroup::request_layout(self : ViewGroup) -> Unit {
  self.as_view().request_layout()
}

///|
/// Forces this view to be laid out during the next layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#forceLayout()>
pub fn ViewGroup::force_layout(self : ViewGroup) -> Unit {
  self.as_view().force_layout()
}

///|
/// This is called to find out how big a view should be.
/// Docs: <https://developer.android.com/reference/android/view/View#measure(int,%20int)>
pub fn ViewGroup::measure(
  self : ViewGroup,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  self.as_view().measure(width_measure_spec, height_measure_spec)
}

///|
/// Measure the view and its content to determine the measured width and the measured height.
/// Docs: <https://developer.android.com/reference/android/view/View#onMeasure(int,%20int)>
pub fn ViewGroup::on_measure(
  self : ViewGroup,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  self.as_view().on_measure(width_measure_spec, height_measure_spec)
}

///|
/// This method must be called by `#onMeasure(int, int)` to store the measured width and measured height.
/// Docs: <https://developer.android.com/reference/android/view/View#setMeasuredDimension(int,%20int)>
pub fn ViewGroup::set_measured_dimension(
  self : ViewGroup,
  measured_width : Int32,
  measured_height : Int32,
) -> Unit {
  self.as_view().set_measured_dimension(measured_width, measured_height)
}

///|
/// Returns the suggested minimum height that the view should use.
/// Docs: <https://developer.android.com/reference/android/view/View#getSuggestedMinimumHeight()>
pub fn ViewGroup::suggested_minimum_height(self : ViewGroup) -> Int32 {
  self.as_view().suggested_minimum_height()
}

///|
/// Returns the suggested minimum width that the view should use.
/// Docs: <https://developer.android.com/reference/android/view/View#getSuggestedMinimumWidth()>
pub fn ViewGroup::suggested_minimum_width(self : ViewGroup) -> Int32 {
  self.as_view().suggested_minimum_width()
}

///|
/// Returns the minimum height of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getMinimumHeight()>
pub fn ViewGroup::minimum_height(self : ViewGroup) -> Int32 {
  self.as_view().minimum_height()
}

///|
/// Sets the minimum height of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setMinimumHeight(int)>
pub fn ViewGroup::set_minimum_height(
  self : ViewGroup,
  min_height : Int32,
) -> Unit {
  self.as_view().set_minimum_height(min_height)
}

///|
/// Returns the minimum width of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getMinimumWidth()>
pub fn ViewGroup::minimum_width(self : ViewGroup) -> Int32 {
  self.as_view().minimum_width()
}

///|
/// Sets the minimum width of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setMinimumWidth(int)>
pub fn ViewGroup::set_minimum_width(
  self : ViewGroup,
  min_width : Int32,
) -> Unit {
  self.as_view().set_minimum_width(min_width)
}

///|
/// Get the animation currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getAnimation()>
pub fn ViewGroup::animation(self : ViewGroup) -> @JniRuntime.JObject? {
  self.as_view().animation()
}

///|
/// Start the specified animation now.
/// Docs: <https://developer.android.com/reference/android/view/View#startAnimation(android.view.animation.Animation)>
pub fn ViewGroup::start_animation(
  self : ViewGroup,
  animation : @JniRuntime.JObject,
) -> Unit {
  self.as_view().start_animation(animation)
}

///|
/// Cancels any animations for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#clearAnimation()>
pub fn ViewGroup::clear_animation(self : ViewGroup) -> Unit {
  self.as_view().clear_animation()
}

///|
/// Sets the next animation to play for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAnimation(android.view.animation.Animation)>
pub fn ViewGroup::set_animation(
  self : ViewGroup,
  animation : @JniRuntime.JObject,
) -> Unit {
  self.as_view().set_animation(animation)
}

///|
/// Invoked by a parent ViewGroup to notify the start of the animation currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onAnimationStart()>
pub fn ViewGroup::on_animation_start(self : ViewGroup) -> Unit {
  self.as_view().on_animation_start()
}

///|
/// Invoked by a parent ViewGroup to notify the end of the animation currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onAnimationEnd()>
pub fn ViewGroup::on_animation_end(self : ViewGroup) -> Unit {
  self.as_view().on_animation_end()
}

///|
/// Invoked if there is a Transform that involves alpha.
/// Docs: <https://developer.android.com/reference/android/view/View#onSetAlpha(int)>
pub fn ViewGroup::on_set_alpha(self : ViewGroup, alpha : Int32) -> Bool {
  self.as_view().on_set_alpha(alpha)
}

///|
/// Play a sound effect for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#playSoundEffect(int)>
pub fn ViewGroup::play_sound_effect(
  self : ViewGroup,
  sound_constant : Int32,
) -> Unit {
  self.as_view().play_sound_effect(sound_constant)
}

///|
/// BZZZTT!!1!
/// Docs: <https://developer.android.com/reference/android/view/View#performHapticFeedback(int)>
pub fn ViewGroup::perform_haptic_feedback(
  self : ViewGroup,
  feedback_constant : Int32,
) -> Bool {
  self.as_view().perform_haptic_feedback(feedback_constant)
}

///|
/// BZZZTT!!1!
/// Docs: <https://developer.android.com/reference/android/view/View#performHapticFeedback(int,%20int)>
pub fn ViewGroup::perform_haptic_feedback_int(
  self : ViewGroup,
  feedback_constant : Int32,
  flags : Int32,
) -> Bool {
  self.as_view().perform_haptic_feedback_int(feedback_constant, flags)
}

///|
/// Request that the visibility of the status bar or other screen/window decorations be changed.
/// Docs: <https://developer.android.com/reference/android/view/View#setSystemUiVisibility(int)>
pub fn ViewGroup::set_system_ui_visibility(
  self : ViewGroup,
  visibility : Int32,
) -> Unit {
  self.as_view().set_system_ui_visibility(visibility)
}

///|
/// Returns the last `#setSystemUiVisibility(int)` that this view has requested.
/// Docs: <https://developer.android.com/reference/android/view/View#getSystemUiVisibility()>
pub fn ViewGroup::system_ui_visibility(self : ViewGroup) -> Int32 {
  self.as_view().system_ui_visibility()
}

///|
/// Returns the current system UI visibility that is currently set for the entire window.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowSystemUiVisibility()>
pub fn ViewGroup::window_system_ui_visibility(self : ViewGroup) -> Int32 {
  self.as_view().window_system_ui_visibility()
}

///|
/// Override to find out when the window's requested system UI visibility has changed, that is the value returned by `#getWindowSystemUiVisibility()`.
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowSystemUiVisibilityChanged(int)>
pub fn ViewGroup::on_window_system_ui_visibility_changed(
  self : ViewGroup,
  visible : Int32,
) -> Unit {
  self.as_view().on_window_system_ui_visibility_changed(visible)
}

///|
/// Set a listener to receive callbacks when the visibility of the system bar changes.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnSystemUiVisibilityChangeListener(android.view.View.OnSystemUiVisibilityChangeListener)>
pub fn[T : IsView_OnSystemUiVisibilityChangeListener] ViewGroup::set_on_system_ui_visibility_change_listener(
  self : ViewGroup,
  l : T,
) -> Unit {
  self.as_view().set_on_system_ui_visibility_change_listener(l)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#startDrag(android.content.ClipData,%20android.view.View.DragShadowBuilder,%20java.lang.Object,%20int)>
pub fn[
  T0 : @AndroidContent.IsClipData,
  T1 : IsView_DragShadowBuilder,
  T2 : @JavaLang.IsObject,
] ViewGroup::start_drag(
  self : ViewGroup,
  data : T0,
  shadow_builder : T1,
  my_local_state : T2,
  flags : Int32,
) -> Bool {
  self.as_view().start_drag(data, shadow_builder, my_local_state, flags)
}

///|
/// Starts a drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/View#startDragAndDrop(android.content.ClipData,%20android.view.View.DragShadowBuilder,%20java.lang.Object,%20int)>
pub fn[
  T0 : @AndroidContent.IsClipData,
  T1 : IsView_DragShadowBuilder,
  T2 : @JavaLang.IsObject,
] ViewGroup::start_drag_and_drop(
  self : ViewGroup,
  data : T0,
  shadow_builder : T1,
  my_local_state : T2,
  flags : Int32,
) -> Bool {
  self
  .as_view()
  .start_drag_and_drop(data, shadow_builder, my_local_state, flags)
}

///|
/// Cancels an ongoing drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelDragAndDrop()>
pub fn ViewGroup::cancel_drag_and_drop(self : ViewGroup) -> Unit {
  self.as_view().cancel_drag_and_drop()
}

///|
/// Updates the drag shadow for the ongoing drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/View#updateDragShadow(android.view.View.DragShadowBuilder)>
pub fn[T : IsView_DragShadowBuilder] ViewGroup::update_drag_shadow(
  self : ViewGroup,
  shadow_builder : T,
) -> Unit {
  self.as_view().update_drag_shadow(shadow_builder)
}

///|
/// Handles drag events sent by the system following a call to `android.view.View#startDragAndDrop(ClipData,DragShadowBuilder,Object,int)` startDragAndDrop()}.
/// Docs: <https://developer.android.com/reference/android/view/View#onDragEvent(android.view.DragEvent)>
pub fn[T : IsDragEvent] ViewGroup::on_drag_event(
  self : ViewGroup,
  event : T,
) -> Bool {
  self.as_view().on_drag_event(event)
}

///|
/// Scroll the view with standard behavior for scrolling beyond the normal content boundaries.
/// Docs: <https://developer.android.com/reference/android/view/View#overScrollBy(int,%20int,%20int,%20int,%20int,%20int,%20int,%20int,%20boolean)>
pub fn ViewGroup::over_scroll_by(
  self : ViewGroup,
  delta_x : Int32,
  delta_y : Int32,
  scroll_x : Int32,
  scroll_y : Int32,
  scroll_range_x : Int32,
  scroll_range_y : Int32,
  max_over_scroll_x : Int32,
  max_over_scroll_y : Int32,
  is_touch_event : Bool,
) -> Bool {
  self
  .as_view()
  .over_scroll_by(
    delta_x, delta_y, scroll_x, scroll_y, scroll_range_x, scroll_range_y, max_over_scroll_x,
    max_over_scroll_y, is_touch_event,
  )
}

///|
/// Called by `#overScrollBy(int, int, int, int, int, int, int, int, boolean)` to respond to the results of an over-scroll operation.
/// Docs: <https://developer.android.com/reference/android/view/View#onOverScrolled(int,%20int,%20boolean,%20boolean)>
pub fn ViewGroup::on_over_scrolled(
  self : ViewGroup,
  scroll_x : Int32,
  scroll_y : Int32,
  clamped_x : Bool,
  clamped_y : Bool,
) -> Unit {
  self.as_view().on_over_scrolled(scroll_x, scroll_y, clamped_x, clamped_y)
}

///|
/// Returns the over-scroll mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getOverScrollMode()>
pub fn ViewGroup::over_scroll_mode(self : ViewGroup) -> Int32 {
  self.as_view().over_scroll_mode()
}

///|
/// Set the over-scroll mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOverScrollMode(int)>
pub fn ViewGroup::set_over_scroll_mode(
  self : ViewGroup,
  over_scroll_mode : Int32,
) -> Unit {
  self.as_view().set_over_scroll_mode(over_scroll_mode)
}

///|
/// Enable or disable nested scrolling for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setNestedScrollingEnabled(boolean)>
pub fn ViewGroup::set_nested_scrolling_enabled(
  self : ViewGroup,
  enabled : Bool,
) -> Unit {
  self.as_view().set_nested_scrolling_enabled(enabled)
}

///|
/// Returns true if nested scrolling is enabled for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isNestedScrollingEnabled()>
pub fn ViewGroup::is_nested_scrolling_enabled(self : ViewGroup) -> Bool {
  self.as_view().is_nested_scrolling_enabled()
}

///|
/// Begin a nestable scroll operation along the given axes.
/// Docs: <https://developer.android.com/reference/android/view/View#startNestedScroll(int)>
pub fn ViewGroup::start_nested_scroll(self : ViewGroup, axes : Int32) -> Bool {
  self.as_view().start_nested_scroll(axes)
}

///|
/// Stop a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/android/view/View#stopNestedScroll()>
pub fn ViewGroup::stop_nested_scroll(self : ViewGroup) -> Unit {
  self.as_view().stop_nested_scroll()
}

///|
/// Returns true if this view has a nested scrolling parent.
/// Docs: <https://developer.android.com/reference/android/view/View#hasNestedScrollingParent()>
pub fn ViewGroup::has_nested_scrolling_parent(self : ViewGroup) -> Bool {
  self.as_view().has_nested_scrolling_parent()
}

///|
/// Dispatch one step of a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedScroll(int,%20int,%20int,%20int,%20int[])>
pub fn ViewGroup::dispatch_nested_scroll(
  self : ViewGroup,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
  offset_in_window : @JniRuntime.JIntArray?,
) -> Bool {
  self
  .as_view()
  .dispatch_nested_scroll(
    dx_consumed, dy_consumed, dx_unconsumed, dy_unconsumed, offset_in_window,
  )
}

///|
/// Dispatch one step of a nested scroll in progress before this view consumes any portion of it.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPreScroll(int,%20int,%20int[],%20int[])>
pub fn ViewGroup::dispatch_nested_pre_scroll(
  self : ViewGroup,
  dx : Int32,
  dy : Int32,
  consumed : @JniRuntime.JIntArray?,
  offset_in_window : @JniRuntime.JIntArray?,
) -> Bool {
  self.as_view().dispatch_nested_pre_scroll(dx, dy, consumed, offset_in_window)
}

///|
/// Dispatch a fling to a nested scrolling parent.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedFling(float,%20float,%20boolean)>
pub fn ViewGroup::dispatch_nested_fling(
  self : ViewGroup,
  velocity_x : Float,
  velocity_y : Float,
  consumed : Bool,
) -> Bool {
  self.as_view().dispatch_nested_fling(velocity_x, velocity_y, consumed)
}

///|
/// Dispatch a fling to a nested scrolling parent before it is processed by this view.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPreFling(float,%20float)>
pub fn ViewGroup::dispatch_nested_pre_fling(
  self : ViewGroup,
  velocity_x : Float,
  velocity_y : Float,
) -> Bool {
  self.as_view().dispatch_nested_pre_fling(velocity_x, velocity_y)
}

///|
/// Set the text direction.
/// Docs: <https://developer.android.com/reference/android/view/View#setTextDirection(int)>
pub fn ViewGroup::set_text_direction(
  self : ViewGroup,
  text_direction : Int32,
) -> Unit {
  self.as_view().set_text_direction(text_direction)
}

///|
/// Return the resolved text direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getTextDirection()>
pub fn ViewGroup::text_direction(self : ViewGroup) -> Int32 {
  self.as_view().text_direction()
}

///|
/// Check if text direction resolution can be done.
/// Docs: <https://developer.android.com/reference/android/view/View#canResolveTextDirection()>
pub fn ViewGroup::can_resolve_text_direction(self : ViewGroup) -> Bool {
  self.as_view().can_resolve_text_direction()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isTextDirectionResolved()>
pub fn ViewGroup::is_text_direction_resolved(self : ViewGroup) -> Bool {
  self.as_view().is_text_direction_resolved()
}

///|
/// Set the text alignment.
/// Docs: <https://developer.android.com/reference/android/view/View#setTextAlignment(int)>
pub fn ViewGroup::set_text_alignment(
  self : ViewGroup,
  text_alignment : Int32,
) -> Unit {
  self.as_view().set_text_alignment(text_alignment)
}

///|
/// Return the resolved text alignment.
/// Docs: <https://developer.android.com/reference/android/view/View#getTextAlignment()>
pub fn ViewGroup::text_alignment(self : ViewGroup) -> Int32 {
  self.as_view().text_alignment()
}

///|
/// Check if text alignment resolution can be done.
/// Docs: <https://developer.android.com/reference/android/view/View#canResolveTextAlignment()>
pub fn ViewGroup::can_resolve_text_alignment(self : ViewGroup) -> Bool {
  self.as_view().can_resolve_text_alignment()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isTextAlignmentResolved()>
pub fn ViewGroup::is_text_alignment_resolved(self : ViewGroup) -> Bool {
  self.as_view().is_text_alignment_resolved()
}

///|
/// Set the pointer icon to be used for a mouse pointer in the current view.
/// Docs: <https://developer.android.com/reference/android/view/View#setPointerIcon(android.view.PointerIcon)>
pub fn[T : IsPointerIcon] ViewGroup::set_pointer_icon(
  self : ViewGroup,
  pointer_icon : T,
) -> Unit {
  self.as_view().set_pointer_icon(pointer_icon)
}

///|
/// Gets the mouse pointer icon for the current view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPointerIcon()>
pub fn ViewGroup::pointer_icon(self : ViewGroup) -> PointerIcon? {
  self.as_view().pointer_icon()
}

///|
/// Checks pointer capture status.
/// Docs: <https://developer.android.com/reference/android/view/View#hasPointerCapture()>
pub fn ViewGroup::has_pointer_capture(self : ViewGroup) -> Bool {
  self.as_view().has_pointer_capture()
}

///|
/// Requests pointer capture mode.
/// Docs: <https://developer.android.com/reference/android/view/View#requestPointerCapture()>
pub fn ViewGroup::request_pointer_capture(self : ViewGroup) -> Unit {
  self.as_view().request_pointer_capture()
}

///|
/// Releases the pointer capture.
/// Docs: <https://developer.android.com/reference/android/view/View#releasePointerCapture()>
pub fn ViewGroup::release_pointer_capture(self : ViewGroup) -> Unit {
  self.as_view().release_pointer_capture()
}

///|
/// Called when the window has just acquired or lost pointer capture.
/// Docs: <https://developer.android.com/reference/android/view/View#onPointerCaptureChange(boolean)>
pub fn ViewGroup::on_pointer_capture_change(
  self : ViewGroup,
  has_capture : Bool,
) -> Unit {
  self.as_view().on_pointer_capture_change(has_capture)
}

///|
/// Implement this method to handle captured pointer events
/// Docs: <https://developer.android.com/reference/android/view/View#onCapturedPointerEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] ViewGroup::on_captured_pointer_event(
  self : ViewGroup,
  event : T,
) -> Bool {
  self.as_view().on_captured_pointer_event(event)
}

///|
/// Set a listener to receive callbacks when the pointer capture state of a view changes.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnCapturedPointerListener(android.view.View.OnCapturedPointerListener)>
pub fn[T : IsView_OnCapturedPointerListener] ViewGroup::set_on_captured_pointer_listener(
  self : ViewGroup,
  l : T,
) -> Unit {
  self.as_view().set_on_captured_pointer_listener(l)
}

///|
/// This method returns a ViewPropertyAnimator object, which can be used to animate specific properties on this View.
/// Docs: <https://developer.android.com/reference/android/view/View#animate()>
pub fn ViewGroup::animate(self : ViewGroup) -> ViewPropertyAnimator? {
  self.as_view().animate()
}

///|
/// Sets the name of the View to be used to identify Views in Transitions.
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionName(java.lang.String)>
pub fn ViewGroup::set_transition_name(
  self : ViewGroup,
  transition_name : String,
) -> Unit {
  self.as_view().set_transition_name(transition_name)
}

///|
/// Returns the name of the View to be used to identify Views in Transitions.
/// Docs: <https://developer.android.com/reference/android/view/View#getTransitionName()>
pub fn ViewGroup::transition_name(self : ViewGroup) -> String? {
  self.as_view().transition_name()
}

///|
/// Returns the current scroll capture hint for this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollCaptureHint()>
pub fn ViewGroup::scroll_capture_hint(
  self : ViewGroup,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().scroll_capture_hint()
}

///|
/// Sets the scroll capture hint for this View.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollCaptureHint(int)>
pub fn ViewGroup::set_scroll_capture_hint(
  self : ViewGroup,
  hint : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_scroll_capture_hint(hint)
}

///|
/// Sets the callback to receive scroll capture requests.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollCaptureCallback(android.view.ScrollCaptureCallback)>
pub fn[T : IsScrollCaptureCallback] ViewGroup::set_scroll_capture_callback(
  self : ViewGroup,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_scroll_capture_callback(callback)
}

///|
/// Called when scroll capture is requested, to search for appropriate content to scroll.
/// signature: (Landroid/graphics/Rect;Landroid/graphics/Point;Ljava/util/function/Consumer<Landroid/view/ScrollCaptureTarget;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onScrollCaptureSearch(android.graphics.Rect,%20android.graphics.Point,%20java.util.function.Consumer)>
pub fn[
  T0 : @AndroidGraphics.IsRect,
  T1 : @AndroidGraphics.IsPoint,
  T2 : @JavaUtilFunction.IsConsumer,
] ViewGroup::on_scroll_capture_search(
  self : ViewGroup,
  local_visible_rect : T0,
  window_offset : T1,
  targets : T2,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .on_scroll_capture_search(local_visible_rect, window_offset, targets)
}

///|
/// Sets the tooltip text which will be displayed in a small popup next to the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setTooltipText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ViewGroup::set_tooltip_text(
  self : ViewGroup,
  tooltip_text : T,
) -> Unit {
  self.as_view().set_tooltip_text(tooltip_text)
}

///|
/// Returns the view's tooltip text.
/// Docs: <https://developer.android.com/reference/android/view/View#getTooltipText()>
pub fn ViewGroup::tooltip_text(self : ViewGroup) -> @JavaLang.CharSequence? {
  self.as_view().tooltip_text()
}

///|
/// Adds a listener which will receive unhandled `KeyEvent`s.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#addOnUnhandledKeyEventListener(android.view.View.OnUnhandledKeyEventListener)>
pub fn[T : IsView_OnUnhandledKeyEventListener] ViewGroup::add_on_unhandled_key_event_listener(
  self : ViewGroup,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().add_on_unhandled_key_event_listener(listener)
}

///|
/// Removes a listener which will receive unhandled `KeyEvent`s.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnUnhandledKeyEventListener(android.view.View.OnUnhandledKeyEventListener)>
pub fn[T : IsView_OnUnhandledKeyEventListener] ViewGroup::remove_on_unhandled_key_event_listener(
  self : ViewGroup,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().remove_on_unhandled_key_event_listener(listener)
}

///|
/// Sets whether this view is a credential for Credential Manager purposes.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setIsCredential(boolean)>
pub fn ViewGroup::set_is_credential(
  self : ViewGroup,
  is_credential : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_is_credential(is_credential)
}

///|
/// Gets the mode for determining whether this view is a credential.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isCredential()>
pub fn ViewGroup::is_credential(
  self : ViewGroup,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_credential()
}

///|
/// Set whether this view enables automatic handwriting initiation.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAutoHandwritingEnabled(boolean)>
pub fn ViewGroup::set_auto_handwriting_enabled(
  self : ViewGroup,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_auto_handwriting_enabled(enabled)
}

///|
/// Return whether the View allows automatic handwriting initiation.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAutoHandwritingEnabled()>
pub fn ViewGroup::is_auto_handwriting_enabled(
  self : ViewGroup,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_auto_handwriting_enabled()
}

///|
/// Collects a `ViewTranslationRequest` which represents the content to be translated in the view.
/// signature: ([ILjava/util/function/Consumer<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateViewTranslationRequest(int[],%20java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] ViewGroup::on_create_view_translation_request(
  self : ViewGroup,
  supported_formats : @JniRuntime.JIntArray,
  requests_collector : T,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .on_create_view_translation_request(supported_formats, requests_collector)
}

///|
/// Collects `ViewTranslationRequest`s which represents the content to be translated for the virtual views in the host view.
/// signature: ([J[ILjava/util/function/Consumer<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateVirtualViewTranslationRequests(long[],%20int[],%20java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] ViewGroup::on_create_virtual_view_translation_requests(
  self : ViewGroup,
  virtual_ids : @JniRuntime.JLongArray,
  supported_formats : @JniRuntime.JIntArray,
  requests_collector : T,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .on_create_virtual_view_translation_requests(
    virtual_ids, supported_formats, requests_collector,
  )
}

///|
/// Sets a `ViewTranslationCallback` that is used to display/hide the translated information.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setViewTranslationCallback(android.view.translation.ViewTranslationCallback)>
pub fn[T : @AndroidViewTranslation.IsViewTranslationCallback] ViewGroup::set_view_translation_callback(
  self : ViewGroup,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_view_translation_callback(callback)
}

///|
/// Clear the `ViewTranslationCallback` from this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#clearViewTranslationCallback()>
pub fn ViewGroup::clear_view_translation_callback(
  self : ViewGroup,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().clear_view_translation_callback()
}

///|
/// Returns the `ViewTranslationResponse` associated with this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getViewTranslationResponse()>
pub fn ViewGroup::view_translation_response(
  self : ViewGroup,
) -> @AndroidViewTranslation.ViewTranslationResponse? raise @JniRuntime.JniError {
  self.as_view().view_translation_response()
}

///|
/// Called when the content from `View#onCreateViewTranslationRequest` had been translated by the TranslationService.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onViewTranslationResponse(android.view.translation.ViewTranslationResponse)>
pub fn[T : @AndroidViewTranslation.IsViewTranslationResponse] ViewGroup::on_view_translation_response(
  self : ViewGroup,
  response : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().on_view_translation_response(response)
}

///|
/// Called when the content from `View#onCreateVirtualViewTranslationRequests` had been translated by the TranslationService.
/// signature: (Landroid/util/LongSparseArray<Landroid/view/translation/ViewTranslationResponse;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onVirtualViewTranslationResponses(android.util.LongSparseArray)>
pub fn[T : @AndroidUtil.IsLongSparseArray] ViewGroup::on_virtual_view_translation_responses(
  self : ViewGroup,
  response : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().on_virtual_view_translation_responses(response)
}

///|
/// Called to generate a `DisplayHash` for this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#generateDisplayHash(java.lang.String,%20android.graphics.Rect,%20java.util.concurrent.Executor,%20android.view.displayhash.DisplayHashResultCallback)>
pub fn[
  T1 : @AndroidGraphics.IsRect,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : @AndroidViewDisplayhash.IsDisplayHashResultCallback,
] ViewGroup::generate_display_hash(
  self : ViewGroup,
  hash_algorithm : String,
  bounds : T1?,
  executor : T2,
  callback : T3,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .generate_display_hash(hash_algorithm, bounds, executor, callback)
}

///|
/// The AttachedSurfaceControl itself is not a View, it is just the interface to the windowing-system object that contains the entire view hierarchy.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getRootSurfaceControl()>
pub fn ViewGroup::root_surface_control(
  self : ViewGroup,
) -> AttachedSurfaceControl? raise @JniRuntime.JniError {
  self.as_view().root_surface_control()
}

///|
/// Set the current velocity of the View, we only track positive value.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setFrameContentVelocity(float)>
pub fn ViewGroup::set_frame_content_velocity(
  self : ViewGroup,
  pixels_per_second : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_frame_content_velocity(pixels_per_second)
}

///|
/// Get the current velocity of the View.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getFrameContentVelocity()>
pub fn ViewGroup::frame_content_velocity(
  self : ViewGroup,
) -> Float raise @JniRuntime.JniError {
  self.as_view().frame_content_velocity()
}

///|
/// You can set the preferred frame rate for a View using a positive number or by specifying the preferred frame rate category using constants, including REQUESTED_FRAME_RATE_CATEGORY_NO_PREFERENCE,
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setRequestedFrameRate(float)>
pub fn ViewGroup::set_requested_frame_rate(
  self : ViewGroup,
  frame_rate : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_requested_frame_rate(frame_rate)
}

///|
/// Get the current preferred frame rate of the View.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getRequestedFrameRate()>
pub fn ViewGroup::requested_frame_rate(
  self : ViewGroup,
) -> Float raise @JniRuntime.JniError {
  self.as_view().requested_frame_rate()
}

///|
/// MoonBit side of `mbt.sub.android.view.ViewGroup`, a generated Java subclass of this type.
/// Each method gets the Java object first. A `raise` becomes a
/// `RuntimeException` in Java. Methods marked `= _` default to nothing (when
/// void auto-super runs first) or call `super_<method>`.
pub(open) trait ViewGroupImpl {
  fn on_intercept_touch_event(Self, ViewGroup, MotionEvent?) -> Bool raise = _
  fn dispatch_draw(Self, ViewGroup, @AndroidGraphics.Canvas) -> Unit raise = _
  fn on_attached_to_window(Self, ViewGroup) -> Unit raise = _
  fn on_detached_from_window(Self, ViewGroup) -> Unit raise = _
  fn on_layout(Self, ViewGroup, Bool, Int32, Int32, Int32, Int32) -> Unit raise
  fn on_touch_event(Self, ViewGroup, MotionEvent?) -> Bool raise = _
  fn on_size_changed(Self, ViewGroup, Int32, Int32, Int32, Int32) -> Unit raise = _
  fn on_draw(Self, ViewGroup, @AndroidGraphics.Canvas) -> Unit raise = _
  fn on_measure(Self, ViewGroup, Int32, Int32) -> Unit raise = _
}

///|
let m_view_group_super_on_intercept_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"onInterceptTouchEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Calls `super.onInterceptTouchEvent` non-virtually on `android.view.ViewGroup`.
pub fn ViewGroup::super_on_intercept_touch_event(
  self : ViewGroup,
  a0 : MotionEvent?,
) -> Bool raise @JniRuntime.JniError {
  let super_cls = match @JniRuntime.cached_class(b"android/view/ViewGroup") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_view_group_super_on_intercept_touch_event.borrow_args(1)
  let held0 = match a0 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(0, held0)
  let value = m_view_group_super_on_intercept_touch_event.invoke_nonvirtual_bool(
    self.0,
    super_cls,
    args,
  )
  m_view_group_super_on_intercept_touch_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_view_group_super_dispatch_draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"dispatchDraw", b"(Landroid/graphics/Canvas;)V", false,
)

///|
/// Calls `super.dispatchDraw` non-virtually on `android.view.ViewGroup`.
pub fn ViewGroup::super_dispatch_draw(
  self : ViewGroup,
  a0 : @AndroidGraphics.Canvas,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match @JniRuntime.cached_class(b"android/view/ViewGroup") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_view_group_super_dispatch_draw.borrow_args(1)
  let held0 = a0.as_jobject()
  args.set_obj(0, held0)
  m_view_group_super_dispatch_draw.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  m_view_group_super_dispatch_draw.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

///|
let m_view_group_super_on_attached_to_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"onAttachedToWindow", b"()V", false,
)

///|
/// Calls `super.onAttachedToWindow` non-virtually on `android.view.ViewGroup`.
pub fn ViewGroup::super_on_attached_to_window(
  self : ViewGroup,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match @JniRuntime.cached_class(b"android/view/ViewGroup") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = @JniRuntime.Args::make(0)
  m_view_group_super_on_attached_to_window.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  @JniRuntime.check_jni()
}

///|
let m_view_group_super_on_detached_from_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"onDetachedFromWindow", b"()V", false,
)

///|
/// Calls `super.onDetachedFromWindow` non-virtually on `android.view.ViewGroup`.
pub fn ViewGroup::super_on_detached_from_window(
  self : ViewGroup,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match @JniRuntime.cached_class(b"android/view/ViewGroup") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = @JniRuntime.Args::make(0)
  m_view_group_super_on_detached_from_window.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  @JniRuntime.check_jni()
}

///|
let m_view_group_super_on_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"onTouchEvent", b"(Landroid/view/MotionEvent;)Z", false,
)

///|
/// Calls `super.onTouchEvent` non-virtually on `android.view.ViewGroup`.
pub fn ViewGroup::super_on_touch_event(
  self : ViewGroup,
  a0 : MotionEvent?,
) -> Bool raise @JniRuntime.JniError {
  let super_cls = match @JniRuntime.cached_class(b"android/view/ViewGroup") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_view_group_super_on_touch_event.borrow_args(1)
  let held0 = match a0 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(0, held0)
  let value = m_view_group_super_on_touch_event.invoke_nonvirtual_bool(
    self.0,
    super_cls,
    args,
  )
  m_view_group_super_on_touch_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_view_group_super_on_size_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"onSizeChanged", b"(IIII)V", false,
)

///|
/// Calls `super.onSizeChanged` non-virtually on `android.view.ViewGroup`.
pub fn ViewGroup::super_on_size_changed(
  self : ViewGroup,
  a0 : Int32,
  a1 : Int32,
  a2 : Int32,
  a3 : Int32,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match @JniRuntime.cached_class(b"android/view/ViewGroup") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_view_group_super_on_size_changed.borrow_args(4)
  args.set_i32(0, a0)
  args.set_i32(1, a1)
  args.set_i32(2, a2)
  args.set_i32(3, a3)
  m_view_group_super_on_size_changed.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  m_view_group_super_on_size_changed.release_args()
  @JniRuntime.check_jni()
}

///|
let m_view_group_super_on_draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"onDraw", b"(Landroid/graphics/Canvas;)V", false,
)

///|
/// Calls `super.onDraw` non-virtually on `android.view.ViewGroup`.
pub fn ViewGroup::super_on_draw(
  self : ViewGroup,
  a0 : @AndroidGraphics.Canvas,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match @JniRuntime.cached_class(b"android/view/ViewGroup") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_view_group_super_on_draw.borrow_args(1)
  let held0 = a0.as_jobject()
  args.set_obj(0, held0)
  m_view_group_super_on_draw.invoke_nonvirtual_void(self.0, super_cls, args)
  m_view_group_super_on_draw.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

///|
let m_view_group_super_on_measure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup", b"onMeasure", b"(II)V", false,
)

///|
/// Calls `super.onMeasure` non-virtually on `android.view.ViewGroup`.
pub fn ViewGroup::super_on_measure(
  self : ViewGroup,
  a0 : Int32,
  a1 : Int32,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match @JniRuntime.cached_class(b"android/view/ViewGroup") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_view_group_super_on_measure.borrow_args(2)
  args.set_i32(0, a0)
  args.set_i32(1, a1)
  m_view_group_super_on_measure.invoke_nonvirtual_void(self.0, super_cls, args)
  m_view_group_super_on_measure.release_args()
  @JniRuntime.check_jni()
}

///|
/// Calls `super.onInterceptTouchEvent`.
impl ViewGroupImpl with fn on_intercept_touch_event(_self, host, a0) {
  ViewGroup::super_on_intercept_touch_event(host, a0)
}

///|
/// Calls `super.dispatchDraw`.
impl ViewGroupImpl with fn dispatch_draw(_self, host, a0) {
  ViewGroup::super_dispatch_draw(host, a0)
}

///|
/// Java already ran `super.onAttachedToWindow`.
impl ViewGroupImpl with fn on_attached_to_window(_self, _host) {
  ()
}

///|
/// Java already ran `super.onDetachedFromWindow`.
impl ViewGroupImpl with fn on_detached_from_window(_self, _host) {
  ()
}

///|
/// Calls `super.onTouchEvent`.
impl ViewGroupImpl with fn on_touch_event(_self, host, a0) {
  ViewGroup::super_on_touch_event(host, a0)
}

///|
/// Calls `super.onSizeChanged`.
impl ViewGroupImpl with fn on_size_changed(_self, host, a0, a1, a2, a3) {
  ViewGroup::super_on_size_changed(host, a0, a1, a2, a3)
}

///|
/// Calls `super.onDraw`.
impl ViewGroupImpl with fn on_draw(_self, host, a0) {
  ViewGroup::super_on_draw(host, a0)
}

///|
/// Calls `super.onMeasure`.
impl ViewGroupImpl with fn on_measure(_self, host, a0, a1) {
  ViewGroup::super_on_measure(host, a0, a1)
}

///|
fn dispatch_view_group_impl(
  target : &ViewGroupImpl,
  obj : @JniRuntime.JObject,
  key : String,
  args : Array[@JniRuntime.JObject?],
) -> @JniRuntime.JObject? raise {
  ignore(args)
  let host : ViewGroup = ViewGroup::from_jobject(obj)
  match key {
    "on_intercept_touch_event" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(MotionEvent::from_jobject(obj))
      }
      Some(@JniRuntime.box_bool(target.on_intercept_touch_event(host, a0)))
    }
    "dispatch_draw" => {
      let a0 = match args[1] {
        None => {
          @JniRuntime.abort_null()
          @AndroidGraphics.Canvas::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => @AndroidGraphics.Canvas::from_jobject(obj)
      }
      target.dispatch_draw(host, a0)
      None
    }
    "on_attached_to_window" => {
      target.on_attached_to_window(host)
      None
    }
    "on_detached_from_window" => {
      target.on_detached_from_window(host)
      None
    }
    "on_layout" => {
      let a0 = @JniRuntime.unbox_bool(args[1])
      let a1 = @JniRuntime.unbox_int(args[2])
      let a2 = @JniRuntime.unbox_int(args[3])
      let a3 = @JniRuntime.unbox_int(args[4])
      let a4 = @JniRuntime.unbox_int(args[5])
      target.on_layout(host, a0, a1, a2, a3, a4)
      None
    }
    "on_touch_event" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(MotionEvent::from_jobject(obj))
      }
      Some(@JniRuntime.box_bool(target.on_touch_event(host, a0)))
    }
    "on_size_changed" => {
      let a0 = @JniRuntime.unbox_int(args[1])
      let a1 = @JniRuntime.unbox_int(args[2])
      let a2 = @JniRuntime.unbox_int(args[3])
      let a3 = @JniRuntime.unbox_int(args[4])
      target.on_size_changed(host, a0, a1, a2, a3)
      None
    }
    "on_draw" => {
      let a0 = match args[1] {
        None => {
          @JniRuntime.abort_null()
          @AndroidGraphics.Canvas::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => @AndroidGraphics.Canvas::from_jobject(obj)
      }
      target.on_draw(host, a0)
      None
    }
    "on_measure" => {
      let a0 = @JniRuntime.unbox_int(args[1])
      let a1 = @JniRuntime.unbox_int(args[2])
      target.on_measure(host, a0, a1)
      None
    }
    _ => None
  }
}

///|
fn dispatch_view_group_impl_fast(
  target : &ViewGroupImpl,
  obj : @JniRuntime.JObject,
  key : String,
  obj0 : @JniRuntime.JObject?,
  a0 : Int32,
  a1 : Int32,
  a2 : Int32,
  a3 : Int32,
  a4 : Int32,
) -> Int32 raise {
  ignore(obj0)
  ignore(a0)
  ignore(a1)
  ignore(a2)
  ignore(a3)
  ignore(a4)
  let host : ViewGroup = ViewGroup::from_jobject(obj)
  match key {
    "on_intercept_touch_event" => {
      let arg0 = match obj0 {
        None => None
        Some(obj) => Some(MotionEvent::from_jobject(obj))
      }
      if target.on_intercept_touch_event(host, arg0) {
        1
      } else {
        0
      }
    }
    "dispatch_draw" => {
      let arg0 = match obj0 {
        None => {
          @JniRuntime.abort_null()
          @AndroidGraphics.Canvas::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => @AndroidGraphics.Canvas::from_jobject(obj)
      }
      target.dispatch_draw(host, arg0)
      0
    }
    "on_attached_to_window" => {
      target.on_attached_to_window(host)
      0
    }
    "on_detached_from_window" => {
      target.on_detached_from_window(host)
      0
    }
    "on_layout" => {
      target.on_layout(host, a0 != 0, a1, a2, a3, a4)
      0
    }
    "on_touch_event" => {
      let arg0 = match obj0 {
        None => None
        Some(obj) => Some(MotionEvent::from_jobject(obj))
      }
      if target.on_touch_event(host, arg0) {
        1
      } else {
        0
      }
    }
    "on_size_changed" => {
      target.on_size_changed(host, a0, a1, a2, a3)
      0
    }
    "on_draw" => {
      let arg0 = match obj0 {
        None => {
          @JniRuntime.abort_null()
          @AndroidGraphics.Canvas::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => @AndroidGraphics.Canvas::from_jobject(obj)
      }
      target.on_draw(host, arg0)
      0
    }
    "on_measure" => {
      target.on_measure(host, a0, a1)
      0
    }
    _ => 0
  }
}

///|
let m_view_group_impl_new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"mbt/sub/android/view/ViewGroup", b"<init>", b"(JLandroid/content/Context;)V",
  false,
)

///|
/// A new `mbt.sub.android.view.ViewGroup` whose overridden methods call `target`.
/// The Java object owns `target`: it is released after the object is
/// collected. Keep a `JWeak`, not the object itself, inside `target`.
pub fn ViewGroup::from_impl(
  target : &ViewGroupImpl,
  context : @AndroidContent.Context,
) -> ViewGroup raise @JniRuntime.JniError {
  let handle = @JniRuntime.pin_override_fast(
    (obj, key, args) => dispatch_view_group_impl(target, obj, key, args),
    (obj, key, obj0, a0, a1, a2, a3, a4) => {
      dispatch_view_group_impl_fast(target, obj, key, obj0, a0, a1, a2, a3, a4)
    },
  )
  let args = @JniRuntime.Args::make(2)
  args.set_i64(0, handle)
  let held0 = context.as_jobject()
  args.set_obj(1, held0)
  let made = m_view_group_impl_new.invoke_new(args)
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => ViewGroup::from_jobject(obj)
    None => {
      @JniRuntime.drop_override(handle)
      @JniRuntime.check_jni()
      raise @JniRuntime.JniError::Missing
    }
  }
}

///|
let m_view_group_impl_new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"mbt/sub/android/view/ViewGroup", b"<init>", b"(JLandroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// A new `mbt.sub.android.view.ViewGroup` whose overridden methods call `target`.
/// The Java object owns `target`: it is released after the object is
/// collected. Keep a `JWeak`, not the object itself, inside `target`.
pub fn ViewGroup::from_impl_context_attribute_set(
  target : &ViewGroupImpl,
  context : @AndroidContent.Context,
  attrs : @AndroidUtil.AttributeSet,
) -> ViewGroup raise @JniRuntime.JniError {
  let handle = @JniRuntime.pin_override_fast(
    (obj, key, args) => dispatch_view_group_impl(target, obj, key, args),
    (obj, key, obj0, a0, a1, a2, a3, a4) => {
      dispatch_view_group_impl_fast(target, obj, key, obj0, a0, a1, a2, a3, a4)
    },
  )
  let args = @JniRuntime.Args::make(3)
  args.set_i64(0, handle)
  let held0 = context.as_jobject()
  args.set_obj(1, held0)
  let held1 = attrs.as_jobject()
  args.set_obj(2, held1)
  let made = m_view_group_impl_new_context_attribute_set.invoke_new(args)
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ViewGroup::from_jobject(obj)
    None => {
      @JniRuntime.drop_override(handle)
      @JniRuntime.check_jni()
      raise @JniRuntime.JniError::Missing
    }
  }
}

///|
let m_view_group_impl_new_context_attribute_set_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"mbt/sub/android/view/ViewGroup", b"<init>", b"(JLandroid/content/Context;Landroid/util/AttributeSet;I)V",
  false,
)

///|
/// A new `mbt.sub.android.view.ViewGroup` whose overridden methods call `target`.
/// The Java object owns `target`: it is released after the object is
/// collected. Keep a `JWeak`, not the object itself, inside `target`.
pub fn ViewGroup::from_impl_context_attribute_set_int(
  target : &ViewGroupImpl,
  context : @AndroidContent.Context,
  attrs : @AndroidUtil.AttributeSet,
  def_style_attr : Int32,
) -> ViewGroup raise @JniRuntime.JniError {
  let handle = @JniRuntime.pin_override_fast(
    (obj, key, args) => dispatch_view_group_impl(target, obj, key, args),
    (obj, key, obj0, a0, a1, a2, a3, a4) => {
      dispatch_view_group_impl_fast(target, obj, key, obj0, a0, a1, a2, a3, a4)
    },
  )
  let args = @JniRuntime.Args::make(4)
  args.set_i64(0, handle)
  let held0 = context.as_jobject()
  args.set_obj(1, held0)
  let held1 = attrs.as_jobject()
  args.set_obj(2, held1)
  args.set_i32(3, def_style_attr)
  let made = m_view_group_impl_new_context_attribute_set_int.invoke_new(args)
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ViewGroup::from_jobject(obj)
    None => {
      @JniRuntime.drop_override(handle)
      @JniRuntime.check_jni()
      raise @JniRuntime.JniError::Missing
    }
  }
}

///|
let m_view_group_impl_new_context_attribute_set_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"mbt/sub/android/view/ViewGroup", b"<init>", b"(JLandroid/content/Context;Landroid/util/AttributeSet;II)V",
  false,
)

///|
/// A new `mbt.sub.android.view.ViewGroup` whose overridden methods call `target`.
/// The Java object owns `target`: it is released after the object is
/// collected. Keep a `JWeak`, not the object itself, inside `target`.
pub fn ViewGroup::from_impl_context_attribute_set_int_int(
  target : &ViewGroupImpl,
  context : @AndroidContent.Context,
  attrs : @AndroidUtil.AttributeSet,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> ViewGroup raise @JniRuntime.JniError {
  let handle = @JniRuntime.pin_override_fast(
    (obj, key, args) => dispatch_view_group_impl(target, obj, key, args),
    (obj, key, obj0, a0, a1, a2, a3, a4) => {
      dispatch_view_group_impl_fast(target, obj, key, obj0, a0, a1, a2, a3, a4)
    },
  )
  let args = @JniRuntime.Args::make(5)
  args.set_i64(0, handle)
  let held0 = context.as_jobject()
  args.set_obj(1, held0)
  let held1 = attrs.as_jobject()
  args.set_obj(2, held1)
  args.set_i32(3, def_style_attr)
  args.set_i32(4, def_style_res)
  let made = m_view_group_impl_new_context_attribute_set_int_int.invoke_new(
    args,
  )
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ViewGroup::from_jobject(obj)
    None => {
      @JniRuntime.drop_override(handle)
      @JniRuntime.check_jni()
      raise @JniRuntime.JniError::Missing
    }
  }
}

///|
/// Java code that creates `mbt.sub.android.view.ViewGroup` itself (WorkManager, FragmentManager,
/// a manifest entry) gets its MoonBit side from `make`. One factory per class:
/// raises `JniError` (`IllegalStateException`) when one is registered already;
/// use `ViewGroup::replace_impl_factory` to swap it.
pub fn ViewGroup::register_impl_factory(
  make : (ViewGroup) -> &ViewGroupImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.register_override_factory("mbt/sub/android/view/ViewGroup", obj => {
    let target = make(ViewGroup::from_jobject(obj))
    @JniRuntime.pin_override_fast(
      (stub, key, args) => dispatch_view_group_impl(target, stub, key, args),
      (stub, key, obj0, a0, a1, a2, a3, a4) => {
        dispatch_view_group_impl_fast(
          target, stub, key, obj0, a0, a1, a2, a3, a4,
        )
      },
    )
  })
}

///|
/// Installs `make` as the factory of `mbt.sub.android.view.ViewGroup`, replacing an earlier one
/// (or registering the first). A Java constructor already running the old
/// factory finishes with it; the old factory is released after.
pub fn ViewGroup::replace_impl_factory(
  make : (ViewGroup) -> &ViewGroupImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.replace_override_factory("mbt/sub/android/view/ViewGroup", obj => {
    let target = make(ViewGroup::from_jobject(obj))
    @JniRuntime.pin_override_fast(
      (stub, key, args) => dispatch_view_group_impl(target, stub, key, args),
      (stub, key, obj0, a0, a1, a2, a3, a4) => {
        dispatch_view_group_impl_fast(
          target, stub, key, obj0, a0, a1, a2, a3, a4,
        )
      },
    )
  })
}

///|
/// `mbt.sub.android.view.ViewGroup`, for `Class` arguments and manifests.
pub fn ViewGroup::impl_class_name() -> String {
  "mbt.sub.android.view.ViewGroup"
}
