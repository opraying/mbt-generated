///|
/// An Insets instance holds four integer offsets which describe changes to the four edges of a Rectangle.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/Insets>
/// java: androidx.core.graphics.Insets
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
  Some(b"androidx/core/graphics/Insets")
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
pub impl @JavaLang.IsObject for Insets with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Insets with @JavaLang.IsObject::{as_object}

///|
let f_insets__none : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/Insets", b"NONE", b"Landroidx/core/graphics/Insets;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/Insets#NONE>
pub fn Insets::get_none() -> Insets? {
  match f_insets__none.get_static_obj() {
    None => None
    Some(obj) => Some(Insets::from_jobject(obj))
  }
}

///|
let f_insets__bottom : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/Insets", b"bottom", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/Insets#bottom>
pub fn Insets::get_bottom(self : Insets) -> Int32 {
  f_insets__bottom.get_i32(self.0)
}

///|
let f_insets__left : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/Insets", b"left", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/Insets#left>
pub fn Insets::get_left(self : Insets) -> Int32 {
  f_insets__left.get_i32(self.0)
}

///|
let f_insets__right : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/Insets", b"right", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/Insets#right>
pub fn Insets::get_right(self : Insets) -> Int32 {
  f_insets__right.get_i32(self.0)
}

///|
let f_insets__top : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/Insets", b"top", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/Insets#top>
pub fn Insets::get_top(self : Insets) -> Int32 {
  f_insets__top.get_i32(self.0)
}

///|
let m_insets__add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/Insets", b"add", b"(Landroidx/core/graphics/Insets;Landroidx/core/graphics/Insets;)Landroidx/core/graphics/Insets;",
  true,
)

///|
/// Add two Insets.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/Insets#add(androidx.core.graphics.Insets,%20androidx.core.graphics.Insets)>
pub fn[T0 : IsInsets, T1 : IsInsets] Insets::add(a : T0, b : T1) -> Insets {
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
let m_insets__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/Insets", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Two Insets instances are equal if they belong to the same class and their fields are pairwise equal.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/Insets#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Insets::equals(self : Insets, o : T) -> Bool {
  let value = m_insets__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_insets__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/Insets", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/Insets#hashCode()>
pub fn Insets::hash_code(self : Insets) -> Int32 {
  let value = m_insets__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_insets__max : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/Insets", b"max", b"(Landroidx/core/graphics/Insets;Landroidx/core/graphics/Insets;)Landroidx/core/graphics/Insets;",
  true,
)

///|
/// Returns the component-wise maximum of two Insets.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/Insets#max(androidx.core.graphics.Insets,%20androidx.core.graphics.Insets)>
pub fn[T0 : IsInsets, T1 : IsInsets] Insets::max(a : T0, b : T1) -> Insets {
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
let m_insets__min : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/Insets", b"min", b"(Landroidx/core/graphics/Insets;Landroidx/core/graphics/Insets;)Landroidx/core/graphics/Insets;",
  true,
)

///|
/// Returns the component-wise minimum of two Insets.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/Insets#min(androidx.core.graphics.Insets,%20androidx.core.graphics.Insets)>
pub fn[T0 : IsInsets, T1 : IsInsets] Insets::min(a : T0, b : T1) -> Insets {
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
let m_insets__of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/Insets", b"of", b"(Landroid/graphics/Rect;)Landroidx/core/graphics/Insets;",
  true,
)

///|
/// Return an Insets instance with the appropriate values.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/Insets#of(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] Insets::of(r : T) -> Insets {
  let value = m_insets__of.invoke_static_obj_obj(r.as_rect().as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      Insets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Insets::from_jobject(obj)
  }
}

///|
let m_insets__of_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/Insets", b"of", b"(IIII)Landroidx/core/graphics/Insets;",
  true,
)

///|
/// Return an Insets instance with the appropriate values.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/Insets#of(int,%20int,%20int,%20int)>
pub fn Insets::of_int_int_int_int(
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Insets {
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
let m_insets__subtract : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/Insets", b"subtract", b"(Landroidx/core/graphics/Insets;Landroidx/core/graphics/Insets;)Landroidx/core/graphics/Insets;",
  true,
)

///|
/// Subtract two Insets.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/Insets#subtract(androidx.core.graphics.Insets,%20androidx.core.graphics.Insets)>
pub fn[T0 : IsInsets, T1 : IsInsets] Insets::subtract(a : T0, b : T1) -> Insets {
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
let m_insets__to_compat_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/Insets", b"toCompatInsets", b"(Landroid/graphics/Insets;)Landroidx/core/graphics/Insets;",
  true,
)

///|
/// Return a copy of the given `android.graphics.Insets` instance, converted to be an `Insets` instance from AndroidX.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/Insets#toCompatInsets(android.graphics.Insets)>
pub fn[T : @AndroidGraphics.IsInsets] Insets::to_compat_insets(
  insets : T,
) -> Insets {
  let value = m_insets__to_compat_insets.invoke_static_obj_obj(
    insets.as_insets().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Insets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Insets::from_jobject(obj)
  }
}

///|
let m_insets__to_platform_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/Insets", b"toPlatformInsets", b"()Landroid/graphics/Insets;",
  false,
)

///|
/// Return a copy this instance, converted to be an `android.graphics.Insets` instance from the platform.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/Insets#toPlatformInsets()>
pub fn Insets::to_platform_insets(self : Insets) -> @AndroidGraphics.Insets {
  let value = m_insets__to_platform_insets.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Insets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Insets::from_jobject(obj)
  }
}

///|
let m_insets__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/Insets", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/Insets#toString()>
pub fn Insets::to_string_(self : Insets) -> String {
  let value = m_insets__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_insets__wrap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/Insets", b"wrap", b"(Landroid/graphics/Insets;)Landroidx/core/graphics/Insets;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/Insets#wrap(android.graphics.Insets)>
pub fn[T : @AndroidGraphics.IsInsets] Insets::wrap(insets : T) -> Insets {
  let value = m_insets__wrap.invoke_static_obj_obj(
    insets.as_insets().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Insets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Insets::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Insets::cast(obj : T) -> Insets? {
  @JniRuntime.cast(obj.as_jobject())
}
