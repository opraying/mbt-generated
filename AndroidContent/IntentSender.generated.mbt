///|
/// A description of an Intent and target action to perform with it.
/// Docs: <https://developer.android.com/reference/android/content/IntentSender>
/// java: android.content.IntentSender
pub struct IntentSender(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IntentSender with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IntentSender with fn from_jobject(obj) {
  IntentSender(obj)
}

///|
pub impl @JniRuntime.JavaObject for IntentSender with fn static_class_name() {
  Some(b"android/content/IntentSender")
}

///|
pub impl Eq for IntentSender with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IntentSender with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IntentSender with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IntentSender with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IntentSender with Eq::{equal, not_equal}

///|
pub extend IntentSender with Hash::{hash_combine, hash}

///|
pub extend IntentSender with Show::{output, to_string}

///|
pub impl @debug.Debug for IntentSender with fn to_repr(self) {
  @debug.Repr::opaque_("IntentSender", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend IntentSender with @debug.Debug::{to_repr}

///|
pub(open) trait IsIntentSender {
  fn as_intent_sender(Self) -> IntentSender
}

///|
pub impl IsIntentSender for IntentSender with fn as_intent_sender(self) {
  self
}

///|
pub extend IntentSender with IsIntentSender::{as_intent_sender}

///|
pub impl @AndroidOs.IsParcelable for IntentSender with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend IntentSender with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for IntentSender with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IntentSender with @JavaLang.IsObject::{as_object}

///|
let f_intent_sender__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/IntentSender", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/IntentSender;>;
/// Docs: <https://developer.android.com/reference/android/content/IntentSender#CREATOR>
pub fn IntentSender::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_intent_sender__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_intent_sender__creator_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentSender", b"getCreatorPackage", b"()Ljava/lang/String;",
  false,
)

///|
/// Return the package name of the application that created this IntentSender, that is the identity under which you will actually be sending the Intent.
/// Docs: <https://developer.android.com/reference/android/content/IntentSender#getCreatorPackage()>
pub fn IntentSender::creator_package(self : IntentSender) -> String? {
  let value = m_intent_sender__creator_package.invoke_string_0(self.0)
  value
}

///|
let m_intent_sender__creator_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentSender", b"getCreatorUid", b"()I", false,
)

///|
/// Return the uid of the application that created this PendingIntent, that is the identity under which you will actually be sending the Intent.
/// Docs: <https://developer.android.com/reference/android/content/IntentSender#getCreatorUid()>
pub fn IntentSender::creator_uid(self : IntentSender) -> Int32 {
  let value = m_intent_sender__creator_uid.invoke_i32_0(self.0)
  value
}

///|
let m_intent_sender__creator_user_handle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentSender", b"getCreatorUserHandle", b"()Landroid/os/UserHandle;",
  false,
)

///|
/// Return the user handle of the application that created this PendingIntent, that is the user under which you will actually be sending the Intent.
/// Docs: <https://developer.android.com/reference/android/content/IntentSender#getCreatorUserHandle()>
pub fn IntentSender::creator_user_handle(
  self : IntentSender,
) -> @AndroidOs.UserHandle? {
  let value = m_intent_sender__creator_user_handle.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.UserHandle::from_jobject(obj))
  }
}

///|
let m_intent_sender__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentSender", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/IntentSender#describeContents()>
pub fn IntentSender::describe_contents(self : IntentSender) -> Int32 {
  let value = m_intent_sender__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_intent_sender__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentSender", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Comparison operator on two IntentSender objects, such that true is returned then they both represent the same operation from the same package.
/// Docs: <https://developer.android.com/reference/android/content/IntentSender#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] IntentSender::equals(
  self : IntentSender,
  other_obj : T?,
) -> Bool {
  let held0 = match other_obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_intent_sender__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_intent_sender__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentSender", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/IntentSender#hashCode()>
pub fn IntentSender::hash_code(self : IntentSender) -> Int32 {
  let value = m_intent_sender__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_intent_sender__read_intent_sender_or_null_from_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentSender", b"readIntentSenderOrNullFromParcel", b"(Landroid/os/Parcel;)Landroid/content/IntentSender;",
  true,
)

///|
/// Convenience function for reading either a Messenger or null pointer from a Parcel.
/// Docs: <https://developer.android.com/reference/android/content/IntentSender#readIntentSenderOrNullFromParcel(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] IntentSender::read_intent_sender_or_null_from_parcel(
  in_ : T,
) -> IntentSender? {
  let value = m_intent_sender__read_intent_sender_or_null_from_parcel.invoke_static_obj_obj(
    in_.as_parcel().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(IntentSender::from_jobject(obj))
  }
}

///|
let m_intent_sender__send_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentSender", b"sendIntent", b"(Landroid/content/Context;ILandroid/content/Intent;Landroid/content/IntentSender$OnFinished;Landroid/os/Handler;)V",
  false,
)

///|
/// Perform the operation associated with this IntentSender, allowing the caller to specify information about the Intent to use and be notified when the send has completed.
/// Docs: <https://developer.android.com/reference/android/content/IntentSender#sendIntent(android.content.Context,%20int,%20android.content.Intent,%20android.content.IntentSender.OnFinished,%20android.os.Handler)>
pub fn[
  T0 : IsContext,
  T2 : IsIntent,
  T3 : IsIntentSender_OnFinished,
  T4 : @AndroidOs.IsHandler,
] IntentSender::send_intent(
  self : IntentSender,
  context : T0,
  code : Int32,
  intent : T2,
  on_finished : T3,
  handler : T4,
) -> Unit raise @JniRuntime.JniError {
  let args = m_intent_sender__send_intent.borrow_args(5)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, code)
  let held2 = intent.as_intent().as_jobject()
  args.set_obj(2, held2)
  let held3 = on_finished.as_intent_sender_on_finished().as_jobject()
  args.set_obj(3, held3)
  let held4 = handler.as_handler().as_jobject()
  args.set_obj(4, held4)
  m_intent_sender__send_intent.invoke_void(self.0, args)
  m_intent_sender__send_intent.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.check_jni()
}

///|
let m_intent_sender__send_intent_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentSender", b"sendIntent", b"(Landroid/content/Context;ILandroid/content/Intent;Landroid/content/IntentSender$OnFinished;Landroid/os/Handler;Ljava/lang/String;)V",
  false,
)

///|
/// Perform the operation associated with this IntentSender, allowing the caller to specify information about the Intent to use and be notified when the send has completed.
/// Docs: <https://developer.android.com/reference/android/content/IntentSender#sendIntent(android.content.Context,%20int,%20android.content.Intent,%20android.content.IntentSender.OnFinished,%20android.os.Handler,%20java.lang.String)>
pub fn[
  T0 : IsContext,
  T2 : IsIntent,
  T3 : IsIntentSender_OnFinished,
  T4 : @AndroidOs.IsHandler,
] IntentSender::send_intent_string(
  self : IntentSender,
  context : T0,
  code : Int32,
  intent : T2,
  on_finished : T3,
  handler : T4,
  required_permission : String,
) -> Unit raise @JniRuntime.JniError {
  let args = m_intent_sender__send_intent_string.borrow_args(6)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, code)
  let held2 = intent.as_intent().as_jobject()
  args.set_obj(2, held2)
  let held3 = on_finished.as_intent_sender_on_finished().as_jobject()
  args.set_obj(3, held3)
  let held4 = handler.as_handler().as_jobject()
  args.set_obj(4, held4)
  args.set_string(5, required_permission)
  m_intent_sender__send_intent_string.invoke_void(self.0, args)
  args.drop_locals()
  m_intent_sender__send_intent_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.check_jni()
}

///|
let m_intent_sender__target_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentSender", b"getTargetPackage", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/IntentSender#getTargetPackage()>
pub fn IntentSender::target_package(self : IntentSender) -> String? {
  let value = m_intent_sender__target_package.invoke_string_0(self.0)
  value
}

///|
let m_intent_sender__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentSender", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/IntentSender#toString()>
pub fn IntentSender::to_string_(self : IntentSender) -> String? {
  let value = m_intent_sender__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_intent_sender__write_intent_sender_or_null_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentSender", b"writeIntentSenderOrNullToParcel", b"(Landroid/content/IntentSender;Landroid/os/Parcel;)V",
  true,
)

///|
/// Convenience function for writing either a IntentSender or null pointer to a Parcel.
/// Docs: <https://developer.android.com/reference/android/content/IntentSender#writeIntentSenderOrNullToParcel(android.content.IntentSender,%20android.os.Parcel)>
pub fn[T0 : IsIntentSender, T1 : @AndroidOs.IsParcel] IntentSender::write_intent_sender_or_null_to_parcel(
  sender : T0,
  out : T1,
) -> Unit {
  let args = m_intent_sender__write_intent_sender_or_null_to_parcel.borrow_args(
    2,
  )
  let held0 = sender.as_intent_sender().as_jobject()
  args.set_obj(0, held0)
  let held1 = out.as_parcel().as_jobject()
  args.set_obj(1, held1)
  m_intent_sender__write_intent_sender_or_null_to_parcel.invoke_static_void(
    args,
  )
  m_intent_sender__write_intent_sender_or_null_to_parcel.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_intent_sender__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentSender", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/IntentSender#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] IntentSender::write_to_parcel(
  self : IntentSender,
  out : T,
  flags : Int32,
) -> Unit {
  m_intent_sender__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] IntentSender::cast(obj : T) -> IntentSender? {
  @JniRuntime.cast(obj.as_jobject())
}
