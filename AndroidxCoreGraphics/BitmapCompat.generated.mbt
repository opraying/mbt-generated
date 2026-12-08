///|
/// Helper for accessing features in `Bitmap`.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BitmapCompat>
/// java: androidx.core.graphics.BitmapCompat
pub struct BitmapCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BitmapCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BitmapCompat with fn from_jobject(obj) {
  BitmapCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for BitmapCompat with fn static_class_name() {
  Some(b"androidx/core/graphics/BitmapCompat")
}

///|
pub impl Eq for BitmapCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BitmapCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BitmapCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BitmapCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BitmapCompat with Eq::{equal, not_equal}

///|
pub extend BitmapCompat with Hash::{hash_combine, hash}

///|
pub extend BitmapCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for BitmapCompat with fn to_repr(self) {
  @debug.Repr::opaque_("BitmapCompat", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend BitmapCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsBitmapCompat {
  fn as_bitmap_compat(Self) -> BitmapCompat
}

///|
pub impl IsBitmapCompat for BitmapCompat with fn as_bitmap_compat(self) {
  self
}

///|
pub extend BitmapCompat with IsBitmapCompat::{as_bitmap_compat}

///|
pub impl @JavaLang.IsObject for BitmapCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BitmapCompat with @JavaLang.IsObject::{as_object}

///|
let m_bitmap_compat__create_scaled_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/BitmapCompat", b"createScaledBitmap", b"(Landroid/graphics/Bitmap;IILandroid/graphics/Rect;Z)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Return a scaled bitmap.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BitmapCompat#createScaledBitmap(android.graphics.Bitmap,%20int,%20int,%20android.graphics.Rect,%20boolean)>
pub fn[T0 : @AndroidGraphics.IsBitmap, T3 : @AndroidGraphics.IsRect] BitmapCompat::create_scaled_bitmap(
  src_bm : T0,
  dst_w : Int32,
  dst_h : Int32,
  src_rect : T3?,
  scale_in_linear_space : Bool,
) -> @AndroidGraphics.Bitmap {
  let args = m_bitmap_compat__create_scaled_bitmap.borrow_args(5)
  let held0 = src_bm.as_bitmap().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, dst_w)
  args.set_i32(2, dst_h)
  let held3 = match src_rect {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  args.set_obj(3, held3)
  args.set_bool(4, scale_in_linear_space)
  let value = m_bitmap_compat__create_scaled_bitmap.invoke_static_obj(args)
  m_bitmap_compat__create_scaled_bitmap.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Bitmap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Bitmap::from_jobject(obj)
  }
}

///|
let m_bitmap_compat__get_allocation_byte_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/BitmapCompat", b"getAllocationByteCount", b"(Landroid/graphics/Bitmap;)I",
  true,
)

///|
/// Returns the size of the allocated memory used to store this bitmap's pixels.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BitmapCompat#getAllocationByteCount(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] BitmapCompat::get_allocation_byte_count(
  bitmap : T,
) -> Int32 {
  let value = m_bitmap_compat__get_allocation_byte_count.invoke_static_i32_obj(
    bitmap.as_bitmap().as_jobject(),
  )
  value
}

///|
let m_bitmap_compat__has_mip_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/BitmapCompat", b"hasMipMap", b"(Landroid/graphics/Bitmap;)Z",
  true,
)

///|
/// Indicates whether the renderer responsible for drawing this bitmap should attempt to use mipmaps when this bitmap is drawn scaled down.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BitmapCompat#hasMipMap(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] BitmapCompat::has_mip_map(
  bitmap : T,
) -> Bool {
  let value = m_bitmap_compat__has_mip_map.invoke_static_bool_obj(
    bitmap.as_bitmap().as_jobject(),
  )
  value
}

///|
let m_bitmap_compat__set_has_mip_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/BitmapCompat", b"setHasMipMap", b"(Landroid/graphics/Bitmap;Z)V",
  true,
)

///|
/// Set a hint for the renderer responsible for drawing this bitmap indicating that it should attempt to use mipmaps when this bitmap is drawn scaled down.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BitmapCompat#setHasMipMap(android.graphics.Bitmap,%20boolean)>
pub fn[T : @AndroidGraphics.IsBitmap] BitmapCompat::set_has_mip_map(
  bitmap : T,
  has_mip_map : Bool,
) -> Unit {
  let args = m_bitmap_compat__set_has_mip_map.borrow_args(2)
  let held0 = bitmap.as_bitmap().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, has_mip_map)
  m_bitmap_compat__set_has_mip_map.invoke_static_void(args)
  m_bitmap_compat__set_has_mip_map.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] BitmapCompat::cast(obj : T) -> BitmapCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
