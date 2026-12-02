/// Docs: <https://developer.android.com/reference/android/text/style/EasyEditSpan>
/// java: android.text.style.EasyEditSpan
pub struct EasyEditSpan(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for EasyEditSpan with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for EasyEditSpan with from_jobject(obj) {
  EasyEditSpan(obj)
}

pub impl @JniRuntime.JavaObject for EasyEditSpan with static_class_name() {
  Some(b"android/text/style/EasyEditSpan")
}

pub impl Eq for EasyEditSpan with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for EasyEditSpan with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for EasyEditSpan with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend EasyEditSpan with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend EasyEditSpan with Eq::{equal, not_equal}

pub extend EasyEditSpan with Hash::{hash_combine, hash}

pub extend EasyEditSpan with Show::{output, to_string}

pub impl @debug.Debug for EasyEditSpan with to_repr(self) {
  @debug.Repr::opaque_("EasyEditSpan", @debug.Repr::literal(self.0.to_string()))
}

pub extend EasyEditSpan with @debug.Debug::{to_repr}

pub(open) trait IsEasyEditSpan {
  as_easy_edit_span(Self) -> EasyEditSpan
}

pub impl IsEasyEditSpan for EasyEditSpan with as_easy_edit_span(self) {
  self
}

pub extend EasyEditSpan with IsEasyEditSpan::{as_easy_edit_span}

pub impl @AndroidOs.IsParcelable for EasyEditSpan with as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

pub extend EasyEditSpan with @AndroidOs.IsParcelable::{as_parcelable}

pub impl @AndroidText.IsParcelableSpan for EasyEditSpan with as_parcelable_span(self) {
  @AndroidText.ParcelableSpan::from_jobject(self.0)
}

pub extend EasyEditSpan with @AndroidText.IsParcelableSpan::{as_parcelable_span}

pub impl @JavaLang.IsObject for EasyEditSpan with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend EasyEditSpan with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/android/text/style/EasyEditSpan#EXTRA_TEXT_CHANGED_TYPE>
pub const EasyEditSpan_EXTRA_TEXT_CHANGED_TYPE : String = "android.text.style.EXTRA_TEXT_CHANGED_TYPE"

/// Docs: <https://developer.android.com/reference/android/text/style/EasyEditSpan#TEXT_DELETED>
pub const EasyEditSpan_TEXT_DELETED : Int = 1

/// Docs: <https://developer.android.com/reference/android/text/style/EasyEditSpan#TEXT_MODIFIED>
pub const EasyEditSpan_TEXT_MODIFIED : Int = 2

let m_easy_edit_span__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/EasyEditSpan", b"describeContents", b"()I", false)
/// Docs: <https://developer.android.com/reference/android/text/style/EasyEditSpan#describeContents()>
pub fn EasyEditSpan::describe_contents(self : EasyEditSpan) -> Int {
  let value = m_easy_edit_span__describe_contents.invoke_i32_0(self.0)
  value
}

let m_easy_edit_span__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/EasyEditSpan", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/android/text/style/EasyEditSpan#EasyEditSpan()>
pub fn EasyEditSpan::new() -> EasyEditSpan {
  let made = m_easy_edit_span__new.invoke_new_0()
  match made {
    Some(obj) => EasyEditSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      EasyEditSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_easy_edit_span__new_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/EasyEditSpan", b"<init>", b"(Landroid/os/Parcel;)V", false)
/// Docs: <https://developer.android.com/reference/android/text/style/EasyEditSpan#EasyEditSpan(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] EasyEditSpan::new_parcel(source : T) -> EasyEditSpan {
  let made = m_easy_edit_span__new_parcel.invoke_new_obj(source.as_parcel().as_jobject())
  match made {
    Some(obj) => EasyEditSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      EasyEditSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_easy_edit_span__new_pending_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/EasyEditSpan", b"<init>", b"(Landroid/app/PendingIntent;)V", false)
/// Docs: <https://developer.android.com/reference/android/text/style/EasyEditSpan#EasyEditSpan(android.app.PendingIntent)>
pub fn EasyEditSpan::new_pending_intent(pending_intent : @JniRuntime.JObject) -> EasyEditSpan {
  let made = m_easy_edit_span__new_pending_intent.invoke_new_obj(pending_intent.as_jobject())
  match made {
    Some(obj) => EasyEditSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      EasyEditSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_easy_edit_span__span_type_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/EasyEditSpan", b"getSpanTypeId", b"()I", false)
/// Docs: <https://developer.android.com/reference/android/text/style/EasyEditSpan#getSpanTypeId()>
pub fn EasyEditSpan::span_type_id(self : EasyEditSpan) -> Int {
  let value = m_easy_edit_span__span_type_id.invoke_i32_0(self.0)
  value
}

let m_easy_edit_span__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/EasyEditSpan", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false)
/// Docs: <https://developer.android.com/reference/android/text/style/EasyEditSpan#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] EasyEditSpan::write_to_parcel(self : EasyEditSpan, dest : T, flags : Int) -> Unit {
  let args = m_easy_edit_span__write_to_parcel.borrow_args(2)
  let held0 = dest.as_parcel().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  m_easy_edit_span__write_to_parcel.invoke_void(self.0, args)
  m_easy_edit_span__write_to_parcel.release_args()
  @JniRuntime.keepalive(held0)
}

pub fn[T : @JniRuntime.JavaObject] EasyEditSpan::cast(obj : T) -> EasyEditSpan? {
  @JniRuntime.cast(obj.as_jobject())
}

