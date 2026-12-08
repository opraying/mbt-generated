///|
/// Parses SVG path strings.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PathParser>
/// java: androidx.core.graphics.PathParser
pub struct PathParser(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PathParser with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PathParser with fn from_jobject(obj) {
  PathParser(obj)
}

///|
pub impl @JniRuntime.JavaObject for PathParser with fn static_class_name() {
  Some(b"androidx/core/graphics/PathParser")
}

///|
pub impl Eq for PathParser with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PathParser with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PathParser with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PathParser with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PathParser with Eq::{equal, not_equal}

///|
pub extend PathParser with Hash::{hash_combine, hash}

///|
pub extend PathParser with Show::{output, to_string}

///|
pub impl @debug.Debug for PathParser with fn to_repr(self) {
  @debug.Repr::opaque_("PathParser", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend PathParser with @debug.Debug::{to_repr}

///|
pub(open) trait IsPathParser {
  fn as_path_parser(Self) -> PathParser
}

///|
pub impl IsPathParser for PathParser with fn as_path_parser(self) {
  self
}

///|
pub extend PathParser with IsPathParser::{as_path_parser}

///|
pub impl @JavaLang.IsObject for PathParser with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PathParser with @JavaLang.IsObject::{as_object}

///|
let m_path_parser__can_morph : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PathParser", b"canMorph", b"([Landroidx/core/graphics/PathParser$PathDataNode;[Landroidx/core/graphics/PathParser$PathDataNode;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PathParser#canMorph(androidx.core.graphics.PathParser.PathDataNode[],%20androidx.core.graphics.PathParser.PathDataNode[])>
pub fn PathParser::can_morph(
  nodes_from : @JniRuntime.JObjectArray[PathParser_PathDataNode],
  nodes_to : @JniRuntime.JObjectArray[PathParser_PathDataNode],
) -> Bool {
  let args = m_path_parser__can_morph.borrow_args(2)
  let held0 = nodes_from.as_jobject()
  args.set_obj(0, held0)
  let held1 = nodes_to.as_jobject()
  args.set_obj(1, held1)
  let value = m_path_parser__can_morph.invoke_static_bool(args)
  m_path_parser__can_morph.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_path_parser__create_nodes_from_path_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PathParser", b"createNodesFromPathData", b"(Ljava/lang/String;)[Landroidx/core/graphics/PathParser$PathDataNode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PathParser#createNodesFromPathData(java.lang.String)>
pub fn PathParser::create_nodes_from_path_data(
  path_data : String,
) -> @JniRuntime.JObjectArray[PathParser_PathDataNode] {
  let args = m_path_parser__create_nodes_from_path_data.borrow_args(1)
  args.set_string(0, path_data)
  let value = m_path_parser__create_nodes_from_path_data.invoke_static_obj(args)
  args.drop_locals()
  m_path_parser__create_nodes_from_path_data.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_path_parser__create_path_from_path_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PathParser", b"createPathFromPathData", b"(Ljava/lang/String;)Landroid/graphics/Path;",
  true,
)

///|
/// Takes a string representation of an SVG path and converts it to a `Path`.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PathParser#createPathFromPathData(java.lang.String)>
pub fn PathParser::create_path_from_path_data(
  path_data : String,
) -> @AndroidGraphics.Path {
  let args = m_path_parser__create_path_from_path_data.borrow_args(1)
  args.set_string(0, path_data)
  let value = m_path_parser__create_path_from_path_data.invoke_static_obj(args)
  args.drop_locals()
  m_path_parser__create_path_from_path_data.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Path::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Path::from_jobject(obj)
  }
}

///|
let m_path_parser__deep_copy_nodes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PathParser", b"deepCopyNodes", b"([Landroidx/core/graphics/PathParser$PathDataNode;)[Landroidx/core/graphics/PathParser$PathDataNode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PathParser#deepCopyNodes(androidx.core.graphics.PathParser.PathDataNode[])>
pub fn PathParser::deep_copy_nodes(
  source : @JniRuntime.JObjectArray[PathParser_PathDataNode],
) -> @JniRuntime.JObjectArray[PathParser_PathDataNode]? {
  let value = m_path_parser__deep_copy_nodes.invoke_static_obj_obj(
    source.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_path_parser__interpolate_path_data_nodes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PathParser", b"interpolatePathDataNodes", b"([Landroidx/core/graphics/PathParser$PathDataNode;F[Landroidx/core/graphics/PathParser$PathDataNode;[Landroidx/core/graphics/PathParser$PathDataNode;)V",
  true,
)

///|
/// Interpolate between two arrays of PathDataNodes with the given fraction, and store the results in the first parameter.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PathParser#interpolatePathDataNodes(androidx.core.graphics.PathParser.PathDataNode[],%20float,%20androidx.core.graphics.PathParser.PathDataNode[],%20androidx.core.graphics.PathParser.PathDataNode[])>
pub fn PathParser::interpolate_path_data_nodes(
  target : @JniRuntime.JObjectArray[PathParser_PathDataNode],
  fraction : Float,
  from : @JniRuntime.JObjectArray[PathParser_PathDataNode],
  to : @JniRuntime.JObjectArray[PathParser_PathDataNode],
) -> Unit {
  let args = m_path_parser__interpolate_path_data_nodes.borrow_args(4)
  let held0 = target.as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, fraction)
  let held2 = from.as_jobject()
  args.set_obj(2, held2)
  let held3 = to.as_jobject()
  args.set_obj(3, held3)
  m_path_parser__interpolate_path_data_nodes.invoke_static_void(args)
  m_path_parser__interpolate_path_data_nodes.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_path_parser__interpolate_path_data_nodes_array_path_data_node_array_path_data_node_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PathParser", b"interpolatePathDataNodes", b"([Landroidx/core/graphics/PathParser$PathDataNode;[Landroidx/core/graphics/PathParser$PathDataNode;[Landroidx/core/graphics/PathParser$PathDataNode;F)Z",
  true,
)

///|
/// Interpolate between two arrays of PathDataNodes with the given fraction, and store the results in the first parameter.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PathParser#interpolatePathDataNodes(androidx.core.graphics.PathParser.PathDataNode[],%20androidx.core.graphics.PathParser.PathDataNode[],%20androidx.core.graphics.PathParser.PathDataNode[],%20float)>
pub fn PathParser::interpolate_path_data_nodes_array_path_data_node_array_path_data_node_float(
  target : @JniRuntime.JObjectArray[PathParser_PathDataNode],
  from : @JniRuntime.JObjectArray[PathParser_PathDataNode],
  to : @JniRuntime.JObjectArray[PathParser_PathDataNode],
  fraction : Float,
) -> Bool {
  let args = m_path_parser__interpolate_path_data_nodes_array_path_data_node_array_path_data_node_float.borrow_args(
    4,
  )
  let held0 = target.as_jobject()
  args.set_obj(0, held0)
  let held1 = from.as_jobject()
  args.set_obj(1, held1)
  let held2 = to.as_jobject()
  args.set_obj(2, held2)
  args.set_f32(3, fraction)
  let value = m_path_parser__interpolate_path_data_nodes_array_path_data_node_array_path_data_node_float.invoke_static_bool(
    args,
  )
  m_path_parser__interpolate_path_data_nodes_array_path_data_node_array_path_data_node_float.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_path_parser__nodes_to_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PathParser", b"nodesToPath", b"([Landroidx/core/graphics/PathParser$PathDataNode;Landroid/graphics/Path;)V",
  true,
)

///|
/// Convert an array of PathDataNode to Path.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PathParser#nodesToPath(androidx.core.graphics.PathParser.PathDataNode[],%20android.graphics.Path)>
pub fn[T : @AndroidGraphics.IsPath] PathParser::nodes_to_path(
  node : @JniRuntime.JObjectArray[PathParser_PathDataNode],
  path : T,
) -> Unit {
  let args = m_path_parser__nodes_to_path.borrow_args(2)
  let held0 = node.as_jobject()
  args.set_obj(0, held0)
  let held1 = path.as_path().as_jobject()
  args.set_obj(1, held1)
  m_path_parser__nodes_to_path.invoke_static_void(args)
  m_path_parser__nodes_to_path.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_path_parser__update_nodes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PathParser", b"updateNodes", b"([Landroidx/core/graphics/PathParser$PathDataNode;[Landroidx/core/graphics/PathParser$PathDataNode;)V",
  true,
)

///|
/// Update the target's data to match the source.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PathParser#updateNodes(androidx.core.graphics.PathParser.PathDataNode[],%20androidx.core.graphics.PathParser.PathDataNode[])>
pub fn PathParser::update_nodes(
  target : @JniRuntime.JObjectArray[PathParser_PathDataNode],
  source : @JniRuntime.JObjectArray[PathParser_PathDataNode],
) -> Unit {
  let args = m_path_parser__update_nodes.borrow_args(2)
  let held0 = target.as_jobject()
  args.set_obj(0, held0)
  let held1 = source.as_jobject()
  args.set_obj(1, held1)
  m_path_parser__update_nodes.invoke_static_void(args)
  m_path_parser__update_nodes.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] PathParser::cast(obj : T) -> PathParser? {
  @JniRuntime.cast(obj.as_jobject())
}
