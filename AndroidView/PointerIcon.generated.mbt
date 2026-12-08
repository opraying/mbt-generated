///|
/// Represents an icon that can be used as a mouse pointer.
/// Docs: <https://developer.android.com/reference/android/view/PointerIcon>
/// java: android.view.PointerIcon
pub struct PointerIcon(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PointerIcon with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PointerIcon with fn from_jobject(obj) {
  PointerIcon(obj)
}

///|
pub impl @JniRuntime.JavaObject for PointerIcon with fn static_class_name() {
  Some(b"android/view/PointerIcon")
}

///|
pub impl Eq for PointerIcon with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PointerIcon with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PointerIcon with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PointerIcon with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PointerIcon with Eq::{equal, not_equal}

///|
pub extend PointerIcon with Hash::{hash_combine, hash}

///|
pub extend PointerIcon with Show::{output, to_string}

///|
pub impl @debug.Debug for PointerIcon with fn to_repr(self) {
  @debug.Repr::opaque_("PointerIcon", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend PointerIcon with @debug.Debug::{to_repr}

///|
pub(open) trait IsPointerIcon {
  fn as_pointer_icon(Self) -> PointerIcon
}

///|
pub impl IsPointerIcon for PointerIcon with fn as_pointer_icon(self) {
  self
}

///|
pub extend PointerIcon with IsPointerIcon::{as_pointer_icon}

///|
pub impl @AndroidOs.IsParcelable for PointerIcon with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend PointerIcon with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for PointerIcon with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PointerIcon with @JavaLang.IsObject::{as_object}

///|
let f_pointer_icon__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/PointerIcon", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/PointerIcon;>;
/// Docs: <https://developer.android.com/reference/android/view/PointerIcon#CREATOR>
pub fn PointerIcon::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_pointer_icon__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/view/PointerIcon#TYPE_ALIAS>
pub const PointerIcon_TYPE_ALIAS : Int32 = 1010

///|
/// Docs: <https://developer.android.com/reference/android/view/PointerIcon#TYPE_ALL_SCROLL>
pub const PointerIcon_TYPE_ALL_SCROLL : Int32 = 1013

///|
/// Docs: <https://developer.android.com/reference/android/view/PointerIcon#TYPE_ARROW>
pub const PointerIcon_TYPE_ARROW : Int32 = 1000

///|
/// Docs: <https://developer.android.com/reference/android/view/PointerIcon#TYPE_CELL>
pub const PointerIcon_TYPE_CELL : Int32 = 1006

///|
/// Docs: <https://developer.android.com/reference/android/view/PointerIcon#TYPE_CONTEXT_MENU>
pub const PointerIcon_TYPE_CONTEXT_MENU : Int32 = 1001

///|
/// Docs: <https://developer.android.com/reference/android/view/PointerIcon#TYPE_COPY>
pub const PointerIcon_TYPE_COPY : Int32 = 1011

///|
/// Docs: <https://developer.android.com/reference/android/view/PointerIcon#TYPE_CROSSHAIR>
pub const PointerIcon_TYPE_CROSSHAIR : Int32 = 1007

///|
/// Docs: <https://developer.android.com/reference/android/view/PointerIcon#TYPE_DEFAULT>
pub const PointerIcon_TYPE_DEFAULT : Int32 = 1000

///|
/// Docs: <https://developer.android.com/reference/android/view/PointerIcon#TYPE_GRAB>
pub const PointerIcon_TYPE_GRAB : Int32 = 1020

///|
/// Docs: <https://developer.android.com/reference/android/view/PointerIcon#TYPE_GRABBING>
pub const PointerIcon_TYPE_GRABBING : Int32 = 1021

///|
/// Docs: <https://developer.android.com/reference/android/view/PointerIcon#TYPE_HAND>
pub const PointerIcon_TYPE_HAND : Int32 = 1002

///|
/// Docs: <https://developer.android.com/reference/android/view/PointerIcon#TYPE_HANDWRITING>
pub const PointerIcon_TYPE_HANDWRITING : Int32 = 1022

///|
/// Docs: <https://developer.android.com/reference/android/view/PointerIcon#TYPE_HELP>
pub const PointerIcon_TYPE_HELP : Int32 = 1003

///|
/// Docs: <https://developer.android.com/reference/android/view/PointerIcon#TYPE_HORIZONTAL_DOUBLE_ARROW>
pub const PointerIcon_TYPE_HORIZONTAL_DOUBLE_ARROW : Int32 = 1014

///|
/// Docs: <https://developer.android.com/reference/android/view/PointerIcon#TYPE_NO_DROP>
pub const PointerIcon_TYPE_NO_DROP : Int32 = 1012

///|
/// Docs: <https://developer.android.com/reference/android/view/PointerIcon#TYPE_NULL>
pub const PointerIcon_TYPE_NULL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/PointerIcon#TYPE_TEXT>
pub const PointerIcon_TYPE_TEXT : Int32 = 1008

///|
/// Docs: <https://developer.android.com/reference/android/view/PointerIcon#TYPE_TOP_LEFT_DIAGONAL_DOUBLE_ARROW>
pub const PointerIcon_TYPE_TOP_LEFT_DIAGONAL_DOUBLE_ARROW : Int32 = 1017

///|
/// Docs: <https://developer.android.com/reference/android/view/PointerIcon#TYPE_TOP_RIGHT_DIAGONAL_DOUBLE_ARROW>
pub const PointerIcon_TYPE_TOP_RIGHT_DIAGONAL_DOUBLE_ARROW : Int32 = 1016

///|
/// Docs: <https://developer.android.com/reference/android/view/PointerIcon#TYPE_VERTICAL_DOUBLE_ARROW>
pub const PointerIcon_TYPE_VERTICAL_DOUBLE_ARROW : Int32 = 1015

///|
/// Docs: <https://developer.android.com/reference/android/view/PointerIcon#TYPE_VERTICAL_TEXT>
pub const PointerIcon_TYPE_VERTICAL_TEXT : Int32 = 1009

///|
/// Docs: <https://developer.android.com/reference/android/view/PointerIcon#TYPE_WAIT>
pub const PointerIcon_TYPE_WAIT : Int32 = 1004

///|
/// Docs: <https://developer.android.com/reference/android/view/PointerIcon#TYPE_ZOOM_IN>
pub const PointerIcon_TYPE_ZOOM_IN : Int32 = 1018

///|
/// Docs: <https://developer.android.com/reference/android/view/PointerIcon#TYPE_ZOOM_OUT>
pub const PointerIcon_TYPE_ZOOM_OUT : Int32 = 1019

///|
let m_pointer_icon__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/PointerIcon", b"create", b"(Landroid/graphics/Bitmap;FF)Landroid/view/PointerIcon;",
  true,
)

///|
/// Creates a custom pointer icon from the given bitmap and hotspot information.
/// Docs: <https://developer.android.com/reference/android/view/PointerIcon#create(android.graphics.Bitmap,%20float,%20float)>
pub fn[T : @AndroidGraphics.IsBitmap] PointerIcon::create(
  bitmap : T,
  hot_spot_x : Float,
  hot_spot_y : Float,
) -> PointerIcon {
  let args = m_pointer_icon__create.borrow_args(3)
  let held0 = bitmap.as_bitmap().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, hot_spot_x)
  args.set_f32(2, hot_spot_y)
  let value = m_pointer_icon__create.invoke_static_obj(args)
  m_pointer_icon__create.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      PointerIcon::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PointerIcon::from_jobject(obj)
  }
}

///|
let m_pointer_icon__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/PointerIcon", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/PointerIcon#describeContents()>
pub fn PointerIcon::describe_contents(self : PointerIcon) -> Int32 {
  let value = m_pointer_icon__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_pointer_icon__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/PointerIcon", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/PointerIcon#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PointerIcon::equals(
  self : PointerIcon,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_pointer_icon__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_pointer_icon__get_system_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/PointerIcon", b"getSystemIcon", b"(Landroid/content/Context;I)Landroid/view/PointerIcon;",
  true,
)

///|
/// Gets a system pointer icon for the given type.
/// Docs: <https://developer.android.com/reference/android/view/PointerIcon#getSystemIcon(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] PointerIcon::get_system_icon(
  context : T,
  type_ : Int32,
) -> PointerIcon {
  let args = m_pointer_icon__get_system_icon.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, type_)
  let value = m_pointer_icon__get_system_icon.invoke_static_obj(args)
  m_pointer_icon__get_system_icon.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      PointerIcon::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PointerIcon::from_jobject(obj)
  }
}

///|
let m_pointer_icon__load : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/PointerIcon", b"load", b"(Landroid/content/res/Resources;I)Landroid/view/PointerIcon;",
  true,
)

///|
/// Loads a custom pointer icon from an XML resource.
/// Docs: <https://developer.android.com/reference/android/view/PointerIcon#load(android.content.res.Resources,%20int)>
pub fn[T : @AndroidContentRes.IsResources] PointerIcon::load(
  resources : T,
  resource_id : Int32,
) -> PointerIcon {
  let args = m_pointer_icon__load.borrow_args(2)
  let held0 = resources.as_resources().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, resource_id)
  let value = m_pointer_icon__load.invoke_static_obj(args)
  m_pointer_icon__load.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      PointerIcon::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PointerIcon::from_jobject(obj)
  }
}

///|
let m_pointer_icon__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/PointerIcon", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/PointerIcon#toString()>
pub fn PointerIcon::to_string_(self : PointerIcon) -> String? {
  let value = m_pointer_icon__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_pointer_icon__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/PointerIcon", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/PointerIcon#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] PointerIcon::write_to_parcel(
  self : PointerIcon,
  out : T,
  flags : Int32,
) -> Unit {
  m_pointer_icon__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] PointerIcon::cast(obj : T) -> PointerIcon? {
  @JniRuntime.cast(obj.as_jobject())
}
