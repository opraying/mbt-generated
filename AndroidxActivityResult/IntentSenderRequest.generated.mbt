///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/IntentSenderRequest>
/// java: androidx.activity.result.IntentSenderRequest
pub struct IntentSenderRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IntentSenderRequest with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IntentSenderRequest with fn from_jobject(
  obj,
) {
  IntentSenderRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for IntentSenderRequest with fn static_class_name() {
  Some(b"androidx/activity/result/IntentSenderRequest")
}

///|
pub impl Eq for IntentSenderRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IntentSenderRequest with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IntentSenderRequest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IntentSenderRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IntentSenderRequest with Eq::{equal, not_equal}

///|
pub extend IntentSenderRequest with Hash::{hash_combine, hash}

///|
pub extend IntentSenderRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for IntentSenderRequest with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IntentSenderRequest",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IntentSenderRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsIntentSenderRequest {
  fn as_intent_sender_request(Self) -> IntentSenderRequest
}

///|
pub impl IsIntentSenderRequest for IntentSenderRequest with fn as_intent_sender_request(
  self,
) {
  self
}

///|
pub extend IntentSenderRequest with IsIntentSenderRequest::{
  as_intent_sender_request,
}

///|
pub impl @AndroidOs.IsParcelable for IntentSenderRequest with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend IntentSenderRequest with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for IntentSenderRequest with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IntentSenderRequest with @JavaLang.IsObject::{as_object}

///|
let f_intent_sender_request__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/activity/result/IntentSenderRequest", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroidx/activity/result/IntentSenderRequest;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/IntentSenderRequest#CREATOR>
pub fn IntentSenderRequest::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_intent_sender_request__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let f_intent_sender_request__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/activity/result/IntentSenderRequest", b"Companion", b"Landroidx/activity/result/IntentSenderRequest$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/IntentSenderRequest#Companion>
pub fn IntentSenderRequest::get_companion() -> IntentSenderRequest_Companion {
  match f_intent_sender_request__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      IntentSenderRequest_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IntentSenderRequest_Companion::from_jobject(obj)
  }
}

///|
let m_intent_sender_request__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/IntentSenderRequest", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/IntentSenderRequest#describeContents()>
pub fn IntentSenderRequest::describe_contents(
  self : IntentSenderRequest,
) -> Int32 {
  let value = m_intent_sender_request__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_intent_sender_request__fill_in_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/IntentSenderRequest", b"getFillInIntent", b"()Landroid/content/Intent;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/IntentSenderRequest#getFillInIntent()>
pub fn IntentSenderRequest::fill_in_intent(
  self : IntentSenderRequest,
) -> @AndroidContent.Intent? {
  let value = m_intent_sender_request__fill_in_intent.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

///|
let m_intent_sender_request__flags_mask : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/IntentSenderRequest", b"getFlagsMask", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/IntentSenderRequest#getFlagsMask()>
pub fn IntentSenderRequest::flags_mask(self : IntentSenderRequest) -> Int32 {
  let value = m_intent_sender_request__flags_mask.invoke_i32_0(self.0)
  value
}

///|
let m_intent_sender_request__flags_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/IntentSenderRequest", b"getFlagsValues", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/IntentSenderRequest#getFlagsValues()>
pub fn IntentSenderRequest::flags_values(self : IntentSenderRequest) -> Int32 {
  let value = m_intent_sender_request__flags_values.invoke_i32_0(self.0)
  value
}

///|
let m_intent_sender_request__intent_sender : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/IntentSenderRequest", b"getIntentSender", b"()Landroid/content/IntentSender;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/IntentSenderRequest#getIntentSender()>
pub fn IntentSenderRequest::intent_sender(
  self : IntentSenderRequest,
) -> @AndroidContent.IntentSender {
  let value = m_intent_sender_request__intent_sender.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.IntentSender::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.IntentSender::from_jobject(obj)
  }
}

///|
let m_intent_sender_request__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/IntentSenderRequest", b"<init>", b"(Landroid/os/Parcel;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/IntentSenderRequest#IntentSenderRequest(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] IntentSenderRequest::new(
  parcel : T,
) -> IntentSenderRequest {
  let made = m_intent_sender_request__new.invoke_new_obj(
    parcel.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => IntentSenderRequest::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IntentSenderRequest::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_intent_sender_request__new_intent_sender_intent_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/IntentSenderRequest", b"<init>", b"(Landroid/content/IntentSender;Landroid/content/Intent;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/IntentSenderRequest#IntentSenderRequest(android.content.IntentSender,%20android.content.Intent,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsIntentSender, T1 : @AndroidContent.IsIntent] IntentSenderRequest::new_intent_sender_intent_int_int(
  intent_sender : T0,
  fill_in_intent : T1?,
  flags_mask : Int32,
  flags_values : Int32,
) -> IntentSenderRequest {
  let args = m_intent_sender_request__new_intent_sender_intent_int_int.borrow_args(
    4,
  )
  let held0 = intent_sender.as_intent_sender().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fill_in_intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, flags_mask)
  args.set_i32(3, flags_values)
  let made = m_intent_sender_request__new_intent_sender_intent_int_int.invoke_new(
    args,
  )
  m_intent_sender_request__new_intent_sender_intent_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => IntentSenderRequest::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IntentSenderRequest::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_intent_sender_request__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/IntentSenderRequest", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/IntentSenderRequest#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] IntentSenderRequest::write_to_parcel(
  self : IntentSenderRequest,
  dest : T,
  flags : Int32,
) -> Unit {
  m_intent_sender_request__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] IntentSenderRequest::cast(
  obj : T,
) -> IntentSenderRequest? {
  @JniRuntime.cast(obj.as_jobject())
}
