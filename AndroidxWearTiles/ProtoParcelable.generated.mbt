///|
/// Base class for holders of protobuf messages that can be parceled to be transferred to the rest of the system.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable>
/// java: androidx.wear.tiles.ProtoParcelable
pub struct ProtoParcelable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ProtoParcelable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ProtoParcelable with fn from_jobject(obj) {
  ProtoParcelable(obj)
}

///|
pub impl @JniRuntime.JavaObject for ProtoParcelable with fn static_class_name() {
  Some(b"androidx/wear/tiles/ProtoParcelable")
}

///|
pub impl Eq for ProtoParcelable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ProtoParcelable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ProtoParcelable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ProtoParcelable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ProtoParcelable with Eq::{equal, not_equal}

///|
pub extend ProtoParcelable with Hash::{hash_combine, hash}

///|
pub extend ProtoParcelable with Show::{output, to_string}

///|
pub impl @debug.Debug for ProtoParcelable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ProtoParcelable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ProtoParcelable with @debug.Debug::{to_repr}

///|
pub(open) trait IsProtoParcelable {
  fn as_proto_parcelable(Self) -> ProtoParcelable
}

///|
pub impl IsProtoParcelable for ProtoParcelable with fn as_proto_parcelable(self) {
  self
}

///|
pub extend ProtoParcelable with IsProtoParcelable::{as_proto_parcelable}

///|
pub impl @AndroidOs.IsParcelable for ProtoParcelable with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ProtoParcelable with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for ProtoParcelable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ProtoParcelable with @JavaLang.IsObject::{as_object}

///|
let m_proto_parcelable__contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ProtoParcelable", b"getContents", b"()[B", false,
)

///|
/// Get the payload contained within this ProtoParcelable.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#getContents()>
pub fn ProtoParcelable::contents(
  self : ProtoParcelable,
) -> @JniRuntime.JByteArray {
  let value = m_proto_parcelable__contents.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
let m_proto_parcelable__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ProtoParcelable", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#describeContents()>
pub fn ProtoParcelable::describe_contents(self : ProtoParcelable) -> Int32 {
  let value = m_proto_parcelable__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_proto_parcelable__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ProtoParcelable", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ProtoParcelable::equals(
  self : ProtoParcelable,
  o : T,
) -> Bool {
  let value = m_proto_parcelable__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_proto_parcelable__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ProtoParcelable", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#hashCode()>
pub fn ProtoParcelable::hash_code(self : ProtoParcelable) -> Int32 {
  let value = m_proto_parcelable__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_proto_parcelable__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ProtoParcelable", b"<init>", b"([BI)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#ProtoParcelable(byte[],%20int)>
pub fn ProtoParcelable::new(
  contents : @JniRuntime.JByteArray,
  version : Int32,
) -> ProtoParcelable {
  let args = m_proto_parcelable__new.borrow_args(2)
  let held0 = contents.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, version)
  let made = m_proto_parcelable__new.invoke_new(args)
  m_proto_parcelable__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => ProtoParcelable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ProtoParcelable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_proto_parcelable__version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ProtoParcelable", b"getVersion", b"()I", false,
)

///|
/// Gets the version of this Parcelable.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#getVersion()>
pub fn ProtoParcelable::version(self : ProtoParcelable) -> Int32 {
  let value = m_proto_parcelable__version.invoke_i32_0(self.0)
  value
}

///|
let m_proto_parcelable__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ProtoParcelable", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ProtoParcelable::write_to_parcel(
  self : ProtoParcelable,
  dest : T,
  flags : Int32,
) -> Unit {
  m_proto_parcelable__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ProtoParcelable::cast(
  obj : T,
) -> ProtoParcelable? {
  @JniRuntime.cast(obj.as_jobject())
}
