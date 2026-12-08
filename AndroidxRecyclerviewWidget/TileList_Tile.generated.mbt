///|
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/TileList.Tile>
/// java: androidx.recyclerview.widget.TileList$Tile
pub struct TileList_Tile[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for TileList_Tile[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for TileList_Tile[T] with fn from_jobject(
  obj,
) {
  TileList_Tile(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for TileList_Tile[T] with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/TileList$Tile")
}

///|
pub impl[T] Eq for TileList_Tile[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for TileList_Tile[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for TileList_Tile[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TileList_Tile with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TileList_Tile with Eq::{equal, not_equal}

///|
pub extend TileList_Tile with Hash::{hash_combine, hash}

///|
pub extend TileList_Tile with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for TileList_Tile[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TileList_Tile",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TileList_Tile with @debug.Debug::{to_repr}

///|
pub(open) trait IsTileList_Tile {
  fn as_tile_list_tile(Self) -> TileList_Tile[@JniRuntime.JObject]
}

///|
pub impl[T] IsTileList_Tile for TileList_Tile[T] with fn as_tile_list_tile(self) {
  TileList_Tile::from_jobject(self.0)
}

///|
pub extend TileList_Tile with IsTileList_Tile::{as_tile_list_tile}

///|
pub impl[T] @JavaLang.IsObject for TileList_Tile[T] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TileList_Tile with @JavaLang.IsObject::{as_object}

///|
let f_tile_list_tile__m_item_count : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/recyclerview/widget/TileList$Tile", b"mItemCount", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/TileList.Tile#mItemCount>
pub fn[T] TileList_Tile::get_m_item_count(self : TileList_Tile[T]) -> Int32 {
  f_tile_list_tile__m_item_count.get_i32(self.0)
}

///|
pub fn[T] TileList_Tile::set_m_item_count(
  self : TileList_Tile[T],
  value : Int32,
) -> Unit {
  f_tile_list_tile__m_item_count.set_i32(self.0, value)
}

///|
let f_tile_list_tile__m_items : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/recyclerview/widget/TileList$Tile", b"mItems", b"[Ljava/lang/Object;",
  false,
)

///|
/// signature: [TT;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/TileList.Tile#mItems>
pub fn[T] TileList_Tile::get_m_items(
  self : TileList_Tile[T],
) -> @JniRuntime.JObjectArray[@JavaLang.Object]? {
  match f_tile_list_tile__m_items.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let f_tile_list_tile__m_start_position : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/recyclerview/widget/TileList$Tile", b"mStartPosition", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/TileList.Tile#mStartPosition>
pub fn[T] TileList_Tile::get_m_start_position(self : TileList_Tile[T]) -> Int32 {
  f_tile_list_tile__m_start_position.get_i32(self.0)
}

///|
pub fn[T] TileList_Tile::set_m_start_position(
  self : TileList_Tile[T],
  value : Int32,
) -> Unit {
  f_tile_list_tile__m_start_position.set_i32(self.0, value)
}

///|
pub fn[W : @JniRuntime.JavaObject, T] TileList_Tile::cast(
  obj : W,
) -> TileList_Tile[T]? {
  @JniRuntime.cast(obj.as_jobject())
}
