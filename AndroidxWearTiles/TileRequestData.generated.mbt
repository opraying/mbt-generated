///|
/// Holder for Tiles' TileRequest class, to be parceled and transferred to a Tile Service.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileRequestData>
/// java: androidx.wear.tiles.TileRequestData
pub struct TileRequestData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TileRequestData with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TileRequestData with fn from_jobject(obj) {
  TileRequestData(obj)
}

///|
pub impl @JniRuntime.JavaObject for TileRequestData with fn static_class_name() {
  Some(b"androidx/wear/tiles/TileRequestData")
}

///|
pub impl Eq for TileRequestData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TileRequestData with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TileRequestData with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TileRequestData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TileRequestData with Eq::{equal, not_equal}

///|
pub extend TileRequestData with Hash::{hash_combine, hash}

///|
pub extend TileRequestData with Show::{output, to_string}

///|
pub impl @debug.Debug for TileRequestData with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TileRequestData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TileRequestData with @debug.Debug::{to_repr}

///|
pub(open) trait IsTileRequestData {
  fn as_tile_request_data(Self) -> TileRequestData
}

///|
pub impl IsTileRequestData for TileRequestData with fn as_tile_request_data(
  self,
) {
  self
}

///|
pub extend TileRequestData with IsTileRequestData::{as_tile_request_data}

///|
pub impl @AndroidOs.IsParcelable for TileRequestData with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend TileRequestData with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl IsProtoParcelable for TileRequestData with fn as_proto_parcelable(self) {
  ProtoParcelable::from_jobject(self.0)
}

///|
pub extend TileRequestData with IsProtoParcelable::{as_proto_parcelable}

///|
pub impl @JavaLang.IsObject for TileRequestData with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TileRequestData with @JavaLang.IsObject::{as_object}

///|
let f_tile_request_data__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/tiles/TileRequestData", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroidx/wear/tiles/TileRequestData;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileRequestData#CREATOR>
pub fn TileRequestData::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
]? {
  match f_tile_request_data__creator.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable_Creator::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileRequestData#VERSION_PROTOBUF>
pub const TileRequestData_VERSION_PROTOBUF : Int32 = 1

///|
let m_tile_request_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileRequestData", b"<init>", b"([BI)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileRequestData#TileRequestData(byte[],%20int)>
pub fn TileRequestData::new(
  params : @JniRuntime.JByteArray,
  version : Int32,
) -> TileRequestData {
  let args = m_tile_request_data__new.borrow_args(2)
  let held0 = params.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, version)
  let made = m_tile_request_data__new.invoke_new(args)
  m_tile_request_data__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => TileRequestData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TileRequestData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TileRequestData::cast(
  obj : T,
) -> TileRequestData? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Get the payload contained within this ProtoParcelable.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#getContents()>
pub fn TileRequestData::contents(
  self : TileRequestData,
) -> @JniRuntime.JByteArray {
  self.as_proto_parcelable().contents()
}

///|
/// Gets the version of this Parcelable.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#getVersion()>
pub fn TileRequestData::version(self : TileRequestData) -> Int32 {
  self.as_proto_parcelable().version()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#describeContents()>
pub fn TileRequestData::describe_contents(self : TileRequestData) -> Int32 {
  self.as_proto_parcelable().describe_contents()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] TileRequestData::write_to_parcel(
  self : TileRequestData,
  dest : T,
  flags : Int32,
) -> Unit {
  self.as_proto_parcelable().write_to_parcel(dest, flags)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TileRequestData::equals(
  self : TileRequestData,
  o : T,
) -> Bool {
  self.as_proto_parcelable().equals(o)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#hashCode()>
pub fn TileRequestData::hash_code(self : TileRequestData) -> Int32 {
  self.as_proto_parcelable().hash_code()
}
