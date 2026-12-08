///|
/// Holder for Tiles' TileEnterEvent class, to be parceled and transferred to a Tile Service.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileEnterEventData>
/// java: androidx.wear.tiles.TileEnterEventData
pub struct TileEnterEventData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TileEnterEventData with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TileEnterEventData with fn from_jobject(obj) {
  TileEnterEventData(obj)
}

///|
pub impl @JniRuntime.JavaObject for TileEnterEventData with fn static_class_name() {
  Some(b"androidx/wear/tiles/TileEnterEventData")
}

///|
pub impl Eq for TileEnterEventData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TileEnterEventData with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TileEnterEventData with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TileEnterEventData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TileEnterEventData with Eq::{equal, not_equal}

///|
pub extend TileEnterEventData with Hash::{hash_combine, hash}

///|
pub extend TileEnterEventData with Show::{output, to_string}

///|
pub impl @debug.Debug for TileEnterEventData with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TileEnterEventData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TileEnterEventData with @debug.Debug::{to_repr}

///|
pub(open) trait IsTileEnterEventData {
  fn as_tile_enter_event_data(Self) -> TileEnterEventData
}

///|
pub impl IsTileEnterEventData for TileEnterEventData with fn as_tile_enter_event_data(
  self,
) {
  self
}

///|
pub extend TileEnterEventData with IsTileEnterEventData::{
  as_tile_enter_event_data,
}

///|
pub impl @AndroidOs.IsParcelable for TileEnterEventData with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend TileEnterEventData with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl IsProtoParcelable for TileEnterEventData with fn as_proto_parcelable(
  self,
) {
  ProtoParcelable::from_jobject(self.0)
}

///|
pub extend TileEnterEventData with IsProtoParcelable::{as_proto_parcelable}

///|
pub impl @JavaLang.IsObject for TileEnterEventData with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TileEnterEventData with @JavaLang.IsObject::{as_object}

///|
let f_tile_enter_event_data__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/tiles/TileEnterEventData", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroidx/wear/tiles/TileEnterEventData;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileEnterEventData#CREATOR>
pub fn TileEnterEventData::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
]? {
  match f_tile_enter_event_data__creator.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable_Creator::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileEnterEventData#VERSION_PROTOBUF>
pub const TileEnterEventData_VERSION_PROTOBUF : Int32 = 1

///|
let m_tile_enter_event_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileEnterEventData", b"<init>", b"([BI)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileEnterEventData#TileEnterEventData(byte[],%20int)>
pub fn TileEnterEventData::new(
  params : @JniRuntime.JByteArray,
  version : Int32,
) -> TileEnterEventData {
  let args = m_tile_enter_event_data__new.borrow_args(2)
  let held0 = params.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, version)
  let made = m_tile_enter_event_data__new.invoke_new(args)
  m_tile_enter_event_data__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => TileEnterEventData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TileEnterEventData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TileEnterEventData::cast(
  obj : T,
) -> TileEnterEventData? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Get the payload contained within this ProtoParcelable.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#getContents()>
pub fn TileEnterEventData::contents(
  self : TileEnterEventData,
) -> @JniRuntime.JByteArray {
  self.as_proto_parcelable().contents()
}

///|
/// Gets the version of this Parcelable.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#getVersion()>
pub fn TileEnterEventData::version(self : TileEnterEventData) -> Int32 {
  self.as_proto_parcelable().version()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#describeContents()>
pub fn TileEnterEventData::describe_contents(
  self : TileEnterEventData,
) -> Int32 {
  self.as_proto_parcelable().describe_contents()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] TileEnterEventData::write_to_parcel(
  self : TileEnterEventData,
  dest : T,
  flags : Int32,
) -> Unit {
  self.as_proto_parcelable().write_to_parcel(dest, flags)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TileEnterEventData::equals(
  self : TileEnterEventData,
  o : T,
) -> Bool {
  self.as_proto_parcelable().equals(o)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ProtoParcelable#hashCode()>
pub fn TileEnterEventData::hash_code(self : TileEnterEventData) -> Int32 {
  self.as_proto_parcelable().hash_code()
}
