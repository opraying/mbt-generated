///|
/// This interface should be implemented by `android.view.ViewGroup ViewGroup` subclasses that wish to support scrolling operations delegated by a nested child view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent>
/// java: androidx.core.view.NestedScrollingParent
pub struct NestedScrollingParent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NestedScrollingParent with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NestedScrollingParent with fn from_jobject(
  obj,
) {
  NestedScrollingParent(obj)
}

///|
pub impl @JniRuntime.JavaObject for NestedScrollingParent with fn static_class_name() {
  Some(b"androidx/core/view/NestedScrollingParent")
}

///|
pub impl Eq for NestedScrollingParent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NestedScrollingParent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NestedScrollingParent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NestedScrollingParent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NestedScrollingParent with Eq::{equal, not_equal}

///|
pub extend NestedScrollingParent with Hash::{hash_combine, hash}

///|
pub extend NestedScrollingParent with Show::{output, to_string}

///|
pub impl @debug.Debug for NestedScrollingParent with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NestedScrollingParent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NestedScrollingParent with @debug.Debug::{to_repr}

///|
pub(open) trait IsNestedScrollingParent {
  fn as_nested_scrolling_parent(Self) -> NestedScrollingParent
}

///|
pub impl IsNestedScrollingParent for NestedScrollingParent with fn as_nested_scrolling_parent(
  self,
) {
  self
}

///|
pub extend NestedScrollingParent with IsNestedScrollingParent::{
  as_nested_scrolling_parent,
}

///|
pub impl @JavaLang.IsObject for NestedScrollingParent with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NestedScrollingParent with @JavaLang.IsObject::{as_object}

///|
let m_nested_scrolling_parent__nested_scroll_axes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/NestedScrollingParent", b"getNestedScrollAxes", b"()I", false,
)

///|
/// Return the current axes of nested scrolling for this NestedScrollingParent.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent#getNestedScrollAxes()>
pub fn NestedScrollingParent::nested_scroll_axes(
  self : NestedScrollingParent,
) -> Int32 {
  let value = m_nested_scrolling_parent__nested_scroll_axes.invoke_i32_0(self.0)
  value
}

///|
let m_nested_scrolling_parent__on_nested_fling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/NestedScrollingParent", b"onNestedFling", b"(Landroid/view/View;FFZ)Z",
  false,
)

///|
/// Request a fling from a nested scroll.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent#onNestedFling(android.view.View,%20float,%20float,%20boolean)>
pub fn[T : @AndroidView.IsView] NestedScrollingParent::on_nested_fling(
  self : NestedScrollingParent,
  target : T,
  velocity_x : Float,
  velocity_y : Float,
  consumed : Bool,
) -> Bool {
  let args = m_nested_scrolling_parent__on_nested_fling.borrow_args(4)
  let held0 = target.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, velocity_x)
  args.set_f32(2, velocity_y)
  args.set_bool(3, consumed)
  let value = m_nested_scrolling_parent__on_nested_fling.invoke_bool(
    self.0,
    args,
  )
  m_nested_scrolling_parent__on_nested_fling.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_nested_scrolling_parent__on_nested_pre_fling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/NestedScrollingParent", b"onNestedPreFling", b"(Landroid/view/View;FF)Z",
  false,
)

///|
/// React to a nested fling before the target view consumes it.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent#onNestedPreFling(android.view.View,%20float,%20float)>
pub fn[T : @AndroidView.IsView] NestedScrollingParent::on_nested_pre_fling(
  self : NestedScrollingParent,
  target : T,
  velocity_x : Float,
  velocity_y : Float,
) -> Bool {
  let args = m_nested_scrolling_parent__on_nested_pre_fling.borrow_args(3)
  let held0 = target.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, velocity_x)
  args.set_f32(2, velocity_y)
  let value = m_nested_scrolling_parent__on_nested_pre_fling.invoke_bool(
    self.0,
    args,
  )
  m_nested_scrolling_parent__on_nested_pre_fling.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_nested_scrolling_parent__on_nested_pre_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/NestedScrollingParent", b"onNestedPreScroll", b"(Landroid/view/View;II[I)V",
  false,
)

///|
/// React to a nested scroll in progress before the target view consumes a portion of the scroll.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent#onNestedPreScroll(android.view.View,%20int,%20int,%20int[])>
pub fn[T : @AndroidView.IsView] NestedScrollingParent::on_nested_pre_scroll(
  self : NestedScrollingParent,
  target : T,
  dx : Int32,
  dy : Int32,
  consumed : @JniRuntime.JIntArray,
) -> Unit {
  let args = m_nested_scrolling_parent__on_nested_pre_scroll.borrow_args(4)
  let held0 = target.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, dx)
  args.set_i32(2, dy)
  let held3 = consumed.as_jobject()
  args.set_obj(3, held3)
  m_nested_scrolling_parent__on_nested_pre_scroll.invoke_void(self.0, args)
  m_nested_scrolling_parent__on_nested_pre_scroll.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
let m_nested_scrolling_parent__on_nested_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/NestedScrollingParent", b"onNestedScroll", b"(Landroid/view/View;IIII)V",
  false,
)

///|
/// React to a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent#onNestedScroll(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] NestedScrollingParent::on_nested_scroll(
  self : NestedScrollingParent,
  target : T,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
) -> Unit {
  let args = m_nested_scrolling_parent__on_nested_scroll.borrow_args(5)
  let held0 = target.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, dx_consumed)
  args.set_i32(2, dy_consumed)
  args.set_i32(3, dx_unconsumed)
  args.set_i32(4, dy_unconsumed)
  m_nested_scrolling_parent__on_nested_scroll.invoke_void(self.0, args)
  m_nested_scrolling_parent__on_nested_scroll.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_nested_scrolling_parent__on_nested_scroll_accepted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/NestedScrollingParent", b"onNestedScrollAccepted", b"(Landroid/view/View;Landroid/view/View;I)V",
  false,
)

///|
/// React to the successful claiming of a nested scroll operation.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent#onNestedScrollAccepted(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] NestedScrollingParent::on_nested_scroll_accepted(
  self : NestedScrollingParent,
  child : T0,
  target : T1,
  axes : Int32,
) -> Unit {
  let args = m_nested_scrolling_parent__on_nested_scroll_accepted.borrow_args(3)
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = target.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, axes)
  m_nested_scrolling_parent__on_nested_scroll_accepted.invoke_void(self.0, args)
  m_nested_scrolling_parent__on_nested_scroll_accepted.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_nested_scrolling_parent__on_start_nested_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/NestedScrollingParent", b"onStartNestedScroll", b"(Landroid/view/View;Landroid/view/View;I)Z",
  false,
)

///|
/// React to a descendant view initiating a nestable scroll operation, claiming the nested scroll operation if appropriate.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent#onStartNestedScroll(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] NestedScrollingParent::on_start_nested_scroll(
  self : NestedScrollingParent,
  child : T0,
  target : T1,
  axes : Int32,
) -> Bool {
  let args = m_nested_scrolling_parent__on_start_nested_scroll.borrow_args(3)
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = target.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, axes)
  let value = m_nested_scrolling_parent__on_start_nested_scroll.invoke_bool(
    self.0,
    args,
  )
  m_nested_scrolling_parent__on_start_nested_scroll.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_nested_scrolling_parent__on_stop_nested_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/NestedScrollingParent", b"onStopNestedScroll", b"(Landroid/view/View;)V",
  false,
)

///|
/// React to a nested scroll operation ending.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent#onStopNestedScroll(android.view.View)>
pub fn[T : @AndroidView.IsView] NestedScrollingParent::on_stop_nested_scroll(
  self : NestedScrollingParent,
  target : T,
) -> Unit {
  m_nested_scrolling_parent__on_stop_nested_scroll.invoke_void_obj(
    self.0,
    target.as_view().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] NestedScrollingParent::cast(
  obj : T,
) -> NestedScrollingParent? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.view.NestedScrollingParent`.
pub fn NestedScrollingParent::implement(
  on_start_nested_scroll? : (@AndroidView.View, @AndroidView.View, Int32) -> Bool raise?,
  on_nested_scroll_accepted? : (@AndroidView.View, @AndroidView.View, Int32) -> Unit raise?,
  on_stop_nested_scroll? : (@AndroidView.View) -> Unit raise?,
  on_nested_scroll? : (@AndroidView.View, Int32, Int32, Int32, Int32) -> Unit raise?,
  on_nested_pre_scroll? : (
    @AndroidView.View,
    Int32,
    Int32,
    @JniRuntime.JIntArray,
  ) -> Unit raise?,
  on_nested_fling? : (@AndroidView.View, Float, Float, Bool) -> Bool raise?,
  on_nested_pre_fling? : (@AndroidView.View, Float, Float) -> Bool raise?,
  nested_scroll_axes? : () -> Int32 raise?,
) -> NestedScrollingParent raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/view/NestedScrollingParent"],
    (__sig, __args) => {
      if __sig ==
        "onStartNestedScroll(Landroid/view/View;Landroid/view/View;I)Z" &&
        __args.length() >= 3 {
        match on_start_nested_scroll {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : @AndroidView.View = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                @AndroidView.View::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @AndroidView.View::from_jobject(obj)
            }
            let __a1 : @AndroidView.View = match __args[1] {
              None => {
                @JniRuntime.abort_null()
                @AndroidView.View::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @AndroidView.View::from_jobject(obj)
            }
            let __a2 = @JniRuntime.unbox_int(__args[2])
            Some(@JniRuntime.box_bool(__cb(__a0, __a1, __a2)))
          }
        }
      } else if __sig ==
        "onNestedScrollAccepted(Landroid/view/View;Landroid/view/View;I)V" &&
        __args.length() >= 3 {
        match on_nested_scroll_accepted {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidView.View = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                @AndroidView.View::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @AndroidView.View::from_jobject(obj)
            }
            let __a1 : @AndroidView.View = match __args[1] {
              None => {
                @JniRuntime.abort_null()
                @AndroidView.View::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @AndroidView.View::from_jobject(obj)
            }
            let __a2 = @JniRuntime.unbox_int(__args[2])
            __cb(__a0, __a1, __a2)
            None
          }
        }
      } else if __sig == "onStopNestedScroll(Landroid/view/View;)V" &&
        __args.length() >= 1 {
        match on_stop_nested_scroll {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidView.View = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                @AndroidView.View::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @AndroidView.View::from_jobject(obj)
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "onNestedScroll(Landroid/view/View;IIII)V" &&
        __args.length() >= 5 {
        match on_nested_scroll {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidView.View = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                @AndroidView.View::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @AndroidView.View::from_jobject(obj)
            }
            let __a1 = @JniRuntime.unbox_int(__args[1])
            let __a2 = @JniRuntime.unbox_int(__args[2])
            let __a3 = @JniRuntime.unbox_int(__args[3])
            let __a4 = @JniRuntime.unbox_int(__args[4])
            __cb(__a0, __a1, __a2, __a3, __a4)
            None
          }
        }
      } else if __sig == "onNestedPreScroll(Landroid/view/View;II[I)V" &&
        __args.length() >= 4 {
        match on_nested_pre_scroll {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidView.View = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                @AndroidView.View::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @AndroidView.View::from_jobject(obj)
            }
            let __a1 = @JniRuntime.unbox_int(__args[1])
            let __a2 = @JniRuntime.unbox_int(__args[2])
            let __a3 : @JniRuntime.JIntArray = match __args[3] {
              None => {
                @JniRuntime.abort_null()
                @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
            }
            __cb(__a0, __a1, __a2, __a3)
            None
          }
        }
      } else if __sig == "onNestedFling(Landroid/view/View;FFZ)Z" &&
        __args.length() >= 4 {
        match on_nested_fling {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : @AndroidView.View = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                @AndroidView.View::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @AndroidView.View::from_jobject(obj)
            }
            let __a1 = @JniRuntime.unbox_float(__args[1])
            let __a2 = @JniRuntime.unbox_float(__args[2])
            let __a3 = @JniRuntime.unbox_bool(__args[3])
            Some(@JniRuntime.box_bool(__cb(__a0, __a1, __a2, __a3)))
          }
        }
      } else if __sig == "onNestedPreFling(Landroid/view/View;FF)Z" &&
        __args.length() >= 3 {
        match on_nested_pre_fling {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : @AndroidView.View = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                @AndroidView.View::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @AndroidView.View::from_jobject(obj)
            }
            let __a1 = @JniRuntime.unbox_float(__args[1])
            let __a2 = @JniRuntime.unbox_float(__args[2])
            Some(@JniRuntime.box_bool(__cb(__a0, __a1, __a2)))
          }
        }
      } else if __sig == "getNestedScrollAxes()I" {
        match nested_scroll_axes {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => Some(@JniRuntime.box_int(__cb()))
        }
      } else {
        None
      }
    },
  )
  NestedScrollingParent::from_jobject(__proxy)
}
