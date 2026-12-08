///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputBinding>
/// java: android.view.inputmethod.InputBinding
pub struct InputBinding(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InputBinding with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InputBinding with fn from_jobject(obj) {
  InputBinding(obj)
}

///|
pub impl @JniRuntime.JavaObject for InputBinding with fn static_class_name() {
  Some(b"android/view/inputmethod/InputBinding")
}

///|
pub impl Eq for InputBinding with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InputBinding with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InputBinding with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InputBinding with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InputBinding with Eq::{equal, not_equal}

///|
pub extend InputBinding with Hash::{hash_combine, hash}

///|
pub extend InputBinding with Show::{output, to_string}

///|
pub impl @debug.Debug for InputBinding with fn to_repr(self) {
  @debug.Repr::opaque_("InputBinding", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend InputBinding with @debug.Debug::{to_repr}

///|
pub(open) trait IsInputBinding {
  fn as_input_binding(Self) -> InputBinding
}

///|
pub impl IsInputBinding for InputBinding with fn as_input_binding(self) {
  self
}

///|
pub extend InputBinding with IsInputBinding::{as_input_binding}

///|
pub impl @AndroidOs.IsParcelable for InputBinding with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend InputBinding with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for InputBinding with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InputBinding with @JavaLang.IsObject::{as_object}

///|
let f_input_binding__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/InputBinding", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/inputmethod/InputBinding;>;
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputBinding#CREATOR>
pub fn InputBinding::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_input_binding__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_input_binding__connection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputBinding", b"getConnection", b"()Landroid/view/inputmethod/InputConnection;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputBinding#getConnection()>
pub fn InputBinding::connection(self : InputBinding) -> InputConnection? {
  let value = m_input_binding__connection.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(InputConnection::from_jobject(obj))
  }
}

///|
let m_input_binding__connection_token : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputBinding", b"getConnectionToken", b"()Landroid/os/IBinder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputBinding#getConnectionToken()>
pub fn InputBinding::connection_token(
  self : InputBinding,
) -> @AndroidOs.IBinder? {
  let value = m_input_binding__connection_token.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.IBinder::from_jobject(obj))
  }
}

///|
let m_input_binding__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputBinding", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputBinding#describeContents()>
pub fn InputBinding::describe_contents(self : InputBinding) -> Int32 {
  let value = m_input_binding__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_input_binding__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputBinding", b"<init>", b"(Landroid/view/inputmethod/InputConnection;Landroid/view/inputmethod/InputBinding;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputBinding#InputBinding(android.view.inputmethod.InputConnection,%20android.view.inputmethod.InputBinding)>
pub fn[T0 : IsInputConnection, T1 : IsInputBinding] InputBinding::new(
  conn : T0,
  binding : T1,
) -> InputBinding {
  let args = m_input_binding__new.borrow_args(2)
  let held0 = conn.as_input_connection().as_jobject()
  args.set_obj(0, held0)
  let held1 = binding.as_input_binding().as_jobject()
  args.set_obj(1, held1)
  let made = m_input_binding__new.invoke_new(args)
  m_input_binding__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => InputBinding::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InputBinding::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_input_binding__new_i_binder_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputBinding", b"<init>", b"(Landroid/view/inputmethod/InputConnection;Landroid/os/IBinder;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputBinding#InputBinding(android.view.inputmethod.InputConnection,%20android.os.IBinder,%20int,%20int)>
pub fn[T0 : IsInputConnection, T1 : @AndroidOs.IsIBinder] InputBinding::new_i_binder_int_int(
  conn : T0,
  conn_token : T1,
  uid : Int32,
  pid : Int32,
) -> InputBinding {
  let args = m_input_binding__new_i_binder_int_int.borrow_args(4)
  let held0 = conn.as_input_connection().as_jobject()
  args.set_obj(0, held0)
  let held1 = conn_token.as_i_binder().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, uid)
  args.set_i32(3, pid)
  let made = m_input_binding__new_i_binder_int_int.invoke_new(args)
  m_input_binding__new_i_binder_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => InputBinding::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InputBinding::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_input_binding__pid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputBinding", b"getPid", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputBinding#getPid()>
pub fn InputBinding::pid(self : InputBinding) -> Int32 {
  let value = m_input_binding__pid.invoke_i32_0(self.0)
  value
}

///|
let m_input_binding__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputBinding", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputBinding#toString()>
pub fn InputBinding::to_string_(self : InputBinding) -> String? {
  let value = m_input_binding__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_input_binding__uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputBinding", b"getUid", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputBinding#getUid()>
pub fn InputBinding::uid(self : InputBinding) -> Int32 {
  let value = m_input_binding__uid.invoke_i32_0(self.0)
  value
}

///|
let m_input_binding__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputBinding", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputBinding#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] InputBinding::write_to_parcel(
  self : InputBinding,
  dest : T,
  flags : Int32,
) -> Unit {
  m_input_binding__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] InputBinding::cast(obj : T) -> InputBinding? {
  @JniRuntime.cast(obj.as_jobject())
}
