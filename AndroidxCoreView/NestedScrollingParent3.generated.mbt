///|
/// This interface should be implemented by `android.view.ViewGroup ViewGroup` subclasses that wish to support scrolling operations delegated by a nested child view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent3>
/// java: androidx.core.view.NestedScrollingParent3
pub struct NestedScrollingParent3(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NestedScrollingParent3 with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NestedScrollingParent3 with fn from_jobject(
  obj,
) {
  NestedScrollingParent3(obj)
}

///|
pub impl @JniRuntime.JavaObject for NestedScrollingParent3 with fn static_class_name() {
  Some(b"androidx/core/view/NestedScrollingParent3")
}

///|
pub impl Eq for NestedScrollingParent3 with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NestedScrollingParent3 with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NestedScrollingParent3 with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NestedScrollingParent3 with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NestedScrollingParent3 with Eq::{equal, not_equal}

///|
pub extend NestedScrollingParent3 with Hash::{hash_combine, hash}

///|
pub extend NestedScrollingParent3 with Show::{output, to_string}

///|
pub impl @debug.Debug for NestedScrollingParent3 with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NestedScrollingParent3",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NestedScrollingParent3 with @debug.Debug::{to_repr}

///|
pub(open) trait IsNestedScrollingParent3 {
  fn as_nested_scrolling_parent3(Self) -> NestedScrollingParent3
}

///|
pub impl IsNestedScrollingParent3 for NestedScrollingParent3 with fn as_nested_scrolling_parent3(
  self,
) {
  self
}

///|
pub extend NestedScrollingParent3 with IsNestedScrollingParent3::{
  as_nested_scrolling_parent3,
}

///|
pub impl IsNestedScrollingParent for NestedScrollingParent3 with fn as_nested_scrolling_parent(
  self,
) {
  NestedScrollingParent::from_jobject(self.0)
}

///|
pub extend NestedScrollingParent3 with IsNestedScrollingParent::{
  as_nested_scrolling_parent,
}

///|
pub impl IsNestedScrollingParent2 for NestedScrollingParent3 with fn as_nested_scrolling_parent2(
  self,
) {
  NestedScrollingParent2::from_jobject(self.0)
}

///|
pub extend NestedScrollingParent3 with IsNestedScrollingParent2::{
  as_nested_scrolling_parent2,
}

///|
pub impl @JavaLang.IsObject for NestedScrollingParent3 with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NestedScrollingParent3 with @JavaLang.IsObject::{as_object}

///|
let m_nested_scrolling_parent3__on_nested_scroll_int_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/NestedScrollingParent3", b"onNestedScroll", b"(Landroid/view/View;IIIII[I)V",
  false,
)

///|
/// React to a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent3#onNestedScroll(android.view.View,%20int,%20int,%20int,%20int,%20int,%20int[])>
pub fn[T : @AndroidView.IsView] NestedScrollingParent3::on_nested_scroll_int_array_int(
  self : NestedScrollingParent3,
  target : T,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
  type_ : Int32,
  consumed : @JniRuntime.JIntArray,
) -> Unit {
  let args = m_nested_scrolling_parent3__on_nested_scroll_int_array_int.borrow_args(
    7,
  )
  let held0 = target.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, dx_consumed)
  args.set_i32(2, dy_consumed)
  args.set_i32(3, dx_unconsumed)
  args.set_i32(4, dy_unconsumed)
  args.set_i32(5, type_)
  let held6 = consumed.as_jobject()
  args.set_obj(6, held6)
  m_nested_scrolling_parent3__on_nested_scroll_int_array_int.invoke_void(
    self.0,
    args,
  )
  m_nested_scrolling_parent3__on_nested_scroll_int_array_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held6)
}

///|
pub fn[T : @JniRuntime.JavaObject] NestedScrollingParent3::cast(
  obj : T,
) -> NestedScrollingParent3? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// React to a descendant view initiating a nestable scroll operation, claiming the nested scroll operation if appropriate.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent2#onStartNestedScroll(android.view.View,%20android.view.View,%20int,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] NestedScrollingParent3::on_start_nested_scroll_int(
  self : NestedScrollingParent3,
  child : T0,
  target : T1,
  axes : Int32,
  type_ : Int32,
) -> Bool {
  self
  .as_nested_scrolling_parent2()
  .on_start_nested_scroll_int(child, target, axes, type_)
}

///|
/// React to the successful claiming of a nested scroll operation.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent2#onNestedScrollAccepted(android.view.View,%20android.view.View,%20int,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] NestedScrollingParent3::on_nested_scroll_accepted_int(
  self : NestedScrollingParent3,
  child : T0,
  target : T1,
  axes : Int32,
  type_ : Int32,
) -> Unit {
  self
  .as_nested_scrolling_parent2()
  .on_nested_scroll_accepted_int(child, target, axes, type_)
}

///|
/// React to a nested scroll operation ending.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent2#onStopNestedScroll(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] NestedScrollingParent3::on_stop_nested_scroll_int(
  self : NestedScrollingParent3,
  target : T,
  type_ : Int32,
) -> Unit {
  self.as_nested_scrolling_parent2().on_stop_nested_scroll_int(target, type_)
}

///|
/// React to a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent2#onNestedScroll(android.view.View,%20int,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] NestedScrollingParent3::on_nested_scroll_int(
  self : NestedScrollingParent3,
  target : T,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
  type_ : Int32,
) -> Unit {
  self
  .as_nested_scrolling_parent2()
  .on_nested_scroll_int(
    target, dx_consumed, dy_consumed, dx_unconsumed, dy_unconsumed, type_,
  )
}

///|
/// React to a nested scroll in progress before the target view consumes a portion of the scroll.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent2#onNestedPreScroll(android.view.View,%20int,%20int,%20int[],%20int)>
pub fn[T : @AndroidView.IsView] NestedScrollingParent3::on_nested_pre_scroll_int(
  self : NestedScrollingParent3,
  target : T,
  dx : Int32,
  dy : Int32,
  consumed : @JniRuntime.JIntArray,
  type_ : Int32,
) -> Unit {
  self
  .as_nested_scrolling_parent2()
  .on_nested_pre_scroll_int(target, dx, dy, consumed, type_)
}

///|
/// React to a descendant view initiating a nestable scroll operation, claiming the nested scroll operation if appropriate.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent#onStartNestedScroll(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] NestedScrollingParent3::on_start_nested_scroll(
  self : NestedScrollingParent3,
  child : T0,
  target : T1,
  axes : Int32,
) -> Bool {
  self.as_nested_scrolling_parent().on_start_nested_scroll(child, target, axes)
}

///|
/// React to the successful claiming of a nested scroll operation.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent#onNestedScrollAccepted(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] NestedScrollingParent3::on_nested_scroll_accepted(
  self : NestedScrollingParent3,
  child : T0,
  target : T1,
  axes : Int32,
) -> Unit {
  self
  .as_nested_scrolling_parent()
  .on_nested_scroll_accepted(child, target, axes)
}

///|
/// React to a nested scroll operation ending.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent#onStopNestedScroll(android.view.View)>
pub fn[T : @AndroidView.IsView] NestedScrollingParent3::on_stop_nested_scroll(
  self : NestedScrollingParent3,
  target : T,
) -> Unit {
  self.as_nested_scrolling_parent().on_stop_nested_scroll(target)
}

///|
/// React to a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent#onNestedScroll(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] NestedScrollingParent3::on_nested_scroll(
  self : NestedScrollingParent3,
  target : T,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
) -> Unit {
  self
  .as_nested_scrolling_parent()
  .on_nested_scroll(
    target, dx_consumed, dy_consumed, dx_unconsumed, dy_unconsumed,
  )
}

///|
/// React to a nested scroll in progress before the target view consumes a portion of the scroll.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent#onNestedPreScroll(android.view.View,%20int,%20int,%20int[])>
pub fn[T : @AndroidView.IsView] NestedScrollingParent3::on_nested_pre_scroll(
  self : NestedScrollingParent3,
  target : T,
  dx : Int32,
  dy : Int32,
  consumed : @JniRuntime.JIntArray,
) -> Unit {
  self
  .as_nested_scrolling_parent()
  .on_nested_pre_scroll(target, dx, dy, consumed)
}

///|
/// Request a fling from a nested scroll.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent#onNestedFling(android.view.View,%20float,%20float,%20boolean)>
pub fn[T : @AndroidView.IsView] NestedScrollingParent3::on_nested_fling(
  self : NestedScrollingParent3,
  target : T,
  velocity_x : Float,
  velocity_y : Float,
  consumed : Bool,
) -> Bool {
  self
  .as_nested_scrolling_parent()
  .on_nested_fling(target, velocity_x, velocity_y, consumed)
}

///|
/// React to a nested fling before the target view consumes it.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent#onNestedPreFling(android.view.View,%20float,%20float)>
pub fn[T : @AndroidView.IsView] NestedScrollingParent3::on_nested_pre_fling(
  self : NestedScrollingParent3,
  target : T,
  velocity_x : Float,
  velocity_y : Float,
) -> Bool {
  self
  .as_nested_scrolling_parent()
  .on_nested_pre_fling(target, velocity_x, velocity_y)
}

///|
/// Return the current axes of nested scrolling for this NestedScrollingParent.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent#getNestedScrollAxes()>
pub fn NestedScrollingParent3::nested_scroll_axes(
  self : NestedScrollingParent3,
) -> Int32 {
  self.as_nested_scrolling_parent().nested_scroll_axes()
}

///|
/// Proxy implementing `androidx.core.view.NestedScrollingParent3`.
pub fn NestedScrollingParent3::implement(
  on_nested_scroll_int_array_int? : (
    @AndroidView.View,
    Int32,
    Int32,
    Int32,
    Int32,
    Int32,
    @JniRuntime.JIntArray,
  ) -> Unit raise?,
  on_start_nested_scroll_int? : (
    @AndroidView.View,
    @AndroidView.View,
    Int32,
    Int32,
  ) -> Bool raise?,
  on_nested_scroll_accepted_int? : (
    @AndroidView.View,
    @AndroidView.View,
    Int32,
    Int32,
  ) -> Unit raise?,
  on_stop_nested_scroll_int? : (@AndroidView.View, Int32) -> Unit raise?,
  on_nested_scroll_int? : (@AndroidView.View, Int32, Int32, Int32, Int32, Int32) -> Unit raise?,
  on_nested_pre_scroll_int? : (
    @AndroidView.View,
    Int32,
    Int32,
    @JniRuntime.JIntArray,
    Int32,
  ) -> Unit raise?,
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
) -> NestedScrollingParent3 raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/view/NestedScrollingParent3"],
    (__sig, __args) => {
      if __sig == "onNestedScroll(Landroid/view/View;IIIII[I)V" &&
        __args.length() >= 7 {
        match on_nested_scroll_int_array_int {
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
            let __a5 = @JniRuntime.unbox_int(__args[5])
            let __a6 : @JniRuntime.JIntArray = match __args[6] {
              None => {
                @JniRuntime.abort_null()
                @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
            }
            __cb(__a0, __a1, __a2, __a3, __a4, __a5, __a6)
            None
          }
        }
      } else if __sig ==
        "onStartNestedScroll(Landroid/view/View;Landroid/view/View;II)Z" &&
        __args.length() >= 4 {
        match on_start_nested_scroll_int {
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
            let __a3 = @JniRuntime.unbox_int(__args[3])
            Some(@JniRuntime.box_bool(__cb(__a0, __a1, __a2, __a3)))
          }
        }
      } else if __sig ==
        "onNestedScrollAccepted(Landroid/view/View;Landroid/view/View;II)V" &&
        __args.length() >= 4 {
        match on_nested_scroll_accepted_int {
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
            let __a3 = @JniRuntime.unbox_int(__args[3])
            __cb(__a0, __a1, __a2, __a3)
            None
          }
        }
      } else if __sig == "onStopNestedScroll(Landroid/view/View;I)V" &&
        __args.length() >= 2 {
        match on_stop_nested_scroll_int {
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
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig == "onNestedScroll(Landroid/view/View;IIIII)V" &&
        __args.length() >= 6 {
        match on_nested_scroll_int {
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
            let __a5 = @JniRuntime.unbox_int(__args[5])
            __cb(__a0, __a1, __a2, __a3, __a4, __a5)
            None
          }
        }
      } else if __sig == "onNestedPreScroll(Landroid/view/View;II[II)V" &&
        __args.length() >= 5 {
        match on_nested_pre_scroll_int {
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
            let __a4 = @JniRuntime.unbox_int(__args[4])
            __cb(__a0, __a1, __a2, __a3, __a4)
            None
          }
        }
      } else if __sig ==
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
  NestedScrollingParent3::from_jobject(__proxy)
}
