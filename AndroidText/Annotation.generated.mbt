///|
/// Annotations are simple key-value pairs that are preserved across TextView save/restore cycles and can be used to keep application-specific data that needs to be maintained for regions
/// Docs: <https://developer.android.com/reference/android/text/Annotation>
/// java: android.text.Annotation
pub struct Annotation(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Annotation with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Annotation with fn from_jobject(obj) {
  Annotation(obj)
}

///|
pub impl @JniRuntime.JavaObject for Annotation with fn static_class_name() {
  Some(b"android/text/Annotation")
}

///|
pub impl Eq for Annotation with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Annotation with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Annotation with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Annotation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Annotation with Eq::{equal, not_equal}

///|
pub extend Annotation with Hash::{hash_combine, hash}

///|
pub extend Annotation with Show::{output, to_string}

///|
pub impl @debug.Debug for Annotation with fn to_repr(self) {
  @debug.Repr::opaque_("Annotation", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Annotation with @debug.Debug::{to_repr}

///|
pub(open) trait IsAnnotation {
  fn as_annotation(Self) -> Annotation
}

///|
pub impl IsAnnotation for Annotation with fn as_annotation(self) {
  self
}

///|
pub extend Annotation with IsAnnotation::{as_annotation}

///|
pub impl @AndroidOs.IsParcelable for Annotation with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend Annotation with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl IsParcelableSpan for Annotation with fn as_parcelable_span(self) {
  ParcelableSpan::from_jobject(self.0)
}

///|
pub extend Annotation with IsParcelableSpan::{as_parcelable_span}

///|
pub impl @JavaLang.IsObject for Annotation with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Annotation with @JavaLang.IsObject::{as_object}

///|
let m_annotation__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Annotation", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/Annotation#describeContents()>
pub fn Annotation::describe_contents(self : Annotation) -> Int32 {
  let value = m_annotation__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_annotation__key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Annotation", b"getKey", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/Annotation#getKey()>
pub fn Annotation::key(self : Annotation) -> String? {
  let value = m_annotation__key.invoke_string_0(self.0)
  value
}

///|
let m_annotation__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Annotation", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/Annotation#Annotation(java.lang.String,%20java.lang.String)>
pub fn Annotation::new(key : String, value : String) -> Annotation {
  let args = m_annotation__new.borrow_args(2)
  args.set_string(0, key)
  args.set_string(1, value)
  let made = m_annotation__new.invoke_new(args)
  args.drop_locals()
  m_annotation__new.release_args()
  match made {
    Some(obj) => Annotation::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Annotation::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_annotation__new_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Annotation", b"<init>", b"(Landroid/os/Parcel;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/Annotation#Annotation(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] Annotation::new_parcel(src : T) -> Annotation {
  let made = m_annotation__new_parcel.invoke_new_obj(
    src.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => Annotation::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Annotation::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_annotation__span_type_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Annotation", b"getSpanTypeId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/Annotation#getSpanTypeId()>
pub fn Annotation::span_type_id(self : Annotation) -> Int32 {
  let value = m_annotation__span_type_id.invoke_i32_0(self.0)
  value
}

///|
let m_annotation__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Annotation", b"getValue", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/Annotation#getValue()>
pub fn Annotation::value(self : Annotation) -> String? {
  let value = m_annotation__value.invoke_string_0(self.0)
  value
}

///|
let m_annotation__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Annotation", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/Annotation#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] Annotation::write_to_parcel(
  self : Annotation,
  dest : T,
  flags : Int32,
) -> Unit {
  m_annotation__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Annotation::cast(obj : T) -> Annotation? {
  @JniRuntime.cast(obj.as_jobject())
}
