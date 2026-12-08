///|
/// Provides information about the colors of a wallpaper.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/WallpaperColors>
/// java: android.app.WallpaperColors
pub struct WallpaperColors(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WallpaperColors with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WallpaperColors with fn from_jobject(obj) {
  WallpaperColors(obj)
}

///|
pub impl @JniRuntime.JavaObject for WallpaperColors with fn static_class_name() {
  Some(b"android/app/WallpaperColors")
}

///|
pub impl Eq for WallpaperColors with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WallpaperColors with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WallpaperColors with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WallpaperColors with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WallpaperColors with Eq::{equal, not_equal}

///|
pub extend WallpaperColors with Hash::{hash_combine, hash}

///|
pub extend WallpaperColors with Show::{output, to_string}

///|
pub impl @debug.Debug for WallpaperColors with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WallpaperColors",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WallpaperColors with @debug.Debug::{to_repr}

///|
pub(open) trait IsWallpaperColors {
  fn as_wallpaper_colors(Self) -> WallpaperColors
}

///|
pub impl IsWallpaperColors for WallpaperColors with fn as_wallpaper_colors(self) {
  self
}

///|
pub extend WallpaperColors with IsWallpaperColors::{as_wallpaper_colors}

///|
pub impl @AndroidOs.IsParcelable for WallpaperColors with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend WallpaperColors with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for WallpaperColors with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WallpaperColors with @JavaLang.IsObject::{as_object}

///|
let f_wallpaper_colors__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/WallpaperColors", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/WallpaperColors;>;
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/WallpaperColors#CREATOR>
pub fn WallpaperColors::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  match f_wallpaper_colors__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn WallpaperColors::creator_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/WallpaperColors#HINT_SUPPORTS_DARK_TEXT>
pub const WallpaperColors_HINT_SUPPORTS_DARK_TEXT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/WallpaperColors#HINT_SUPPORTS_DARK_THEME>
pub const WallpaperColors_HINT_SUPPORTS_DARK_THEME : Int32 = 2

///|
let m_wallpaper_colors__color_hints : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperColors", b"getColorHints", b"()I", false,
)

///|
/// Returns the color hints for this instance.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/WallpaperColors#getColorHints()>
pub fn WallpaperColors::color_hints(
  self : WallpaperColors,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_wallpaper_colors__color_hints.invoke_i32_0(self.0)
  value
}

///|
pub fn WallpaperColors::color_hints_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_wallpaper_colors__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperColors", b"describeContents", b"()I", false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/WallpaperColors#describeContents()>
pub fn WallpaperColors::describe_contents(
  self : WallpaperColors,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_wallpaper_colors__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn WallpaperColors::describe_contents_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_wallpaper_colors__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperColors", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/WallpaperColors#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] WallpaperColors::equals(
  self : WallpaperColors,
  o : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_wallpaper_colors__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn WallpaperColors::equals_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_wallpaper_colors__from_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperColors", b"fromBitmap", b"(Landroid/graphics/Bitmap;)Landroid/app/WallpaperColors;",
  true,
)

///|
/// Constructs `WallpaperColors` from a bitmap.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/WallpaperColors#fromBitmap(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] WallpaperColors::from_bitmap(
  bitmap : T,
) -> WallpaperColors? raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_wallpaper_colors__from_bitmap.invoke_static_obj_obj(
    bitmap.as_bitmap().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(WallpaperColors::from_jobject(obj))
  }
}

///|
pub fn WallpaperColors::from_bitmap_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_wallpaper_colors__from_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperColors", b"fromDrawable", b"(Landroid/graphics/drawable/Drawable;)Landroid/app/WallpaperColors;",
  true,
)

///|
/// Constructs `WallpaperColors` from a drawable.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/WallpaperColors#fromDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] WallpaperColors::from_drawable(
  drawable : T,
) -> WallpaperColors? raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_wallpaper_colors__from_drawable.invoke_static_obj_obj(
    drawable.as_drawable().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(WallpaperColors::from_jobject(obj))
  }
}

///|
pub fn WallpaperColors::from_drawable_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_wallpaper_colors__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperColors", b"hashCode", b"()I", false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/WallpaperColors#hashCode()>
pub fn WallpaperColors::hash_code(
  self : WallpaperColors,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_wallpaper_colors__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn WallpaperColors::hash_code_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_wallpaper_colors__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperColors", b"<init>", b"(Landroid/os/Parcel;)V", false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/WallpaperColors#WallpaperColors(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] WallpaperColors::new(
  parcel : T,
) -> WallpaperColors raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let made = m_wallpaper_colors__new.invoke_new_obj(
    parcel.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => WallpaperColors::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WallpaperColors::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn WallpaperColors::new_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_wallpaper_colors__new_color_color_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperColors", b"<init>", b"(Landroid/graphics/Color;Landroid/graphics/Color;Landroid/graphics/Color;)V",
  false,
)

///|
/// Constructs a new object from three colors.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/WallpaperColors#WallpaperColors(android.graphics.Color,%20android.graphics.Color,%20android.graphics.Color)>
pub fn[
  T0 : @AndroidGraphics.IsColor,
  T1 : @AndroidGraphics.IsColor,
  T2 : @AndroidGraphics.IsColor,
] WallpaperColors::new_color_color_color(
  primary_color : T0,
  secondary_color : T1?,
  tertiary_color : T2?,
) -> WallpaperColors raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let args = m_wallpaper_colors__new_color_color_color.borrow_args(3)
  let held0 = primary_color.as_color().as_jobject()
  args.set_obj(0, held0)
  let held1 = match secondary_color {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match tertiary_color {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color().as_jobject()
  }
  args.set_obj(2, held2)
  let made = m_wallpaper_colors__new_color_color_color.invoke_new(args)
  m_wallpaper_colors__new_color_color_color.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => WallpaperColors::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WallpaperColors::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn WallpaperColors::new_color_color_color_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_wallpaper_colors__new_color_color_color_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperColors", b"<init>", b"(Landroid/graphics/Color;Landroid/graphics/Color;Landroid/graphics/Color;I)V",
  false,
)

///|
/// Constructs a new object from three colors, where hints can be specified.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/WallpaperColors#WallpaperColors(android.graphics.Color,%20android.graphics.Color,%20android.graphics.Color,%20int)>
pub fn[
  T0 : @AndroidGraphics.IsColor,
  T1 : @AndroidGraphics.IsColor,
  T2 : @AndroidGraphics.IsColor,
] WallpaperColors::new_color_color_color_int(
  primary_color : T0,
  secondary_color : T1?,
  tertiary_color : T2?,
  color_hints : Int32,
) -> WallpaperColors raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_wallpaper_colors__new_color_color_color_int.borrow_args(4)
  let held0 = primary_color.as_color().as_jobject()
  args.set_obj(0, held0)
  let held1 = match secondary_color {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match tertiary_color {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color().as_jobject()
  }
  args.set_obj(2, held2)
  args.set_i32(3, color_hints)
  let made = m_wallpaper_colors__new_color_color_color_int.invoke_new(args)
  m_wallpaper_colors__new_color_color_color_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => WallpaperColors::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WallpaperColors::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn WallpaperColors::new_color_color_color_int_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_wallpaper_colors__primary_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperColors", b"getPrimaryColor", b"()Landroid/graphics/Color;",
  false,
)

///|
/// Gets the most visually representative color of the wallpaper.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/WallpaperColors#getPrimaryColor()>
pub fn WallpaperColors::primary_color(
  self : WallpaperColors,
) -> @AndroidGraphics.Color raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_wallpaper_colors__primary_color.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Color::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Color::from_jobject(obj)
  }
}

///|
pub fn WallpaperColors::primary_color_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_wallpaper_colors__secondary_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperColors", b"getSecondaryColor", b"()Landroid/graphics/Color;",
  false,
)

///|
/// Gets the second most preeminent color of the wallpaper.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/WallpaperColors#getSecondaryColor()>
pub fn WallpaperColors::secondary_color(
  self : WallpaperColors,
) -> @AndroidGraphics.Color? raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_wallpaper_colors__secondary_color.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Color::from_jobject(obj))
  }
}

///|
pub fn WallpaperColors::secondary_color_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_wallpaper_colors__tertiary_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperColors", b"getTertiaryColor", b"()Landroid/graphics/Color;",
  false,
)

///|
/// Gets the third most preeminent color of the wallpaper.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/WallpaperColors#getTertiaryColor()>
pub fn WallpaperColors::tertiary_color(
  self : WallpaperColors,
) -> @AndroidGraphics.Color? raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_wallpaper_colors__tertiary_color.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Color::from_jobject(obj))
  }
}

///|
pub fn WallpaperColors::tertiary_color_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_wallpaper_colors__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperColors", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/WallpaperColors#toString()>
pub fn WallpaperColors::to_string_(
  self : WallpaperColors,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_wallpaper_colors__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn WallpaperColors::to_string__available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_wallpaper_colors__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperColors", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/WallpaperColors#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] WallpaperColors::write_to_parcel(
  self : WallpaperColors,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  m_wallpaper_colors__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn WallpaperColors::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
pub fn[T : @JniRuntime.JavaObject] WallpaperColors::cast(
  obj : T,
) -> WallpaperColors? {
  @JniRuntime.cast(obj.as_jobject())
}
