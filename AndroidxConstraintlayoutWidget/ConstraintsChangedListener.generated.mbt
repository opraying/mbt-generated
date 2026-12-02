/// Added in 2.0
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintsChangedListener>
/// java: androidx.constraintlayout.widget.ConstraintsChangedListener
pub struct ConstraintsChangedListener(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ConstraintsChangedListener with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ConstraintsChangedListener with from_jobject(obj) {
  ConstraintsChangedListener(obj)
}

pub impl @JniRuntime.JavaObject for ConstraintsChangedListener with static_class_name() {
  Some(b"androidx/constraintlayout/widget/ConstraintsChangedListener")
}

pub impl Eq for ConstraintsChangedListener with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ConstraintsChangedListener with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ConstraintsChangedListener with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ConstraintsChangedListener with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ConstraintsChangedListener with Eq::{equal, not_equal}

pub extend ConstraintsChangedListener with Hash::{hash_combine, hash}

pub extend ConstraintsChangedListener with Show::{output, to_string}

pub impl @debug.Debug for ConstraintsChangedListener with to_repr(self) {
  @debug.Repr::opaque_("ConstraintsChangedListener", @debug.Repr::literal(self.0.to_string()))
}

pub extend ConstraintsChangedListener with @debug.Debug::{to_repr}

pub(open) trait IsConstraintsChangedListener {
  as_constraints_changed_listener(Self) -> ConstraintsChangedListener
}

pub impl IsConstraintsChangedListener for ConstraintsChangedListener with as_constraints_changed_listener(self) {
  self
}

pub extend ConstraintsChangedListener with IsConstraintsChangedListener::{as_constraints_changed_listener}

pub impl @JavaLang.IsObject for ConstraintsChangedListener with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ConstraintsChangedListener with @JavaLang.IsObject::{as_object}

let m_constraints_changed_listener__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintsChangedListener", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintsChangedListener#ConstraintsChangedListener()>
pub fn ConstraintsChangedListener::new() -> ConstraintsChangedListener {
  let made = m_constraints_changed_listener__new.invoke_new_0()
  match made {
    Some(obj) => ConstraintsChangedListener::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConstraintsChangedListener::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_constraints_changed_listener__post_layout_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintsChangedListener", b"postLayoutChange", b"(II)V", false)
/// called after layout happens
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintsChangedListener#postLayoutChange(int,%20int)>
pub fn ConstraintsChangedListener::post_layout_change(self : ConstraintsChangedListener, state_id : Int, constraint_id : Int) -> Unit {
  let args = m_constraints_changed_listener__post_layout_change.borrow_args(2)
  args.set_i32(0, state_id)
  args.set_i32(1, constraint_id)
  m_constraints_changed_listener__post_layout_change.invoke_void(self.0, args)
  m_constraints_changed_listener__post_layout_change.release_args()
}

let m_constraints_changed_listener__pre_layout_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/ConstraintsChangedListener", b"preLayoutChange", b"(II)V", false)
/// called before layout happens
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintsChangedListener#preLayoutChange(int,%20int)>
pub fn ConstraintsChangedListener::pre_layout_change(self : ConstraintsChangedListener, state_id : Int, constraint_id : Int) -> Unit {
  let args = m_constraints_changed_listener__pre_layout_change.borrow_args(2)
  args.set_i32(0, state_id)
  args.set_i32(1, constraint_id)
  m_constraints_changed_listener__pre_layout_change.invoke_void(self.0, args)
  m_constraints_changed_listener__pre_layout_change.release_args()
}

pub fn[T : @JniRuntime.JavaObject] ConstraintsChangedListener::cast(obj : T) -> ConstraintsChangedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

