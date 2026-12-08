///|
/// Holder for Tiles' Tile class, to be parceled and transferred to Wear.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileData>
/// java: androidx.wear.tiles.TileData
pub struct TileData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TileData with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TileData with fn from_jobject(obj) {
  TileData(obj)
}

///|
pub impl @JniRuntime.JavaObject for TileData with fn static_class_name() {
  Some(b"androidx/wear/tiles/TileData")
}

///|
pub impl Eq for TileData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TileData with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TileData with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TileData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TileData with Eq::{equal, not_equal}

///|
pub extend TileData with Hash::{hash_combine, hash}

///|
pub extend TileData with Show::{output, to_string}

///|
pub impl @debug.Debug for TileData with fn to_repr(self) {
  @debug.Repr::opaque_("TileData", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TileData with @debug.Debug::{to_repr}

///|
pub(open) trait IsTileData {
  fn as_tile_data(Self) -> TileData
}

///|
pub impl IsTileData for TileData with fn as_tile_data(self) {
  self
}

///|
pub extend TileData with IsTileData::{as_tile_data}

///|
pub impl @AndroidOs.IsParcelable for TileData with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend TileData with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl IsProtoParcelable for TileData with fn as_proto_parcelable(self) {
  ProtoParcelable::from_jobject(self.0)
}

///|
pub extend TileData with IsProtoParcelable::{as_proto_parcelable}

///|
pub impl @JavaLang.IsObject for TileData with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TileData with @JavaLang.IsObject::{as_object}

///|
let f_tile_data__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/tiles/TileData", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroidx/wear/tiles/TileData;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileData#CREATOR>
pub fn TileData::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
]? {
  match f_tile_data__creator.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable_Creator::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileData#VERSION_PROTOBUF>
pub const TileData_VERSION_PROTOBUF : Int32 = 1

///|
let m_tile_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileData", b"<init>", b"([BI)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileData#TileData(byte[],%20int)>
pub fn TileData::new(
  tile : @JniRuntime.JByteArray,
  version : Int32,
) -> TileData {
  let args = m_tile_data__new.borrow_args(2)
  let held0 = tile.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, version)
  let made = m_tile_data__new.invoke_new(args)
  m_tile_data__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => TileData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TileData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TileData::cast(obj : T) -> TileData? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Get the payload contained within this ProtoParcelable.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#getContents()>
pub fn TileData::contents(self : TileData) -> @JniRuntime.JByteArray {
  self.as_proto_parcelable().contents()
}

///|
/// Gets the version of this Parcelable.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#getVersion()>
pub fn TileData::version(self : TileData) -> Int32 {
  self.as_proto_parcelable().version()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#describeContents()>
pub fn TileData::describe_contents(self : TileData) -> Int32 {
  self.as_proto_parcelable().describe_contents()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] TileData::write_to_parcel(
  self : TileData,
  dest : T,
  flags : Int32,
) -> Unit {
  self.as_proto_parcelable().write_to_parcel(dest, flags)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TileData::equals(self : TileData, o : T) -> Bool {
  self.as_proto_parcelable().equals(o)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#hashCode()>
pub fn TileData::hash_code(self : TileData) -> Int32 {
  self.as_proto_parcelable().hash_code()
}
