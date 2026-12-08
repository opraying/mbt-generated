///|
/// This is the interface to a valued modifier.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.ValueModifier>
/// java: androidx.constraintlayout.widget.ConstraintLayout$ValueModifier
pub struct ConstraintLayout_ValueModifier(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ConstraintLayout_ValueModifier with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConstraintLayout_ValueModifier with fn from_jobject(
  obj,
) {
  ConstraintLayout_ValueModifier(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConstraintLayout_ValueModifier with fn static_class_name() {
  Some(b"androidx/constraintlayout/widget/ConstraintLayout$ValueModifier")
}

///|
pub impl Eq for ConstraintLayout_ValueModifier with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ConstraintLayout_ValueModifier with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConstraintLayout_ValueModifier with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConstraintLayout_ValueModifier with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConstraintLayout_ValueModifier with Eq::{equal, not_equal}

///|
pub extend ConstraintLayout_ValueModifier with Hash::{hash_combine, hash}

///|
pub extend ConstraintLayout_ValueModifier with Show::{output, to_string}

///|
pub impl @debug.Debug for ConstraintLayout_ValueModifier with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ConstraintLayout_ValueModifier",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConstraintLayout_ValueModifier with @debug.Debug::{to_repr}

///|
pub(open) trait IsConstraintLayout_ValueModifier {
  fn as_constraint_layout_value_modifier(Self) -> ConstraintLayout_ValueModifier
}

///|
pub impl IsConstraintLayout_ValueModifier for ConstraintLayout_ValueModifier with fn as_constraint_layout_value_modifier(
  self,
) {
  self
}

///|
pub extend ConstraintLayout_ValueModifier with IsConstraintLayout_ValueModifier::{
  as_constraint_layout_value_modifier,
}

///|
pub impl @JavaLang.IsObject for ConstraintLayout_ValueModifier with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConstraintLayout_ValueModifier with @JavaLang.IsObject::{as_object}

///|
let m_constraint_layout_value_modifier__update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$ValueModifier", b"update",
  b"(IIILandroid/view/View;Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;)Z",
  false,
)

///|
/// if needed in the implementation modify params and return true
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.ValueModifier#update(int,%20int,%20int,%20android.view.View,%20androidx.constraintlayout.widget.ConstraintLayout.LayoutParams)>
pub fn[T3 : @AndroidView.IsView, T4 : IsConstraintLayout_LayoutParams] ConstraintLayout_ValueModifier::update(
  self : ConstraintLayout_ValueModifier,
  width : Int32,
  height : Int32,
  id : Int32,
  view : T3,
  params : T4,
) -> Bool {
  let args = m_constraint_layout_value_modifier__update.borrow_args(5)
  args.set_i32(0, width)
  args.set_i32(1, height)
  args.set_i32(2, id)
  let held3 = view.as_view().as_jobject()
  args.set_obj(3, held3)
  let held4 = params.as_constraint_layout_layout_params().as_jobject()
  args.set_obj(4, held4)
  let value = m_constraint_layout_value_modifier__update.invoke_bool(
    self.0,
    args,
  )
  m_constraint_layout_value_modifier__update.release_args()
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ConstraintLayout_ValueModifier::cast(
  obj : T,
) -> ConstraintLayout_ValueModifier? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.constraintlayout.widget.ConstraintLayout$ValueModifier.update`.
pub fn ConstraintLayout_ValueModifier::implement(
  update : (
    Int32,
    Int32,
    Int32,
    @AndroidView.View?,
    ConstraintLayout_LayoutParams?,
  ) -> Bool raise?,
) -> ConstraintLayout_ValueModifier raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/constraintlayout/widget/ConstraintLayout$ValueModifier"],
    (__sig, __args) => {
      if __sig ==
        "update(IIILandroid/view/View;Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;)Z" &&
        __args.length() >= 5 {
        let __a0 = @JniRuntime.unbox_int(__args[0])
        let __a1 = @JniRuntime.unbox_int(__args[1])
        let __a2 = @JniRuntime.unbox_int(__args[2])
        let __a3 : @AndroidView.View? = match __args[3] {
          None => None
          Some(obj) => Some(@AndroidView.View::from_jobject(obj))
        }
        let __a4 : ConstraintLayout_LayoutParams? = match __args[4] {
          None => None
          Some(obj) => Some(ConstraintLayout_LayoutParams::from_jobject(obj))
        }
        Some(@JniRuntime.box_bool(update(__a0, __a1, __a2, __a3, __a4)))
      } else {
        None
      }
    },
  )
  ConstraintLayout_ValueModifier::from_jobject(__proxy)
}
