///|
/// Docs: <https://developer.android.com/reference/android/animation/LayoutTransition.TransitionListener>
/// java: android.animation.LayoutTransition$TransitionListener
pub struct LayoutTransition_TransitionListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutTransition_TransitionListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutTransition_TransitionListener with fn from_jobject(
  obj,
) {
  LayoutTransition_TransitionListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutTransition_TransitionListener with fn static_class_name() {
  Some(b"android/animation/LayoutTransition$TransitionListener")
}

///|
pub impl Eq for LayoutTransition_TransitionListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutTransition_TransitionListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutTransition_TransitionListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutTransition_TransitionListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutTransition_TransitionListener with Eq::{equal, not_equal}

///|
pub extend LayoutTransition_TransitionListener with Hash::{hash_combine, hash}

///|
pub extend LayoutTransition_TransitionListener with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutTransition_TransitionListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutTransition_TransitionListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutTransition_TransitionListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutTransition_TransitionListener {
  fn as_layout_transition_transition_listener(Self) -> LayoutTransition_TransitionListener
}

///|
pub impl IsLayoutTransition_TransitionListener for LayoutTransition_TransitionListener with fn as_layout_transition_transition_listener(
  self,
) {
  self
}

///|
pub extend LayoutTransition_TransitionListener with IsLayoutTransition_TransitionListener::{
  as_layout_transition_transition_listener,
}

///|
pub impl @JavaLang.IsObject for LayoutTransition_TransitionListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutTransition_TransitionListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_transition_transition_listener__end_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/LayoutTransition$TransitionListener", b"endTransition", b"(Landroid/animation/LayoutTransition;Landroid/view/ViewGroup;Landroid/view/View;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/LayoutTransition.TransitionListener#endTransition(android.animation.LayoutTransition,%20android.view.ViewGroup,%20android.view.View,%20int)>
pub fn[
  T0 : IsLayoutTransition,
  T1 : @AndroidView.IsViewGroup,
  T2 : @AndroidView.IsView,
] LayoutTransition_TransitionListener::end_transition(
  self : LayoutTransition_TransitionListener,
  arg0 : T0,
  arg1 : T1,
  arg2 : T2,
  arg3 : Int32,
) -> Unit {
  let args = m_layout_transition_transition_listener__end_transition.borrow_args(
    4,
  )
  let held0 = arg0.as_layout_transition().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_view_group().as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_view().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, arg3)
  m_layout_transition_transition_listener__end_transition.invoke_void(
    self.0,
    args,
  )
  m_layout_transition_transition_listener__end_transition.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_layout_transition_transition_listener__start_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/LayoutTransition$TransitionListener", b"startTransition", b"(Landroid/animation/LayoutTransition;Landroid/view/ViewGroup;Landroid/view/View;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/LayoutTransition.TransitionListener#startTransition(android.animation.LayoutTransition,%20android.view.ViewGroup,%20android.view.View,%20int)>
pub fn[
  T0 : IsLayoutTransition,
  T1 : @AndroidView.IsViewGroup,
  T2 : @AndroidView.IsView,
] LayoutTransition_TransitionListener::start_transition(
  self : LayoutTransition_TransitionListener,
  arg0 : T0,
  arg1 : T1,
  arg2 : T2,
  arg3 : Int32,
) -> Unit {
  let args = m_layout_transition_transition_listener__start_transition.borrow_args(
    4,
  )
  let held0 = arg0.as_layout_transition().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_view_group().as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_view().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, arg3)
  m_layout_transition_transition_listener__start_transition.invoke_void(
    self.0,
    args,
  )
  m_layout_transition_transition_listener__start_transition.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutTransition_TransitionListener::cast(
  obj : T,
) -> LayoutTransition_TransitionListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.animation.LayoutTransition$TransitionListener`.
pub fn LayoutTransition_TransitionListener::implement(
  start_transition? : (
    LayoutTransition?,
    @AndroidView.ViewGroup?,
    @AndroidView.View?,
    Int32,
  ) -> Unit raise?,
  end_transition? : (
    LayoutTransition?,
    @AndroidView.ViewGroup?,
    @AndroidView.View?,
    Int32,
  ) -> Unit raise?,
) -> LayoutTransition_TransitionListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/animation/LayoutTransition$TransitionListener"],
    (__sig, __args) => {
      if __sig ==
        "startTransition(Landroid/animation/LayoutTransition;Landroid/view/ViewGroup;Landroid/view/View;I)V" &&
        __args.length() >= 4 {
        match start_transition {
          None => None
          Some(__cb) => {
            let __a0 : LayoutTransition? = match __args[0] {
              None => None
              Some(obj) => Some(LayoutTransition::from_jobject(obj))
            }
            let __a1 : @AndroidView.ViewGroup? = match __args[1] {
              None => None
              Some(obj) => Some(@AndroidView.ViewGroup::from_jobject(obj))
            }
            let __a2 : @AndroidView.View? = match __args[2] {
              None => None
              Some(obj) => Some(@AndroidView.View::from_jobject(obj))
            }
            let __a3 = @JniRuntime.unbox_int(__args[3])
            __cb(__a0, __a1, __a2, __a3)
            None
          }
        }
      } else if __sig ==
        "endTransition(Landroid/animation/LayoutTransition;Landroid/view/ViewGroup;Landroid/view/View;I)V" &&
        __args.length() >= 4 {
        match end_transition {
          None => None
          Some(__cb) => {
            let __a0 : LayoutTransition? = match __args[0] {
              None => None
              Some(obj) => Some(LayoutTransition::from_jobject(obj))
            }
            let __a1 : @AndroidView.ViewGroup? = match __args[1] {
              None => None
              Some(obj) => Some(@AndroidView.ViewGroup::from_jobject(obj))
            }
            let __a2 : @AndroidView.View? = match __args[2] {
              None => None
              Some(obj) => Some(@AndroidView.View::from_jobject(obj))
            }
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
  LayoutTransition_TransitionListener::from_jobject(__proxy)
}
