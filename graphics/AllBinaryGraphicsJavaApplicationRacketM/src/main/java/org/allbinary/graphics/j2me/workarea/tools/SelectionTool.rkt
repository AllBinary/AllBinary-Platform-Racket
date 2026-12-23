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
  "../../../../../../java/awt/Graphics.rkt"
  "../../../../../../java/util/HashMap.rkt"
  "../../../../../../java/awt/event/KeyEvent.rkt"
  "../../../../../../java/awt/event/MouseEvent.rkt"
  "../../../../../../java/lang/Double.rkt"
  "./GraphicItemInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/math/RectangleCollisionPointUtil.rkt" (RectangleCollisionPointUtil.jm_allPointsInsideCell_7)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./LinesGraphicItem.rkt" (LinesGraphicItem.jm_getStaticName_0)])
(lazy-require ["./MouseStrings.rkt" (MouseStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./GraphicItemInterface.rkt"))

(define SelectionTool%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.j2me.workarea.tools.SelectionTool")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_canvasJPanel JR.null])
    (field [f_active #f])
    (field [f_controlIdDown #f])
    (field [f_rectColor JR.null])
    (field [f_startPoint JR.null])
    (field [f_endPoint JR.null])
    (define/public (jm_setColor_1 _color)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getTreeNode_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_getPointsInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_setPointsInterface_1 _points)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_isValid_0)
    (let ()
      (let/ec jreturn
        (jreturn #t))))
    (define/public (jm_isActive_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_active this)))))
    (define/public (jm_deactivate_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_activate_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_setFulcrumPoint_1 _point)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_translate_2 _x _y)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_setRotate_1 _theta)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_addRotate_1 _theta)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_setAngle_1 _angle)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_addAngle_1 _angle)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getAngle_0)
    (let ()
      (let/ec jreturn
        (jreturn 0.0))))
    (define/public (jm_makeSelection_0)
    (let ([_xRect JR.null][_xRect2 JR.null][_yRect JR.null][_yRect2 JR.null][_hashMap JR.null][_graphicItemArray JR.null][_size JR.null][_item JR.null][_index JR.null])
      (let/ec jreturn
        (set! _xRect (JR.send this jm_getXRect_0))
        (set! _xRect2 (JR.i32 (+ (JR.i32 (abs (JR.i32 (- (JR.send (JR.get-field f_endPoint this) jm_getX_0) (JR.send (JR.get-field f_startPoint this) jm_getX_0))))) _xRect)))
        (set! _yRect (JR.send this jm_getYRect_0))
        (set! _yRect2 (JR.i32 (+ (JR.i32 (abs (JR.i32 (- (JR.send (JR.get-field f_endPoint this) jm_getY_0) (JR.send (JR.get-field f_startPoint this) jm_getY_0))))) _yRect)))
        (set! _hashMap (JR.send (JR.get-field f_canvasJPanel this) jm_getGraphicItemHashMap_0))
        (set! _graphicItemArray (JR.send (JR.send _hashMap jm_keySet_0) jm_toArray_0))
        (set! _size (JR.length _graphicItemArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _item (JR.send _hashMap jm_get_1 (vector-ref _graphicItemArray _index)))
            (when (eq? (JR.send _item jm_getName_0) (LinesGraphicItem.jm_getStaticName_0))
                (begin
                (if (RectangleCollisionPointUtil.jm_allPointsInsideCell_7 _xRect _yRect _xRect2 _yRect2 (JR.send (JR.send _item jm_getPointsInterface_0) jm_getPoints_0) (JR.send (JR.get-field f_canvasJPanel this) jm_getXPixelsPerWorkAreaPixel_0) (JR.send (JR.get-field f_canvasJPanel this) jm_getYPixelsPerWorkAreaPixel_0))
                    (begin
                    (JR.send _item jm_setColor_1 (Color.jstatic_YELLOW))
                    (JR.send _item jm_activate_0))
                    (when (not (JR.get-field f_controlIdDown this))
                    (begin
                    (JR.send _item jm_setColor_1 (Color.jstatic_WHITE))
                    (JR.send _item jm_deactivate_0)))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_getXRect_0)
    (let ([_xDiff JR.null][_xRect JR.null])
      (let/ec jreturn
        (set! _xDiff (JR.i32 (- (JR.send (JR.get-field f_endPoint this) jm_getX_0) (JR.send (JR.get-field f_startPoint this) jm_getX_0))))
        (set! _xRect (JR.send (JR.get-field f_startPoint this) jm_getX_0))
        (when (< _xDiff 0)
            (begin
            (set! _xRect (JR.send (JR.get-field f_endPoint this) jm_getX_0))))
        (jreturn _xRect))))
    (define/public (jm_getYRect_0)
    (let ([_yDiff JR.null][_yRect JR.null])
      (let/ec jreturn
        (set! _yDiff (JR.i32 (- (JR.send (JR.get-field f_endPoint this) jm_getY_0) (JR.send (JR.get-field f_startPoint this) jm_getY_0))))
        (set! _yRect (JR.send (JR.get-field f_startPoint this) jm_getY_0))
        (when (< _yDiff 0)
            (begin
            (set! _yRect (JR.send (JR.get-field f_endPoint this) jm_getY_0))))
        (jreturn _yRect))))
    (define/public (jm_paint_5 _g _canvasAngle _dimension _x _y)
    (let ([_xRect JR.null][_width JR.null][_yRect JR.null][_height JR.null])
      (let/ec jreturn
        (JR.send _g jm_setColor_1 (JR.get-field f_rectColor this))
        (set! _xRect (JR.send this jm_getXRect_0))
        (set! _width (JR.i32 (abs (JR.i32 (- (JR.send (JR.get-field f_endPoint this) jm_getX_0) (JR.send (JR.get-field f_startPoint this) jm_getX_0))))))
        (set! _yRect (JR.send this jm_getYRect_0))
        (set! _height (JR.i32 (abs (JR.i32 (- (JR.send (JR.get-field f_endPoint this) jm_getY_0) (JR.send (JR.get-field f_startPoint this) jm_getY_0))))))
        (JR.send _g jm_drawRect_4 _xRect _yRect _width _height))))
    (define/public (jm_toDom_1 _canvasDom)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_removePoint_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_addPoint_1 _point)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (SelectionTool.jstatic_NAME)))))
    (define/public (jm_mouseClicked_3 _mouseEvent _xPixelsPerCell _yPixelsPerCell)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_mouseMoved_3 _mouseEvent _xPixelsPerCell _yPixelsPerCell)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_mouseEntered_1 _mouseEvent)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_mouseExited_1 _mouseEvent)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_mousePressed_3 _mouseEvent _xPixelsPerCell _yPixelsPerCell)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_MOUSE_PRESSED (MouseStrings.jm_getInstance_0)))
        (JR.set-field! f_startPoint this (JR.send (PointFactory.jm_getInstance_0) jm_createXY_2 (JR.send _mouseEvent jm_getX_0) (JR.send _mouseEvent jm_getY_0)))
        (JR.set-field! f_endPoint this (JR.get-field f_startPoint this)))))
    (define/public (jm_mouseReleased_3 _mouseEvent _xPixelsPerCell _yPixelsPerCell)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_MOUSE_RELEASED (MouseStrings.jm_getInstance_0)))
        (JR.set-field! f_endPoint this (JR.send (PointFactory.jm_getInstance_0) jm_createXY_2 (JR.send _mouseEvent jm_getX_0) (JR.send _mouseEvent jm_getY_0)))
        (JR.set-field! f_active this #f)
        (JR.send this jm_makeSelection_0))))
    (define/public (jm_mouseDragged_3 _mouseEvent _xPixelsPerCell _yPixelsPerCell)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_endPoint this (JR.send (PointFactory.jm_getInstance_0) jm_createXY_2 (JR.send _mouseEvent jm_getX_0) (JR.send _mouseEvent jm_getY_0))))))
    (define/public (jm_keyPressed_1 _keyEvent)
    (let ()
      (let/ec jreturn
        (when (eq? (JR.send _keyEvent jm_getKeyCode_0) (JR.get-field f_VK_CONTROL _keyEvent))
            (begin
            (JR.set-field! f_controlIdDown this #t))))))
    (define/public (jm_keyReleased_1 _keyEvent)
    (let ()
      (let/ec jreturn
        (when (eq? (JR.send _keyEvent jm_getKeyCode_0) (JR.get-field f_VK_CONTROL _keyEvent))
            (begin
            (JR.set-field! f_controlIdDown this #f))))))
    (define/public (jm_keyTyped_1 _keyEvent)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_duplicate_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))))
(define (SelectionTool.jclassValue) SelectionTool%)
(JR.registerType "SelectionTool" SelectionTool%)

(define SelectionTool.jcell_NAME 'jnone)
(define (SelectionTool.jstatic_NAME)
  (when (eq? SelectionTool.jcell_NAME 'jnone) (set! SelectionTool.jcell_NAME "Selection Tool"))
  SelectionTool.jcell_NAME)
(define (SelectionTool.jsetstatic_NAME value) (set! SelectionTool.jcell_NAME value))

(define (SelectionTool.jinit_1 this _canvasJPanel)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (set-field! f_active this #t)
    
    (set-field! f_rectColor this (Color.jnew_1 (JR.valueCall (JR.get-field f_RED (BasicColorFactory.jm_getInstance_0)) 'jm_intValue_0)))
    (set-field! f_startPoint this (JR.get-field f_ZERO_ZERO (PointFactory.jm_getInstance_0)))
    (set-field! f_endPoint this (JR.get-field f_startPoint this))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_canvasJPanel this _canvasJPanel))))
(define (SelectionTool.jnew_1 _canvasJPanel)
  (define this (new SelectionTool% [jclass "SelectionTool"]))
  (SelectionTool.jinit_1 this _canvasJPanel)
  this)

(define (SelectionTool.jm_getStaticName_0)
    (let ()
      (let/ec jreturn
        (jreturn (SelectionTool.jstatic_NAME)))))



