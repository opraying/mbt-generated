///|
/// interface for listeners
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/SharedValues.SharedValuesListener>
/// java: androidx.constraintlayout.widget.SharedValues$SharedValuesListener
pub struct SharedValues_SharedValuesListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SharedValues_SharedValuesListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SharedValues_SharedValuesListener with fn from_jobject(
  obj,
) {
  SharedValues_SharedValuesListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for SharedValues_SharedValuesListener with fn static_class_name() {
  Some(b"androidx/constraintlayout/widget/SharedValues$SharedValuesListener")
}

///|
pub impl Eq for SharedValues_SharedValuesListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SharedValues_SharedValuesListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SharedValues_SharedValuesListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SharedValues_SharedValuesListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SharedValues_SharedValuesListener with Eq::{equal, not_equal}

///|
pub extend SharedValues_SharedValuesListener with Hash::{hash_combine, hash}

///|
pub extend SharedValues_SharedValuesListener with Show::{output, to_string}

///|
pub impl @debug.Debug for SharedValues_SharedValuesListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "SharedValues_SharedValuesListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SharedValues_SharedValuesListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsSharedValues_SharedValuesListener {
  fn as_shared_values_shared_values_listener(Self) -> SharedValues_SharedValuesListener
}

///|
pub impl IsSharedValues_SharedValuesListener for SharedValues_SharedValuesListener with fn as_shared_values_shared_values_listener(
  self,
) {
  self
}

///|
pub extend SharedValues_SharedValuesListener with IsSharedValues_SharedValuesListener::{
  as_shared_values_shared_values_listener,
}

///|
pub impl @JavaLang.IsObject for SharedValues_SharedValuesListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SharedValues_SharedValuesListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_shared_values_shared_values_listener__on_new_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/SharedValues$SharedValuesListener", b"onNewValue",
  b"(III)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/SharedValues.SharedValuesListener#onNewValue(int,%20int,%20int)>
pub fn SharedValues_SharedValuesListener::on_new_value(
  self : SharedValues_SharedValuesListener,
  key : Int32,
  new_value : Int32,
  old_value : Int32,
) -> Unit {
  let args = m_shared_values_shared_values_listener__on_new_value.borrow_args(3)
  args.set_i32(0, key)
  args.set_i32(1, new_value)
  args.set_i32(2, old_value)
  m_shared_values_shared_values_listener__on_new_value.invoke_void(self.0, args)
  m_shared_values_shared_values_listener__on_new_value.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] SharedValues_SharedValuesListener::cast(
  obj : T,
) -> SharedValues_SharedValuesListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.constraintlayout.widget.SharedValues$SharedValuesListener.onNewValue`.
pub fn SharedValues_SharedValuesListener::implement(
  on_new_value : (Int32, Int32, Int32) -> Unit raise?,
) -> SharedValues_SharedValuesListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/constraintlayout/widget/SharedValues$SharedValuesListener"],
    (__sig, __args) => {
      if __sig == "onNewValue(III)V" && __args.length() >= 3 {
        let __a0 = @JniRuntime.unbox_int(__args[0])
        let __a1 = @JniRuntime.unbox_int(__args[1])
        let __a2 = @JniRuntime.unbox_int(__args[2])
        on_new_value(__a0, __a1, __a2)
        None
      } else {
        None
      }
    },
  )
  SharedValues_SharedValuesListener::from_jobject(__proxy)
}
