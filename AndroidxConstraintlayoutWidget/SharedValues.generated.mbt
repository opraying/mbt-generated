/// Shared values
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/SharedValues>
/// java: androidx.constraintlayout.widget.SharedValues
pub struct SharedValues(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for SharedValues with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for SharedValues with from_jobject(obj) {
  SharedValues(obj)
}

pub impl @JniRuntime.JavaObject for SharedValues with static_class_name() {
  Some(b"androidx/constraintlayout/widget/SharedValues")
}

pub impl Eq for SharedValues with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for SharedValues with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for SharedValues with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend SharedValues with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend SharedValues with Eq::{equal, not_equal}

pub extend SharedValues with Hash::{hash_combine, hash}

pub extend SharedValues with Show::{output, to_string}

pub impl @debug.Debug for SharedValues with to_repr(self) {
  @debug.Repr::opaque_("SharedValues", @debug.Repr::literal(self.0.to_string()))
}

pub extend SharedValues with @debug.Debug::{to_repr}

pub(open) trait IsSharedValues {
  as_shared_values(Self) -> SharedValues
}

pub impl IsSharedValues for SharedValues with as_shared_values(self) {
  self
}

pub extend SharedValues with IsSharedValues::{as_shared_values}

pub impl @JavaLang.IsObject for SharedValues with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend SharedValues with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/SharedValues#UNSET>
pub const SharedValues_UNSET : Int = -1

let m_shared_values__add_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/SharedValues", b"addListener", b"(ILandroidx/constraintlayout/widget/SharedValues$SharedValuesListener;)V", false)
/// Add a listener for a key
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/SharedValues#addListener(int,%20androidx.constraintlayout.widget.SharedValues.SharedValuesListener)>
pub fn[T : IsSharedValues_SharedValuesListener] SharedValues::add_listener(self : SharedValues, key : Int, listener : T) -> Unit {
  let args = m_shared_values__add_listener.borrow_args(2)
  args.set_i32(0, key)
  let held1 = listener.as_shared_values_shared_values_listener().as_jobject()
  args.set_obj(1, held1)
  m_shared_values__add_listener.invoke_void(self.0, args)
  m_shared_values__add_listener.release_args()
  @JniRuntime.keepalive(held1)
}

let m_shared_values__clear_listeners : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/SharedValues", b"clearListeners", b"()V", false)
/// remove all listeners
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/SharedValues#clearListeners()>
pub fn SharedValues::clear_listeners(self : SharedValues) -> Unit {
  m_shared_values__clear_listeners.invoke_void_0(self.0)
}

let m_shared_values__fire_new_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/SharedValues", b"fireNewValue", b"(II)V", false)
/// notify that value has changed
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/SharedValues#fireNewValue(int,%20int)>
pub fn SharedValues::fire_new_value(self : SharedValues, key : Int, value : Int) -> Unit {
  let args = m_shared_values__fire_new_value.borrow_args(2)
  args.set_i32(0, key)
  args.set_i32(1, value)
  m_shared_values__fire_new_value.invoke_void(self.0, args)
  m_shared_values__fire_new_value.release_args()
}

let m_shared_values__get_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/SharedValues", b"getValue", b"(I)I", false)
/// get the value from the map
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/SharedValues#getValue(int)>
pub fn SharedValues::get_value(self : SharedValues, key : Int) -> Int {
  let value = m_shared_values__get_value.invoke_i32_i32(self.0, key)
  value
}

let m_shared_values__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/SharedValues", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/SharedValues#SharedValues()>
pub fn SharedValues::new() -> SharedValues {
  let made = m_shared_values__new.invoke_new_0()
  match made {
    Some(obj) => SharedValues::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SharedValues::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_shared_values__remove_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/SharedValues", b"removeListener", b"(Landroidx/constraintlayout/widget/SharedValues$SharedValuesListener;)V", false)
/// Remove a listener
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/SharedValues#removeListener(androidx.constraintlayout.widget.SharedValues.SharedValuesListener)>
pub fn[T : IsSharedValues_SharedValuesListener] SharedValues::remove_listener(self : SharedValues, listener : T) -> Unit {
  m_shared_values__remove_listener.invoke_void_obj(self.0, listener.as_shared_values_shared_values_listener().as_jobject())
}

let m_shared_values__remove_listener_int_shared_values_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/constraintlayout/widget/SharedValues", b"removeListener", b"(ILandroidx/constraintlayout/widget/SharedValues$SharedValuesListener;)V", false)
/// Remove listener for a key (will not be removed for other keys)
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/SharedValues#removeListener(int,%20androidx.constraintlayout.widget.SharedValues.SharedValuesListener)>
pub fn[T : IsSharedValues_SharedValuesListener] SharedValues::remove_listener_int_shared_values_listener(self : SharedValues, key : Int, listener : T) -> Unit {
  let args = m_shared_values__remove_listener_int_shared_values_listener.borrow_args(2)
  args.set_i32(0, key)
  let held1 = listener.as_shared_values_shared_values_listener().as_jobject()
  args.set_obj(1, held1)
  m_shared_values__remove_listener_int_shared_values_listener.invoke_void(self.0, args)
  m_shared_values__remove_listener_int_shared_values_listener.release_args()
  @JniRuntime.keepalive(held1)
}

pub fn[T : @JniRuntime.JavaObject] SharedValues::cast(obj : T) -> SharedValues? {
  @JniRuntime.cast(obj.as_jobject())
}

