///|
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator>
/// java: android.animation.ObjectAnimator
pub struct ObjectAnimator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ObjectAnimator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ObjectAnimator with fn from_jobject(obj) {
  ObjectAnimator(obj)
}

///|
pub impl @JniRuntime.JavaObject for ObjectAnimator with fn static_class_name() {
  Some(b"android/animation/ObjectAnimator")
}

///|
pub impl Eq for ObjectAnimator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ObjectAnimator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ObjectAnimator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ObjectAnimator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ObjectAnimator with Eq::{equal, not_equal}

///|
pub extend ObjectAnimator with Hash::{hash_combine, hash}

///|
pub extend ObjectAnimator with Show::{output, to_string}

///|
pub impl @debug.Debug for ObjectAnimator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ObjectAnimator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ObjectAnimator with @debug.Debug::{to_repr}

///|
pub(open) trait IsObjectAnimator {
  fn as_object_animator(Self) -> ObjectAnimator
}

///|
pub impl IsObjectAnimator for ObjectAnimator with fn as_object_animator(self) {
  self
}

///|
pub extend ObjectAnimator with IsObjectAnimator::{as_object_animator}

///|
pub impl IsAnimator for ObjectAnimator with fn as_animator(self) {
  Animator::from_jobject(self.0)
}

///|
pub extend ObjectAnimator with IsAnimator::{as_animator}

///|
pub impl IsValueAnimator for ObjectAnimator with fn as_value_animator(self) {
  ValueAnimator::from_jobject(self.0)
}

///|
pub extend ObjectAnimator with IsValueAnimator::{as_value_animator}

///|
pub impl @JavaLang.IsCloneable for ObjectAnimator with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend ObjectAnimator with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for ObjectAnimator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ObjectAnimator with @JavaLang.IsObject::{as_object}

///|
let m_object_animator__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"clone", b"()Landroid/animation/ObjectAnimator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#clone()>
pub fn ObjectAnimator::clone(self : ObjectAnimator) -> ObjectAnimator? {
  let value = m_object_animator__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ObjectAnimator::from_jobject(obj))
  }
}

///|
let m_object_animator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#ObjectAnimator()>
pub fn ObjectAnimator::new() -> ObjectAnimator {
  let made = m_object_animator__new.invoke_new_0()
  match made {
    Some(obj) => ObjectAnimator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ObjectAnimator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_object_animator__of_argb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"ofArgb", b"(Ljava/lang/Object;Landroid/util/Property;[I)Landroid/animation/ObjectAnimator;",
  true,
)

///|
/// signature: <T:Ljava/lang/Object;>(TT;Landroid/util/Property<TT;Ljava/lang/Integer;>;[I)Landroid/animation/ObjectAnimator;
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#ofArgb(java.lang.Object,%20android.util.Property,%20int[])>
pub fn[T : @JniRuntime.JavaObject, W : @AndroidUtil.IsProperty] ObjectAnimator::of_argb(
  target : T,
  property : W,
  values : @JniRuntime.JIntArray,
) -> ObjectAnimator? {
  let args = m_object_animator__of_argb.borrow_args(3)
  let held0 = target.as_jobject()
  args.set_obj(0, held0)
  let held1 = property.as_property().as_jobject()
  args.set_obj(1, held1)
  let held2 = values.as_jobject()
  args.set_obj(2, held2)
  let value = m_object_animator__of_argb.invoke_static_obj(args)
  m_object_animator__of_argb.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(ObjectAnimator::from_jobject(obj))
  }
}

///|
let m_object_animator__of_argb_string_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"ofArgb", b"(Ljava/lang/Object;Ljava/lang/String;[I)Landroid/animation/ObjectAnimator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#ofArgb(java.lang.Object,%20java.lang.String,%20int[])>
pub fn[T : @JavaLang.IsObject] ObjectAnimator::of_argb_string_array_int(
  target : T,
  property_name : String,
  values : @JniRuntime.JIntArray,
) -> ObjectAnimator? {
  let args = m_object_animator__of_argb_string_array_int.borrow_args(3)
  let held0 = target.as_object().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, property_name)
  let held2 = values.as_jobject()
  args.set_obj(2, held2)
  let value = m_object_animator__of_argb_string_array_int.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_object_animator__of_argb_string_array_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(ObjectAnimator::from_jobject(obj))
  }
}

///|
let m_object_animator__of_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"ofFloat", b"(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#ofFloat(java.lang.Object,%20java.lang.String,%20float[])>
pub fn[T : @JavaLang.IsObject] ObjectAnimator::of_float(
  target : T,
  property_name : String,
  values : @JniRuntime.JFloatArray,
) -> ObjectAnimator? {
  let args = m_object_animator__of_float.borrow_args(3)
  let held0 = target.as_object().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, property_name)
  let held2 = values.as_jobject()
  args.set_obj(2, held2)
  let value = m_object_animator__of_float.invoke_static_obj(args)
  args.drop_locals()
  m_object_animator__of_float.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(ObjectAnimator::from_jobject(obj))
  }
}

///|
let m_object_animator__of_float_property_array_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"ofFloat", b"(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;",
  true,
)

///|
/// signature: <T:Ljava/lang/Object;>(TT;Landroid/util/Property<TT;Ljava/lang/Float;>;[F)Landroid/animation/ObjectAnimator;
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#ofFloat(java.lang.Object,%20android.util.Property,%20float[])>
pub fn[T : @JniRuntime.JavaObject, W : @AndroidUtil.IsProperty] ObjectAnimator::of_float_property_array_float(
  target : T,
  property : W,
  values : @JniRuntime.JFloatArray,
) -> ObjectAnimator? {
  let args = m_object_animator__of_float_property_array_float.borrow_args(3)
  let held0 = target.as_jobject()
  args.set_obj(0, held0)
  let held1 = property.as_property().as_jobject()
  args.set_obj(1, held1)
  let held2 = values.as_jobject()
  args.set_obj(2, held2)
  let value = m_object_animator__of_float_property_array_float.invoke_static_obj(
    args,
  )
  m_object_animator__of_float_property_array_float.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(ObjectAnimator::from_jobject(obj))
  }
}

///|
let m_object_animator__of_float_property_property_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"ofFloat", b"(Ljava/lang/Object;Landroid/util/Property;Landroid/util/Property;Landroid/graphics/Path;)Landroid/animation/ObjectAnimator;",
  true,
)

///|
/// signature: <T:Ljava/lang/Object;>(TT;Landroid/util/Property<TT;Ljava/lang/Float;>;Landroid/util/Property<TT;Ljava/lang/Float;>;Landroid/graphics/Path;)Landroid/animation/ObjectAnimator;
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#ofFloat(java.lang.Object,%20android.util.Property,%20android.util.Property,%20android.graphics.Path)>
pub fn[
  T : @JniRuntime.JavaObject,
  T1 : @AndroidUtil.IsProperty,
  T2 : @AndroidUtil.IsProperty,
  T3 : @AndroidGraphics.IsPath,
] ObjectAnimator::of_float_property_property_path(
  target : T,
  x_property : T1,
  y_property : T2,
  path : T3,
) -> ObjectAnimator? {
  let args = m_object_animator__of_float_property_property_path.borrow_args(4)
  let held0 = target.as_jobject()
  args.set_obj(0, held0)
  let held1 = x_property.as_property().as_jobject()
  args.set_obj(1, held1)
  let held2 = y_property.as_property().as_jobject()
  args.set_obj(2, held2)
  let held3 = path.as_path().as_jobject()
  args.set_obj(3, held3)
  let value = m_object_animator__of_float_property_property_path.invoke_static_obj(
    args,
  )
  m_object_animator__of_float_property_property_path.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(ObjectAnimator::from_jobject(obj))
  }
}

///|
let m_object_animator__of_float_string_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"ofFloat", b"(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Path;)Landroid/animation/ObjectAnimator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#ofFloat(java.lang.Object,%20java.lang.String,%20java.lang.String,%20android.graphics.Path)>
pub fn[T0 : @JavaLang.IsObject, T3 : @AndroidGraphics.IsPath] ObjectAnimator::of_float_string_path(
  target : T0,
  x_property_name : String,
  y_property_name : String,
  path : T3,
) -> ObjectAnimator? {
  let args = m_object_animator__of_float_string_path.borrow_args(4)
  let held0 = target.as_object().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, x_property_name)
  args.set_string(2, y_property_name)
  let held3 = path.as_path().as_jobject()
  args.set_obj(3, held3)
  let value = m_object_animator__of_float_string_path.invoke_static_obj(args)
  args.drop_locals()
  m_object_animator__of_float_string_path.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(ObjectAnimator::from_jobject(obj))
  }
}

///|
let m_object_animator__of_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"ofInt", b"(Ljava/lang/Object;Ljava/lang/String;[I)Landroid/animation/ObjectAnimator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#ofInt(java.lang.Object,%20java.lang.String,%20int[])>
pub fn[T : @JavaLang.IsObject] ObjectAnimator::of_int(
  target : T,
  property_name : String,
  values : @JniRuntime.JIntArray,
) -> ObjectAnimator? {
  let args = m_object_animator__of_int.borrow_args(3)
  let held0 = target.as_object().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, property_name)
  let held2 = values.as_jobject()
  args.set_obj(2, held2)
  let value = m_object_animator__of_int.invoke_static_obj(args)
  args.drop_locals()
  m_object_animator__of_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(ObjectAnimator::from_jobject(obj))
  }
}

///|
let m_object_animator__of_int_property_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"ofInt", b"(Ljava/lang/Object;Landroid/util/Property;[I)Landroid/animation/ObjectAnimator;",
  true,
)

///|
/// signature: <T:Ljava/lang/Object;>(TT;Landroid/util/Property<TT;Ljava/lang/Integer;>;[I)Landroid/animation/ObjectAnimator;
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#ofInt(java.lang.Object,%20android.util.Property,%20int[])>
pub fn[T : @JniRuntime.JavaObject, W : @AndroidUtil.IsProperty] ObjectAnimator::of_int_property_array_int(
  target : T,
  property : W,
  values : @JniRuntime.JIntArray,
) -> ObjectAnimator? {
  let args = m_object_animator__of_int_property_array_int.borrow_args(3)
  let held0 = target.as_jobject()
  args.set_obj(0, held0)
  let held1 = property.as_property().as_jobject()
  args.set_obj(1, held1)
  let held2 = values.as_jobject()
  args.set_obj(2, held2)
  let value = m_object_animator__of_int_property_array_int.invoke_static_obj(
    args,
  )
  m_object_animator__of_int_property_array_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(ObjectAnimator::from_jobject(obj))
  }
}

///|
let m_object_animator__of_int_property_property_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"ofInt", b"(Ljava/lang/Object;Landroid/util/Property;Landroid/util/Property;Landroid/graphics/Path;)Landroid/animation/ObjectAnimator;",
  true,
)

///|
/// signature: <T:Ljava/lang/Object;>(TT;Landroid/util/Property<TT;Ljava/lang/Integer;>;Landroid/util/Property<TT;Ljava/lang/Integer;>;Landroid/graphics/Path;)Landroid/animation/ObjectAnimator;
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#ofInt(java.lang.Object,%20android.util.Property,%20android.util.Property,%20android.graphics.Path)>
pub fn[
  T : @JniRuntime.JavaObject,
  T1 : @AndroidUtil.IsProperty,
  T2 : @AndroidUtil.IsProperty,
  T3 : @AndroidGraphics.IsPath,
] ObjectAnimator::of_int_property_property_path(
  target : T,
  x_property : T1,
  y_property : T2,
  path : T3,
) -> ObjectAnimator? {
  let args = m_object_animator__of_int_property_property_path.borrow_args(4)
  let held0 = target.as_jobject()
  args.set_obj(0, held0)
  let held1 = x_property.as_property().as_jobject()
  args.set_obj(1, held1)
  let held2 = y_property.as_property().as_jobject()
  args.set_obj(2, held2)
  let held3 = path.as_path().as_jobject()
  args.set_obj(3, held3)
  let value = m_object_animator__of_int_property_property_path.invoke_static_obj(
    args,
  )
  m_object_animator__of_int_property_property_path.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(ObjectAnimator::from_jobject(obj))
  }
}

///|
let m_object_animator__of_int_string_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"ofInt", b"(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Path;)Landroid/animation/ObjectAnimator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#ofInt(java.lang.Object,%20java.lang.String,%20java.lang.String,%20android.graphics.Path)>
pub fn[T0 : @JavaLang.IsObject, T3 : @AndroidGraphics.IsPath] ObjectAnimator::of_int_string_path(
  target : T0,
  x_property_name : String,
  y_property_name : String,
  path : T3,
) -> ObjectAnimator? {
  let args = m_object_animator__of_int_string_path.borrow_args(4)
  let held0 = target.as_object().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, x_property_name)
  args.set_string(2, y_property_name)
  let held3 = path.as_path().as_jobject()
  args.set_obj(3, held3)
  let value = m_object_animator__of_int_string_path.invoke_static_obj(args)
  args.drop_locals()
  m_object_animator__of_int_string_path.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(ObjectAnimator::from_jobject(obj))
  }
}

///|
let m_object_animator__of_multi_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"ofMultiFloat", b"(Ljava/lang/Object;Ljava/lang/String;Landroid/graphics/Path;)Landroid/animation/ObjectAnimator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#ofMultiFloat(java.lang.Object,%20java.lang.String,%20android.graphics.Path)>
pub fn[T0 : @JavaLang.IsObject, T2 : @AndroidGraphics.IsPath] ObjectAnimator::of_multi_float(
  target : T0,
  property_name : String,
  path : T2,
) -> ObjectAnimator? {
  let args = m_object_animator__of_multi_float.borrow_args(3)
  let held0 = target.as_object().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, property_name)
  let held2 = path.as_path().as_jobject()
  args.set_obj(2, held2)
  let value = m_object_animator__of_multi_float.invoke_static_obj(args)
  args.drop_locals()
  m_object_animator__of_multi_float.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(ObjectAnimator::from_jobject(obj))
  }
}

///|
let m_object_animator__of_multi_float_array_array_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"ofMultiFloat", b"(Ljava/lang/Object;Ljava/lang/String;[[F)Landroid/animation/ObjectAnimator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#ofMultiFloat(java.lang.Object,%20java.lang.String,%20float[][])>
pub fn[T : @JavaLang.IsObject] ObjectAnimator::of_multi_float_array_array_float(
  target : T,
  property_name : String,
  values : @JniRuntime.JObjectArray[@JniRuntime.JFloatArray],
) -> ObjectAnimator? {
  let args = m_object_animator__of_multi_float_array_array_float.borrow_args(3)
  let held0 = target.as_object().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, property_name)
  let held2 = values.as_jobject()
  args.set_obj(2, held2)
  let value = m_object_animator__of_multi_float_array_array_float.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_object_animator__of_multi_float_array_array_float.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(ObjectAnimator::from_jobject(obj))
  }
}

///|
let m_object_animator__of_multi_float_type_converter_type_evaluator_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"ofMultiFloat", b"(Ljava/lang/Object;Ljava/lang/String;Landroid/animation/TypeConverter;Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/ObjectAnimator;",
  true,
)

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/Object;Ljava/lang/String;Landroid/animation/TypeConverter<TT;[F>;Landroid/animation/TypeEvaluator<TT;>;[TT;)Landroid/animation/ObjectAnimator;
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#ofMultiFloat(java.lang.Object,%20java.lang.String,%20android.animation.TypeConverter,%20android.animation.TypeEvaluator,%20java.lang.Object[])>
pub fn[T0 : @JavaLang.IsObject, T2 : IsTypeConverter, T3 : IsTypeEvaluator] ObjectAnimator::of_multi_float_type_converter_type_evaluator_array_object(
  target : T0,
  property_name : String,
  converter : T2,
  evaluator : T3,
  values : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> ObjectAnimator? {
  let args = m_object_animator__of_multi_float_type_converter_type_evaluator_array_object.borrow_args(
    5,
  )
  let held0 = target.as_object().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, property_name)
  let held2 = converter.as_type_converter().as_jobject()
  args.set_obj(2, held2)
  let held3 = evaluator.as_type_evaluator().as_jobject()
  args.set_obj(3, held3)
  let held4 = values.as_jobject()
  args.set_obj(4, held4)
  let value = m_object_animator__of_multi_float_type_converter_type_evaluator_array_object.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_object_animator__of_multi_float_type_converter_type_evaluator_array_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  match value {
    None => None
    Some(obj) => Some(ObjectAnimator::from_jobject(obj))
  }
}

///|
let m_object_animator__of_multi_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"ofMultiInt", b"(Ljava/lang/Object;Ljava/lang/String;Landroid/graphics/Path;)Landroid/animation/ObjectAnimator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#ofMultiInt(java.lang.Object,%20java.lang.String,%20android.graphics.Path)>
pub fn[T0 : @JavaLang.IsObject, T2 : @AndroidGraphics.IsPath] ObjectAnimator::of_multi_int(
  target : T0,
  property_name : String,
  path : T2,
) -> ObjectAnimator? {
  let args = m_object_animator__of_multi_int.borrow_args(3)
  let held0 = target.as_object().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, property_name)
  let held2 = path.as_path().as_jobject()
  args.set_obj(2, held2)
  let value = m_object_animator__of_multi_int.invoke_static_obj(args)
  args.drop_locals()
  m_object_animator__of_multi_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(ObjectAnimator::from_jobject(obj))
  }
}

///|
let m_object_animator__of_multi_int_array_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"ofMultiInt", b"(Ljava/lang/Object;Ljava/lang/String;[[I)Landroid/animation/ObjectAnimator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#ofMultiInt(java.lang.Object,%20java.lang.String,%20int[][])>
pub fn[T : @JavaLang.IsObject] ObjectAnimator::of_multi_int_array_array_int(
  target : T,
  property_name : String,
  values : @JniRuntime.JObjectArray[@JniRuntime.JIntArray],
) -> ObjectAnimator? {
  let args = m_object_animator__of_multi_int_array_array_int.borrow_args(3)
  let held0 = target.as_object().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, property_name)
  let held2 = values.as_jobject()
  args.set_obj(2, held2)
  let value = m_object_animator__of_multi_int_array_array_int.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_object_animator__of_multi_int_array_array_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(ObjectAnimator::from_jobject(obj))
  }
}

///|
let m_object_animator__of_multi_int_type_converter_type_evaluator_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"ofMultiInt", b"(Ljava/lang/Object;Ljava/lang/String;Landroid/animation/TypeConverter;Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/ObjectAnimator;",
  true,
)

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/Object;Ljava/lang/String;Landroid/animation/TypeConverter<TT;[I>;Landroid/animation/TypeEvaluator<TT;>;[TT;)Landroid/animation/ObjectAnimator;
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#ofMultiInt(java.lang.Object,%20java.lang.String,%20android.animation.TypeConverter,%20android.animation.TypeEvaluator,%20java.lang.Object[])>
pub fn[T0 : @JavaLang.IsObject, T2 : IsTypeConverter, T3 : IsTypeEvaluator] ObjectAnimator::of_multi_int_type_converter_type_evaluator_array_object(
  target : T0,
  property_name : String,
  converter : T2,
  evaluator : T3,
  values : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> ObjectAnimator? {
  let args = m_object_animator__of_multi_int_type_converter_type_evaluator_array_object.borrow_args(
    5,
  )
  let held0 = target.as_object().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, property_name)
  let held2 = converter.as_type_converter().as_jobject()
  args.set_obj(2, held2)
  let held3 = evaluator.as_type_evaluator().as_jobject()
  args.set_obj(3, held3)
  let held4 = values.as_jobject()
  args.set_obj(4, held4)
  let value = m_object_animator__of_multi_int_type_converter_type_evaluator_array_object.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_object_animator__of_multi_int_type_converter_type_evaluator_array_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  match value {
    None => None
    Some(obj) => Some(ObjectAnimator::from_jobject(obj))
  }
}

///|
let m_object_animator__of_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"ofObject", b"(Ljava/lang/Object;Ljava/lang/String;Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/ObjectAnimator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#ofObject(java.lang.Object,%20java.lang.String,%20android.animation.TypeEvaluator,%20java.lang.Object[])>
pub fn[T0 : @JavaLang.IsObject, T2 : IsTypeEvaluator] ObjectAnimator::of_object(
  target : T0,
  property_name : String,
  evaluator : T2,
  values : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> ObjectAnimator? {
  let args = m_object_animator__of_object.borrow_args(4)
  let held0 = target.as_object().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, property_name)
  let held2 = evaluator.as_type_evaluator().as_jobject()
  args.set_obj(2, held2)
  let held3 = values.as_jobject()
  args.set_obj(3, held3)
  let value = m_object_animator__of_object.invoke_static_obj(args)
  args.drop_locals()
  m_object_animator__of_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(ObjectAnimator::from_jobject(obj))
  }
}

///|
let m_object_animator__of_object_property_type_converter_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"ofObject", b"(Ljava/lang/Object;Landroid/util/Property;Landroid/animation/TypeConverter;Landroid/graphics/Path;)Landroid/animation/ObjectAnimator;",
  true,
)

///|
/// signature: <T:Ljava/lang/Object;V:Ljava/lang/Object;>(TT;Landroid/util/Property<TT;TV;>;Landroid/animation/TypeConverter<Landroid/graphics/PointF;TV;>;Landroid/graphics/Path;)Landroid/animation/ObjectAnimator;
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#ofObject(java.lang.Object,%20android.util.Property,%20android.animation.TypeConverter,%20android.graphics.Path)>
pub fn[
  T : @JniRuntime.JavaObject,
  T1 : @AndroidUtil.IsProperty,
  T2 : IsTypeConverter,
  T3 : @AndroidGraphics.IsPath,
] ObjectAnimator::of_object_property_type_converter_path(
  target : T,
  property : T1,
  converter : T2?,
  path : T3,
) -> ObjectAnimator {
  let args = m_object_animator__of_object_property_type_converter_path.borrow_args(
    4,
  )
  let held0 = target.as_jobject()
  args.set_obj(0, held0)
  let held1 = property.as_property().as_jobject()
  args.set_obj(1, held1)
  let held2 = match converter {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_type_converter().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = path.as_path().as_jobject()
  args.set_obj(3, held3)
  let value = m_object_animator__of_object_property_type_converter_path.invoke_static_obj(
    args,
  )
  m_object_animator__of_object_property_type_converter_path.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      ObjectAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ObjectAnimator::from_jobject(obj)
  }
}

///|
let m_object_animator__of_object_property_type_converter_type_evaluator_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"ofObject", b"(Ljava/lang/Object;Landroid/util/Property;Landroid/animation/TypeConverter;Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/ObjectAnimator;",
  true,
)

///|
/// signature: <T:Ljava/lang/Object;V:Ljava/lang/Object;P:Ljava/lang/Object;>(TT;Landroid/util/Property<TT;TP;>;Landroid/animation/TypeConverter<TV;TP;>;Landroid/animation/TypeEvaluator<TV;>;[TV;)Landroid/animation/ObjectAnimator;
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#ofObject(java.lang.Object,%20android.util.Property,%20android.animation.TypeConverter,%20android.animation.TypeEvaluator,%20java.lang.Object[])>
pub fn[
  T : @JniRuntime.JavaObject,
  T1 : @AndroidUtil.IsProperty,
  T2 : IsTypeConverter,
  T3 : IsTypeEvaluator,
] ObjectAnimator::of_object_property_type_converter_type_evaluator_array_object(
  target : T,
  property : T1,
  converter : T2,
  evaluator : T3,
  values : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> ObjectAnimator {
  let args = m_object_animator__of_object_property_type_converter_type_evaluator_array_object.borrow_args(
    5,
  )
  let held0 = target.as_jobject()
  args.set_obj(0, held0)
  let held1 = property.as_property().as_jobject()
  args.set_obj(1, held1)
  let held2 = converter.as_type_converter().as_jobject()
  args.set_obj(2, held2)
  let held3 = evaluator.as_type_evaluator().as_jobject()
  args.set_obj(3, held3)
  let held4 = values.as_jobject()
  args.set_obj(4, held4)
  let value = m_object_animator__of_object_property_type_converter_type_evaluator_array_object.invoke_static_obj(
    args,
  )
  m_object_animator__of_object_property_type_converter_type_evaluator_array_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  match value {
    None => {
      @JniRuntime.abort_null()
      ObjectAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ObjectAnimator::from_jobject(obj)
  }
}

///|
let m_object_animator__of_object_property_type_evaluator_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"ofObject", b"(Ljava/lang/Object;Landroid/util/Property;Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/ObjectAnimator;",
  true,
)

///|
/// signature: <T:Ljava/lang/Object;V:Ljava/lang/Object;>(TT;Landroid/util/Property<TT;TV;>;Landroid/animation/TypeEvaluator<TV;>;[TV;)Landroid/animation/ObjectAnimator;
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#ofObject(java.lang.Object,%20android.util.Property,%20android.animation.TypeEvaluator,%20java.lang.Object[])>
pub fn[
  T : @JniRuntime.JavaObject,
  T1 : @AndroidUtil.IsProperty,
  T2 : IsTypeEvaluator,
] ObjectAnimator::of_object_property_type_evaluator_array_object(
  target : T,
  property : T1,
  evaluator : T2,
  values : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> ObjectAnimator {
  let args = m_object_animator__of_object_property_type_evaluator_array_object.borrow_args(
    4,
  )
  let held0 = target.as_jobject()
  args.set_obj(0, held0)
  let held1 = property.as_property().as_jobject()
  args.set_obj(1, held1)
  let held2 = evaluator.as_type_evaluator().as_jobject()
  args.set_obj(2, held2)
  let held3 = values.as_jobject()
  args.set_obj(3, held3)
  let value = m_object_animator__of_object_property_type_evaluator_array_object.invoke_static_obj(
    args,
  )
  m_object_animator__of_object_property_type_evaluator_array_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      ObjectAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ObjectAnimator::from_jobject(obj)
  }
}

///|
let m_object_animator__of_object_type_converter_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"ofObject", b"(Ljava/lang/Object;Ljava/lang/String;Landroid/animation/TypeConverter;Landroid/graphics/Path;)Landroid/animation/ObjectAnimator;",
  true,
)

///|
/// signature: (Ljava/lang/Object;Ljava/lang/String;Landroid/animation/TypeConverter<Landroid/graphics/PointF;*>;Landroid/graphics/Path;)Landroid/animation/ObjectAnimator;
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#ofObject(java.lang.Object,%20java.lang.String,%20android.animation.TypeConverter,%20android.graphics.Path)>
pub fn[
  T0 : @JavaLang.IsObject,
  T2 : IsTypeConverter,
  T3 : @AndroidGraphics.IsPath,
] ObjectAnimator::of_object_type_converter_path(
  target : T0,
  property_name : String,
  converter : T2?,
  path : T3,
) -> ObjectAnimator {
  let args = m_object_animator__of_object_type_converter_path.borrow_args(4)
  let held0 = target.as_object().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, property_name)
  let held2 = match converter {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_type_converter().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = path.as_path().as_jobject()
  args.set_obj(3, held3)
  let value = m_object_animator__of_object_type_converter_path.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_object_animator__of_object_type_converter_path.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      ObjectAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ObjectAnimator::from_jobject(obj)
  }
}

///|
let m_object_animator__of_property_values_holder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"ofPropertyValuesHolder", b"(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#ofPropertyValuesHolder(java.lang.Object,%20android.animation.PropertyValuesHolder[])>
pub fn[T : @JavaLang.IsObject] ObjectAnimator::of_property_values_holder(
  target : T,
  values : @JniRuntime.JObjectArray[PropertyValuesHolder],
) -> ObjectAnimator {
  let args = m_object_animator__of_property_values_holder.borrow_args(2)
  let held0 = target.as_object().as_jobject()
  args.set_obj(0, held0)
  let held1 = values.as_jobject()
  args.set_obj(1, held1)
  let value = m_object_animator__of_property_values_holder.invoke_static_obj(
    args,
  )
  m_object_animator__of_property_values_holder.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ObjectAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ObjectAnimator::from_jobject(obj)
  }
}

///|
let m_object_animator__property_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"getPropertyName", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#getPropertyName()>
pub fn ObjectAnimator::property_name(self : ObjectAnimator) -> String? {
  let value = m_object_animator__property_name.invoke_string_0(self.0)
  value
}

///|
let m_object_animator__set_auto_cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"setAutoCancel", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#setAutoCancel(boolean)>
pub fn ObjectAnimator::set_auto_cancel(
  self : ObjectAnimator,
  cancel : Bool,
) -> Unit {
  m_object_animator__set_auto_cancel.invoke_void_bool(self.0, cancel)
}

///|
let m_object_animator__set_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"setDuration", b"(J)Landroid/animation/ObjectAnimator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#setDuration(long)>
pub fn ObjectAnimator::set_duration(
  self : ObjectAnimator,
  duration : Int64,
) -> ObjectAnimator {
  let value = m_object_animator__set_duration.invoke_obj_i64(self.0, duration)
  match value {
    None => {
      @JniRuntime.abort_null()
      ObjectAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ObjectAnimator::from_jobject(obj)
  }
}

///|
let m_object_animator__set_float_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"setFloatValues", b"([F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#setFloatValues(float[])>
pub fn ObjectAnimator::set_float_values(
  self : ObjectAnimator,
  values : @JniRuntime.JFloatArray,
) -> Unit {
  m_object_animator__set_float_values.invoke_void_obj(
    self.0,
    values.as_jobject(),
  )
}

///|
let m_object_animator__set_int_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"setIntValues", b"([I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#setIntValues(int[])>
pub fn ObjectAnimator::set_int_values(
  self : ObjectAnimator,
  values : @JniRuntime.JIntArray,
) -> Unit {
  m_object_animator__set_int_values.invoke_void_obj(self.0, values.as_jobject())
}

///|
let m_object_animator__set_object_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"setObjectValues", b"([Ljava/lang/Object;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#setObjectValues(java.lang.Object[])>
pub fn ObjectAnimator::set_object_values(
  self : ObjectAnimator,
  values : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> Unit {
  m_object_animator__set_object_values.invoke_void_obj(
    self.0,
    values.as_jobject(),
  )
}

///|
let m_object_animator__set_property : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"setProperty", b"(Landroid/util/Property;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#setProperty(android.util.Property)>
pub fn[T : @AndroidUtil.IsProperty] ObjectAnimator::set_property(
  self : ObjectAnimator,
  property : T,
) -> Unit {
  m_object_animator__set_property.invoke_void_obj(
    self.0,
    property.as_property().as_jobject(),
  )
}

///|
let m_object_animator__set_property_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"setPropertyName", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#setPropertyName(java.lang.String)>
pub fn ObjectAnimator::set_property_name(
  self : ObjectAnimator,
  property_name : String,
) -> Unit {
  let args = m_object_animator__set_property_name.borrow_args(1)
  args.set_string(0, property_name)
  m_object_animator__set_property_name.invoke_void(self.0, args)
  args.drop_locals()
  m_object_animator__set_property_name.release_args()
}

///|
let m_object_animator__set_target : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"setTarget", b"(Ljava/lang/Object;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#setTarget(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ObjectAnimator::set_target(
  self : ObjectAnimator,
  target : T?,
) -> Unit {
  let held0 = match target {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  m_object_animator__set_target.invoke_void_obj(self.0, held0)
}

///|
let m_object_animator__setup_end_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"setupEndValues", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#setupEndValues()>
pub fn ObjectAnimator::setup_end_values(self : ObjectAnimator) -> Unit {
  m_object_animator__setup_end_values.invoke_void_0(self.0)
}

///|
let m_object_animator__setup_start_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"setupStartValues", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#setupStartValues()>
pub fn ObjectAnimator::setup_start_values(self : ObjectAnimator) -> Unit {
  m_object_animator__setup_start_values.invoke_void_0(self.0)
}

///|
let m_object_animator__start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"start", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#start()>
pub fn ObjectAnimator::start(self : ObjectAnimator) -> Unit {
  m_object_animator__start.invoke_void_0(self.0)
}

///|
let m_object_animator__target : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"getTarget", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#getTarget()>
pub fn ObjectAnimator::target(self : ObjectAnimator) -> @JavaLang.Object? {
  let value = m_object_animator__target.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_object_animator__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ObjectAnimator", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ObjectAnimator#toString()>
pub fn ObjectAnimator::to_string_(self : ObjectAnimator) -> String {
  let value = m_object_animator__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ObjectAnimator::cast(
  obj : T,
) -> ObjectAnimator? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#setValues(android.animation.PropertyValuesHolder[])>
pub fn ObjectAnimator::set_values(
  self : ObjectAnimator,
  values : @JniRuntime.JObjectArray[PropertyValuesHolder],
) -> Unit {
  self.as_value_animator().set_values(values)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#getValues()>
pub fn ObjectAnimator::values(
  self : ObjectAnimator,
) -> @JniRuntime.JObjectArray[PropertyValuesHolder]? {
  self.as_value_animator().values()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#getDuration()>
pub fn ObjectAnimator::duration(self : ObjectAnimator) -> Int64 {
  self.as_value_animator().duration()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#getTotalDuration()>
pub fn ObjectAnimator::total_duration(self : ObjectAnimator) -> Int64 {
  self.as_value_animator().total_duration()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#setCurrentPlayTime(long)>
pub fn ObjectAnimator::set_current_play_time(
  self : ObjectAnimator,
  play_time : Int64,
) -> Unit {
  self.as_value_animator().set_current_play_time(play_time)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#setCurrentFraction(float)>
pub fn ObjectAnimator::set_current_fraction(
  self : ObjectAnimator,
  fraction : Float,
) -> Unit {
  self.as_value_animator().set_current_fraction(fraction)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#getCurrentPlayTime()>
pub fn ObjectAnimator::current_play_time(self : ObjectAnimator) -> Int64 {
  self.as_value_animator().current_play_time()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#getStartDelay()>
pub fn ObjectAnimator::start_delay(self : ObjectAnimator) -> Int64 {
  self.as_value_animator().start_delay()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#setStartDelay(long)>
pub fn ObjectAnimator::set_start_delay(
  self : ObjectAnimator,
  start_delay : Int64,
) -> Unit {
  self.as_value_animator().set_start_delay(start_delay)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#getAnimatedValue()>
pub fn ObjectAnimator::animated_value(
  self : ObjectAnimator,
) -> @JavaLang.Object? {
  self.as_value_animator().animated_value()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#getAnimatedValue(java.lang.String)>
pub fn ObjectAnimator::get_animated_value(
  self : ObjectAnimator,
  property_name : String,
) -> @JavaLang.Object? {
  self.as_value_animator().get_animated_value(property_name)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#setRepeatCount(int)>
pub fn ObjectAnimator::set_repeat_count(
  self : ObjectAnimator,
  value : Int32,
) -> Unit {
  self.as_value_animator().set_repeat_count(value)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#getRepeatCount()>
pub fn ObjectAnimator::repeat_count(self : ObjectAnimator) -> Int32 {
  self.as_value_animator().repeat_count()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#setRepeatMode(int)>
pub fn ObjectAnimator::set_repeat_mode(
  self : ObjectAnimator,
  value : Int32,
) -> Unit {
  self.as_value_animator().set_repeat_mode(value)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#getRepeatMode()>
pub fn ObjectAnimator::repeat_mode(self : ObjectAnimator) -> Int32 {
  self.as_value_animator().repeat_mode()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#addUpdateListener(android.animation.ValueAnimator.AnimatorUpdateListener)>
pub fn[T : IsValueAnimator_AnimatorUpdateListener] ObjectAnimator::add_update_listener(
  self : ObjectAnimator,
  listener : T,
) -> Unit {
  self.as_value_animator().add_update_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#removeAllUpdateListeners()>
pub fn ObjectAnimator::remove_all_update_listeners(
  self : ObjectAnimator,
) -> Unit {
  self.as_value_animator().remove_all_update_listeners()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#removeUpdateListener(android.animation.ValueAnimator.AnimatorUpdateListener)>
pub fn[T : IsValueAnimator_AnimatorUpdateListener] ObjectAnimator::remove_update_listener(
  self : ObjectAnimator,
  listener : T,
) -> Unit {
  self.as_value_animator().remove_update_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#setInterpolator(android.animation.TimeInterpolator)>
pub fn[T : IsTimeInterpolator] ObjectAnimator::set_interpolator(
  self : ObjectAnimator,
  value : T,
) -> Unit {
  self.as_value_animator().set_interpolator(value)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#getInterpolator()>
pub fn ObjectAnimator::interpolator(self : ObjectAnimator) -> TimeInterpolator? {
  self.as_value_animator().interpolator()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#setEvaluator(android.animation.TypeEvaluator)>
pub fn[T : IsTypeEvaluator] ObjectAnimator::set_evaluator(
  self : ObjectAnimator,
  value : T,
) -> Unit {
  self.as_value_animator().set_evaluator(value)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#cancel()>
pub fn ObjectAnimator::cancel(self : ObjectAnimator) -> Unit {
  self.as_value_animator().cancel()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#end()>
pub fn ObjectAnimator::end(self : ObjectAnimator) -> Unit {
  self.as_value_animator().end()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#resume()>
pub fn ObjectAnimator::resume_(self : ObjectAnimator) -> Unit {
  self.as_value_animator().resume_()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#pause()>
pub fn ObjectAnimator::pause(self : ObjectAnimator) -> Unit {
  self.as_value_animator().pause()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#isRunning()>
pub fn ObjectAnimator::is_running(self : ObjectAnimator) -> Bool {
  self.as_value_animator().is_running()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#isStarted()>
pub fn ObjectAnimator::is_started(self : ObjectAnimator) -> Bool {
  self.as_value_animator().is_started()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#reverse()>
pub fn ObjectAnimator::reverse(self : ObjectAnimator) -> Unit {
  self.as_value_animator().reverse()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#getAnimatedFraction()>
pub fn ObjectAnimator::animated_fraction(self : ObjectAnimator) -> Float {
  self.as_value_animator().animated_fraction()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#isPaused()>
pub fn ObjectAnimator::is_paused(self : ObjectAnimator) -> Bool {
  self.as_animator().is_paused()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#addListener(android.animation.Animator.AnimatorListener)>
pub fn[T : IsAnimator_AnimatorListener] ObjectAnimator::add_listener(
  self : ObjectAnimator,
  listener : T,
) -> Unit {
  self.as_animator().add_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#removeListener(android.animation.Animator.AnimatorListener)>
pub fn[T : IsAnimator_AnimatorListener] ObjectAnimator::remove_listener(
  self : ObjectAnimator,
  listener : T,
) -> Unit {
  self.as_animator().remove_listener(listener)
}

///|
/// signature: ()Ljava/util/ArrayList<Landroid/animation/Animator$AnimatorListener;>;
/// Docs: <https://developer.android.com/reference/android/animation/Animator#getListeners()>
pub fn ObjectAnimator::listeners(
  self : ObjectAnimator,
) -> @JavaUtil.ArrayList[Animator_AnimatorListener]? {
  self.as_animator().listeners()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#addPauseListener(android.animation.Animator.AnimatorPauseListener)>
pub fn[T : IsAnimator_AnimatorPauseListener] ObjectAnimator::add_pause_listener(
  self : ObjectAnimator,
  listener : T,
) -> Unit {
  self.as_animator().add_pause_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#removePauseListener(android.animation.Animator.AnimatorPauseListener)>
pub fn[T : IsAnimator_AnimatorPauseListener] ObjectAnimator::remove_pause_listener(
  self : ObjectAnimator,
  listener : T,
) -> Unit {
  self.as_animator().remove_pause_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#removeAllListeners()>
pub fn ObjectAnimator::remove_all_listeners(self : ObjectAnimator) -> Unit {
  self.as_animator().remove_all_listeners()
}
