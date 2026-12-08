///|
/// Holder for Tiles' ResourceRequest class, to be parceled and transferred to a Tile Service.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourcesRequestData>
/// java: androidx.wear.tiles.ResourcesRequestData
pub struct ResourcesRequestData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ResourcesRequestData with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourcesRequestData with fn from_jobject(
  obj,
) {
  ResourcesRequestData(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourcesRequestData with fn static_class_name() {
  Some(b"androidx/wear/tiles/ResourcesRequestData")
}

///|
pub impl Eq for ResourcesRequestData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ResourcesRequestData with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourcesRequestData with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourcesRequestData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourcesRequestData with Eq::{equal, not_equal}

///|
pub extend ResourcesRequestData with Hash::{hash_combine, hash}

///|
pub extend ResourcesRequestData with Show::{output, to_string}

///|
pub impl @debug.Debug for ResourcesRequestData with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ResourcesRequestData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourcesRequestData with @debug.Debug::{to_repr}

///|
pub(open) trait IsResourcesRequestData {
  fn as_resources_request_data(Self) -> ResourcesRequestData
}

///|
pub impl IsResourcesRequestData for ResourcesRequestData with fn as_resources_request_data(
  self,
) {
  self
}

///|
pub extend ResourcesRequestData with IsResourcesRequestData::{
  as_resources_request_data,
}

///|
pub impl @AndroidOs.IsParcelable for ResourcesRequestData with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ResourcesRequestData with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl IsProtoParcelable for ResourcesRequestData with fn as_proto_parcelable(
  self,
) {
  ProtoParcelable::from_jobject(self.0)
}

///|
pub extend ResourcesRequestData with IsProtoParcelable::{as_proto_parcelable}

///|
pub impl @JavaLang.IsObject for ResourcesRequestData with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ResourcesRequestData with @JavaLang.IsObject::{as_object}

///|
let f_resources_request_data__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/tiles/ResourcesRequestData", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroidx/wear/tiles/ResourcesRequestData;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourcesRequestData#CREATOR>
pub fn ResourcesRequestData::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
]? {
  match f_resources_request_data__creator.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable_Creator::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourcesRequestData#VERSION_PROTOBUF>
pub const ResourcesRequestData_VERSION_PROTOBUF : Int32 = 1

///|
let m_resources_request_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ResourcesRequestData", b"<init>", b"([BI)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourcesRequestData#ResourcesRequestData(byte[],%20int)>
pub fn ResourcesRequestData::new(
  params : @JniRuntime.JByteArray,
  version : Int32,
) -> ResourcesRequestData {
  let args = m_resources_request_data__new.borrow_args(2)
  let held0 = params.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, version)
  let made = m_resources_request_data__new.invoke_new(args)
  m_resources_request_data__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => ResourcesRequestData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ResourcesRequestData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ResourcesRequestData::cast(
  obj : T,
) -> ResourcesRequestData? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Get the payload contained within this ProtoParcelable.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#getContents()>
pub fn ResourcesRequestData::contents(
  self : ResourcesRequestData,
) -> @JniRuntime.JByteArray {
  self.as_proto_parcelable().contents()
}

///|
/// Gets the version of this Parcelable.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#getVersion()>
pub fn ResourcesRequestData::version(self : ResourcesRequestData) -> Int32 {
  self.as_proto_parcelable().version()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#describeContents()>
pub fn ResourcesRequestData::describe_contents(
  self : ResourcesRequestData,
) -> Int32 {
  self.as_proto_parcelable().describe_contents()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ResourcesRequestData::write_to_parcel(
  self : ResourcesRequestData,
  dest : T,
  flags : Int32,
) -> Unit {
  self.as_proto_parcelable().write_to_parcel(dest, flags)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ResourcesRequestData::equals(
  self : ResourcesRequestData,
  o : T,
) -> Bool {
  self.as_proto_parcelable().equals(o)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#hashCode()>
pub fn ResourcesRequestData::hash_code(self : ResourcesRequestData) -> Int32 {
  self.as_proto_parcelable().hash_code()
}
