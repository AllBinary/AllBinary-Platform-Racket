#lang racket/base
;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;;  
;; Generated Code Do Not Modify
;; package org.allbinary.graphics.j2me.workarea.canvas

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/awt/Color.rkt"
  "../../../../../../java/awt/Dimension.rkt"
  "../../../../../../java/awt/Graphics.rkt"
  "../../../../../../java/util/HashMap.rkt"
  "../../../../../../org/allbinary/graphics/j2me/workarea/tools/event/MyGraphicItemEventListener.rkt"
  "../../../../../../java/awt/GridLayout.rkt"
  "../../../../../../java/awt/event/KeyEvent.rkt"
  "../../../../../../java/awt/event/KeyListener.rkt"
  "../../../../../../java/awt/event/MouseEvent.rkt"
  "../../../../../../java/awt/event/MouseListener.rkt"
  "../../../../../../java/awt/event/MouseMotionListener.rkt"
  "../../../../../../java/lang/Integer.rkt"
  "../../../../../../java/lang/Double.rkt")
(lazy-require ["../../../../../../org/allbinary/animation/VectorExplosionGenerator.rkt" (VectorExplosionGenerator.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/animation/VectorMirrorGenerator.rkt" (VectorMirrorGenerator.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/animation/vector/VectorCenterGenerator.rkt" (VectorCenterGenerator.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/game/input/GameInputStrings.rkt" (GameInputStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/GPoint.rkt" (GPoint.jm_getInstance_1)])
(lazy-require ["../../../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/j2me/GraphicsException.rkt" (GraphicsException.jnew_3)])
(lazy-require ["../../../../../../org/allbinary/graphics/j2me/StatusFactory.rkt" (StatusFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/j2me/workarea/tools/GraphicItemFactory.rkt" (GraphicItemFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/j2me/workarea/tools/LinesGraphicItem.rkt" (LinesGraphicItem.jm_getStaticName_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/j2me/workarea/tools/MouseStrings.rkt" (MouseStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/j2me/workarea/tools/Points.rkt" (Points.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/j2me/workarea/tools/ToolFactory.rkt" (ToolFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/j2me/workarea/tools/event/MyGraphicItemEventService.rkt" (MyGraphicItemEventService.jm_addListener_1)])
(lazy-require ["../../../../../../org/allbinary/graphics/pipeline/RandomRotationFactory.rkt" (RandomRotationFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/log/LOGGING.rkt" (LOGGING.jm_contains_1 LOGGING.jstatic_GRAPHICSCREATION)])
(lazy-require ["../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/GuiLog.rkt" (GuiLog.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/math/PositionStrings.rkt" (PositionStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./IntegerDimension.rkt" (IntegerDimension.jnew_2)])
(lazy-require ["./CanvasTreeLabel.rkt" (CanvasTreeLabel.jnew_1)])
(lazy-require ["./Grid.rkt" (Grid.jnew_0 Grid.jnew_1)])
(lazy-require ["./CanvasDom.rkt" (CanvasDom.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/graphics/j2me/workarea/tools/event/MyGraphicItemEventListener.rkt"))

(define CanvasJPanel%
  (class JPanel%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel")
    (field [f_logUtil JR.null])
    (field [f_guiLog JR.null])
    (field [f_gameInputStrings JR.null])
    (field [f_selectedTool JR.null])
    (field [f_graphicItemHashMap JR.null])
    (field [f_canvasDimension JR.null])
    (field [f_angle 0.0])
    (field [f_canvasTreeNode JR.null])
    (field [f_frameLabel JR.null])
    (field [f_workAreaJTreeJPanel JR.null])
    (field [f_grid JR.null])
    (define/public (jm_initMyComponents_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_frameLabel this (CanvasTreeLabel.jnew_1 (JR.concat "FrameLabel" (JR.str (CanvasJPanel.jstatic_frame)))))
        (JR.set-field! f_canvasTreeNode this (DefaultMutableTreeNode.jnew_1 (JR.get-field f_frameLabel this)))
        (set! CanvasJPanel.jcell_frame (JR.i32 (+ (CanvasJPanel.jstatic_frame) 1)))
        (JR.send (JR.get-field f_workAreaJTreeJPanel this) jm_add_1 (JR.send this jm_getTreeNode_0))
        (JR.set-field! f_graphicItemHashMap this (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.set-field! f_grid (JR.get-field f_grid this) (JR.send (PointFactory.jm_getInstance_0) jm_createXY_2 0 0))
        (JR.send this jm_setCanvasDimension_1 (IntegerDimension.jnew_2 0 0))
        (JR.set-field! f_selectedTool this JR.null)
        (JR.send this jm_addKeyListener_1 this)
        (JR.send this jm_addMouseListener_1 this)
        (JR.send this jm_addMouseMotionListener_1 this)
        (MyGraphicItemEventService.jm_addListener_1 this))))
    (define/public (jm_getTreeNode_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_canvasTreeNode this)))))
    (define/public (jm_initComponents_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setLayout_1 (GridLayout.jnew_2 1 1)))))
    (define/public (jm_setCanvasSize_2 _x _y)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_isGridPossible (JR.get-field f_grid this) #t)
        (when (<= _x 0)
            (begin
            (JR.set-field! f_isGridPossible (JR.get-field f_grid this) #f)
            (raise (GraphicsException.jnew_3 (JR.concat "X Size Error: " (JR.str _x)) this "setWorkAreaSize"))))
        (when (<= _y 0)
            (begin
            (JR.set-field! f_isGridPossible (JR.get-field f_grid this) #f)
            (raise (GraphicsException.jnew_3 (JR.concat "Y Size Error: " (JR.str _y)) this "setWorkAreaSize"))))
        (when (> _x (JR.send this jm_getWidth_0))
            (begin
            (JR.set-field! f_isGridPossible (JR.get-field f_grid this) #f)))
        (when (> _y (JR.send this jm_getHeight_0))
            (begin
            (JR.set-field! f_isGridPossible (JR.get-field f_grid this) #f)))
        (JR.send this jm_setCanvasDimension_1 (IntegerDimension.jnew_2 _x _y))
        (JR.set-field! f_isChanged (JR.get-field f_grid this) #t))))
    (define/public (jm_setGrid_1 _point)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setGrid_2 (JR.send _point jm_getX_0) (JR.send _point jm_getY_0)))))
    (define/public (jm_setGrid_2 _xSize _ySize)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (void)))])
            (when (or (>= _xSize (JR.idiv (JR.send (JR.send this jm_getCanvasDimension_0) jm_getWidth_0) 2)) (< _xSize 1))
                (begin
                (raise (GraphicsException.jnew_3 (JR.concat (JR.concat (JR.concat "X Size Error: " (JR.str _xSize)) " WorkArea X: ") (JR.str (JR.send (JR.send this jm_getCanvasDimension_0) jm_getWidth_0))) this "setGrid"))))
            (when (or (>= _ySize (JR.idiv (JR.send (JR.send this jm_getCanvasDimension_0) jm_getHeight_0) 2)) (< _ySize 1))
                (begin
                (raise (GraphicsException.jnew_3 (JR.concat (JR.concat (JR.concat "Y Size Error" (JR.str _ySize)) " WorkArea Y: ") (JR.str (JR.send (JR.send this jm_getCanvasDimension_0) jm_getHeight_0))) this "setGrid"))))
            (JR.set-field! f_grid (JR.get-field f_grid this) (JR.send (PointFactory.jm_getInstance_0) jm_createXY_2 _xSize _ySize))
            (JR.set-field! f_isChanged (JR.get-field f_grid this) #t)))))
    (define/public (jm_setDefaultGrid_0)
    (let ([_xPixelsPerWorkAreaPixel JR.null][_yPixelsPerWorkAreaPixel JR.null])
      (let/ec jreturn
        (set! _xPixelsPerWorkAreaPixel (JR.idiv (JR.send this jm_getWidth_0) (JR.send (JR.send this jm_getCanvasDimension_0) jm_getWidth_0)))
        (set! _yPixelsPerWorkAreaPixel (JR.idiv (JR.send this jm_getHeight_0) (JR.send (JR.send this jm_getCanvasDimension_0) jm_getHeight_0)))
        (JR.send this jm_setGrid_2 1 1)
        (JR.set-field! f_isChanged (JR.get-field f_grid this) #t))))
    (define/public (jm_getAngle_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_angle this)))))
    (define/public (jm_setAngle_1 _angle)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_angle this _angle))))
    (define/public (jm_addAngle_1 _angle)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setAngle_1 (+ (JR.get-field f_angle this) _angle)))))
    (define/public (jm_explodeAll_0)
    (let ([_newPoints JR.null][_graphicItemArray JR.null][_size JR.null][_graphicItemNode JR.null][_graphicItem JR.null][_newGraphicItem JR.null][_pointOne JR.null][_pointTwo JR.null][_index JR.null][_size2 JR.null])
      (let/ec jreturn
        (set! _newPoints (BasicArrayListD.jnew_0))
        (set! _graphicItemArray (JR.send (JR.send (JR.send this jm_getGraphicItemHashMap_0) jm_keySet_0) jm_toArray_0))
        (set! _size (JR.length _graphicItemArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _graphicItemNode (vector-ref _graphicItemArray _index))
            (set! _graphicItem (JR.send (JR.send this jm_getGraphicItemHashMap_0) jm_get_1 _graphicItemNode))
            (when (eq? (JR.send _graphicItem jm_getName_0) (LinesGraphicItem.jm_getStaticName_0))
                (begin
                (let/ec jbreak (let jloop () (when (> (JR.send (JR.send _graphicItem jm_getPointsInterface_0) jm_getSize_0) 2)
                        (let/ec jcontinue
                    (set! _newGraphicItem (JR.send (JR.send (GraphicItemFactory.jm_getInstance_0) jm_getInstance_1 (JR.send _graphicItem jm_getName_0)) jm_getInstance_1 this))
                    (set! _pointOne (GPoint.jm_getInstance_1 (JR.send _graphicItem jm_removePoint_0)))
                    (set! _pointTwo (GPoint.jm_getInstance_1 (JR.send _graphicItem jm_removePoint_0)))
                    (when (and (not (JR.null? _pointOne)) (not (JR.null? _pointTwo)))
                        (begin
                        (JR.send _newGraphicItem jm_addPoint_1 _pointOne)
                        (JR.send _newGraphicItem jm_addPoint_1 _pointTwo)))
                    (JR.send _newPoints jm_add_1 _newGraphicItem)) (jloop)))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (set! _size2 (JR.send _newPoints jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size2)
                (let/ec jcontinue
            (set! _newGraphicItem (JR.send _newPoints jm_get_1 _index))
            (JR.send (JR.get-field f_canvasTreeNode this) jm_add_1 (JR.send _newGraphicItem jm_getTreeNode_0))
            (JR.send (JR.send this jm_getGraphicItemHashMap_0) jm_put_2 (JR.send _newGraphicItem jm_getTreeNode_0) _newGraphicItem))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send (JR.get-field f_workAreaJTreeJPanel this) jm_updateTree_0)
        (JR.send (JR.get-field f_workAreaJTreeJPanel this) jm_expand_0)
        (JR.send (JR.get-field f_workAreaJTreeJPanel this) jm_repaint_0))))
    (define/public (jm_explode_2 _howMuch _explosionType)
    (let ([_graphicItemArray JR.null][_size JR.null][_item JR.null][_basicArrayList JR.null][_newPoints JR.null][_angleDelta JR.null][_index JR.null])
      (let/ec jreturn
        (set! _graphicItemArray (JR.send (JR.send (JR.send this jm_getGraphicItemHashMap_0) jm_keySet_0) jm_toArray_0))
        (set! _size (JR.length _graphicItemArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _item (JR.send (JR.send this jm_getGraphicItemHashMap_0) jm_get_1 (vector-ref _graphicItemArray _index)))
            (set! _basicArrayList (JR.send (VectorExplosionGenerator.jm_getInstance_0) jm_createList_3 (JR.send (JR.send _item jm_getPointsInterface_0) jm_getPoints_0) _howMuch (JR.get-field f_RANDOM (VectorExplosionGenerator.jm_getInstance_0))))
            (set! _newPoints (Points.jnew_0))
            (JR.send _newPoints jm_addPoints_1 _basicArrayList)
            (JR.send _item jm_setPointsInterface_1 _newPoints)
            (set! _angleDelta (JR.send (RandomRotationFactory.jm_getInstance_0) jm_getNextRandomAngle_1 _howMuch))
            (JR.send _item jm_setAngle_1 _angleDelta))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send this jm_repaint_0))))
    (define/public (jm_mirror_0)
    (let ([_width JR.null][_graphicItemArray JR.null][_size JR.null][_item JR.null][_basicArrayList JR.null][_newPoints JR.null][_index JR.null])
      (let/ec jreturn
        (set! _width (JR.send (JR.send this jm_getCanvasDimension_0) jm_getWidth_0))
        (set! _graphicItemArray (JR.send (JR.send (JR.send this jm_getGraphicItemHashMap_0) jm_keySet_0) jm_toArray_0))
        (set! _size (JR.length _graphicItemArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _item (JR.send (JR.send this jm_getGraphicItemHashMap_0) jm_get_1 (vector-ref _graphicItemArray _index)))
            (set! _basicArrayList (JR.send (VectorMirrorGenerator.jm_getInstance_0) jm_getInstance_2 (JR.send (JR.send _item jm_getPointsInterface_0) jm_getPoints_0) _width))
            (set! _newPoints (Points.jnew_0))
            (JR.send _newPoints jm_addPoints_1 _basicArrayList)
            (JR.send _item jm_setPointsInterface_1 _newPoints))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send this jm_repaint_0))))
    (define/public (jm_center_0)
    (let ()
      (let/ec jreturn
        (JR.send (VectorCenterGenerator.jnew_0) jm_transform_1 (JR.send this jm_getGraphicItemHashMap_0))
        (JR.send this jm_repaint_0))))
    (define/public (jm_setNewTool_0)
    (let ([_newNode JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (void)))])
            (JR.send (StatusFactory.jm_getInstance_0) jm_setStatus_1 "Tool Selected")
            (JR.set-field! f_selectedTool this (JR.send (JR.send (ToolFactory.jm_getInstance_0) jm_getSelectedToolFactory_0) jm_getInstance_1 this))
            (set! _newNode (JR.send (JR.get-field f_selectedTool this) jm_getTreeNode_0))
            (JR.send (JR.send this jm_getGraphicItemHashMap_0) jm_put_2 _newNode (JR.get-field f_selectedTool this))
            (JR.send (JR.get-field f_canvasTreeNode this) jm_add_1 _newNode)
            (when (JR.null? (JR.send this jm_getSelectedTool_0))
                (begin
                (raise (GraphicsException.jnew_3 "No Tool Selected" this "setSelectedTool"))))))))
    (define/public (jm_duplicateGraphicItem_1 _graphicItem)
    (let ([_graphicItemClone JR.null])
      (let/ec jreturn
        (set! _graphicItemClone (JR.send _graphicItem jm_duplicate_0))
        (JR.send (JR.send this jm_getGraphicItemHashMap_0) jm_put_2 (JR.send _graphicItemClone jm_getTreeNode_0) _graphicItemClone)
        (JR.send (JR.get-field f_canvasTreeNode this) jm_add_1 (JR.send _graphicItemClone jm_getTreeNode_0)))))
    (define/public (jm_duplicateGraphicItemHashMap_1 _hashMap)
    (let ([_mutableTreeNodeArray JR.null][_size JR.null][_treeNode JR.null][_graphicItem JR.null][_index JR.null])
      (let/ec jreturn
        (set! _mutableTreeNodeArray (JR.send (JR.send _hashMap jm_keySet_0) jm_toArray_0))
        (set! _size (JR.length _mutableTreeNodeArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _treeNode (vector-ref _mutableTreeNodeArray _index))
            (set! _graphicItem (JR.send _hashMap jm_get_1 _treeNode))
            (JR.send this jm_duplicateGraphicItem_1 _graphicItem))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_getGraphicItemHashMap_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_graphicItemHashMap this)))))
    (define/public (jm_getXPixelsPerWorkAreaPixel_0)
    (let ([_x JR.null])
      (let/ec jreturn
        (set! _x (JR.idiv (JR.i32 (* (JR.send (JR.get-field f_grid (JR.send this jm_getGrid_0)) jm_getX_0) (JR.i32 (- (JR.send this jm_getWidth_0) 10)))) (JR.send (JR.send this jm_getCanvasDimension_0) jm_getWidth_0)))
        (if (= (JR.send (JR.send this jm_getGrid_0) jm_getZoom_0) 1)
            (begin
            (jreturn 1))
            (begin
            (jreturn _x))))))
    (define/public (jm_getYPixelsPerWorkAreaPixel_0)
    (let ([_y JR.null])
      (let/ec jreturn
        (set! _y (JR.idiv (JR.i32 (* (JR.send (JR.get-field f_grid (JR.send this jm_getGrid_0)) jm_getY_0) (JR.i32 (- (JR.send this jm_getHeight_0) 10)))) (JR.send (JR.send this jm_getCanvasDimension_0) jm_getHeight_0)))
        (if (= (JR.send (JR.send this jm_getGrid_0) jm_getZoom_0) 1)
            (begin
            (jreturn 1))
            (begin
            (jreturn _y))))))
    (define/public (jm_getSelectedTool_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_selectedTool this)))))
    (define/public (jm_drawItems_1 _graphics)
    (let ([_angleDouble JR.null][_graphicItemArray JR.null][_size JR.null][_item JR.null][_index JR.null])
      (let/ec jreturn
        (set! _angleDouble (JR.get-field f_angle this))
        (set! _graphicItemArray (JR.send (JR.send (JR.send this jm_getGraphicItemHashMap_0) jm_keySet_0) jm_toArray_0))
        (set! _size (JR.length _graphicItemArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _item (JR.send (JR.send this jm_getGraphicItemHashMap_0) jm_get_1 (vector-ref _graphicItemArray _index)))
            (JR.send _item jm_paint_5 _graphics _angleDouble (JR.send this jm_getCanvasDimension_0) (JR.send this jm_getXPixelsPerWorkAreaPixel_0) (JR.send this jm_getYPixelsPerWorkAreaPixel_0)))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_drawGrid_1 _graphics)
    (let ([_xAdjust JR.null][_yAdjust JR.null][_xLeft JR.null][_yUpper JR.null][_xRight JR.null][_yLower JR.null][_value JR.null])
      (let/ec jreturn
        (set! _xAdjust (JR.idiv (JR.irem (JR.send this jm_getWidth_0) (JR.send this jm_getXPixelsPerWorkAreaPixel_0)) 2))
        (set! _yAdjust (JR.idiv (JR.irem (JR.send this jm_getHeight_0) (JR.send this jm_getYPixelsPerWorkAreaPixel_0)) 2))
        (set! _xLeft _xAdjust)
        (set! _yUpper _yAdjust)
        (set! _xRight (JR.i32 (- (JR.send this jm_getWidth_0) _xAdjust)))
        (set! _yLower (JR.i32 (- (JR.send this jm_getHeight_0) _yAdjust)))
        (JR.send _graphics jm_setColor_1 (CanvasJPanel.jstatic_gridColor))
        (begin
            (set! _value _yAdjust)
            (let/ec jbreak (let jloop () (when (<= _value (JR.i32 (- (JR.send this jm_getHeight_0) _yAdjust)))
                (let/ec jcontinue
            (JR.send _graphics jm_drawLine_4 _xLeft _value _xRight _value))
                (set! _value (JR.i32 (+ _value (JR.send this jm_getYPixelsPerWorkAreaPixel_0)))) (jloop)))))
        (begin
            (set! _value _xAdjust)
            (let/ec jbreak (let jloop () (when (<= _value (JR.i32 (- (JR.send this jm_getWidth_0) _xAdjust)))
                (let/ec jcontinue
            (JR.send _graphics jm_drawLine_4 _value _yUpper _value _yLower))
                (set! _value (JR.i32 (+ _value (JR.send this jm_getYPixelsPerWorkAreaPixel_0)))) (jloop))))))))
    (define/public (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (void)))])
            (when (JR.get-field f_isChanged (JR.send this jm_getGrid_0))
                (begin
                (JR.send _graphics jm_setColor_1 (CanvasJPanel.jstatic_backgroundColor))
                (JR.send _graphics jm_fillRect_4 0 0 (JR.send this jm_getWidth_0) (JR.send this jm_getHeight_0))
                (when (and (and (> (JR.send (JR.send this jm_getGrid_0) jm_getZoom_0) 2) (JR.get-field f_isGridOn (JR.send this jm_getGrid_0))) (JR.get-field f_isGridPossible (JR.send this jm_getGrid_0)))
                    (begin
                    (JR.send this jm_setDefaultGrid_0)
                    (JR.send this jm_drawGrid_1 _graphics)))
                (JR.send this jm_drawItems_1 _graphics)
                (JR.send _graphics jm_drawString_3 (JR.str (JR.send this jm_getAngle_0)) (JR.i32 (- (JR.send this jm_getWidth_0) 75)) (JR.i32 (- (JR.send this jm_getHeight_0) 15)))
                (JR.set-field! f_isChanged (JR.get-field f_grid this) #f)))))))
    (define/override (jm_repaint_0)
    (let ()
      (let/ec jreturn
        (when (not (JR.null? (JR.get-field f_grid this)))
            (begin
            (JR.set-field! f_isChanged (JR.get-field f_grid this) #t)))
        (super jm_repaint_0))))
    (define/public (jm_toDom_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (CanvasDom.jnew_1 this) jm_toDom_0)))))
    (define/public (jm_changed_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_isChanged (JR.get-field f_grid this) #t))))
    (define/public (jm_mouseClicked_1 _mouseEvent)
    (let ([_graphicItem JR.null])
      (let/ec jreturn
        (JR.send (StatusFactory.jm_getInstance_0) jm_setStatusNoLog_1 (JR.concat (JR.get-field f_MOUSE_CLICKED_LABEL (MouseStrings.jm_getInstance_0)) (JR.str (JR.send this jm_logMouseEvent_1 _mouseEvent))))
        (if (and (not (JR.null? (JR.send this jm_getSelectedTool_0))) (JR.send (JR.send this jm_getSelectedTool_0) jm_isActive_0))
            (begin
            (set! _graphicItem (JR.send this jm_getSelectedTool_0))
            (JR.send _graphicItem jm_mouseClicked_3 _mouseEvent (JR.send this jm_getXPixelsPerWorkAreaPixel_0) (JR.send this jm_getYPixelsPerWorkAreaPixel_0)))
            (begin
            (JR.send this jm_setNewTool_0)
            (set! _graphicItem (JR.send this jm_getSelectedTool_0))
            (when (not (JR.null? _graphicItem))
                (begin
                (JR.send _graphicItem jm_mouseClicked_3 _mouseEvent (JR.send this jm_getXPixelsPerWorkAreaPixel_0) (JR.send this jm_getYPixelsPerWorkAreaPixel_0))))))
        (JR.set-field! f_isChanged (JR.get-field f_grid this) #t)
        (JR.send this jm_repaint_0)
        (JR.send (JR.get-field f_workAreaJTreeJPanel this) jm_updateTree_0)
        (JR.send (JR.get-field f_workAreaJTreeJPanel this) jm_expand_0)
        (JR.send (JR.get-field f_workAreaJTreeJPanel this) jm_repaint_0))))
    (define/public (jm_mouseEntered_1 _mouseEvent)
    (let ()
      (let/ec jreturn
        (JR.send (StatusFactory.jm_getInstance_0) jm_setStatusNoLog_1 (JR.send this jm_logMouseEvent_1 _mouseEvent)))))
    (define/public (jm_mouseExited_1 _mouseEvent)
    (let ()
      (let/ec jreturn
        (JR.send (StatusFactory.jm_getInstance_0) jm_setStatusNoLog_1 (JR.send this jm_logMouseEvent_1 _mouseEvent)))))
    (define/public (jm_mousePressed_1 _mouseEvent)
    (let ([_graphicItem JR.null])
      (let/ec jreturn
        (JR.send (StatusFactory.jm_getInstance_0) jm_setStatusNoLog_1 (JR.concat (JR.get-field f_MOUSE_PRESSED_LABEL (MouseStrings.jm_getInstance_0)) (JR.str (JR.send this jm_logMouseEvent_1 _mouseEvent))))
        (when (not (JR.null? (JR.send this jm_getSelectedTool_0)))
            (begin
            (set! _graphicItem (JR.send this jm_getSelectedTool_0))
            (JR.send _graphicItem jm_mousePressed_3 _mouseEvent (JR.send this jm_getXPixelsPerWorkAreaPixel_0) (JR.send this jm_getYPixelsPerWorkAreaPixel_0))))
        (JR.send this jm_requestFocus_0)
        (JR.set-field! f_isChanged (JR.get-field f_grid this) #t)
        (JR.send this jm_repaint_0))))
    (define/public (jm_mouseReleased_1 _mouseEvent)
    (let ([_graphicItem JR.null])
      (let/ec jreturn
        (JR.send (StatusFactory.jm_getInstance_0) jm_setStatusNoLog_1 (JR.concat (JR.get-field f_MOUSE_RELEASED_LABEL (MouseStrings.jm_getInstance_0)) (JR.str (JR.send this jm_logMouseEvent_1 _mouseEvent))))
        (set! _graphicItem (JR.send this jm_getSelectedTool_0))
        (when (not (JR.null? _graphicItem))
            (begin
            (JR.send _graphicItem jm_mouseReleased_3 _mouseEvent (JR.send this jm_getXPixelsPerWorkAreaPixel_0) (JR.send this jm_getYPixelsPerWorkAreaPixel_0))))
        (JR.send this jm_requestFocus_0)
        (JR.set-field! f_isChanged (JR.get-field f_grid this) #t)
        (JR.send this jm_repaint_0))))
    (define/public (jm_mouseDragged_1 _mouseEvent)
    (let ([_graphicItem JR.null])
      (let/ec jreturn
        (JR.send (StatusFactory.jm_getInstance_0) jm_setStatusNoLog_1 (JR.concat (JR.get-field f_MOUSE_DRAGGED_LABEL (MouseStrings.jm_getInstance_0)) (JR.str (JR.send this jm_logMouseEvent_1 _mouseEvent))))
        (set! _graphicItem (JR.send this jm_getSelectedTool_0))
        (when (not (JR.null? _graphicItem))
            (begin
            (JR.send _graphicItem jm_mouseDragged_3 _mouseEvent (JR.send this jm_getXPixelsPerWorkAreaPixel_0) (JR.send this jm_getYPixelsPerWorkAreaPixel_0))))
        (JR.send this jm_requestFocus_0)
        (JR.set-field! f_isChanged (JR.get-field f_grid this) #t)
        (JR.send this jm_repaint_0))))
    (define/public (jm_mouseMoved_1 _mouseEvent)
    (let ([_graphicItem JR.null])
      (let/ec jreturn
        (JR.send (StatusFactory.jm_getInstance_0) jm_setStatusNoLog_1 (JR.concat (JR.get-field f_MOUSE_MOVED_LABEL (MouseStrings.jm_getInstance_0)) (JR.str (JR.send this jm_logMouseEvent_1 _mouseEvent))))
        (when (and (not (JR.null? (JR.send this jm_getSelectedTool_0))) (JR.send (JR.send this jm_getSelectedTool_0) jm_isActive_0))
            (begin
            (set! _graphicItem (JR.send this jm_getSelectedTool_0))
            (JR.send _graphicItem jm_mouseMoved_3 _mouseEvent (JR.send this jm_getXPixelsPerWorkAreaPixel_0) (JR.send this jm_getYPixelsPerWorkAreaPixel_0))))
        (JR.send this jm_requestFocus_0)
        (JR.set-field! f_isChanged (JR.get-field f_grid this) #t)
        (JR.send this jm_repaint_0))))
    (define/public (jm_logMouseEvent_1 _mouseEvent)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_X_LABEL (PositionStrings.jm_getInstance_0)))
        (JR.send _stringBuffer jm_appendint_1 (JR.idiv (JR.send _mouseEvent jm_getX_0) (JR.send this jm_getXPixelsPerWorkAreaPixel_0)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_Y_LABEL (PositionStrings.jm_getInstance_0)))
        (JR.send _stringBuffer jm_appendint_1 (JR.idiv (JR.send _mouseEvent jm_getY_0) (JR.send this jm_getYPixelsPerWorkAreaPixel_0)))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_keyPressed_1 _keyEvent)
    (let ([_graphicItemArray JR.null][_size JR.null][_graphicItemInterface JR.null][_keyCode JR.null][_index JR.null][_commonStrings JR.null][_graphicItem JR.null])
      (let/ec jreturn
        (JR.send (StatusFactory.jm_getInstance_0) jm_setStatus_1 "Key Pressed")
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_KEY_PRESSED (JR.get-field f_gameInputStrings this)) _e)))])
            (set! _graphicItemArray (JR.send (JR.send (JR.get-field f_graphicItemHashMap this) jm_keySet_0) jm_toArray_0))
            (set! _size (JR.length _graphicItemArray))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _graphicItemInterface (JR.send (JR.get-field f_graphicItemHashMap this) jm_get_1 (vector-ref _graphicItemArray _index)))
                (set! _keyCode (JR.send _keyEvent jm_getKeyCode_0))
                (when (JR.send _graphicItemInterface jm_isActive_0)
                    (begin
                    (if (= _keyCode (JR.get-field f_VK_UP _keyEvent))
                        (begin
                        (JR.send _graphicItemInterface jm_translate_2 0 (JR.i32 (- 1))))
                        (if (= _keyCode (JR.get-field f_VK_DOWN _keyEvent))
                        (begin
                        (JR.send _graphicItemInterface jm_translate_2 0 1))
                        (if (= _keyCode (JR.get-field f_VK_LEFT _keyEvent))
                        (begin
                        (JR.send _graphicItemInterface jm_translate_2 (JR.i32 (- 1)) 0))
                        (when (= _keyCode (JR.get-field f_VK_RIGHT _keyEvent))
                        (begin
                        (JR.send _graphicItemInterface jm_translate_2 1 0)))))))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))
        (if (and (not (JR.null? (JR.send this jm_getSelectedTool_0))) (JR.send (JR.send this jm_getSelectedTool_0) jm_isActive_0))
            (begin
            (JR.send (StatusFactory.jm_getInstance_0) jm_setStatus_1 "Key Pressed for Tool")
            (set! _graphicItem (JR.send this jm_getSelectedTool_0))
            (JR.send _graphicItem jm_keyPressed_1 _keyEvent))
            (begin
            (JR.send this jm_setNewTool_0)))
        (JR.set-field! f_isChanged (JR.get-field f_grid this) #t)
        (JR.send this jm_repaint_0))))
    (define/public (jm_keyReleased_1 _keyEvent)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_keyTyped_1 _keyEvent)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_delete_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send this jm_getGraphicItemHashMap_0) jm_remove_1 (JR.send _evt jm_getTreeNode_0))
        (JR.send (JR.get-field f_workAreaJTreeJPanel this) jm_updateTree_0)
        (JR.send (JR.get-field f_workAreaJTreeJPanel this) jm_expand_0)
        (JR.send (JR.get-field f_workAreaJTreeJPanel this) jm_repaint_0))))
    (define/public (jm_deselect_1 _evt)
    (let ([_graphicItemInterface JR.null])
      (let/ec jreturn
        (set! _graphicItemInterface (JR.send (JR.send this jm_getGraphicItemHashMap_0) jm_get_1 (JR.send _evt jm_getTreeNode_0)))
        (when (not (JR.null? _graphicItemInterface))
            (begin
            (JR.send _graphicItemInterface jm_setColor_1 (Color.jstatic_WHITE))
            (JR.send _graphicItemInterface jm_deactivate_0)
            (JR.send (JR.get-field f_workAreaJTreeJPanel this) jm_repaint_0))))))
    (define/public (jm_highlight_1 _evt)
    (let ([_graphicItemInterface JR.null])
      (let/ec jreturn
        (set! _graphicItemInterface (JR.send (JR.send this jm_getGraphicItemHashMap_0) jm_get_1 (JR.send _evt jm_getTreeNode_0)))
        (when (not (JR.null? _graphicItemInterface))
            (begin
            (JR.send _graphicItemInterface jm_setColor_1 (Color.jstatic_YELLOW))
            (JR.send _graphicItemInterface jm_activate_0)
            (JR.send (JR.get-field f_workAreaJTreeJPanel this) jm_repaint_0))))))
    (define/public (jm_duplicate_0)
    (let ([_newCanvasJPanel JR.null])
      (let/ec jreturn
        (set! _newCanvasJPanel (CanvasJPanel.jnew_4 (JR.get-field f_workAreaJTreeJPanel this) (JR.send this jm_getSize_0) (JR.send (JR.send this jm_getCanvasDimension_0) jm_getWidth_0) (JR.send (JR.send this jm_getCanvasDimension_0) jm_getHeight_0)))
        (JR.send _newCanvasJPanel jm_setGrid_1 (JR.send (JR.send this jm_getGrid_0) jm_getGrid_0))
        (JR.send _newCanvasJPanel jm_setAngle_1 (JR.send this jm_getAngle_0))
        (JR.send _newCanvasJPanel jm_duplicateGraphicItemHashMap_1 (JR.send this jm_getGraphicItemHashMap_0))
        (JR.send (JR.get-field f_workAreaJTreeJPanel this) jm_updateTree_0)
        (JR.send (JR.get-field f_workAreaJTreeJPanel this) jm_expand_0)
        (JR.send (JR.get-field f_workAreaJTreeJPanel this) jm_repaint_0)
        (jreturn _newCanvasJPanel))))
    (define/public (jm_duplicate_1 _event)
    (let ([_treeNode JR.null][_graphicItem JR.null])
      (let/ec jreturn
        (set! _treeNode (JR.send _event jm_getTreeNode_0))
        (set! _graphicItem (JR.send (JR.send this jm_getGraphicItemHashMap_0) jm_get_1 _treeNode))
        (when (not (JR.null? _graphicItem))
            (begin
            (JR.send this jm_duplicateGraphicItem_1 _graphicItem)
            (JR.send (JR.get-field f_workAreaJTreeJPanel this) jm_updateTree_0)
            (JR.send (JR.get-field f_workAreaJTreeJPanel this) jm_expand_0)
            (JR.send (JR.get-field f_workAreaJTreeJPanel this) jm_repaint_0))))))
    (define/public (jm_rotate_1 _event)
    (let ([_treeNode JR.null][_graphicItem JR.null])
      (let/ec jreturn
        (set! _treeNode (JR.send _event jm_getTreeNode_0))
        (set! _graphicItem (JR.send (JR.send this jm_getGraphicItemHashMap_0) jm_get_1 _treeNode))
        (when (not (JR.null? _graphicItem))
            (begin
            (JR.send _graphicItem jm_addAngle_1 (JR.send _event jm_getAngle_0)))))))
    (define/public (jm_getCanvasDimension_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_canvasDimension this)))))
    (define/public (jm_setCanvasDimension_1 _canvasDimension)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_canvasDimension this _canvasDimension))))
    (define/public (jm_getGrid_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_grid this)))))))
(define (CanvasJPanel.jclassValue) CanvasJPanel%)
(JR.registerType "CanvasJPanel" CanvasJPanel%)

(define CanvasJPanel.jcell_frame 'jnone)
(define (CanvasJPanel.jstatic_frame)
  (when (eq? CanvasJPanel.jcell_frame 'jnone) (set! CanvasJPanel.jcell_frame 0))
  CanvasJPanel.jcell_frame)
(define (CanvasJPanel.jsetstatic_frame value) (set! CanvasJPanel.jcell_frame value))

(define CanvasJPanel.jcell_gridColor 'jnone)
(define (CanvasJPanel.jstatic_gridColor)
  (when (eq? CanvasJPanel.jcell_gridColor 'jnone) (set! CanvasJPanel.jcell_gridColor (Color.jnew_1 (JR.valueCall (JR.get-field f_WHITE (BasicColorFactory.jm_getInstance_0)) 'jm_intValue_0))))
  CanvasJPanel.jcell_gridColor)
(define (CanvasJPanel.jsetstatic_gridColor value) (set! CanvasJPanel.jcell_gridColor value))

(define CanvasJPanel.jcell_backgroundColor 'jnone)
(define (CanvasJPanel.jstatic_backgroundColor)
  (when (eq? CanvasJPanel.jcell_backgroundColor 'jnone) (set! CanvasJPanel.jcell_backgroundColor (Color.jnew_1 (JR.valueCall (JR.get-field f_CLEAR_COLOR (BasicColorFactory.jm_getInstance_0)) 'jm_intValue_0))))
  CanvasJPanel.jcell_backgroundColor)
(define (CanvasJPanel.jsetstatic_backgroundColor value) (set! CanvasJPanel.jcell_backgroundColor value))

(define (CanvasJPanel.jinit_4 this _workAreaJTreeJPanel _dimension _x _y)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_guiLog this (GuiLog.jm_getInstance_0))
    (set-field! f_gameInputStrings this (GameInputStrings.jm_getInstance_0))
    (set-field! f_selectedTool this JR.null)
    
    
    (set-field! f_angle this 0.0)
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_grid this (Grid.jnew_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (LOGGING.jm_contains_1 (LOGGING.jstatic_GRAPHICSCREATION))
                (begin
                (JR.send (JR.get-field f_guiLog this) jm_put_4 "Constructor Error" this "contructor" _e)))))])
            (JR.set-field! f_workAreaJTreeJPanel this _workAreaJTreeJPanel)
            (JR.send this jm_initComponents_0)
            (JR.send this jm_initMyComponents_0)
            (JR.send this jm_setSize_1 _dimension)
            (JR.send this jm_setCanvasSize_2 _x _y)))))
(define (CanvasJPanel.jnew_4 _workAreaJTreeJPanel _dimension _x _y)
  (define this (new CanvasJPanel% [jclass "CanvasJPanel"]))
  (CanvasJPanel.jinit_4 this _workAreaJTreeJPanel _dimension _x _y)
  this)

(define (CanvasJPanel.jinit_3 this _workAreaJTreeJPanel _dimension _canvasDom)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_guiLog this (GuiLog.jm_getInstance_0))
    (set-field! f_gameInputStrings this (GameInputStrings.jm_getInstance_0))
    (set-field! f_selectedTool this JR.null)
    
    
    (set-field! f_angle this 0.0)
    
    
    
    
    (let ([_graphicItemArray JR.null][_size JR.null][_graphicItemTreeNode JR.null][_index JR.null])
      (let/ec jreturn
        (JR.set-field! f_grid this (Grid.jnew_1 (JR.send _canvasDom jm_getGrid_0)))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (LOGGING.jm_contains_1 (LOGGING.jstatic_GRAPHICSCREATION))
                (begin
                (JR.send (JR.get-field f_guiLog this) jm_put_4 "Constructor Error" this "contructor" _e)))))])
            (JR.set-field! f_workAreaJTreeJPanel this _workAreaJTreeJPanel)
            (JR.send this jm_initComponents_0)
            (JR.send this jm_initMyComponents_0)
            (JR.send this jm_setSize_1 _dimension)
            (JR.send this jm_setCanvasSize_2 (JR.send (JR.send _canvasDom jm_getDimension_0) jm_getWidth_0) (JR.send (JR.send _canvasDom jm_getDimension_0) jm_getHeight_0))
            (JR.set-field! f_graphicItemHashMap this (JR.send _canvasDom jm_getGraphicItemHashMap_0))
            (set! _graphicItemArray (JR.send (JR.send (JR.get-field f_graphicItemHashMap this) jm_keySet_0) jm_toArray_0))
            (set! _size (JR.length _graphicItemArray))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _graphicItemTreeNode (vector-ref _graphicItemArray _index))
                (JR.send (JR.get-field f_canvasTreeNode this) jm_add_1 _graphicItemTreeNode))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (JR.send this jm_repaint_0)
            (JR.send this jm_setAngle_1 (JR.send _canvasDom jm_getAngle_0))
            (JR.send (JR.get-field f_workAreaJTreeJPanel this) jm_updateTree_0)
            (JR.send (JR.get-field f_workAreaJTreeJPanel this) jm_expand_0)
            (JR.send (JR.get-field f_workAreaJTreeJPanel this) jm_repaint_0)))))
(define (CanvasJPanel.jnew_3 _workAreaJTreeJPanel _dimension _canvasDom)
  (define this (new CanvasJPanel% [jclass "CanvasJPanel"]))
  (CanvasJPanel.jinit_3 this _workAreaJTreeJPanel _dimension _canvasDom)
  this)



