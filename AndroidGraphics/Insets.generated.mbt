///|
/// An Insets instance holds four integer offsets which describe changes to the four edges of a Rectangle.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Insets>
/// java: android.graphics.Insets
pub struct Insets(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Insets with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Insets with fn from_jobject(obj) {
  Insets(obj)
}

///|
pub impl @JniRuntime.JavaObject for Insets with fn static_class_name() {
  Some(b"android/graphics/Insets")
}

///|
pub impl Eq for Insets with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Insets with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Insets with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Insets with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Insets with Eq::{equal, not_equal}

///|
pub extend Insets with Hash::{hash_combine, hash}

///|
pub extend Insets with Show::{output, to_string}

///|
pub impl @debug.Debug for Insets with fn to_repr(self) {
  @debug.Repr::opaque_("Insets", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Insets with @debug.Debug::{to_repr}

///|
pub(open) trait IsInsets {
  fn as_insets(Self) -> Insets
}

///|
pub impl IsInsets for Insets with fn as_insets(self) {
  self
}

///|
pub extend Insets with IsInsets::{as_insets}

///|
pub impl @AndroidOs.IsParcelable for Insets with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend Insets with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for Insets with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Insets with @JavaLang.IsObject::{as_object}

///|
let f_insets__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Insets", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/graphics/Insets;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Insets#CREATOR>
pub fn Insets::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_insets__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn Insets::creator_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_insets__none : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Insets", b"NONE", b"Landroid/graphics/Insets;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Insets#NONE>
pub fn Insets::get_none() -> Insets raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_insets__none.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Insets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Insets::from_jobject(obj)
  }
}

///|
pub fn Insets::none_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_insets__bottom : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Insets", b"bottom", b"I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Insets#bottom>
pub fn Insets::get_bottom(self : Insets) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_insets__bottom.get_i32(self.0)
}

///|
pub fn Insets::bottom_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_insets__left : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Insets", b"left", b"I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Insets#left>
pub fn Insets::get_left(self : Insets) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_insets__left.get_i32(self.0)
}

///|
pub fn Insets::left_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_insets__right : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Insets", b"right", b"I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Insets#right>
pub fn Insets::get_right(self : Insets) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_insets__right.get_i32(self.0)
}

///|
pub fn Insets::right_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_insets__top : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Insets", b"top", b"I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Insets#top>
pub fn Insets::get_top(self : Insets) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_insets__top.get_i32(self.0)
}

///|
pub fn Insets::top_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_insets__add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Insets", b"add", b"(Landroid/graphics/Insets;Landroid/graphics/Insets;)Landroid/graphics/Insets;",
  true,
)

///|
/// Add two Insets.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Insets#add(android.graphics.Insets,%20android.graphics.Insets)>
pub fn[T0 : IsInsets, T1 : IsInsets] Insets::add(
  a : T0,
  b : T1,
) -> Insets raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_insets__add.borrow_args(2)
  let held0 = a.as_insets().as_jobject()
  args.set_obj(0, held0)
  let held1 = b.as_insets().as_jobject()
  args.set_obj(1, held1)
  let value = m_insets__add.invoke_static_obj(args)
  m_insets__add.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Insets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Insets::from_jobject(obj)
  }
}

///|
pub fn Insets::add_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_insets__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Insets", b"describeContents", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Insets#describeContents()>
pub fn Insets::describe_contents(
  self : Insets,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_insets__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn Insets::describe_contents_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_insets__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Insets", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Two Insets instances are equal iff they belong to the same class and their fields are pairwise equal.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Insets#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Insets::equals(
  self : Insets,
  o : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_insets__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
pub fn Insets::equals_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_insets__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Insets", b"hashCode", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Insets#hashCode()>
pub fn Insets::hash_code(self : Insets) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_insets__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn Insets::hash_code_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_insets__max : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Insets", b"max", b"(Landroid/graphics/Insets;Landroid/graphics/Insets;)Landroid/graphics/Insets;",
  true,
)

///|
/// Retrieves the maximum of two Insets.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Insets#max(android.graphics.Insets,%20android.graphics.Insets)>
pub fn[T0 : IsInsets, T1 : IsInsets] Insets::max(
  a : T0,
  b : T1,
) -> Insets raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_insets__max.borrow_args(2)
  let held0 = a.as_insets().as_jobject()
  args.set_obj(0, held0)
  let held1 = b.as_insets().as_jobject()
  args.set_obj(1, held1)
  let value = m_insets__max.invoke_static_obj(args)
  m_insets__max.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Insets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Insets::from_jobject(obj)
  }
}

///|
pub fn Insets::max_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_insets__min : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Insets", b"min", b"(Landroid/graphics/Insets;Landroid/graphics/Insets;)Landroid/graphics/Insets;",
  true,
)

///|
/// Retrieves the minimum of two Insets.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Insets#min(android.graphics.Insets,%20android.graphics.Insets)>
pub fn[T0 : IsInsets, T1 : IsInsets] Insets::min(
  a : T0,
  b : T1,
) -> Insets raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_insets__min.borrow_args(2)
  let held0 = a.as_insets().as_jobject()
  args.set_obj(0, held0)
  let held1 = b.as_insets().as_jobject()
  args.set_obj(1, held1)
  let value = m_insets__min.invoke_static_obj(args)
  m_insets__min.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Insets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Insets::from_jobject(obj)
  }
}

///|
pub fn Insets::min_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_insets__of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Insets", b"of", b"(Landroid/graphics/Rect;)Landroid/graphics/Insets;",
  true,
)

///|
/// Return an Insets instance with the appropriate values.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Insets#of(android.graphics.Rect)>
pub fn[T : IsRect] Insets::of(r : T?) -> Insets raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match r {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  let value = m_insets__of.invoke_static_obj_obj(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Insets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Insets::from_jobject(obj)
  }
}

///|
pub fn Insets::of_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_insets__of_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Insets", b"of", b"(IIII)Landroid/graphics/Insets;", true,
)

///|
/// Return an Insets instance with the appropriate values.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Insets#of(int,%20int,%20int,%20int)>
pub fn Insets::of_int_int_int_int(
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Insets raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_insets__of_int_int_int_int.borrow_args(4)
  args.set_i32(0, left)
  args.set_i32(1, top)
  args.set_i32(2, right)
  args.set_i32(3, bottom)
  let value = m_insets__of_int_int_int_int.invoke_static_obj(args)
  m_insets__of_int_int_int_int.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Insets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Insets::from_jobject(obj)
  }
}

///|
pub fn Insets::of_int_int_int_int_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_insets__subtract : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Insets", b"subtract", b"(Landroid/graphics/Insets;Landroid/graphics/Insets;)Landroid/graphics/Insets;",
  true,
)

///|
/// Subtract two Insets.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Insets#subtract(android.graphics.Insets,%20android.graphics.Insets)>
pub fn[T0 : IsInsets, T1 : IsInsets] Insets::subtract(
  a : T0,
  b : T1,
) -> Insets raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_insets__subtract.borrow_args(2)
  let held0 = a.as_insets().as_jobject()
  args.set_obj(0, held0)
  let held1 = b.as_insets().as_jobject()
  args.set_obj(1, held1)
  let value = m_insets__subtract.invoke_static_obj(args)
  m_insets__subtract.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Insets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Insets::from_jobject(obj)
  }
}

///|
pub fn Insets::subtract_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_insets__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Insets", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Insets#toString()>
pub fn Insets::to_string_(self : Insets) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_insets__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn Insets::to_string__available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_insets__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Insets", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Insets#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] Insets::write_to_parcel(
  self : Insets,
  out : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_insets__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn Insets::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] Insets::cast(obj : T) -> Insets? {
  @JniRuntime.cast(obj.as_jobject())
}
