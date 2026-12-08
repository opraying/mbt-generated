///|
/// A description of an Intent and target action to perform with it.
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent>
/// java: android.app.PendingIntent
pub struct PendingIntent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PendingIntent with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PendingIntent with fn from_jobject(obj) {
  PendingIntent(obj)
}

///|
pub impl @JniRuntime.JavaObject for PendingIntent with fn static_class_name() {
  Some(b"android/app/PendingIntent")
}

///|
pub impl Eq for PendingIntent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PendingIntent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PendingIntent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PendingIntent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PendingIntent with Eq::{equal, not_equal}

///|
pub extend PendingIntent with Hash::{hash_combine, hash}

///|
pub extend PendingIntent with Show::{output, to_string}

///|
pub impl @debug.Debug for PendingIntent with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PendingIntent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PendingIntent with @debug.Debug::{to_repr}

///|
pub(open) trait IsPendingIntent {
  fn as_pending_intent(Self) -> PendingIntent
}

///|
pub impl IsPendingIntent for PendingIntent with fn as_pending_intent(self) {
  self
}

///|
pub extend PendingIntent with IsPendingIntent::{as_pending_intent}

///|
pub impl @AndroidOs.IsParcelable for PendingIntent with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend PendingIntent with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for PendingIntent with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PendingIntent with @JavaLang.IsObject::{as_object}

///|
let f_pending_intent__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/PendingIntent", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/PendingIntent;>;
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#CREATOR>
pub fn PendingIntent::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_pending_intent__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#FLAG_ALLOW_UNSAFE_IMPLICIT_INTENT>
pub const PendingIntent_FLAG_ALLOW_UNSAFE_IMPLICIT_INTENT : Int32 = 16777216

///|
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#FLAG_CANCEL_CURRENT>
pub const PendingIntent_FLAG_CANCEL_CURRENT : Int32 = 268435456

///|
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#FLAG_IMMUTABLE>
pub const PendingIntent_FLAG_IMMUTABLE : Int32 = 67108864

///|
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#FLAG_MUTABLE>
pub const PendingIntent_FLAG_MUTABLE : Int32 = 33554432

///|
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#FLAG_NO_CREATE>
pub const PendingIntent_FLAG_NO_CREATE : Int32 = 536870912

///|
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#FLAG_ONE_SHOT>
pub const PendingIntent_FLAG_ONE_SHOT : Int32 = 1073741824

///|
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#FLAG_UPDATE_CURRENT>
pub const PendingIntent_FLAG_UPDATE_CURRENT : Int32 = 134217728

///|
let m_pending_intent__cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PendingIntent", b"cancel", b"()V", false,
)

///|
/// Cancel a currently active PendingIntent.
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#cancel()>
pub fn PendingIntent::cancel(self : PendingIntent) -> Unit {
  m_pending_intent__cancel.invoke_void_0(self.0)
}

///|
let m_pending_intent__creator_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PendingIntent", b"getCreatorPackage", b"()Ljava/lang/String;", false,
)

///|
/// Return the package name of the application that created this PendingIntent, that is the identity under which you will actually be sending the Intent.
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#getCreatorPackage()>
pub fn PendingIntent::creator_package(self : PendingIntent) -> String? {
  let value = m_pending_intent__creator_package.invoke_string_0(self.0)
  value
}

///|
let m_pending_intent__creator_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PendingIntent", b"getCreatorUid", b"()I", false,
)

///|
/// Return the uid of the application that created this PendingIntent, that is the identity under which you will actually be sending the Intent.
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#getCreatorUid()>
pub fn PendingIntent::creator_uid(self : PendingIntent) -> Int32 {
  let value = m_pending_intent__creator_uid.invoke_i32_0(self.0)
  value
}

///|
let m_pending_intent__creator_user_handle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PendingIntent", b"getCreatorUserHandle", b"()Landroid/os/UserHandle;",
  false,
)

///|
/// Return the user handle of the application that created this PendingIntent, that is the user under which you will actually be sending the Intent.
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#getCreatorUserHandle()>
pub fn PendingIntent::creator_user_handle(
  self : PendingIntent,
) -> @AndroidOs.UserHandle {
  let value = m_pending_intent__creator_user_handle.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.UserHandle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.UserHandle::from_jobject(obj)
  }
}

///|
let m_pending_intent__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PendingIntent", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#describeContents()>
pub fn PendingIntent::describe_contents(self : PendingIntent) -> Int32 {
  let value = m_pending_intent__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_pending_intent__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PendingIntent", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Comparison operator on two PendingIntent objects, such that true is returned then they both represent the same operation from the same package.
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PendingIntent::equals(
  self : PendingIntent,
  other_obj : T?,
) -> Bool {
  let held0 = match other_obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_pending_intent__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_pending_intent__get_activities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PendingIntent", b"getActivities", b"(Landroid/content/Context;I[Landroid/content/Intent;I)Landroid/app/PendingIntent;",
  true,
)

///|
/// Like `#getActivity(Context, int, Intent, int)`, but allows an array of Intents to be supplied.
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#getActivities(android.content.Context,%20int,%20android.content.Intent[],%20int)>
pub fn[T : @AndroidContent.IsContext] PendingIntent::get_activities(
  context : T,
  request_code : Int32,
  intents : @JniRuntime.JObjectArray[@AndroidContent.Intent],
  flags : Int32,
) -> PendingIntent? {
  let args = m_pending_intent__get_activities.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, request_code)
  let held2 = intents.as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, flags)
  let value = m_pending_intent__get_activities.invoke_static_obj(args)
  m_pending_intent__get_activities.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(PendingIntent::from_jobject(obj))
  }
}

///|
let m_pending_intent__get_activities_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PendingIntent", b"getActivities", b"(Landroid/content/Context;I[Landroid/content/Intent;ILandroid/os/Bundle;)Landroid/app/PendingIntent;",
  true,
)

///|
/// Like `#getActivity(Context, int, Intent, int)`, but allows an array of Intents to be supplied.
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#getActivities(android.content.Context,%20int,%20android.content.Intent[],%20int,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsContext, T4 : @AndroidOs.IsBundle] PendingIntent::get_activities_bundle(
  context : T0,
  request_code : Int32,
  intents : @JniRuntime.JObjectArray[@AndroidContent.Intent],
  flags : Int32,
  options : T4?,
) -> PendingIntent? {
  let args = m_pending_intent__get_activities_bundle.borrow_args(5)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, request_code)
  let held2 = intents.as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, flags)
  let held4 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(4, held4)
  let value = m_pending_intent__get_activities_bundle.invoke_static_obj(args)
  m_pending_intent__get_activities_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
  match value {
    None => None
    Some(obj) => Some(PendingIntent::from_jobject(obj))
  }
}

///|
let m_pending_intent__get_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PendingIntent", b"getActivity", b"(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;",
  true,
)

///|
/// Retrieve a PendingIntent that will start a new activity, like calling `Context#startActivity(Intent) Context.startActivity(Intent)`.
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#getActivity(android.content.Context,%20int,%20android.content.Intent,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T2 : @AndroidContent.IsIntent] PendingIntent::get_activity(
  context : T0,
  request_code : Int32,
  intent : T2,
  flags : Int32,
) -> PendingIntent? {
  let args = m_pending_intent__get_activity.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, request_code)
  let held2 = intent.as_intent().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, flags)
  let value = m_pending_intent__get_activity.invoke_static_obj(args)
  m_pending_intent__get_activity.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(PendingIntent::from_jobject(obj))
  }
}

///|
let m_pending_intent__get_activity_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PendingIntent", b"getActivity", b"(Landroid/content/Context;ILandroid/content/Intent;ILandroid/os/Bundle;)Landroid/app/PendingIntent;",
  true,
)

///|
/// Retrieve a PendingIntent that will start a new activity, like calling `Context#startActivity(Intent) Context.startActivity(Intent)`.
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#getActivity(android.content.Context,%20int,%20android.content.Intent,%20int,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T2 : @AndroidContent.IsIntent,
  T4 : @AndroidOs.IsBundle,
] PendingIntent::get_activity_bundle(
  context : T0,
  request_code : Int32,
  intent : T2,
  flags : Int32,
  options : T4?,
) -> PendingIntent? {
  let args = m_pending_intent__get_activity_bundle.borrow_args(5)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, request_code)
  let held2 = intent.as_intent().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, flags)
  let held4 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(4, held4)
  let value = m_pending_intent__get_activity_bundle.invoke_static_obj(args)
  m_pending_intent__get_activity_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
  match value {
    None => None
    Some(obj) => Some(PendingIntent::from_jobject(obj))
  }
}

///|
let m_pending_intent__get_broadcast : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PendingIntent", b"getBroadcast", b"(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;",
  true,
)

///|
/// Retrieve a PendingIntent that will perform a broadcast, like calling `Context#sendBroadcast(Intent) Context.sendBroadcast()`.
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#getBroadcast(android.content.Context,%20int,%20android.content.Intent,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T2 : @AndroidContent.IsIntent] PendingIntent::get_broadcast(
  context : T0,
  request_code : Int32,
  intent : T2,
  flags : Int32,
) -> PendingIntent? {
  let args = m_pending_intent__get_broadcast.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, request_code)
  let held2 = intent.as_intent().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, flags)
  let value = m_pending_intent__get_broadcast.invoke_static_obj(args)
  m_pending_intent__get_broadcast.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(PendingIntent::from_jobject(obj))
  }
}

///|
let m_pending_intent__get_foreground_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PendingIntent", b"getForegroundService", b"(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;",
  true,
)

///|
/// Retrieve a PendingIntent that will start a foreground service, like calling `Context#startForegroundService Context.startForegroundService()`.
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#getForegroundService(android.content.Context,%20int,%20android.content.Intent,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T2 : @AndroidContent.IsIntent] PendingIntent::get_foreground_service(
  context : T0,
  request_code : Int32,
  intent : T2,
  flags : Int32,
) -> PendingIntent? {
  let args = m_pending_intent__get_foreground_service.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, request_code)
  let held2 = intent.as_intent().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, flags)
  let value = m_pending_intent__get_foreground_service.invoke_static_obj(args)
  m_pending_intent__get_foreground_service.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(PendingIntent::from_jobject(obj))
  }
}

///|
let m_pending_intent__get_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PendingIntent", b"getService", b"(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;",
  true,
)

///|
/// Retrieve a PendingIntent that will start a service, like calling `Context#startService Context.startService()`.
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#getService(android.content.Context,%20int,%20android.content.Intent,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T2 : @AndroidContent.IsIntent] PendingIntent::get_service(
  context : T0,
  request_code : Int32,
  intent : T2,
  flags : Int32,
) -> PendingIntent? {
  let args = m_pending_intent__get_service.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, request_code)
  let held2 = intent.as_intent().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, flags)
  let value = m_pending_intent__get_service.invoke_static_obj(args)
  m_pending_intent__get_service.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(PendingIntent::from_jobject(obj))
  }
}

///|
let m_pending_intent__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PendingIntent", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#hashCode()>
pub fn PendingIntent::hash_code(self : PendingIntent) -> Int32 {
  let value = m_pending_intent__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_pending_intent__intent_sender : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PendingIntent", b"getIntentSender", b"()Landroid/content/IntentSender;",
  false,
)

///|
/// Retrieve a IntentSender object that wraps the existing sender of the PendingIntent
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#getIntentSender()>
pub fn PendingIntent::intent_sender(
  self : PendingIntent,
) -> @AndroidContent.IntentSender {
  let value = m_pending_intent__intent_sender.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.IntentSender::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.IntentSender::from_jobject(obj)
  }
}

///|
let m_pending_intent__is_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PendingIntent", b"isActivity", b"()Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#isActivity()>
pub fn PendingIntent::is_activity(
  self : PendingIntent,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_pending_intent__is_activity.invoke_bool_0(self.0)
  value
}

///|
pub fn PendingIntent::is_activity_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_pending_intent__is_broadcast : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PendingIntent", b"isBroadcast", b"()Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#isBroadcast()>
pub fn PendingIntent::is_broadcast(
  self : PendingIntent,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_pending_intent__is_broadcast.invoke_bool_0(self.0)
  value
}

///|
pub fn PendingIntent::is_broadcast_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_pending_intent__is_foreground_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PendingIntent", b"isForegroundService", b"()Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#isForegroundService()>
pub fn PendingIntent::is_foreground_service(
  self : PendingIntent,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_pending_intent__is_foreground_service.invoke_bool_0(self.0)
  value
}

///|
pub fn PendingIntent::is_foreground_service_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_pending_intent__is_immutable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PendingIntent", b"isImmutable", b"()Z", false,
)

///|
/// Check if this PendingIntent is marked with `#FLAG_IMMUTABLE`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#isImmutable()>
pub fn PendingIntent::is_immutable(
  self : PendingIntent,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_pending_intent__is_immutable.invoke_bool_0(self.0)
  value
}

///|
pub fn PendingIntent::is_immutable_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_pending_intent__is_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PendingIntent", b"isService", b"()Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#isService()>
pub fn PendingIntent::is_service(
  self : PendingIntent,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_pending_intent__is_service.invoke_bool_0(self.0)
  value
}

///|
pub fn PendingIntent::is_service_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_pending_intent__read_pending_intent_or_null_from_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PendingIntent", b"readPendingIntentOrNullFromParcel", b"(Landroid/os/Parcel;)Landroid/app/PendingIntent;",
  true,
)

///|
/// Convenience function for reading either a PendingIntent or null pointer from a Parcel.
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#readPendingIntentOrNullFromParcel(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] PendingIntent::read_pending_intent_or_null_from_parcel(
  in_ : T,
) -> PendingIntent? {
  let value = m_pending_intent__read_pending_intent_or_null_from_parcel.invoke_static_obj_obj(
    in_.as_parcel().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(PendingIntent::from_jobject(obj))
  }
}

///|
let m_pending_intent__send : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PendingIntent", b"send", b"()V", false,
)

///|
/// Perform the operation associated with this PendingIntent.
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#send()>
pub fn PendingIntent::send(
  self : PendingIntent,
) -> Unit raise @JniRuntime.JniError {
  m_pending_intent__send.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_pending_intent__send_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PendingIntent", b"send", b"(Landroid/os/Bundle;)V", false,
)

///|
/// Perform the operation associated with this PendingIntent, supplying additional options for the operation.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#send(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PendingIntent::send_bundle(
  self : PendingIntent,
  options : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let held0 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_pending_intent__send_bundle.invoke_void_obj(self.0, held0)
  @JniRuntime.check_jni()
}

///|
pub fn PendingIntent::send_bundle_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_pending_intent__send_context_int_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PendingIntent", b"send", b"(Landroid/content/Context;ILandroid/content/Intent;)V",
  false,
)

///|
/// Perform the operation associated with this PendingIntent, allowing the caller to specify information about the Intent to use.
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#send(android.content.Context,%20int,%20android.content.Intent)>
pub fn[T0 : @AndroidContent.IsContext, T2 : @AndroidContent.IsIntent] PendingIntent::send_context_int_intent(
  self : PendingIntent,
  context : T0,
  code : Int32,
  intent : T2?,
) -> Unit raise @JniRuntime.JniError {
  let args = m_pending_intent__send_context_int_intent.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, code)
  let held2 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  args.set_obj(2, held2)
  m_pending_intent__send_context_int_intent.invoke_void(self.0, args)
  m_pending_intent__send_context_int_intent.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
let m_pending_intent__send_context_int_intent_on_finished_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PendingIntent", b"send", b"(Landroid/content/Context;ILandroid/content/Intent;Landroid/app/PendingIntent$OnFinished;Landroid/os/Handler;)V",
  false,
)

///|
/// Perform the operation associated with this PendingIntent, allowing the caller to specify information about the Intent to use and be notified when the send has completed.
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#send(android.content.Context,%20int,%20android.content.Intent,%20android.app.PendingIntent.OnFinished,%20android.os.Handler)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T2 : @AndroidContent.IsIntent,
  T3 : IsPendingIntent_OnFinished,
  T4 : @AndroidOs.IsHandler,
] PendingIntent::send_context_int_intent_on_finished_handler(
  self : PendingIntent,
  context : T0,
  code : Int32,
  intent : T2?,
  on_finished : T3?,
  handler : T4?,
) -> Unit raise @JniRuntime.JniError {
  let args = m_pending_intent__send_context_int_intent_on_finished_handler.borrow_args(
    5,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, code)
  let held2 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match on_finished {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent_on_finished().as_jobject()
  }
  args.set_obj(3, held3)
  let held4 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(4, held4)
  m_pending_intent__send_context_int_intent_on_finished_handler.invoke_void(
    self.0,
    args,
  )
  m_pending_intent__send_context_int_intent_on_finished_handler.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.check_jni()
}

///|
let m_pending_intent__send_context_int_intent_on_finished_handler_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PendingIntent", b"send", b"(Landroid/content/Context;ILandroid/content/Intent;Landroid/app/PendingIntent$OnFinished;Landroid/os/Handler;Ljava/lang/String;)V",
  false,
)

///|
/// Perform the operation associated with this PendingIntent, allowing the caller to specify information about the Intent to use and be notified when the send has completed.
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#send(android.content.Context,%20int,%20android.content.Intent,%20android.app.PendingIntent.OnFinished,%20android.os.Handler,%20java.lang.String)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T2 : @AndroidContent.IsIntent,
  T3 : IsPendingIntent_OnFinished,
  T4 : @AndroidOs.IsHandler,
] PendingIntent::send_context_int_intent_on_finished_handler_string(
  self : PendingIntent,
  context : T0,
  code : Int32,
  intent : T2?,
  on_finished : T3?,
  handler : T4?,
  required_permission : String?,
) -> Unit raise @JniRuntime.JniError {
  let args = m_pending_intent__send_context_int_intent_on_finished_handler_string.borrow_args(
    6,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, code)
  let held2 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match on_finished {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent_on_finished().as_jobject()
  }
  args.set_obj(3, held3)
  let held4 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(4, held4)
  args.set_string_opt(5, required_permission)
  m_pending_intent__send_context_int_intent_on_finished_handler_string.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_pending_intent__send_context_int_intent_on_finished_handler_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.check_jni()
}

///|
let m_pending_intent__send_context_int_intent_on_finished_handler_string_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PendingIntent", b"send", b"(Landroid/content/Context;ILandroid/content/Intent;Landroid/app/PendingIntent$OnFinished;Landroid/os/Handler;Ljava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Perform the operation associated with this PendingIntent, allowing the caller to specify information about the Intent to use and be notified when the send has completed.
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#send(android.content.Context,%20int,%20android.content.Intent,%20android.app.PendingIntent.OnFinished,%20android.os.Handler,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T2 : @AndroidContent.IsIntent,
  T3 : IsPendingIntent_OnFinished,
  T4 : @AndroidOs.IsHandler,
  T6 : @AndroidOs.IsBundle,
] PendingIntent::send_context_int_intent_on_finished_handler_string_bundle(
  self : PendingIntent,
  context : T0,
  code : Int32,
  intent : T2?,
  on_finished : T3?,
  handler : T4?,
  required_permission : String?,
  options : T6?,
) -> Unit raise @JniRuntime.JniError {
  let args = m_pending_intent__send_context_int_intent_on_finished_handler_string_bundle.borrow_args(
    7,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, code)
  let held2 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match on_finished {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent_on_finished().as_jobject()
  }
  args.set_obj(3, held3)
  let held4 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(4, held4)
  args.set_string_opt(5, required_permission)
  let held6 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(6, held6)
  m_pending_intent__send_context_int_intent_on_finished_handler_string_bundle.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_pending_intent__send_context_int_intent_on_finished_handler_string_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held6)
  @JniRuntime.check_jni()
}

///|
let m_pending_intent__send_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PendingIntent", b"send", b"(I)V", false,
)

///|
/// Perform the operation associated with this PendingIntent.
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#send(int)>
pub fn PendingIntent::send_int(
  self : PendingIntent,
  code : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_pending_intent__send_int.invoke_void_i32(self.0, code)
  @JniRuntime.check_jni()
}

///|
let m_pending_intent__send_int_on_finished_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PendingIntent", b"send", b"(ILandroid/app/PendingIntent$OnFinished;Landroid/os/Handler;)V",
  false,
)

///|
/// Perform the operation associated with this PendingIntent, allowing the caller to be notified when the send has completed.
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#send(int,%20android.app.PendingIntent.OnFinished,%20android.os.Handler)>
pub fn[T1 : IsPendingIntent_OnFinished, T2 : @AndroidOs.IsHandler] PendingIntent::send_int_on_finished_handler(
  self : PendingIntent,
  code : Int32,
  on_finished : T1?,
  handler : T2?,
) -> Unit raise @JniRuntime.JniError {
  let args = m_pending_intent__send_int_on_finished_handler.borrow_args(3)
  args.set_i32(0, code)
  let held1 = match on_finished {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent_on_finished().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(2, held2)
  m_pending_intent__send_int_on_finished_handler.invoke_void(self.0, args)
  m_pending_intent__send_int_on_finished_handler.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
let m_pending_intent__target_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PendingIntent", b"getTargetPackage", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#getTargetPackage()>
pub fn PendingIntent::target_package(self : PendingIntent) -> String? {
  let value = m_pending_intent__target_package.invoke_string_0(self.0)
  value
}

///|
let m_pending_intent__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PendingIntent", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#toString()>
pub fn PendingIntent::to_string_(self : PendingIntent) -> String? {
  let value = m_pending_intent__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_pending_intent__write_pending_intent_or_null_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PendingIntent", b"writePendingIntentOrNullToParcel", b"(Landroid/app/PendingIntent;Landroid/os/Parcel;)V",
  true,
)

///|
/// Convenience function for writing either a PendingIntent or null pointer to a Parcel.
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#writePendingIntentOrNullToParcel(android.app.PendingIntent,%20android.os.Parcel)>
pub fn[T0 : IsPendingIntent, T1 : @AndroidOs.IsParcel] PendingIntent::write_pending_intent_or_null_to_parcel(
  sender : T0?,
  out : T1,
) -> Unit {
  let args = m_pending_intent__write_pending_intent_or_null_to_parcel.borrow_args(
    2,
  )
  let held0 = match sender {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = out.as_parcel().as_jobject()
  args.set_obj(1, held1)
  m_pending_intent__write_pending_intent_or_null_to_parcel.invoke_static_void(
    args,
  )
  m_pending_intent__write_pending_intent_or_null_to_parcel.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_pending_intent__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PendingIntent", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] PendingIntent::write_to_parcel(
  self : PendingIntent,
  out : T,
  flags : Int32,
) -> Unit {
  m_pending_intent__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] PendingIntent::cast(
  obj : T,
) -> PendingIntent? {
  @JniRuntime.cast(obj.as_jobject())
}
