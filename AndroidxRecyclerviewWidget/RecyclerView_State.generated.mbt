///|
/// Contains useful information about the current RecyclerView state like target scroll position or view focus.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.State>
/// java: androidx.recyclerview.widget.RecyclerView$State
pub struct RecyclerView_State(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecyclerView_State with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_State with fn from_jobject(obj) {
  RecyclerView_State(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_State with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/RecyclerView$State")
}

///|
pub impl Eq for RecyclerView_State with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RecyclerView_State with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecyclerView_State with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecyclerView_State with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecyclerView_State with Eq::{equal, not_equal}

///|
pub extend RecyclerView_State with Hash::{hash_combine, hash}

///|
pub extend RecyclerView_State with Show::{output, to_string}

///|
pub impl @debug.Debug for RecyclerView_State with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RecyclerView_State",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecyclerView_State with @debug.Debug::{to_repr}

///|
pub(open) trait IsRecyclerView_State {
  fn as_recycler_view_state(Self) -> RecyclerView_State
}

///|
pub impl IsRecyclerView_State for RecyclerView_State with fn as_recycler_view_state(
  self,
) {
  self
}

///|
pub extend RecyclerView_State with IsRecyclerView_State::{
  as_recycler_view_state,
}

///|
pub impl @JavaLang.IsObject for RecyclerView_State with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecyclerView_State with @JavaLang.IsObject::{as_object}

///|
let m_recycler_view_state__did_structure_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$State", b"didStructureChange", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.State#didStructureChange()>
pub fn RecyclerView_State::did_structure_change(
  self : RecyclerView_State,
) -> Bool {
  let value = m_recycler_view_state__did_structure_change.invoke_bool_0(self.0)
  value
}

///|
let m_recycler_view_state__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$State", b"get", b"(I)Ljava/lang/Object;",
  false,
)

///|
/// Gets the Object mapped from the specified id, or null if no such data exists.
/// signature: <T:Ljava/lang/Object;>(I)TT;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.State#get(int)>
pub fn RecyclerView_State::get(
  self : RecyclerView_State,
  resource_id : Int32,
) -> @JavaLang.Object? {
  let value = m_recycler_view_state__get.invoke_obj_i32(self.0, resource_id)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_recycler_view_state__has_target_scroll_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$State", b"hasTargetScrollPosition",
  b"()Z", false,
)

///|
/// Returns if current scroll has a target position.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.State#hasTargetScrollPosition()>
pub fn RecyclerView_State::has_target_scroll_position(
  self : RecyclerView_State,
) -> Bool {
  let value = m_recycler_view_state__has_target_scroll_position.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_recycler_view_state__is_measuring : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$State", b"isMeasuring", b"()Z", false,
)

///|
/// Returns true if the RecyclerView is currently measuring the layout.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.State#isMeasuring()>
pub fn RecyclerView_State::is_measuring(self : RecyclerView_State) -> Bool {
  let value = m_recycler_view_state__is_measuring.invoke_bool_0(self.0)
  value
}

///|
let m_recycler_view_state__is_pre_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$State", b"isPreLayout", b"()Z", false,
)

///|
/// Returns true if the `RecyclerView` is in the pre-layout step where it is having its `LayoutManager` layout items where they will be at the beginning of a set of predictive item animations.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.State#isPreLayout()>
pub fn RecyclerView_State::is_pre_layout(self : RecyclerView_State) -> Bool {
  let value = m_recycler_view_state__is_pre_layout.invoke_bool_0(self.0)
  value
}

///|
let m_recycler_view_state__item_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$State", b"getItemCount", b"()I", false,
)

///|
/// Returns the total number of items that can be laid out.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.State#getItemCount()>
pub fn RecyclerView_State::item_count(self : RecyclerView_State) -> Int32 {
  let value = m_recycler_view_state__item_count.invoke_i32_0(self.0)
  value
}

///|
let m_recycler_view_state__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$State", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.State#State()>
pub fn RecyclerView_State::new() -> RecyclerView_State {
  let made = m_recycler_view_state__new.invoke_new_0()
  match made {
    Some(obj) => RecyclerView_State::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RecyclerView_State::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_recycler_view_state__put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$State", b"put", b"(ILjava/lang/Object;)V",
  false,
)

///|
/// Adds a mapping from the specified id to the specified value, replacing the previous mapping from the specified key if there was one.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.State#put(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] RecyclerView_State::put(
  self : RecyclerView_State,
  resource_id : Int32,
  data : T,
) -> Unit {
  m_recycler_view_state__put.invoke_void_i32_obj(
    self.0,
    resource_id,
    data.as_object().as_jobject(),
  )
}

///|
let m_recycler_view_state__remaining_scroll_horizontal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$State", b"getRemainingScrollHorizontal",
  b"()I", false,
)

///|
/// Returns remaining horizontal scroll distance of an ongoing scroll animation(fling/ smoothScrollTo/SmoothScroller) in pixels.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.State#getRemainingScrollHorizontal()>
pub fn RecyclerView_State::remaining_scroll_horizontal(
  self : RecyclerView_State,
) -> Int32 {
  let value = m_recycler_view_state__remaining_scroll_horizontal.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_recycler_view_state__remaining_scroll_vertical : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$State", b"getRemainingScrollVertical",
  b"()I", false,
)

///|
/// Returns remaining vertical scroll distance of an ongoing scroll animation(fling/ smoothScrollTo/SmoothScroller) in pixels.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.State#getRemainingScrollVertical()>
pub fn RecyclerView_State::remaining_scroll_vertical(
  self : RecyclerView_State,
) -> Int32 {
  let value = m_recycler_view_state__remaining_scroll_vertical.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_recycler_view_state__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$State", b"remove", b"(I)V", false,
)

///|
/// Removes the mapping from the specified id, if there was any.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.State#remove(int)>
pub fn RecyclerView_State::remove(
  self : RecyclerView_State,
  resource_id : Int32,
) -> Unit {
  m_recycler_view_state__remove.invoke_void_i32(self.0, resource_id)
}

///|
let m_recycler_view_state__target_scroll_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$State", b"getTargetScrollPosition",
  b"()I", false,
)

///|
/// If scroll is triggered to make a certain item visible, this value will return the adapter index of that item.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.State#getTargetScrollPosition()>
pub fn RecyclerView_State::target_scroll_position(
  self : RecyclerView_State,
) -> Int32 {
  let value = m_recycler_view_state__target_scroll_position.invoke_i32_0(self.0)
  value
}

///|
let m_recycler_view_state__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$State", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.State#toString()>
pub fn RecyclerView_State::to_string_(self : RecyclerView_State) -> String? {
  let value = m_recycler_view_state__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_recycler_view_state__will_run_predictive_animations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$State", b"willRunPredictiveAnimations",
  b"()Z", false,
)

///|
/// Returns whether RecyclerView will run predictive animations in this layout pass or not.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.State#willRunPredictiveAnimations()>
pub fn RecyclerView_State::will_run_predictive_animations(
  self : RecyclerView_State,
) -> Bool {
  let value = m_recycler_view_state__will_run_predictive_animations.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_recycler_view_state__will_run_simple_animations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$State", b"willRunSimpleAnimations",
  b"()Z", false,
)

///|
/// Returns whether RecyclerView will run simple animations in this layout pass or not.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.State#willRunSimpleAnimations()>
pub fn RecyclerView_State::will_run_simple_animations(
  self : RecyclerView_State,
) -> Bool {
  let value = m_recycler_view_state__will_run_simple_animations.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] RecyclerView_State::cast(
  obj : T,
) -> RecyclerView_State? {
  @JniRuntime.cast(obj.as_jobject())
}
