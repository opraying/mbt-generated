///|
/// Holder for Tiles' Resources class, to be parceled and transferred to Wear.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourcesData>
/// java: androidx.wear.tiles.ResourcesData
pub struct ResourcesData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ResourcesData with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourcesData with fn from_jobject(obj) {
  ResourcesData(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourcesData with fn static_class_name() {
  Some(b"androidx/wear/tiles/ResourcesData")
}

///|
pub impl Eq for ResourcesData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ResourcesData with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourcesData with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourcesData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourcesData with Eq::{equal, not_equal}

///|
pub extend ResourcesData with Hash::{hash_combine, hash}

///|
pub extend ResourcesData with Show::{output, to_string}

///|
pub impl @debug.Debug for ResourcesData with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ResourcesData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourcesData with @debug.Debug::{to_repr}

///|
pub(open) trait IsResourcesData {
  fn as_resources_data(Self) -> ResourcesData
}

///|
pub impl IsResourcesData for ResourcesData with fn as_resources_data(self) {
  self
}

///|
pub extend ResourcesData with IsResourcesData::{as_resources_data}

///|
pub impl @AndroidOs.IsParcelable for ResourcesData with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ResourcesData with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl IsProtoParcelable for ResourcesData with fn as_proto_parcelable(self) {
  ProtoParcelable::from_jobject(self.0)
}

///|
pub extend ResourcesData with IsProtoParcelable::{as_proto_parcelable}

///|
pub impl @JavaLang.IsObject for ResourcesData with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ResourcesData with @JavaLang.IsObject::{as_object}

///|
let f_resources_data__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/tiles/ResourcesData", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroidx/wear/tiles/ResourcesData;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourcesData#CREATOR>
pub fn ResourcesData::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
]? {
  match f_resources_data__creator.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable_Creator::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourcesData#VERSION_PROTOBUF>
pub const ResourcesData_VERSION_PROTOBUF : Int32 = 1

///|
let m_resources_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ResourcesData", b"<init>", b"([BI)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourcesData#ResourcesData(byte[],%20int)>
pub fn ResourcesData::new(
  payload : @JniRuntime.JByteArray,
  version : Int32,
) -> ResourcesData {
  let args = m_resources_data__new.borrow_args(2)
  let held0 = payload.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, version)
  let made = m_resources_data__new.invoke_new(args)
  m_resources_data__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => ResourcesData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ResourcesData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ResourcesData::cast(
  obj : T,
) -> ResourcesData? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Get the payload contained within this ProtoParcelable.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#getContents()>
pub fn ResourcesData::contents(self : ResourcesData) -> @JniRuntime.JByteArray {
  self.as_proto_parcelable().contents()
}

///|
/// Gets the version of this Parcelable.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#getVersion()>
pub fn ResourcesData::version(self : ResourcesData) -> Int32 {
  self.as_proto_parcelable().version()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#describeContents()>
pub fn ResourcesData::describe_contents(self : ResourcesData) -> Int32 {
  self.as_proto_parcelable().describe_contents()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ResourcesData::write_to_parcel(
  self : ResourcesData,
  dest : T,
  flags : Int32,
) -> Unit {
  self.as_proto_parcelable().write_to_parcel(dest, flags)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ResourcesData::equals(
  self : ResourcesData,
  o : T,
) -> Bool {
  self.as_proto_parcelable().equals(o)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#hashCode()>
pub fn ResourcesData::hash_code(self : ResourcesData) -> Int32 {
  self.as_proto_parcelable().hash_code()
}
