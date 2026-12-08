///|
/// Reference to a Handler, which others can use to send messages to it.
/// Docs: <https://developer.android.com/reference/android/os/Messenger>
/// java: android.os.Messenger
pub struct Messenger(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Messenger with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Messenger with fn from_jobject(obj) {
  Messenger(obj)
}

///|
pub impl @JniRuntime.JavaObject for Messenger with fn static_class_name() {
  Some(b"android/os/Messenger")
}

///|
pub impl Eq for Messenger with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Messenger with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Messenger with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Messenger with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Messenger with Eq::{equal, not_equal}

///|
pub extend Messenger with Hash::{hash_combine, hash}

///|
pub extend Messenger with Show::{output, to_string}

///|
pub impl @debug.Debug for Messenger with fn to_repr(self) {
  @debug.Repr::opaque_("Messenger", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Messenger with @debug.Debug::{to_repr}

///|
pub(open) trait IsMessenger {
  fn as_messenger(Self) -> Messenger
}

///|
pub impl IsMessenger for Messenger with fn as_messenger(self) {
  self
}

///|
pub extend Messenger with IsMessenger::{as_messenger}

///|
pub impl IsParcelable for Messenger with fn as_parcelable(self) {
  Parcelable::from_jobject(self.0)
}

///|
pub extend Messenger with IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for Messenger with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Messenger with @JavaLang.IsObject::{as_object}

///|
let f_messenger__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Messenger", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/os/Messenger;>;
/// Docs: <https://developer.android.com/reference/android/os/Messenger#CREATOR>
pub fn Messenger::get_creator() -> Parcelable_Creator[@JniRuntime.JObject] {
  match f_messenger__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_messenger__binder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Messenger", b"getBinder", b"()Landroid/os/IBinder;", false,
)

///|
/// Retrieve the IBinder that this Messenger is using to communicate with its associated Handler.
/// Docs: <https://developer.android.com/reference/android/os/Messenger#getBinder()>
pub fn Messenger::binder(self : Messenger) -> IBinder? {
  let value = m_messenger__binder.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(IBinder::from_jobject(obj))
  }
}

///|
let m_messenger__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Messenger", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Messenger#describeContents()>
pub fn Messenger::describe_contents(self : Messenger) -> Int32 {
  let value = m_messenger__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_messenger__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Messenger", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Comparison operator on two Messenger objects, such that true is returned then they both point to the same Handler.
/// Docs: <https://developer.android.com/reference/android/os/Messenger#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Messenger::equals(
  self : Messenger,
  other_obj : T?,
) -> Bool {
  let held0 = match other_obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_messenger__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_messenger__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Messenger", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Messenger#hashCode()>
pub fn Messenger::hash_code(self : Messenger) -> Int32 {
  let value = m_messenger__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_messenger__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Messenger", b"<init>", b"(Landroid/os/Handler;)V", false,
)

///|
/// Create a new Messenger pointing to the given Handler.
/// Docs: <https://developer.android.com/reference/android/os/Messenger#Messenger(android.os.Handler)>
pub fn[T : IsHandler] Messenger::new(target : T) -> Messenger {
  let made = m_messenger__new.invoke_new_obj(target.as_handler().as_jobject())
  match made {
    Some(obj) => Messenger::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Messenger::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_messenger__new_i_binder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Messenger", b"<init>", b"(Landroid/os/IBinder;)V", false,
)

///|
/// Create a Messenger from a raw IBinder, which had previously been retrieved with `#getBinder`.
/// Docs: <https://developer.android.com/reference/android/os/Messenger#Messenger(android.os.IBinder)>
pub fn[T : IsIBinder] Messenger::new_i_binder(target : T) -> Messenger {
  let made = m_messenger__new_i_binder.invoke_new_obj(
    target.as_i_binder().as_jobject(),
  )
  match made {
    Some(obj) => Messenger::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Messenger::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_messenger__read_messenger_or_null_from_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Messenger", b"readMessengerOrNullFromParcel", b"(Landroid/os/Parcel;)Landroid/os/Messenger;",
  true,
)

///|
/// Convenience function for reading either a Messenger or null pointer from a Parcel.
/// Docs: <https://developer.android.com/reference/android/os/Messenger#readMessengerOrNullFromParcel(android.os.Parcel)>
pub fn[T : IsParcel] Messenger::read_messenger_or_null_from_parcel(
  in_ : T,
) -> Messenger? {
  let value = m_messenger__read_messenger_or_null_from_parcel.invoke_static_obj_obj(
    in_.as_parcel().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Messenger::from_jobject(obj))
  }
}

///|
let m_messenger__send : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Messenger", b"send", b"(Landroid/os/Message;)V", false,
)

///|
/// Send a Message to this Messenger's Handler.
/// Docs: <https://developer.android.com/reference/android/os/Messenger#send(android.os.Message)>
pub fn[T : IsMessage] Messenger::send(
  self : Messenger,
  message : T,
) -> Unit raise @JniRuntime.JniError {
  m_messenger__send.invoke_void_obj(self.0, message.as_message().as_jobject())
  @JniRuntime.check_jni()
}

///|
let m_messenger__write_messenger_or_null_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Messenger", b"writeMessengerOrNullToParcel", b"(Landroid/os/Messenger;Landroid/os/Parcel;)V",
  true,
)

///|
/// Convenience function for writing either a Messenger or null pointer to a Parcel.
/// Docs: <https://developer.android.com/reference/android/os/Messenger#writeMessengerOrNullToParcel(android.os.Messenger,%20android.os.Parcel)>
pub fn[T0 : IsMessenger, T1 : IsParcel] Messenger::write_messenger_or_null_to_parcel(
  messenger : T0,
  out : T1,
) -> Unit {
  let args = m_messenger__write_messenger_or_null_to_parcel.borrow_args(2)
  let held0 = messenger.as_messenger().as_jobject()
  args.set_obj(0, held0)
  let held1 = out.as_parcel().as_jobject()
  args.set_obj(1, held1)
  m_messenger__write_messenger_or_null_to_parcel.invoke_static_void(args)
  m_messenger__write_messenger_or_null_to_parcel.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_messenger__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Messenger", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Messenger#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : IsParcel] Messenger::write_to_parcel(
  self : Messenger,
  out : T,
  flags : Int32,
) -> Unit {
  m_messenger__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Messenger::cast(obj : T) -> Messenger? {
  @JniRuntime.cast(obj.as_jobject())
}
