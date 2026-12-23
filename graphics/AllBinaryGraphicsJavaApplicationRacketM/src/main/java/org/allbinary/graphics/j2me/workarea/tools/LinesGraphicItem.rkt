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
;; package org.allbinary.graphics.j2me.workarea.tools

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/awt/Color.rkt"
  "../../../../../../java/awt/Graphics2D.rkt"
  "../../../../../../java/awt/BasicStroke.rkt"
  "../../../../../../java/awt/Graphics.rkt"
  "../../../../../../java/awt/event/KeyEvent.rkt"
  "../../../../../../java/awt/event/MouseEvent.rkt"
  "../../../../../../java/lang/Integer.rkt"
  "../../../../../../java/lang/Double.rkt"
  "./GraphicItemInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/dom/DomHelper.rkt" (DomHelper.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/input/GameInputStrings.rkt" (GameInputStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/j2me/StatusFactory.rkt" (StatusFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/pipeline/BasicGraphicsPipeline.rkt" (BasicGraphicsPipeline.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/math/PositionStrings.rkt" (PositionStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./Points.rkt" (Points.jnew_0)])
(lazy-require ["./PointsDomUtil.rkt" (PointsDomUtil.jm_getInstance_0)])
(lazy-require ["./PointsUtil.rkt" (PointsUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./GraphicItemInterface.rkt"))

(define LinesGraphicItem%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_gameInputStrings JR.null])
    (field [f_treeNode JR.null])
    (field [f_pointTreeNodeVector JR.null])
    (field [f_currentMousePoint JR.null])
    (field [f_fulcrumPoint JR.null])
    (field [f_active #f])
    (field [f_theta 0.0])
    (field [f_color JR.null])
    (field [f_points JR.null])
    (define/public (jm_init_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_treeNode this (DefaultMutableTreeNode.jnew_1 (JR.concat (JR.get-field f_LINES (PointsDomUtil.jm_getInstance_0)) (JR.str (LinesGraphicItem.jstatic_item)))))
        (set! LinesGraphicItem.jcell_item (JR.i32 (+ (LinesGraphicItem.jstatic_item) 1)))
        (JR.send (JR.get-field f_points this) jm_init_0)
        (JR.set-field! f_pointTreeNodeVector this (BasicArrayListD.jnew_0))
        (JR.set-field! f_fulcrumPoint this (JR.send (PointFactory.jm_getInstance_0) jm_createXY_2 0 0)))))
    (define/public (jm_translate_2 _x _y)
    (let ([_basicGraphicsPipeline JR.null])
      (let/ec jreturn
        (JR.send (StatusFactory.jm_getInstance_0) jm_setStatus_1 (JR.concat "Translating: " (JR.str (JR.send (JR.get-field f_points this) jm_getPoints_0))))
        (set! _basicGraphicsPipeline (BasicGraphicsPipeline.jnew_1 (JR.send (JR.get-field f_points this) jm_getPoints_0)))
        (JR.send _basicGraphicsPipeline jm_translate_2 _x _y)
        (JR.set-field! f_points this (Points.jnew_0))
        (JR.send (JR.get-field f_points this) jm_addPoints_1 (JR.send _basicGraphicsPipeline jm_getMatrix_0)))))
    (define/public (jm_setRotate_1 _theta)
    (let ()
      (let/ec jreturn
        (let/ec jbreak (let jloop () (when (> _theta (* 2.0 (Math.jstatic_PI)))
                (let/ec jcontinue
            (set! _theta (- _theta (* 2.0 (Math.jstatic_PI))))) (jloop))))
        (let/ec jbreak (let jloop () (when (< _theta 0.0)
                (let/ec jcontinue
            (set! _theta (+ _theta (* 2.0 (Math.jstatic_PI))))) (jloop))))
        (JR.set-field! f_theta this _theta))))
    (define/public (jm_addRotate_1 _theta)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setRotate_1 (+ (JR.get-field f_theta this) _theta)))))
    (define/public (jm_setAngle_1 _angle)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setRotate_1 (toRadians _angle)))))
    (define/public (jm_addAngle_1 _angle)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setRotate_1 (+ (JR.get-field f_theta this) (toRadians _angle))))))
    (define/public (jm_getTreeNode_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_treeNode this)))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (LinesGraphicItem.jstatic_NAME)))))
    (define/public (jm_addPoint_1 jp1)
      (cond
        [(and (JR.namedInstance? jp1 "NodeList"))
         ((lambda (_pointNodes)
    (let ([_list JR.null][_xNode JR.null][_xTextNode JR.null][_xInteger JR.null][_yNode JR.null][_yTextNode JR.null][_yInteger JR.null][_point JR.null])
      (let/ec jreturn
        (set! _list (JR.send (DomHelper.jm_getInstance_0) jm_getWithoutTextNodes_1 _pointNodes))
        (set! _xNode (JR.send (DomHelper.jm_getInstance_0) jm_searchNodeList_2 (JR.get-field f_X (PositionStrings.jm_getInstance_0)) _list))
        (set! _xTextNode (JR.send _xNode jm_getFirstChild_0))
        (set! _xInteger (JR.send _xTextNode jm_getNodeValue_0))
        (set! _yNode (JR.send (DomHelper.jm_getInstance_0) jm_searchNodeList_2 (JR.get-field f_Y (PositionStrings.jm_getInstance_0)) _list))
        (set! _yTextNode (JR.send _yNode jm_getFirstChild_0))
        (set! _yInteger (JR.send _yTextNode jm_getNodeValue_0))
        (set! _point (JR.send (PointFactory.jm_getInstance_0) jm_createXY_2 (JR.i32 (JR.toIntegral _xInteger)) (JR.i32 (JR.toIntegral _yInteger))))
        (JR.send this jm_addPoint_1 _point)))) jp1)]
        [else
         ((lambda (_point)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send (JR.get-field f_points this) jm_getPoints_0) jm_add_1 _point)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _point jm_toString_0) this "addPoint")
        (JR.send (JR.get-field f_pointTreeNodeVector this) jm_add_1 (DefaultMutableTreeNode.jnew_1 (JR.send _point jm_toString_0)))
        (JR.send (JR.get-field f_treeNode this) jm_add_1 (JR.send (JR.get-field f_pointTreeNodeVector this) jm_get_1 (JR.i32 (- (JR.send (JR.get-field f_pointTreeNodeVector this) jm_size_0) 1))))))) jp1)]))
    (define/public (jm_removePoint_0)
    (let ([_point JR.null][_lastPoint JR.null][_index JR.null])
      (let/ec jreturn
        (set! _point JR.null)
        (when (> (JR.send (JR.get-field f_points this) jm_getSize_0) 0)
            (begin
            (set! _lastPoint (JR.i32 (- (JR.send (JR.get-field f_points this) jm_getSize_0) 1)))
            (set! _point (JR.send (JR.send (JR.get-field f_points this) jm_getPoints_0) jm_removeAt_1 _lastPoint))
            (set! _index (JR.i32 (- (JR.send (JR.get-field f_pointTreeNodeVector this) jm_size_0) 1)))
            (when (> _index 0)
                (begin
                (JR.send (JR.get-field f_treeNode this) jm_remove_1 (JR.send (JR.get-field f_pointTreeNodeVector this) jm_get_1 _index))
                (JR.send (JR.get-field f_pointTreeNodeVector this) jm_remove_1 _index)))))
        (jreturn _point))))
    (define/public (jm_isActive_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_active this)))))
    (define/public (jm_deactivate_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_active this #f))))
    (define/public (jm_activate_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_active this #t))))
    (define/public (jm_duplicatePoints_1 _list)
    (let ([_size JR.null][_point JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.send _list jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _point (JR.send _list jm_get_1 _index))
            (when (not (JR.null? _point))
                (begin
                (JR.send (JR.send (JR.get-field f_points this) jm_getPoints_0) jm_add_1 (JR.send (PointFactory.jm_getInstance_0) jm_createXY_2 (JR.send _point jm_getX_0) (JR.send _point jm_getY_0)))
                (JR.send (JR.get-field f_pointTreeNodeVector this) jm_add_1 (DefaultMutableTreeNode.jnew_1 (JR.send _point jm_toString_0)))
                (JR.send (JR.get-field f_treeNode this) jm_add_1 (JR.send (JR.get-field f_pointTreeNodeVector this) jm_get_1 (JR.i32 (- (JR.send (JR.get-field f_pointTreeNodeVector this) jm_size_0) 1)))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_duplicate_0)
    (let ([_linesGraphicItem JR.null])
      (let/ec jreturn
        (set! _linesGraphicItem (LinesGraphicItem.jnew_0))
        (JR.send _linesGraphicItem jm_duplicatePoints_1 (JR.send (JR.get-field f_points this) jm_getPoints_0))
        (JR.send _linesGraphicItem jm_deactivate_0)
        (jreturn _linesGraphicItem))))
    (define/public (jm_getAngle_0)
    (let ()
      (let/ec jreturn
        (jreturn (toDegrees (JR.get-field f_theta this))))))
    (define/public (jm_setFulcrumPoint_1 _point)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_fulcrumPoint this _point))))
    (define/public (jm_paint_5 _g _canvasAngle _dimension _x _y)
    (let ([_graphics JR.null][_tempPointVector JR.null][_size JR.null][_firstPoint JR.null][_secondPoint JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "mouseMoved" _e)))])
            (set! _graphics _g)
            (JR.send _graphics jm_setColor_1 (JR.send this jm_getColor_0))
            (JR.send _graphics jm_setStroke_1 (BasicStroke.jnew_1 _x))
            (when (and (JR.send this jm_isActive_0) (not (JR.null? (JR.get-field f_currentMousePoint this))))
                (begin
                (JR.send (JR.send (JR.get-field f_points this) jm_getPoints_0) jm_add_1 (JR.get-field f_currentMousePoint this))))
            (set! _tempPointVector (JR.send (PointsUtil.jm_getInstance_0) jm_doTransforms_3 (JR.send (JR.get-field f_points this) jm_getPoints_0) _canvasAngle (JR.send (PointFactory.jm_getInstance_0) jm_createXY_2 (JR.send _dimension jm_getWidth_0) (JR.send _dimension jm_getHeight_0))))
            (when (and (JR.send this jm_isActive_0) (not (JR.null? (JR.get-field f_currentMousePoint this))))
                (begin
                (JR.set-field! f_currentMousePoint this (JR.send (JR.send (JR.get-field f_points this) jm_getPoints_0) jm_removeAt_1 (JR.i32 (- (JR.send (JR.get-field f_points this) jm_getSize_0) 1))))))
            (set! _size (JR.send _tempPointVector jm_size_0))
            (set! _firstPoint JR.null)
            (when (> _size 0)
                (begin
                (set! _firstPoint (JR.send _tempPointVector jm_get_1 0))))
            (begin
                (set! _index 1)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _secondPoint (JR.send _tempPointVector jm_get_1 _index))
                (JR.send _graphics jm_drawLine_4 (JR.i32 (- (JR.i32 (* (JR.send _firstPoint jm_getX_0) _x)) (JR.idiv _x 4))) (JR.i32 (- (JR.i32 (* (JR.send _firstPoint jm_getY_0) _y)) (JR.idiv _y 4))) (JR.i32 (- (JR.i32 (* (JR.send _secondPoint jm_getX_0) _x)) (JR.idiv _x 4))) (JR.i32 (- (JR.i32 (* (JR.send _secondPoint jm_getY_0) _y)) (JR.idiv _y 4))))
                (set! _firstPoint _secondPoint))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))))))
    (define/public (jm_toDom_1 _canvasDom)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (PointsDomUtil.jm_getInstance_0) jm_toDom_2 _canvasDom (JR.send (JR.get-field f_points this) jm_getPoints_0))))))
    (define/public (jm_isValid_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_points this) jm_isValid_0)))))
    (define/public (jm_getPointsInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_points this)))))
    (define/public (jm_setPointsInterface_1 _points)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_points this _points))))
    (define/public (jm_getColor_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_color this)))))
    (define/public (jm_setColor_1 _color)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_color this _color))))
    (define/public (jm_mouseClicked_3 _mouseEvent _x _y)
    (let ([_mousePoint JR.null][_point JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "mouseMoved" _e)))])
            (set! _mousePoint (JR.send (PointFactory.jm_getInstance_0) jm_createXY_2 (JR.get-field f_x (JR.send _mouseEvent jm_getPoint_0)) (JR.get-field f_y (JR.send _mouseEvent jm_getPoint_0))))
            (if (eq? (JR.bitand (JR.send _mouseEvent jm_getModifiers_0) (JR.get-field f_BUTTON1_MASK _mouseEvent)) (JR.get-field f_BUTTON1_MASK _mouseEvent))
                (begin
                (set! _point (JR.send (PointFactory.jm_getInstance_0) jm_createXY_2 (JR.idiv (JR.send _mousePoint jm_getX_0) _x) (JR.idiv (JR.send _mousePoint jm_getY_0) _y)))
                (JR.send (StatusFactory.jm_getInstance_0) jm_setStatus_1 (JR.concat "Line Point Added: " (JR.send _point jm_toString_0)))
                (JR.send this jm_addPoint_1 _point))
                (when (eq? (JR.bitand (JR.send _mouseEvent jm_getModifiers_0) (JR.get-field f_BUTTON3_MASK _mouseEvent)) (JR.get-field f_BUTTON3_MASK _mouseEvent))
                (begin
                (JR.send (StatusFactory.jm_getInstance_0) jm_setStatus_1 "Line Point Removed")
                (JR.send this jm_removePoint_0))))
            (JR.set-field! f_currentMousePoint this _mousePoint)))))
    (define/public (jm_mouseEntered_1 _mouseEvent)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_mouseExited_1 _mouseEvent)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_mousePressed_3 _mouseEvent _xPixelsPerCell _yPixelsPerCell)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_mouseReleased_3 _mouseEvent _xPixelsPerCell _yPixelsPerCell)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_mouseDragged_3 _mouseEvent _xPixelsPerCell _yPixelsPerCell)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_mouseMoved_3 _mouseEvent _x _y)
    (let ([_mousePoint JR.null][_point JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "mouseMoved" _e)))])
            (set! _mousePoint (JR.send (PointFactory.jm_getInstance_0) jm_createXY_2 (JR.get-field f_x (JR.send _mouseEvent jm_getPoint_0)) (JR.get-field f_y (JR.send _mouseEvent jm_getPoint_0))))
            (set! _point (JR.send (PointFactory.jm_getInstance_0) jm_createXY_2 (JR.idiv (JR.send _mousePoint jm_getX_0) _x) (JR.idiv (JR.send _mousePoint jm_getY_0) _y)))
            (JR.set-field! f_currentMousePoint this _point)))))
    (define/public (jm_keyPressed_1 _keyEvent)
    (let ([_keyCode JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_KEY_PRESSED (JR.get-field f_gameInputStrings this)) _e)))])
            (set! _keyCode (JR.send _keyEvent jm_getKeyCode_0))
            (if (= _keyCode (JR.get-field f_VK_ESCAPE _keyEvent))
                (begin
                (JR.send (StatusFactory.jm_getInstance_0) jm_setStatus_1 "Deactivated")
                (JR.send this jm_deactivate_0))
                (if (= _keyCode (JR.get-field f_VK_UP _keyEvent))
                (begin
                (JR.send this jm_translate_2 0 (JR.i32 (- 1))))
                (if (= _keyCode (JR.get-field f_VK_DOWN _keyEvent))
                (begin
                (JR.send this jm_translate_2 0 1))
                (if (= _keyCode (JR.get-field f_VK_LEFT _keyEvent))
                (begin
                (JR.send this jm_translate_2 (JR.i32 (- 1)) 0))
                (when (= _keyCode (JR.get-field f_VK_RIGHT _keyEvent))
                (begin
                (JR.send this jm_translate_2 1 0)))))))))))
    (define/public (jm_keyReleased_1 _keyEvent)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_keyTyped_1 _keyEvent)
    (let ()
      (let/ec jreturn (void))))))
(define (LinesGraphicItem.jclassValue) LinesGraphicItem%)
(JR.registerType "LinesGraphicItem" LinesGraphicItem%)

(define LinesGraphicItem.jcell_RECT 'jnone)
(define (LinesGraphicItem.jstatic_RECT)
  (when (eq? LinesGraphicItem.jcell_RECT 'jnone) (set! LinesGraphicItem.jcell_RECT "rect"))
  LinesGraphicItem.jcell_RECT)
(define (LinesGraphicItem.jsetstatic_RECT value) (set! LinesGraphicItem.jcell_RECT value))

(define LinesGraphicItem.jcell_ARC 'jnone)
(define (LinesGraphicItem.jstatic_ARC)
  (when (eq? LinesGraphicItem.jcell_ARC 'jnone) (set! LinesGraphicItem.jcell_ARC "arc"))
  LinesGraphicItem.jcell_ARC)
(define (LinesGraphicItem.jsetstatic_ARC value) (set! LinesGraphicItem.jcell_ARC value))

(define LinesGraphicItem.jcell_STRING 'jnone)
(define (LinesGraphicItem.jstatic_STRING)
  (when (eq? LinesGraphicItem.jcell_STRING 'jnone) (set! LinesGraphicItem.jcell_STRING "string"))
  LinesGraphicItem.jcell_STRING)
(define (LinesGraphicItem.jsetstatic_STRING value) (set! LinesGraphicItem.jcell_STRING value))

(define LinesGraphicItem.jcell_CHAR 'jnone)
(define (LinesGraphicItem.jstatic_CHAR)
  (when (eq? LinesGraphicItem.jcell_CHAR 'jnone) (set! LinesGraphicItem.jcell_CHAR "char"))
  LinesGraphicItem.jcell_CHAR)
(define (LinesGraphicItem.jsetstatic_CHAR value) (set! LinesGraphicItem.jcell_CHAR value))

(define LinesGraphicItem.jcell_IMAGE 'jnone)
(define (LinesGraphicItem.jstatic_IMAGE)
  (when (eq? LinesGraphicItem.jcell_IMAGE 'jnone) (set! LinesGraphicItem.jcell_IMAGE "image"))
  LinesGraphicItem.jcell_IMAGE)
(define (LinesGraphicItem.jsetstatic_IMAGE value) (set! LinesGraphicItem.jcell_IMAGE value))

(define LinesGraphicItem.jcell_item 'jnone)
(define (LinesGraphicItem.jstatic_item)
  (when (eq? LinesGraphicItem.jcell_item 'jnone) (set! LinesGraphicItem.jcell_item 0))
  LinesGraphicItem.jcell_item)
(define (LinesGraphicItem.jsetstatic_item value) (set! LinesGraphicItem.jcell_item value))

(define LinesGraphicItem.jcell_NAME 'jnone)
(define (LinesGraphicItem.jstatic_NAME)
  (when (eq? LinesGraphicItem.jcell_NAME 'jnone) (set! LinesGraphicItem.jcell_NAME "Line Tool"))
  LinesGraphicItem.jcell_NAME)
(define (LinesGraphicItem.jsetstatic_NAME value) (set! LinesGraphicItem.jcell_NAME value))

(define (LinesGraphicItem.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_gameInputStrings this (GameInputStrings.jm_getInstance_0))
    
    
    
    
    (set-field! f_active this #f)
    (set-field! f_theta this 0.0)
    (set-field! f_color this (Color.jnew_1 (JR.valueCall (JR.get-field f_WHITE (BasicColorFactory.jm_getInstance_0)) 'jm_intValue_0)))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_points this (Points.jnew_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (JR.send this jm_init_0)
            (JR.set-field! f_active this #t)))))
(define (LinesGraphicItem.jnew_0)
  (define this (new LinesGraphicItem% [jclass "LinesGraphicItem"]))
  (LinesGraphicItem.jinit_0 this)
  this)

(define (LinesGraphicItem.jinit_1 this _linesNode)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_gameInputStrings this (GameInputStrings.jm_getInstance_0))
    
    
    
    
    (set-field! f_active this #f)
    (set-field! f_theta this 0.0)
    (set-field! f_color this (Color.jnew_1 (JR.valueCall (JR.get-field f_WHITE (BasicColorFactory.jm_getInstance_0)) 'jm_intValue_0)))
    
    (let ([_lineNodes JR.null][_numberOfLines JR.null][_lineNode JR.null][_pointNodes JR.null][_pointOneNode JR.null][_pointTwoNode JR.null][_index JR.null])
      (let/ec jreturn
        (JR.set-field! f_points this (Points.jnew_0))
        (JR.send this jm_init_0)
        (JR.set-field! f_active this #f)
        (set! _lineNodes (JR.send (DomHelper.jm_getInstance_0) jm_getWithoutTextNodes_1 (JR.send _linesNode jm_getChildNodes_0)))
        (set! _numberOfLines (JR.send _lineNodes jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _numberOfLines)
                (let/ec jcontinue
            (set! _lineNode (JR.send _lineNodes jm_get_1 _index))
            (set! _pointNodes (JR.send (DomHelper.jm_getInstance_0) jm_getWithoutTextNodes_1 (JR.send _lineNode jm_getChildNodes_0)))
            (set! _pointOneNode (JR.send (DomHelper.jm_getInstance_0) jm_searchNodeList_2 (JR.get-field f_POINTONE (PointsDomUtil.jm_getInstance_0)) _pointNodes))
            (JR.send this jm_addPoint_1 (JR.send _pointOneNode jm_getChildNodes_0))
            (when (= _index (JR.i32 (- _numberOfLines 1)))
                (begin
                (set! _pointTwoNode (JR.send (DomHelper.jm_getInstance_0) jm_searchNodeList_2 (JR.get-field f_POINTTWO (PointsDomUtil.jm_getInstance_0)) _pointNodes))
                (JR.send this jm_addPoint_1 (JR.send _pointTwoNode jm_getChildNodes_0)))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (when (= _numberOfLines 0)
            (begin
            (raise (JR.newException "Exception" "Lines node does not contain a line")))))))
(define (LinesGraphicItem.jnew_1 _linesNode)
  (define this (new LinesGraphicItem% [jclass "LinesGraphicItem"]))
  (LinesGraphicItem.jinit_1 this _linesNode)
  this)

(define (LinesGraphicItem.jm_getStaticName_0)
    (let ()
      (let/ec jreturn
        (jreturn (LinesGraphicItem.jstatic_NAME)))))



