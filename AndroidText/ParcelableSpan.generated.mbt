///|
/// A special kind of Parcelable for objects that will serve as text spans.
/// Docs: <https://developer.android.com/reference/android/text/ParcelableSpan>
/// java: android.text.ParcelableSpan
pub struct ParcelableSpan(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ParcelableSpan with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ParcelableSpan with fn from_jobject(obj) {
  ParcelableSpan(obj)
}

///|
pub impl @JniRuntime.JavaObject for ParcelableSpan with fn static_class_name() {
  Some(b"android/text/ParcelableSpan")
}

///|
pub impl Eq for ParcelableSpan with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ParcelableSpan with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ParcelableSpan with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ParcelableSpan with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ParcelableSpan with Eq::{equal, not_equal}

///|
pub extend ParcelableSpan with Hash::{hash_combine, hash}

///|
pub extend ParcelableSpan with Show::{output, to_string}

///|
pub impl @debug.Debug for ParcelableSpan with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ParcelableSpan",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ParcelableSpan with @debug.Debug::{to_repr}

///|
pub(open) trait IsParcelableSpan {
  fn as_parcelable_span(Self) -> ParcelableSpan
}

///|
pub impl IsParcelableSpan for ParcelableSpan with fn as_parcelable_span(self) {
  self
}

///|
pub extend ParcelableSpan with IsParcelableSpan::{as_parcelable_span}

///|
pub impl @AndroidOs.IsParcelable for ParcelableSpan with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ParcelableSpan with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for ParcelableSpan with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ParcelableSpan with @JavaLang.IsObject::{as_object}

///|
let m_parcelable_span__span_type_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/ParcelableSpan", b"getSpanTypeId", b"()I", false,
)

///|
/// Return a special type identifier for this span class.
/// Docs: <https://developer.android.com/reference/android/text/ParcelableSpan#getSpanTypeId()>
pub fn ParcelableSpan::span_type_id(self : ParcelableSpan) -> Int32 {
  let value = m_parcelable_span__span_type_id.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ParcelableSpan::cast(
  obj : T,
) -> ParcelableSpan? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Describe the kinds of special objects contained in this Parcelable instance's marshaled representation.
/// Docs: <https://developer.android.com/reference/android/os/Parcelable#describeContents()>
pub fn ParcelableSpan::describe_contents(self : ParcelableSpan) -> Int32 {
  self.as_parcelable().describe_contents()
}

///|
/// Flatten this object in to a Parcel.
/// Docs: <https://developer.android.com/reference/android/os/Parcelable#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ParcelableSpan::write_to_parcel(
  self : ParcelableSpan,
  dest : T,
  flags : Int32,
) -> Unit {
  self.as_parcelable().write_to_parcel(dest, flags)
}

///|
/// Proxy implementing `android.text.ParcelableSpan`.
pub fn ParcelableSpan::implement(
  span_type_id? : () -> Int32 raise?,
  describe_contents? : () -> Int32 raise?,
  write_to_parcel? : (@AndroidOs.Parcel, Int32) -> Unit raise?,
) -> ParcelableSpan raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/text/ParcelableSpan"], (
    __sig,
    __args,
  ) => {
    if __sig == "getSpanTypeId()I" {
      match span_type_id {
        None => Some(@JniRuntime.box_int(0))
        Some(__cb) => Some(@JniRuntime.box_int(__cb()))
      }
    } else if __sig == "describeContents()I" {
      match describe_contents {
        None => Some(@JniRuntime.box_int(0))
        Some(__cb) => Some(@JniRuntime.box_int(__cb()))
      }
    } else if __sig == "writeToParcel(Landroid/os/Parcel;I)V" &&
      __args.length() >= 2 {
      match write_to_parcel {
        None => None
        Some(__cb) => {
          let __a0 : @AndroidOs.Parcel = match __args[0] {
            None => {
              @JniRuntime.abort_null()
              @AndroidOs.Parcel::from_jobject(@JniRuntime.null_object())
            }
            Some(obj) => @AndroidOs.Parcel::from_jobject(obj)
          }
          let __a1 = @JniRuntime.unbox_int(__args[1])
          __cb(__a0, __a1)
          None
        }
      }
    } else {
      None
    }
  })
  ParcelableSpan::from_jobject(__proxy)
}
