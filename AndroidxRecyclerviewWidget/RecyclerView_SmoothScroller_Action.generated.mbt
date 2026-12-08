///|
/// Holds information about a smooth scroll request by a `SmoothScroller`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller.Action>
/// java: androidx.recyclerview.widget.RecyclerView$SmoothScroller$Action
pub struct RecyclerView_SmoothScroller_Action(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecyclerView_SmoothScroller_Action with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_SmoothScroller_Action with fn from_jobject(
  obj,
) {
  RecyclerView_SmoothScroller_Action(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_SmoothScroller_Action with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/RecyclerView$SmoothScroller$Action")
}

///|
pub impl Eq for RecyclerView_SmoothScroller_Action with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RecyclerView_SmoothScroller_Action with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecyclerView_SmoothScroller_Action with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecyclerView_SmoothScroller_Action with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecyclerView_SmoothScroller_Action with Eq::{equal, not_equal}

///|
pub extend RecyclerView_SmoothScroller_Action with Hash::{hash_combine, hash}

///|
pub extend RecyclerView_SmoothScroller_Action with Show::{output, to_string}

///|
pub impl @debug.Debug for RecyclerView_SmoothScroller_Action with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RecyclerView_SmoothScroller_Action",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecyclerView_SmoothScroller_Action with @debug.Debug::{to_repr}

///|
pub(open) trait IsRecyclerView_SmoothScroller_Action {
  fn as_recycler_view_smooth_scroller_action(Self) -> RecyclerView_SmoothScroller_Action
}

///|
pub impl IsRecyclerView_SmoothScroller_Action for RecyclerView_SmoothScroller_Action with fn as_recycler_view_smooth_scroller_action(
  self,
) {
  self
}

///|
pub extend RecyclerView_SmoothScroller_Action with IsRecyclerView_SmoothScroller_Action::{
  as_recycler_view_smooth_scroller_action,
}

///|
pub impl @JavaLang.IsObject for RecyclerView_SmoothScroller_Action with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecyclerView_SmoothScroller_Action with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller.Action#UNDEFINED_DURATION>
pub const RecyclerView_SmoothScroller_Action_UNDEFINED_DURATION : Int32 = -2147483648

///|
let m_recycler_view_smooth_scroller_action__duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$SmoothScroller$Action", b"getDuration",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller.Action#getDuration()>
pub fn RecyclerView_SmoothScroller_Action::duration(
  self : RecyclerView_SmoothScroller_Action,
) -> Int32 {
  let value = m_recycler_view_smooth_scroller_action__duration.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_recycler_view_smooth_scroller_action__dx : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$SmoothScroller$Action", b"getDx", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller.Action#getDx()>
pub fn RecyclerView_SmoothScroller_Action::dx(
  self : RecyclerView_SmoothScroller_Action,
) -> Int32 {
  let value = m_recycler_view_smooth_scroller_action__dx.invoke_i32_0(self.0)
  value
}

///|
let m_recycler_view_smooth_scroller_action__dy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$SmoothScroller$Action", b"getDy", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller.Action#getDy()>
pub fn RecyclerView_SmoothScroller_Action::dy(
  self : RecyclerView_SmoothScroller_Action,
) -> Int32 {
  let value = m_recycler_view_smooth_scroller_action__dy.invoke_i32_0(self.0)
  value
}

///|
let m_recycler_view_smooth_scroller_action__interpolator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$SmoothScroller$Action", b"getInterpolator",
  b"()Landroid/view/animation/Interpolator;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller.Action#getInterpolator()>
pub fn RecyclerView_SmoothScroller_Action::interpolator(
  self : RecyclerView_SmoothScroller_Action,
) -> @AndroidViewAnimation.Interpolator? {
  let value = m_recycler_view_smooth_scroller_action__interpolator.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidViewAnimation.Interpolator::from_jobject(obj))
  }
}

///|
let m_recycler_view_smooth_scroller_action__jump_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$SmoothScroller$Action", b"jumpTo",
  b"(I)V", false,
)

///|
/// Instead of specifying pixels to scroll, use the target position to jump using `RecyclerView#scrollToPosition(int)`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller.Action#jumpTo(int)>
pub fn RecyclerView_SmoothScroller_Action::jump_to(
  self : RecyclerView_SmoothScroller_Action,
  target_position : Int32,
) -> Unit {
  m_recycler_view_smooth_scroller_action__jump_to.invoke_void_i32(
    self.0,
    target_position,
  )
}

///|
let m_recycler_view_smooth_scroller_action__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$SmoothScroller$Action", b"<init>",
  b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller.Action#Action(int,%20int)>
pub fn RecyclerView_SmoothScroller_Action::new(
  dx : Int32,
  dy : Int32,
) -> RecyclerView_SmoothScroller_Action {
  let args = m_recycler_view_smooth_scroller_action__new.borrow_args(2)
  args.set_i32(0, dx)
  args.set_i32(1, dy)
  let made = m_recycler_view_smooth_scroller_action__new.invoke_new(args)
  m_recycler_view_smooth_scroller_action__new.release_args()
  match made {
    Some(obj) => RecyclerView_SmoothScroller_Action::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RecyclerView_SmoothScroller_Action::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_recycler_view_smooth_scroller_action__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$SmoothScroller$Action", b"<init>",
  b"(III)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller.Action#Action(int,%20int,%20int)>
pub fn RecyclerView_SmoothScroller_Action::new_int(
  dx : Int32,
  dy : Int32,
  duration : Int32,
) -> RecyclerView_SmoothScroller_Action {
  let args = m_recycler_view_smooth_scroller_action__new_int.borrow_args(3)
  args.set_i32(0, dx)
  args.set_i32(1, dy)
  args.set_i32(2, duration)
  let made = m_recycler_view_smooth_scroller_action__new_int.invoke_new(args)
  m_recycler_view_smooth_scroller_action__new_int.release_args()
  match made {
    Some(obj) => RecyclerView_SmoothScroller_Action::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RecyclerView_SmoothScroller_Action::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_recycler_view_smooth_scroller_action__new_int_interpolator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$SmoothScroller$Action", b"<init>",
  b"(IIILandroid/view/animation/Interpolator;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller.Action#Action(int,%20int,%20int,%20android.view.animation.Interpolator)>
pub fn[T : @AndroidViewAnimation.IsInterpolator] RecyclerView_SmoothScroller_Action::new_int_interpolator(
  dx : Int32,
  dy : Int32,
  duration : Int32,
  interpolator : T?,
) -> RecyclerView_SmoothScroller_Action {
  let args = m_recycler_view_smooth_scroller_action__new_int_interpolator.borrow_args(
    4,
  )
  args.set_i32(0, dx)
  args.set_i32(1, dy)
  args.set_i32(2, duration)
  let held3 = match interpolator {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_interpolator().as_jobject()
  }
  args.set_obj(3, held3)
  let made = m_recycler_view_smooth_scroller_action__new_int_interpolator.invoke_new(
    args,
  )
  m_recycler_view_smooth_scroller_action__new_int_interpolator.release_args()
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => RecyclerView_SmoothScroller_Action::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RecyclerView_SmoothScroller_Action::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_recycler_view_smooth_scroller_action__set_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$SmoothScroller$Action", b"setDuration",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller.Action#setDuration(int)>
pub fn RecyclerView_SmoothScroller_Action::set_duration(
  self : RecyclerView_SmoothScroller_Action,
  duration : Int32,
) -> Unit {
  m_recycler_view_smooth_scroller_action__set_duration.invoke_void_i32(
    self.0,
    duration,
  )
}

///|
let m_recycler_view_smooth_scroller_action__set_dx : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$SmoothScroller$Action", b"setDx", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller.Action#setDx(int)>
pub fn RecyclerView_SmoothScroller_Action::set_dx(
  self : RecyclerView_SmoothScroller_Action,
  dx : Int32,
) -> Unit {
  m_recycler_view_smooth_scroller_action__set_dx.invoke_void_i32(self.0, dx)
}

///|
let m_recycler_view_smooth_scroller_action__set_dy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$SmoothScroller$Action", b"setDy", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller.Action#setDy(int)>
pub fn RecyclerView_SmoothScroller_Action::set_dy(
  self : RecyclerView_SmoothScroller_Action,
  dy : Int32,
) -> Unit {
  m_recycler_view_smooth_scroller_action__set_dy.invoke_void_i32(self.0, dy)
}

///|
let m_recycler_view_smooth_scroller_action__set_interpolator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$SmoothScroller$Action", b"setInterpolator",
  b"(Landroid/view/animation/Interpolator;)V", false,
)

///|
/// Sets the interpolator to calculate scroll steps
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller.Action#setInterpolator(android.view.animation.Interpolator)>
pub fn[T : @AndroidViewAnimation.IsInterpolator] RecyclerView_SmoothScroller_Action::set_interpolator(
  self : RecyclerView_SmoothScroller_Action,
  interpolator : T?,
) -> Unit {
  let held0 = match interpolator {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_interpolator().as_jobject()
  }
  m_recycler_view_smooth_scroller_action__set_interpolator.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_recycler_view_smooth_scroller_action__update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$SmoothScroller$Action", b"update",
  b"(IIILandroid/view/animation/Interpolator;)V", false,
)

///|
/// Updates the action with given parameters.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller.Action#update(int,%20int,%20int,%20android.view.animation.Interpolator)>
pub fn[T : @AndroidViewAnimation.IsInterpolator] RecyclerView_SmoothScroller_Action::update(
  self : RecyclerView_SmoothScroller_Action,
  dx : Int32,
  dy : Int32,
  duration : Int32,
  interpolator : T?,
) -> Unit {
  let args = m_recycler_view_smooth_scroller_action__update.borrow_args(4)
  args.set_i32(0, dx)
  args.set_i32(1, dy)
  args.set_i32(2, duration)
  let held3 = match interpolator {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_interpolator().as_jobject()
  }
  args.set_obj(3, held3)
  m_recycler_view_smooth_scroller_action__update.invoke_void(self.0, args)
  m_recycler_view_smooth_scroller_action__update.release_args()
  @JniRuntime.keepalive(held3)
}

///|
pub fn[T : @JniRuntime.JavaObject] RecyclerView_SmoothScroller_Action::cast(
  obj : T,
) -> RecyclerView_SmoothScroller_Action? {
  @JniRuntime.cast(obj.as_jobject())
}
