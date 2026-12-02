/// Generic interface for receiving a callback result from someone.
/// Docs: <https://developer.android.com/reference/android/os/ResultReceiver>
/// java: android.os.ResultReceiver
pub struct ResultReceiver(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ResultReceiver with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ResultReceiver with from_jobject(obj) {
  ResultReceiver(obj)
}

pub impl @JniRuntime.JavaObject for ResultReceiver with static_class_name() {
  Some(b"android/os/ResultReceiver")
}

pub impl Eq for ResultReceiver with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ResultReceiver with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ResultReceiver with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ResultReceiver with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ResultReceiver with Eq::{equal, not_equal}

pub extend ResultReceiver with Hash::{hash_combine, hash}

pub extend ResultReceiver with Show::{output, to_string}

pub impl @debug.Debug for ResultReceiver with to_repr(self) {
  @debug.Repr::opaque_("ResultReceiver", @debug.Repr::literal(self.0.to_string()))
}

pub extend ResultReceiver with @debug.Debug::{to_repr}

pub(open) trait IsResultReceiver {
  as_result_receiver(Self) -> ResultReceiver
}

pub impl IsResultReceiver for ResultReceiver with as_result_receiver(self) {
  self
}

pub extend ResultReceiver with IsResultReceiver::{as_result_receiver}

pub impl IsParcelable for ResultReceiver with as_parcelable(self) {
  Parcelable::from_jobject(self.0)
}

pub extend ResultReceiver with IsParcelable::{as_parcelable}

pub impl @JavaLang.IsObject for ResultReceiver with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ResultReceiver with @JavaLang.IsObject::{as_object}

let f_result_receiver__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"android/os/ResultReceiver", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true)
/// signature: Landroid/os/Parcelable$Creator<Landroid/os/ResultReceiver;>;
/// Docs: <https://developer.android.com/reference/android/os/ResultReceiver#CREATOR>
pub fn ResultReceiver::get_creator() -> Parcelable_Creator[@JniRuntime.JObject] {
  match f_result_receiver__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Parcelable_Creator::from_jobject(obj)
  }
}

let m_result_receiver__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/ResultReceiver", b"describeContents", b"()I", false)
/// Docs: <https://developer.android.com/reference/android/os/ResultReceiver#describeContents()>
pub fn ResultReceiver::describe_contents(self : ResultReceiver) -> Int {
  let value = m_result_receiver__describe_contents.invoke_i32_0(self.0)
  value
}

let m_result_receiver__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/ResultReceiver", b"<init>", b"(Landroid/os/Handler;)V", false)
/// Create a new ResultReceive to receive results.
/// Docs: <https://developer.android.com/reference/android/os/ResultReceiver#ResultReceiver(android.os.Handler)>
pub fn[T : IsHandler] ResultReceiver::new(handler : T) -> ResultReceiver {
  let made = m_result_receiver__new.invoke_new_obj(handler.as_handler().as_jobject())
  match made {
    Some(obj) => ResultReceiver::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ResultReceiver::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_result_receiver__on_receive_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/ResultReceiver", b"onReceiveResult", b"(ILandroid/os/Bundle;)V", false)
/// Override to receive results delivered to this object.
/// Docs: <https://developer.android.com/reference/android/os/ResultReceiver#onReceiveResult(int,%20android.os.Bundle)>
pub fn[T : IsBundle] ResultReceiver::on_receive_result(self : ResultReceiver, result_code : Int, result_data : T) -> Unit {
  let args = m_result_receiver__on_receive_result.borrow_args(2)
  args.set_i32(0, result_code)
  let held1 = result_data.as_bundle().as_jobject()
  args.set_obj(1, held1)
  m_result_receiver__on_receive_result.invoke_void(self.0, args)
  m_result_receiver__on_receive_result.release_args()
  @JniRuntime.keepalive(held1)
}

let m_result_receiver__send : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/ResultReceiver", b"send", b"(ILandroid/os/Bundle;)V", false)
/// Deliver a result to this receiver.
/// Docs: <https://developer.android.com/reference/android/os/ResultReceiver#send(int,%20android.os.Bundle)>
pub fn[T : IsBundle] ResultReceiver::send(self : ResultReceiver, result_code : Int, result_data : T) -> Unit {
  let args = m_result_receiver__send.borrow_args(2)
  args.set_i32(0, result_code)
  let held1 = result_data.as_bundle().as_jobject()
  args.set_obj(1, held1)
  m_result_receiver__send.invoke_void(self.0, args)
  m_result_receiver__send.release_args()
  @JniRuntime.keepalive(held1)
}

let m_result_receiver__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/ResultReceiver", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false)
/// Docs: <https://developer.android.com/reference/android/os/ResultReceiver#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : IsParcel] ResultReceiver::write_to_parcel(self : ResultReceiver, out : T, flags : Int) -> Unit {
  let args = m_result_receiver__write_to_parcel.borrow_args(2)
  let held0 = out.as_parcel().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  m_result_receiver__write_to_parcel.invoke_void(self.0, args)
  m_result_receiver__write_to_parcel.release_args()
  @JniRuntime.keepalive(held0)
}

pub fn[T : @JniRuntime.JavaObject] ResultReceiver::cast(obj : T) -> ResultReceiver? {
  @JniRuntime.cast(obj.as_jobject())
}

