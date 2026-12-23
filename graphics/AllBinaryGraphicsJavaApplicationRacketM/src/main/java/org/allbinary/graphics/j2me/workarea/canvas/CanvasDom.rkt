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
  "../../../../../../java/util/HashMap.rkt"
  "../../../../../../java/lang/Integer.rkt"
  "../../../../../../java/lang/Double.rkt"
  "../../../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../../../org/allbinary/animation/vector/VectorCenterGenerator.rkt" (VectorCenterGenerator.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/dom/DomHelper.rkt" (DomHelper.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/GraphicsStrings.rkt" (GraphicsStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/j2me/workarea/WorkAreaJPanel.rkt" (WorkAreaJPanel.jm_getDocument_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/j2me/workarea/tools/GraphicItemFactory.rkt" (GraphicItemFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/j2me/workarea/tools/LinesGraphicItem.rkt" (LinesGraphicItem.jm_getStaticName_0)])
(lazy-require ["../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["./IntegerDimension.rkt" (IntegerDimension.jnew_2)])
(lazy-require ["./Grid.rkt" (Grid.jnew_0 Grid.jnew_1)])
(provide (all-defined-out))

(define CanvasDom%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.j2me.workarea.canvas.CanvasDom")
    (field [f_graphicsStrings JR.null])
    (field [f_graphicItemHashMap JR.null])
    (field [f_angle 0.0])
    (field [f_dimension JR.null])
    (field [f_grid JR.null])
    (define/public (jm_getAngle_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_angle this)))))
    (define/public (jm_getGraphicItemHashMap_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_graphicItemHashMap this)))))
    (define/public (jm_setAngle_1 _angle)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_angle this _angle))))
    (define/public (jm_setWorkArea_2 _x _y)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setDimension_1 (IntegerDimension.jnew_2 _x _y)))))
    (define/public (jm_setGrid_2 _gridX _gridY)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_grid (JR.get-field f_grid this) (JR.send (PointFactory.jm_getInstance_0) jm_createXY_2 _gridX _gridY)))))
    (define/public (jm_getPointNode_2 _point _pointName)
    (let ([_document JR.null][_pointNode JR.null][_xNode JR.null][_xTextNode JR.null][_yNode JR.null][_yTextNode JR.null])
      (let/ec jreturn
        (set! _document (WorkAreaJPanel.jm_getDocument_0))
        (set! _pointNode (JR.send _document jm_createElement_1 _pointName))
        (set! _xNode (JR.send _document jm_createElement_1 (CanvasDom.jstatic_X)))
        (set! _xTextNode (JR.send _document jm_createTextNode_1 (JR.str (JR.send _point jm_getX_0))))
        (JR.send _xNode jm_appendChild_1 _xTextNode)
        (set! _yNode (JR.send _document jm_createElement_1 (CanvasDom.jstatic_Y)))
        (set! _yTextNode (JR.send _document jm_createTextNode_1 (JR.str (JR.send _point jm_getY_0))))
        (JR.send _yNode jm_appendChild_1 _yTextNode)
        (JR.send _pointNode jm_appendChild_1 _xNode)
        (JR.send _pointNode jm_appendChild_1 _yNode)
        (jreturn _pointNode))))
    (define/public (jm_toDom_0)
    (let ([_document JR.null][_frameNode JR.null][_angleNode JR.null][_angleTextNode JR.null][_sizeNode JR.null][_zoomNode JR.null][_zoomTextNode JR.null][_gridNode JR.null][_gridSizeNode JR.null][_enableNode JR.null][_enableTextNode JR.null][_possibleNode JR.null][_possibleTextNode JR.null][_realSizeNode JR.null][_vectorCenterGenerator JR.null][_widthNode JR.null][_widthTextNode JR.null][_heightNode JR.null][_heightTextNode JR.null][_graphicItemNode JR.null][_graphicItemArray JR.null][_size JR.null][_item JR.null][_index JR.null])
      (let/ec jreturn
        (set! _document (WorkAreaJPanel.jm_getDocument_0))
        (set! _frameNode (JR.send _document jm_createElement_1 (CanvasDom.jstatic_FRAME)))
        (set! _angleNode (JR.send _document jm_createElement_1 (CanvasDom.jstatic_ROTATE)))
        (set! _angleTextNode (JR.send _document jm_createTextNode_1 (JR.str (JR.send this jm_getAngle_0))))
        (JR.send _angleNode jm_appendChild_1 _angleTextNode)
        (set! _sizeNode (JR.send this jm_getPointNode_2 (JR.send (PointFactory.jm_getInstance_0) jm_createXY_2 (JR.send (JR.send this jm_getDimension_0) jm_getWidth_0) (JR.send (JR.send this jm_getDimension_0) jm_getHeight_0)) (CanvasDom.jstatic_SIZE)))
        (set! _zoomNode (JR.send _document jm_createElement_1 (CanvasDom.jstatic_ZOOM)))
        (set! _zoomTextNode (JR.send _document jm_createTextNode_1 (JR.str (JR.send (JR.send this jm_getGrid_0) jm_getZoom_0))))
        (JR.send _zoomNode jm_appendChild_1 _zoomTextNode)
        (set! _gridNode (JR.send _document jm_createElement_1 (CanvasDom.jstatic_GRID)))
        (set! _gridSizeNode (JR.send this jm_getPointNode_2 (JR.get-field f_grid (JR.send this jm_getGrid_0)) (CanvasDom.jstatic_SIZE)))
        (JR.send _gridNode jm_appendChild_1 _gridSizeNode)
        (set! _enableNode (JR.send _document jm_createElement_1 (CanvasDom.jstatic_ENABLED)))
        (set! _enableTextNode (JR.send _document jm_createTextNode_1 (JR.str (JR.send (JR.send this jm_getGrid_0) jm_isGridOn_0))))
        (JR.send _enableNode jm_appendChild_1 _enableTextNode)
        (JR.send _gridNode jm_appendChild_1 _enableNode)
        (set! _possibleNode (JR.send _document jm_createElement_1 (CanvasDom.jstatic_POSSIBLE)))
        (set! _possibleTextNode (JR.send _document jm_createTextNode_1 (JR.str (JR.send (JR.send this jm_getGrid_0) jm_isGridPossible_0))))
        (JR.send _possibleNode jm_appendChild_1 _possibleTextNode)
        (JR.send _gridNode jm_appendChild_1 _possibleNode)
        (set! _realSizeNode (JR.send _document jm_createElement_1 (CanvasDom.jstatic_REAL_SIZE)))
        (set! _vectorCenterGenerator (VectorCenterGenerator.jnew_0))
        (JR.send _vectorCenterGenerator jm_calculate_1 (JR.send this jm_getGraphicItemHashMap_0))
        (set! _widthNode (JR.send _document jm_createElement_1 (JR.get-field f_WIDTH (JR.get-field f_graphicsStrings this))))
        (set! _widthTextNode (JR.send _document jm_createTextNode_1 (JR.str (JR.send _vectorCenterGenerator jm_getWidth_0))))
        (JR.send _widthNode jm_appendChild_1 _widthTextNode)
        (JR.send _realSizeNode jm_appendChild_1 _widthNode)
        (set! _heightNode (JR.send _document jm_createElement_1 (JR.get-field f_HEIGHT (JR.get-field f_graphicsStrings this))))
        (set! _heightTextNode (JR.send _document jm_createTextNode_1 (JR.str (JR.send _vectorCenterGenerator jm_getHeight_0))))
        (JR.send _heightNode jm_appendChild_1 _heightTextNode)
        (JR.send _realSizeNode jm_appendChild_1 _heightNode)
        (JR.send _frameNode jm_appendChild_1 _angleNode)
        (JR.send _frameNode jm_appendChild_1 _sizeNode)
        (JR.send _frameNode jm_appendChild_1 _zoomNode)
        (JR.send _frameNode jm_appendChild_1 _gridNode)
        (JR.send _frameNode jm_appendChild_1 _realSizeNode)
        (set! _graphicItemNode (JR.send _document jm_createElement_1 (CanvasDom.jstatic_GRAPHICITEMS)))
        (set! _graphicItemArray (JR.send (JR.send (JR.send this jm_getGraphicItemHashMap_0) jm_keySet_0) jm_toArray_0))
        (set! _size (JR.length _graphicItemArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _item (JR.send (JR.get-field f_graphicItemHashMap this) jm_get_1 (vector-ref _graphicItemArray _index)))
            (when (eq? (JR.send _item jm_getName_0) (LinesGraphicItem.jm_getStaticName_0))
                (begin
                (when (JR.send _item jm_isValid_0)
                    (begin
                    (JR.send _graphicItemNode jm_appendChild_1 (JR.send _item jm_toDom_1 this)))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send _frameNode jm_appendChild_1 _graphicItemNode)
        (jreturn _frameNode))))
    (define/public (jm_getDimension_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_dimension this)))))
    (define/public (jm_setDimension_1 _dimension)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_dimension this _dimension))))
    (define/public (jm_getGrid_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_grid this)))))))
(define (CanvasDom.jclassValue) CanvasDom%)
(JR.registerType "CanvasDom" CanvasDom%)

(define CanvasDom.jcell_FRAME 'jnone)
(define (CanvasDom.jstatic_FRAME)
  (when (eq? CanvasDom.jcell_FRAME 'jnone) (set! CanvasDom.jcell_FRAME "frame"))
  CanvasDom.jcell_FRAME)
(define (CanvasDom.jsetstatic_FRAME value) (set! CanvasDom.jcell_FRAME value))

(define CanvasDom.jcell_ROTATE 'jnone)
(define (CanvasDom.jstatic_ROTATE)
  (when (eq? CanvasDom.jcell_ROTATE 'jnone) (set! CanvasDom.jcell_ROTATE "rotate"))
  CanvasDom.jcell_ROTATE)
(define (CanvasDom.jsetstatic_ROTATE value) (set! CanvasDom.jcell_ROTATE value))

(define CanvasDom.jcell_SIZE 'jnone)
(define (CanvasDom.jstatic_SIZE)
  (when (eq? CanvasDom.jcell_SIZE 'jnone) (set! CanvasDom.jcell_SIZE "size"))
  CanvasDom.jcell_SIZE)
(define (CanvasDom.jsetstatic_SIZE value) (set! CanvasDom.jcell_SIZE value))

(define CanvasDom.jcell_X 'jnone)
(define (CanvasDom.jstatic_X)
  (when (eq? CanvasDom.jcell_X 'jnone) (set! CanvasDom.jcell_X "X"))
  CanvasDom.jcell_X)
(define (CanvasDom.jsetstatic_X value) (set! CanvasDom.jcell_X value))

(define CanvasDom.jcell_Y 'jnone)
(define (CanvasDom.jstatic_Y)
  (when (eq? CanvasDom.jcell_Y 'jnone) (set! CanvasDom.jcell_Y "Y"))
  CanvasDom.jcell_Y)
(define (CanvasDom.jsetstatic_Y value) (set! CanvasDom.jcell_Y value))

(define CanvasDom.jcell_ZOOM 'jnone)
(define (CanvasDom.jstatic_ZOOM)
  (when (eq? CanvasDom.jcell_ZOOM 'jnone) (set! CanvasDom.jcell_ZOOM "zoom"))
  CanvasDom.jcell_ZOOM)
(define (CanvasDom.jsetstatic_ZOOM value) (set! CanvasDom.jcell_ZOOM value))

(define CanvasDom.jcell_GRID 'jnone)
(define (CanvasDom.jstatic_GRID)
  (when (eq? CanvasDom.jcell_GRID 'jnone) (set! CanvasDom.jcell_GRID "grid"))
  CanvasDom.jcell_GRID)
(define (CanvasDom.jsetstatic_GRID value) (set! CanvasDom.jcell_GRID value))

(define CanvasDom.jcell_ENABLED 'jnone)
(define (CanvasDom.jstatic_ENABLED)
  (when (eq? CanvasDom.jcell_ENABLED 'jnone) (set! CanvasDom.jcell_ENABLED "enabled"))
  CanvasDom.jcell_ENABLED)
(define (CanvasDom.jsetstatic_ENABLED value) (set! CanvasDom.jcell_ENABLED value))

(define CanvasDom.jcell_POSSIBLE 'jnone)
(define (CanvasDom.jstatic_POSSIBLE)
  (when (eq? CanvasDom.jcell_POSSIBLE 'jnone) (set! CanvasDom.jcell_POSSIBLE "possible"))
  CanvasDom.jcell_POSSIBLE)
(define (CanvasDom.jsetstatic_POSSIBLE value) (set! CanvasDom.jcell_POSSIBLE value))

(define CanvasDom.jcell_GRAPHICITEMS 'jnone)
(define (CanvasDom.jstatic_GRAPHICITEMS)
  (when (eq? CanvasDom.jcell_GRAPHICITEMS 'jnone) (set! CanvasDom.jcell_GRAPHICITEMS "graphicItems"))
  CanvasDom.jcell_GRAPHICITEMS)
(define (CanvasDom.jsetstatic_GRAPHICITEMS value) (set! CanvasDom.jcell_GRAPHICITEMS value))

(define CanvasDom.jcell_REAL_SIZE 'jnone)
(define (CanvasDom.jstatic_REAL_SIZE)
  (when (eq? CanvasDom.jcell_REAL_SIZE 'jnone) (set! CanvasDom.jcell_REAL_SIZE "realSize"))
  CanvasDom.jcell_REAL_SIZE)
(define (CanvasDom.jsetstatic_REAL_SIZE value) (set! CanvasDom.jcell_REAL_SIZE value))

(define (CanvasDom.jinit_1 this jp1)
      (cond
        [(and (JR.namedInstance? jp1 "Node"))
         ((lambda (_canvasNode)
    (set-field! f_graphicsStrings this (GraphicsStrings.jm_getInstance_0))
    
    
    
    
    (let ([_name JR.null][_angleNode JR.null][_angleTextNode JR.null][_angle JR.null][_sizeNode JR.null][_xNode JR.null][_xTextNode JR.null][_x JR.null][_yNode JR.null][_yTextNode JR.null][_y JR.null][_zoomNode JR.null][_zoomTextNode JR.null][_gridNode JR.null][_gridSizeNode JR.null][_gridXNode JR.null][_gridXTextNode JR.null][_gridX JR.null][_gridYNode JR.null][_gridYTextNode JR.null][_gridY JR.null][_enableNode JR.null][_enableTextNode JR.null][_possibleNode JR.null][_possibleTextNode JR.null][_graphicItemNodeList JR.null])
      (let/ec jreturn
        (JR.set-field! f_grid this (Grid.jnew_0))
        (JR.set-field! f_grid (JR.get-field f_grid this) (JR.send (PointFactory.jm_getInstance_0) jm_createXY_2 0 0))
        (JR.set-field! f_dimension this (IntegerDimension.jnew_2 0 0))
        (set! _name (JR.send _canvasNode jm_getNodeName_0))
        (if (eq? (JR.compareTo _name (CanvasDom.jstatic_FRAME)) 0)
            (begin
            (JR.set-field! f_graphicItemHashMap this (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (set! _angleNode (JR.send (DomHelper.jm_getInstance_0) jm_searchNodeList_2 (CanvasDom.jstatic_ROTATE) (JR.send _canvasNode jm_getChildNodes_0)))
            (set! _angleTextNode (JR.send _angleNode jm_getFirstChild_0))
            (set! _angle (JR.toDouble (JR.send _angleTextNode jm_getNodeValue_0)))
            (JR.send this jm_setAngle_1 _angle)
            (set! _sizeNode (JR.send (DomHelper.jm_getInstance_0) jm_searchNodeList_2 (CanvasDom.jstatic_SIZE) (JR.send _canvasNode jm_getChildNodes_0)))
            (set! _xNode (JR.send (DomHelper.jm_getInstance_0) jm_searchNodeList_2 (CanvasDom.jstatic_X) (JR.send _sizeNode jm_getChildNodes_0)))
            (set! _xTextNode (JR.send _xNode jm_getFirstChild_0))
            (set! _x (JR.i32 (JR.toIntegral (JR.send _xTextNode jm_getNodeValue_0))))
            (set! _yNode (JR.send (DomHelper.jm_getInstance_0) jm_searchNodeList_2 (CanvasDom.jstatic_Y) (JR.send _sizeNode jm_getChildNodes_0)))
            (set! _yTextNode (JR.send _yNode jm_getFirstChild_0))
            (set! _y (JR.i32 (JR.toIntegral (JR.send _yTextNode jm_getNodeValue_0))))
            (JR.send this jm_setWorkArea_2 _x _y)
            (set! _zoomNode (JR.send (DomHelper.jm_getInstance_0) jm_searchNodeList_2 (CanvasDom.jstatic_ZOOM) (JR.send _canvasNode jm_getChildNodes_0)))
            (set! _zoomTextNode (JR.send _zoomNode jm_getFirstChild_0))
            (JR.send (JR.get-field f_grid this) jm_setZoom_1 (JR.i32 (JR.toIntegral (JR.send _zoomTextNode jm_getNodeValue_0))))
            (set! _gridNode (JR.send (DomHelper.jm_getInstance_0) jm_searchNodeList_2 (CanvasDom.jstatic_GRID) (JR.send _canvasNode jm_getChildNodes_0)))
            (set! _gridSizeNode (JR.send (DomHelper.jm_getInstance_0) jm_searchNodeList_2 (CanvasDom.jstatic_SIZE) (JR.send _gridNode jm_getChildNodes_0)))
            (set! _gridXNode (JR.send (DomHelper.jm_getInstance_0) jm_searchNodeList_2 (CanvasDom.jstatic_X) (JR.send _gridSizeNode jm_getChildNodes_0)))
            (set! _gridXTextNode (JR.send _gridXNode jm_getFirstChild_0))
            (set! _gridX (JR.i32 (JR.toIntegral (JR.send _gridXTextNode jm_getNodeValue_0))))
            (set! _gridYNode (JR.send (DomHelper.jm_getInstance_0) jm_searchNodeList_2 (CanvasDom.jstatic_Y) (JR.send _gridSizeNode jm_getChildNodes_0)))
            (set! _gridYTextNode (JR.send _gridYNode jm_getFirstChild_0))
            (set! _gridY (JR.i32 (JR.toIntegral (JR.send _gridYTextNode jm_getNodeValue_0))))
            (JR.send this jm_setGrid_2 _gridX _gridY)
            (set! _enableNode (JR.send (DomHelper.jm_getInstance_0) jm_searchNodeList_2 (CanvasDom.jstatic_ENABLED) (JR.send _gridNode jm_getChildNodes_0)))
            (set! _enableTextNode (JR.send _enableNode jm_getFirstChild_0))
            (JR.send (JR.get-field f_grid this) jm_showGrid_1 (JR.send _enableTextNode jm_getNodeValue_0))
            (set! _possibleNode (JR.send (DomHelper.jm_getInstance_0) jm_searchNodeList_2 (CanvasDom.jstatic_POSSIBLE) (JR.send _gridNode jm_getChildNodes_0)))
            (set! _possibleTextNode (JR.send _possibleNode jm_getFirstChild_0))
            (JR.set-field! f_isGridPossible (JR.get-field f_grid this) (JR.send _possibleTextNode jm_getNodeValue_0))
            (set! _graphicItemNodeList (JR.send (DomHelper.jm_getInstance_0) jm_getChildrenWithoutTextNodes_2 (CanvasDom.jstatic_GRAPHICITEMS) (JR.send _canvasNode jm_getChildNodes_0)))
            (when (not (JR.null? _graphicItemNodeList))
                (begin
                (JR.set-field! f_graphicItemHashMap this (JR.send (GraphicItemFactory.jm_getInstance_0) jm_getInstance_1 _graphicItemNodeList)))))
            (begin
            (raise (JR.newException "Exception" (JR.concat "Frame Element Not Found but Found: " _name)))))))) jp1)]
        [else
         ((lambda (_canvasJPanel)
    (set-field! f_graphicsStrings this (GraphicsStrings.jm_getInstance_0))
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_angle this (JR.send _canvasJPanel jm_getAngle_0))
        (JR.set-field! f_graphicItemHashMap this (JR.send _canvasJPanel jm_getGraphicItemHashMap_0))
        (JR.set-field! f_dimension this (JR.send _canvasJPanel jm_getCanvasDimension_0))
        (JR.set-field! f_grid this (Grid.jnew_1 (JR.send _canvasJPanel jm_getGrid_0)))
        (JR.set-field! f_angle this (JR.send _canvasJPanel jm_getAngle_0))))) jp1)]))

(define (CanvasDom.jnew_1 jp1)
  (define this (new CanvasDom% [jclass "CanvasDom"]))
  (CanvasDom.jinit_1 this jp1)
  this)



