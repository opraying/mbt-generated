///|
/// Docs: <https://developer.android.com/reference/android/animation/PropertyValuesHolder>
/// java: android.animation.PropertyValuesHolder
pub struct PropertyValuesHolder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PropertyValuesHolder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PropertyValuesHolder with fn from_jobject(
  obj,
) {
  PropertyValuesHolder(obj)
}

///|
pub impl @JniRuntime.JavaObject for PropertyValuesHolder with fn static_class_name() {
  Some(b"android/animation/PropertyValuesHolder")
}

///|
pub impl Eq for PropertyValuesHolder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PropertyValuesHolder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PropertyValuesHolder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PropertyValuesHolder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PropertyValuesHolder with Eq::{equal, not_equal}

///|
pub extend PropertyValuesHolder with Hash::{hash_combine, hash}

///|
pub extend PropertyValuesHolder with Show::{output, to_string}

///|
pub impl @debug.Debug for PropertyValuesHolder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PropertyValuesHolder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PropertyValuesHolder with @debug.Debug::{to_repr}

///|
pub(open) trait IsPropertyValuesHolder {
  fn as_property_values_holder(Self) -> PropertyValuesHolder
}

///|
pub impl IsPropertyValuesHolder for PropertyValuesHolder with fn as_property_values_holder(
  self,
) {
  self
}

///|
pub extend PropertyValuesHolder with IsPropertyValuesHolder::{
  as_property_values_holder,
}

///|
pub impl @JavaLang.IsCloneable for PropertyValuesHolder with fn as_cloneable(
  self,
) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend PropertyValuesHolder with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for PropertyValuesHolder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PropertyValuesHolder with @JavaLang.IsObject::{as_object}

///|
let m_property_values_holder__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/PropertyValuesHolder", b"clone", b"()Landroid/animation/PropertyValuesHolder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/PropertyValuesHolder#clone()>
pub fn PropertyValuesHolder::clone(
  self : PropertyValuesHolder,
) -> PropertyValuesHolder? {
  let value = m_property_values_holder__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(PropertyValuesHolder::from_jobject(obj))
  }
}

///|
let m_property_values_holder__of_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/PropertyValuesHolder", b"ofFloat", b"(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/PropertyValuesHolder#ofFloat(java.lang.String,%20float[])>
pub fn PropertyValuesHolder::of_float(
  property_name : String,
  values : @JniRuntime.JFloatArray,
) -> PropertyValuesHolder? {
  let args = m_property_values_holder__of_float.borrow_args(2)
  args.set_string(0, property_name)
  let held1 = values.as_jobject()
  args.set_obj(1, held1)
  let value = m_property_values_holder__of_float.invoke_static_obj(args)
  args.drop_locals()
  m_property_values_holder__of_float.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(PropertyValuesHolder::from_jobject(obj))
  }
}

///|
let m_property_values_holder__of_float_property_array_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/PropertyValuesHolder", b"ofFloat", b"(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;",
  true,
)

///|
/// signature: (Landroid/util/Property<*Ljava/lang/Float;>;[F)Landroid/animation/PropertyValuesHolder;
/// Docs: <https://developer.android.com/reference/android/animation/PropertyValuesHolder#ofFloat(android.util.Property,%20float[])>
pub fn[T : @AndroidUtil.IsProperty] PropertyValuesHolder::of_float_property_array_float(
  property : T,
  values : @JniRuntime.JFloatArray,
) -> PropertyValuesHolder? {
  let args = m_property_values_holder__of_float_property_array_float.borrow_args(
    2,
  )
  let held0 = property.as_property().as_jobject()
  args.set_obj(0, held0)
  let held1 = values.as_jobject()
  args.set_obj(1, held1)
  let value = m_property_values_holder__of_float_property_array_float.invoke_static_obj(
    args,
  )
  m_property_values_holder__of_float_property_array_float.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(PropertyValuesHolder::from_jobject(obj))
  }
}

///|
let m_property_values_holder__of_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/PropertyValuesHolder", b"ofInt", b"(Ljava/lang/String;[I)Landroid/animation/PropertyValuesHolder;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/PropertyValuesHolder#ofInt(java.lang.String,%20int[])>
pub fn PropertyValuesHolder::of_int(
  property_name : String,
  values : @JniRuntime.JIntArray,
) -> PropertyValuesHolder? {
  let args = m_property_values_holder__of_int.borrow_args(2)
  args.set_string(0, property_name)
  let held1 = values.as_jobject()
  args.set_obj(1, held1)
  let value = m_property_values_holder__of_int.invoke_static_obj(args)
  args.drop_locals()
  m_property_values_holder__of_int.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(PropertyValuesHolder::from_jobject(obj))
  }
}

///|
let m_property_values_holder__of_int_property_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/PropertyValuesHolder", b"ofInt", b"(Landroid/util/Property;[I)Landroid/animation/PropertyValuesHolder;",
  true,
)

///|
/// signature: (Landroid/util/Property<*Ljava/lang/Integer;>;[I)Landroid/animation/PropertyValuesHolder;
/// Docs: <https://developer.android.com/reference/android/animation/PropertyValuesHolder#ofInt(android.util.Property,%20int[])>
pub fn[T : @AndroidUtil.IsProperty] PropertyValuesHolder::of_int_property_array_int(
  property : T,
  values : @JniRuntime.JIntArray,
) -> PropertyValuesHolder? {
  let args = m_property_values_holder__of_int_property_array_int.borrow_args(2)
  let held0 = property.as_property().as_jobject()
  args.set_obj(0, held0)
  let held1 = values.as_jobject()
  args.set_obj(1, held1)
  let value = m_property_values_holder__of_int_property_array_int.invoke_static_obj(
    args,
  )
  m_property_values_holder__of_int_property_array_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(PropertyValuesHolder::from_jobject(obj))
  }
}

///|
let m_property_values_holder__of_keyframe : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/PropertyValuesHolder", b"ofKeyframe", b"(Ljava/lang/String;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/PropertyValuesHolder#ofKeyframe(java.lang.String,%20android.animation.Keyframe[])>
pub fn PropertyValuesHolder::of_keyframe(
  property_name : String,
  values : @JniRuntime.JObjectArray[Keyframe],
) -> PropertyValuesHolder? {
  let args = m_property_values_holder__of_keyframe.borrow_args(2)
  args.set_string(0, property_name)
  let held1 = values.as_jobject()
  args.set_obj(1, held1)
  let value = m_property_values_holder__of_keyframe.invoke_static_obj(args)
  args.drop_locals()
  m_property_values_holder__of_keyframe.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(PropertyValuesHolder::from_jobject(obj))
  }
}

///|
let m_property_values_holder__of_keyframe_property_array_keyframe : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/PropertyValuesHolder", b"ofKeyframe", b"(Landroid/util/Property;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/PropertyValuesHolder#ofKeyframe(android.util.Property,%20android.animation.Keyframe[])>
pub fn[T : @AndroidUtil.IsProperty] PropertyValuesHolder::of_keyframe_property_array_keyframe(
  property : T,
  values : @JniRuntime.JObjectArray[Keyframe],
) -> PropertyValuesHolder? {
  let args = m_property_values_holder__of_keyframe_property_array_keyframe.borrow_args(
    2,
  )
  let held0 = property.as_property().as_jobject()
  args.set_obj(0, held0)
  let held1 = values.as_jobject()
  args.set_obj(1, held1)
  let value = m_property_values_holder__of_keyframe_property_array_keyframe.invoke_static_obj(
    args,
  )
  m_property_values_holder__of_keyframe_property_array_keyframe.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(PropertyValuesHolder::from_jobject(obj))
  }
}

///|
let m_property_values_holder__of_multi_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/PropertyValuesHolder", b"ofMultiFloat", b"(Ljava/lang/String;Landroid/graphics/Path;)Landroid/animation/PropertyValuesHolder;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/PropertyValuesHolder#ofMultiFloat(java.lang.String,%20android.graphics.Path)>
pub fn[T : @AndroidGraphics.IsPath] PropertyValuesHolder::of_multi_float(
  property_name : String,
  path : T,
) -> PropertyValuesHolder? {
  let args = m_property_values_holder__of_multi_float.borrow_args(2)
  args.set_string(0, property_name)
  let held1 = path.as_path().as_jobject()
  args.set_obj(1, held1)
  let value = m_property_values_holder__of_multi_float.invoke_static_obj(args)
  args.drop_locals()
  m_property_values_holder__of_multi_float.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(PropertyValuesHolder::from_jobject(obj))
  }
}

///|
let m_property_values_holder__of_multi_float_array_array_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/PropertyValuesHolder", b"ofMultiFloat", b"(Ljava/lang/String;[[F)Landroid/animation/PropertyValuesHolder;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/PropertyValuesHolder#ofMultiFloat(java.lang.String,%20float[][])>
pub fn PropertyValuesHolder::of_multi_float_array_array_float(
  property_name : String,
  values : @JniRuntime.JObjectArray[@JniRuntime.JFloatArray],
) -> PropertyValuesHolder? {
  let args = m_property_values_holder__of_multi_float_array_array_float.borrow_args(
    2,
  )
  args.set_string(0, property_name)
  let held1 = values.as_jobject()
  args.set_obj(1, held1)
  let value = m_property_values_holder__of_multi_float_array_array_float.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_property_values_holder__of_multi_float_array_array_float.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(PropertyValuesHolder::from_jobject(obj))
  }
}

///|
let m_property_values_holder__of_multi_float_type_converter_type_evaluator_array_keyframe : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/PropertyValuesHolder", b"ofMultiFloat", b"(Ljava/lang/String;Landroid/animation/TypeConverter;Landroid/animation/TypeEvaluator;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;",
  true,
)

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/String;Landroid/animation/TypeConverter<TT;[F>;Landroid/animation/TypeEvaluator<TT;>;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;
/// Docs: <https://developer.android.com/reference/android/animation/PropertyValuesHolder#ofMultiFloat(java.lang.String,%20android.animation.TypeConverter,%20android.animation.TypeEvaluator,%20android.animation.Keyframe[])>
pub fn[T1 : IsTypeConverter, T2 : IsTypeEvaluator] PropertyValuesHolder::of_multi_float_type_converter_type_evaluator_array_keyframe(
  property_name : String,
  converter : T1,
  evaluator : T2,
  values : @JniRuntime.JObjectArray[Keyframe],
) -> PropertyValuesHolder? {
  let args = m_property_values_holder__of_multi_float_type_converter_type_evaluator_array_keyframe.borrow_args(
    4,
  )
  args.set_string(0, property_name)
  let held1 = converter.as_type_converter().as_jobject()
  args.set_obj(1, held1)
  let held2 = evaluator.as_type_evaluator().as_jobject()
  args.set_obj(2, held2)
  let held3 = values.as_jobject()
  args.set_obj(3, held3)
  let value = m_property_values_holder__of_multi_float_type_converter_type_evaluator_array_keyframe.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_property_values_holder__of_multi_float_type_converter_type_evaluator_array_keyframe.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(PropertyValuesHolder::from_jobject(obj))
  }
}

///|
let m_property_values_holder__of_multi_float_type_converter_type_evaluator_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/PropertyValuesHolder", b"ofMultiFloat", b"(Ljava/lang/String;Landroid/animation/TypeConverter;Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/PropertyValuesHolder;",
  true,
)

///|
/// signature: <V:Ljava/lang/Object;>(Ljava/lang/String;Landroid/animation/TypeConverter<TV;[F>;Landroid/animation/TypeEvaluator<TV;>;[TV;)Landroid/animation/PropertyValuesHolder;
/// Docs: <https://developer.android.com/reference/android/animation/PropertyValuesHolder#ofMultiFloat(java.lang.String,%20android.animation.TypeConverter,%20android.animation.TypeEvaluator,%20java.lang.Object[])>
pub fn[T1 : IsTypeConverter, T2 : IsTypeEvaluator] PropertyValuesHolder::of_multi_float_type_converter_type_evaluator_array_object(
  property_name : String,
  converter : T1,
  evaluator : T2,
  values : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> PropertyValuesHolder? {
  let args = m_property_values_holder__of_multi_float_type_converter_type_evaluator_array_object.borrow_args(
    4,
  )
  args.set_string(0, property_name)
  let held1 = converter.as_type_converter().as_jobject()
  args.set_obj(1, held1)
  let held2 = evaluator.as_type_evaluator().as_jobject()
  args.set_obj(2, held2)
  let held3 = values.as_jobject()
  args.set_obj(3, held3)
  let value = m_property_values_holder__of_multi_float_type_converter_type_evaluator_array_object.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_property_values_holder__of_multi_float_type_converter_type_evaluator_array_object.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(PropertyValuesHolder::from_jobject(obj))
  }
}

///|
let m_property_values_holder__of_multi_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/PropertyValuesHolder", b"ofMultiInt", b"(Ljava/lang/String;Landroid/graphics/Path;)Landroid/animation/PropertyValuesHolder;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/PropertyValuesHolder#ofMultiInt(java.lang.String,%20android.graphics.Path)>
pub fn[T : @AndroidGraphics.IsPath] PropertyValuesHolder::of_multi_int(
  property_name : String,
  path : T,
) -> PropertyValuesHolder? {
  let args = m_property_values_holder__of_multi_int.borrow_args(2)
  args.set_string(0, property_name)
  let held1 = path.as_path().as_jobject()
  args.set_obj(1, held1)
  let value = m_property_values_holder__of_multi_int.invoke_static_obj(args)
  args.drop_locals()
  m_property_values_holder__of_multi_int.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(PropertyValuesHolder::from_jobject(obj))
  }
}

///|
let m_property_values_holder__of_multi_int_array_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/PropertyValuesHolder", b"ofMultiInt", b"(Ljava/lang/String;[[I)Landroid/animation/PropertyValuesHolder;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/PropertyValuesHolder#ofMultiInt(java.lang.String,%20int[][])>
pub fn PropertyValuesHolder::of_multi_int_array_array_int(
  property_name : String,
  values : @JniRuntime.JObjectArray[@JniRuntime.JIntArray],
) -> PropertyValuesHolder? {
  let args = m_property_values_holder__of_multi_int_array_array_int.borrow_args(
    2,
  )
  args.set_string(0, property_name)
  let held1 = values.as_jobject()
  args.set_obj(1, held1)
  let value = m_property_values_holder__of_multi_int_array_array_int.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_property_values_holder__of_multi_int_array_array_int.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(PropertyValuesHolder::from_jobject(obj))
  }
}

///|
let m_property_values_holder__of_multi_int_type_converter_type_evaluator_array_keyframe : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/PropertyValuesHolder", b"ofMultiInt", b"(Ljava/lang/String;Landroid/animation/TypeConverter;Landroid/animation/TypeEvaluator;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;",
  true,
)

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/String;Landroid/animation/TypeConverter<TT;[I>;Landroid/animation/TypeEvaluator<TT;>;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;
/// Docs: <https://developer.android.com/reference/android/animation/PropertyValuesHolder#ofMultiInt(java.lang.String,%20android.animation.TypeConverter,%20android.animation.TypeEvaluator,%20android.animation.Keyframe[])>
pub fn[T1 : IsTypeConverter, T2 : IsTypeEvaluator] PropertyValuesHolder::of_multi_int_type_converter_type_evaluator_array_keyframe(
  property_name : String,
  converter : T1,
  evaluator : T2,
  values : @JniRuntime.JObjectArray[Keyframe],
) -> PropertyValuesHolder? {
  let args = m_property_values_holder__of_multi_int_type_converter_type_evaluator_array_keyframe.borrow_args(
    4,
  )
  args.set_string(0, property_name)
  let held1 = converter.as_type_converter().as_jobject()
  args.set_obj(1, held1)
  let held2 = evaluator.as_type_evaluator().as_jobject()
  args.set_obj(2, held2)
  let held3 = values.as_jobject()
  args.set_obj(3, held3)
  let value = m_property_values_holder__of_multi_int_type_converter_type_evaluator_array_keyframe.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_property_values_holder__of_multi_int_type_converter_type_evaluator_array_keyframe.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(PropertyValuesHolder::from_jobject(obj))
  }
}

///|
let m_property_values_holder__of_multi_int_type_converter_type_evaluator_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/PropertyValuesHolder", b"ofMultiInt", b"(Ljava/lang/String;Landroid/animation/TypeConverter;Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/PropertyValuesHolder;",
  true,
)

///|
/// signature: <V:Ljava/lang/Object;>(Ljava/lang/String;Landroid/animation/TypeConverter<TV;[I>;Landroid/animation/TypeEvaluator<TV;>;[TV;)Landroid/animation/PropertyValuesHolder;
/// Docs: <https://developer.android.com/reference/android/animation/PropertyValuesHolder#ofMultiInt(java.lang.String,%20android.animation.TypeConverter,%20android.animation.TypeEvaluator,%20java.lang.Object[])>
pub fn[T1 : IsTypeConverter, T2 : IsTypeEvaluator] PropertyValuesHolder::of_multi_int_type_converter_type_evaluator_array_object(
  property_name : String,
  converter : T1,
  evaluator : T2,
  values : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> PropertyValuesHolder? {
  let args = m_property_values_holder__of_multi_int_type_converter_type_evaluator_array_object.borrow_args(
    4,
  )
  args.set_string(0, property_name)
  let held1 = converter.as_type_converter().as_jobject()
  args.set_obj(1, held1)
  let held2 = evaluator.as_type_evaluator().as_jobject()
  args.set_obj(2, held2)
  let held3 = values.as_jobject()
  args.set_obj(3, held3)
  let value = m_property_values_holder__of_multi_int_type_converter_type_evaluator_array_object.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_property_values_holder__of_multi_int_type_converter_type_evaluator_array_object.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(PropertyValuesHolder::from_jobject(obj))
  }
}

///|
let m_property_values_holder__of_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/PropertyValuesHolder", b"ofObject", b"(Ljava/lang/String;Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/PropertyValuesHolder;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/PropertyValuesHolder#ofObject(java.lang.String,%20android.animation.TypeEvaluator,%20java.lang.Object[])>
pub fn[T : IsTypeEvaluator] PropertyValuesHolder::of_object(
  property_name : String,
  evaluator : T,
  values : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> PropertyValuesHolder? {
  let args = m_property_values_holder__of_object.borrow_args(3)
  args.set_string(0, property_name)
  let held1 = evaluator.as_type_evaluator().as_jobject()
  args.set_obj(1, held1)
  let held2 = values.as_jobject()
  args.set_obj(2, held2)
  let value = m_property_values_holder__of_object.invoke_static_obj(args)
  args.drop_locals()
  m_property_values_holder__of_object.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(PropertyValuesHolder::from_jobject(obj))
  }
}

///|
let m_property_values_holder__of_object_property_type_converter_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/PropertyValuesHolder", b"ofObject", b"(Landroid/util/Property;Landroid/animation/TypeConverter;Landroid/graphics/Path;)Landroid/animation/PropertyValuesHolder;",
  true,
)

///|
/// signature: <V:Ljava/lang/Object;>(Landroid/util/Property<*TV;>;Landroid/animation/TypeConverter<Landroid/graphics/PointF;TV;>;Landroid/graphics/Path;)Landroid/animation/PropertyValuesHolder;
/// Docs: <https://developer.android.com/reference/android/animation/PropertyValuesHolder#ofObject(android.util.Property,%20android.animation.TypeConverter,%20android.graphics.Path)>
pub fn[
  T0 : @AndroidUtil.IsProperty,
  T1 : IsTypeConverter,
  T2 : @AndroidGraphics.IsPath,
] PropertyValuesHolder::of_object_property_type_converter_path(
  property : T0,
  converter : T1,
  path : T2,
) -> PropertyValuesHolder? {
  let args = m_property_values_holder__of_object_property_type_converter_path.borrow_args(
    3,
  )
  let held0 = property.as_property().as_jobject()
  args.set_obj(0, held0)
  let held1 = converter.as_type_converter().as_jobject()
  args.set_obj(1, held1)
  let held2 = path.as_path().as_jobject()
  args.set_obj(2, held2)
  let value = m_property_values_holder__of_object_property_type_converter_path.invoke_static_obj(
    args,
  )
  m_property_values_holder__of_object_property_type_converter_path.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(PropertyValuesHolder::from_jobject(obj))
  }
}

///|
let m_property_values_holder__of_object_property_type_converter_type_evaluator_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/PropertyValuesHolder", b"ofObject", b"(Landroid/util/Property;Landroid/animation/TypeConverter;Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/PropertyValuesHolder;",
  true,
)

///|
/// signature: <T:Ljava/lang/Object;V:Ljava/lang/Object;>(Landroid/util/Property<*TV;>;Landroid/animation/TypeConverter<TT;TV;>;Landroid/animation/TypeEvaluator<TT;>;[TT;)Landroid/animation/PropertyValuesHolder;
/// Docs: <https://developer.android.com/reference/android/animation/PropertyValuesHolder#ofObject(android.util.Property,%20android.animation.TypeConverter,%20android.animation.TypeEvaluator,%20java.lang.Object[])>
pub fn[T0 : @AndroidUtil.IsProperty, T1 : IsTypeConverter, T2 : IsTypeEvaluator] PropertyValuesHolder::of_object_property_type_converter_type_evaluator_array_object(
  property : T0,
  converter : T1,
  evaluator : T2,
  values : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> PropertyValuesHolder? {
  let args = m_property_values_holder__of_object_property_type_converter_type_evaluator_array_object.borrow_args(
    4,
  )
  let held0 = property.as_property().as_jobject()
  args.set_obj(0, held0)
  let held1 = converter.as_type_converter().as_jobject()
  args.set_obj(1, held1)
  let held2 = evaluator.as_type_evaluator().as_jobject()
  args.set_obj(2, held2)
  let held3 = values.as_jobject()
  args.set_obj(3, held3)
  let value = m_property_values_holder__of_object_property_type_converter_type_evaluator_array_object.invoke_static_obj(
    args,
  )
  m_property_values_holder__of_object_property_type_converter_type_evaluator_array_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(PropertyValuesHolder::from_jobject(obj))
  }
}

///|
let m_property_values_holder__of_object_property_type_evaluator_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/PropertyValuesHolder", b"ofObject", b"(Landroid/util/Property;Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/PropertyValuesHolder;",
  true,
)

///|
/// signature: <V:Ljava/lang/Object;>(Landroid/util/Property;Landroid/animation/TypeEvaluator<TV;>;[TV;)Landroid/animation/PropertyValuesHolder;
/// Docs: <https://developer.android.com/reference/android/animation/PropertyValuesHolder#ofObject(android.util.Property,%20android.animation.TypeEvaluator,%20java.lang.Object[])>
pub fn[T0 : @AndroidUtil.IsProperty, T1 : IsTypeEvaluator] PropertyValuesHolder::of_object_property_type_evaluator_array_object(
  property : T0,
  evaluator : T1,
  values : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> PropertyValuesHolder? {
  let args = m_property_values_holder__of_object_property_type_evaluator_array_object.borrow_args(
    3,
  )
  let held0 = property.as_property().as_jobject()
  args.set_obj(0, held0)
  let held1 = evaluator.as_type_evaluator().as_jobject()
  args.set_obj(1, held1)
  let held2 = values.as_jobject()
  args.set_obj(2, held2)
  let value = m_property_values_holder__of_object_property_type_evaluator_array_object.invoke_static_obj(
    args,
  )
  m_property_values_holder__of_object_property_type_evaluator_array_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(PropertyValuesHolder::from_jobject(obj))
  }
}

///|
let m_property_values_holder__of_object_type_converter_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/PropertyValuesHolder", b"ofObject", b"(Ljava/lang/String;Landroid/animation/TypeConverter;Landroid/graphics/Path;)Landroid/animation/PropertyValuesHolder;",
  true,
)

///|
/// signature: (Ljava/lang/String;Landroid/animation/TypeConverter<Landroid/graphics/PointF;*>;Landroid/graphics/Path;)Landroid/animation/PropertyValuesHolder;
/// Docs: <https://developer.android.com/reference/android/animation/PropertyValuesHolder#ofObject(java.lang.String,%20android.animation.TypeConverter,%20android.graphics.Path)>
pub fn[T1 : IsTypeConverter, T2 : @AndroidGraphics.IsPath] PropertyValuesHolder::of_object_type_converter_path(
  property_name : String,
  converter : T1,
  path : T2,
) -> PropertyValuesHolder? {
  let args = m_property_values_holder__of_object_type_converter_path.borrow_args(
    3,
  )
  args.set_string(0, property_name)
  let held1 = converter.as_type_converter().as_jobject()
  args.set_obj(1, held1)
  let held2 = path.as_path().as_jobject()
  args.set_obj(2, held2)
  let value = m_property_values_holder__of_object_type_converter_path.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_property_values_holder__of_object_type_converter_path.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(PropertyValuesHolder::from_jobject(obj))
  }
}

///|
let m_property_values_holder__property_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/PropertyValuesHolder", b"getPropertyName", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/PropertyValuesHolder#getPropertyName()>
pub fn PropertyValuesHolder::property_name(
  self : PropertyValuesHolder,
) -> String? {
  let value = m_property_values_holder__property_name.invoke_string_0(self.0)
  value
}

///|
let m_property_values_holder__set_converter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/PropertyValuesHolder", b"setConverter", b"(Landroid/animation/TypeConverter;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/PropertyValuesHolder#setConverter(android.animation.TypeConverter)>
pub fn[T : IsTypeConverter] PropertyValuesHolder::set_converter(
  self : PropertyValuesHolder,
  converter : T,
) -> Unit {
  m_property_values_holder__set_converter.invoke_void_obj(
    self.0,
    converter.as_type_converter().as_jobject(),
  )
}

///|
let m_property_values_holder__set_evaluator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/PropertyValuesHolder", b"setEvaluator", b"(Landroid/animation/TypeEvaluator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/PropertyValuesHolder#setEvaluator(android.animation.TypeEvaluator)>
pub fn[T : IsTypeEvaluator] PropertyValuesHolder::set_evaluator(
  self : PropertyValuesHolder,
  evaluator : T,
) -> Unit {
  m_property_values_holder__set_evaluator.invoke_void_obj(
    self.0,
    evaluator.as_type_evaluator().as_jobject(),
  )
}

///|
let m_property_values_holder__set_float_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/PropertyValuesHolder", b"setFloatValues", b"([F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/PropertyValuesHolder#setFloatValues(float[])>
pub fn PropertyValuesHolder::set_float_values(
  self : PropertyValuesHolder,
  values : @JniRuntime.JFloatArray,
) -> Unit {
  m_property_values_holder__set_float_values.invoke_void_obj(
    self.0,
    values.as_jobject(),
  )
}

///|
let m_property_values_holder__set_int_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/PropertyValuesHolder", b"setIntValues", b"([I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/PropertyValuesHolder#setIntValues(int[])>
pub fn PropertyValuesHolder::set_int_values(
  self : PropertyValuesHolder,
  values : @JniRuntime.JIntArray,
) -> Unit {
  m_property_values_holder__set_int_values.invoke_void_obj(
    self.0,
    values.as_jobject(),
  )
}

///|
let m_property_values_holder__set_keyframes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/PropertyValuesHolder", b"setKeyframes", b"([Landroid/animation/Keyframe;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/PropertyValuesHolder#setKeyframes(android.animation.Keyframe[])>
pub fn PropertyValuesHolder::set_keyframes(
  self : PropertyValuesHolder,
  values : @JniRuntime.JObjectArray[Keyframe],
) -> Unit {
  m_property_values_holder__set_keyframes.invoke_void_obj(
    self.0,
    values.as_jobject(),
  )
}

///|
let m_property_values_holder__set_object_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/PropertyValuesHolder", b"setObjectValues", b"([Ljava/lang/Object;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/PropertyValuesHolder#setObjectValues(java.lang.Object[])>
pub fn PropertyValuesHolder::set_object_values(
  self : PropertyValuesHolder,
  values : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> Unit {
  m_property_values_holder__set_object_values.invoke_void_obj(
    self.0,
    values.as_jobject(),
  )
}

///|
let m_property_values_holder__set_property : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/PropertyValuesHolder", b"setProperty", b"(Landroid/util/Property;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/PropertyValuesHolder#setProperty(android.util.Property)>
pub fn[T : @AndroidUtil.IsProperty] PropertyValuesHolder::set_property(
  self : PropertyValuesHolder,
  property : T,
) -> Unit {
  m_property_values_holder__set_property.invoke_void_obj(
    self.0,
    property.as_property().as_jobject(),
  )
}

///|
let m_property_values_holder__set_property_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/PropertyValuesHolder", b"setPropertyName", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/PropertyValuesHolder#setPropertyName(java.lang.String)>
pub fn PropertyValuesHolder::set_property_name(
  self : PropertyValuesHolder,
  property_name : String,
) -> Unit {
  let args = m_property_values_holder__set_property_name.borrow_args(1)
  args.set_string(0, property_name)
  m_property_values_holder__set_property_name.invoke_void(self.0, args)
  args.drop_locals()
  m_property_values_holder__set_property_name.release_args()
}

///|
let m_property_values_holder__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/PropertyValuesHolder", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/PropertyValuesHolder#toString()>
pub fn PropertyValuesHolder::to_string_(self : PropertyValuesHolder) -> String? {
  let value = m_property_values_holder__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] PropertyValuesHolder::cast(
  obj : T,
) -> PropertyValuesHolder? {
  @JniRuntime.cast(obj.as_jobject())
}
