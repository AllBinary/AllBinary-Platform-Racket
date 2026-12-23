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
;; package org.allbinary.input.motion.button

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/graphics/paint/Paintable.rkt")
(lazy-require ["../../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/Rectangle.rkt" (Rectangle.jnew_3)])
(lazy-require ["../../../../../org/allbinary/graphics/RectangleFactory.rkt" (RectangleFactory.jstatic_SINGLETON)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/graphics/paint/Paintable.rkt"))

(define TouchButton%
  (class Paintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.button.TouchButton")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_touchButtonInput JR.null])
    (field [f_animationInterface JR.null])
    (field [f_rawRectangle JR.null])
    (field [f_xBorder 0])
    (field [f_yBorder 0])
    (field [f_rectangle JR.null])
    (field [f_cellPosition JR.null])
    (field [f_animationX 0])
    (field [f_animationY 0])
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_animationInterface this) jm_paintXY_3 _graphics (JR.get-field f_animationX this) (JR.get-field f_animationY this)))))
    (define/public (jm_updateRectangle_0)
    (let ([_x JR.null][_y JR.null][_pointFactory JR.null][_point JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "updateRectangle" _e)))])
            (set! _x (JR.i32 (* (JR.send (JR.get-field f_rawRectangle this) jm_getWidth_0) (JR.send (JR.get-field f_cellPosition this) jm_getColumn_0))))
            (set! _y (JR.i32 (* (JR.send (JR.get-field f_rawRectangle this) jm_getHeight_0) (JR.send (JR.get-field f_cellPosition this) jm_getRow_0))))
            (set! _pointFactory (PointFactory.jm_getInstance_0))
            (JR.set-field! f_rectangle this (Rectangle.jnew_3 (JR.send _pointFactory jm_createXY_2 (JR.i32 (+ _x (JR.get-field f_xBorder this))) (JR.i32 (+ _y (JR.get-field f_yBorder this)))) (JR.send (JR.get-field f_rawRectangle this) jm_getWidth_0) (JR.send (JR.get-field f_rawRectangle this) jm_getHeight_0)))
            (set! _point (JR.send (JR.get-field f_rectangle this) jm_getPoint_0))
            (JR.set-field! f_animationX this (JR.send _point jm_getX_0))
            (JR.set-field! f_animationY this (JR.send _point jm_getY_0))))))
    (define/public (jm_getCellPositionP_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_cellPosition this)))))
    (define/public (jm_getRectangleP_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_rectangle this)))))
    (define/public (jm_getTouchButtonInput_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_touchButtonInput this)))))
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null][_stringUtil JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (JR.send _stringBuffer jm_append_1 "TouchButton: ")
        (JR.send _stringBuffer jm_append_1 (JR.send _stringUtil jm_toString_1 (JR.get-field f_rectangle this)))
        (JR.send _stringBuffer jm_append_1 " CellPosition: ")
        (JR.send _stringBuffer jm_append_1 (JR.send _stringUtil jm_toString_1 (JR.get-field f_cellPosition this)))
        (JR.send _stringBuffer jm_append_1 " xBorder: ")
        (JR.send _stringBuffer jm_appendint_1 (JR.get-field f_xBorder this))
        (JR.send _stringBuffer jm_append_1 " yBorder: ")
        (JR.send _stringBuffer jm_appendint_1 (JR.get-field f_yBorder this))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (TouchButton.jclassValue) TouchButton%)
(JR.registerType "TouchButton" TouchButton%)

(JR.registerClass! TouchButton% Paintable% #f)

(define (TouchButton.jinit_6 this _touchButtonInput _animationInterface _rawRectangle _cellPosition _xBorder _yBorder)
  (Paintable.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    (set-field! f_rectangle this (RectangleFactory.jstatic_SINGLETON))
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_touchButtonInput this _touchButtonInput)
        (JR.set-field! f_animationInterface this _animationInterface)
        (JR.set-field! f_rawRectangle this _rawRectangle)
        (JR.set-field! f_cellPosition this _cellPosition)
        (JR.set-field! f_xBorder this _xBorder)
        (JR.set-field! f_yBorder this _yBorder)
        (JR.send this jm_updateRectangle_0)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Created: ") jm_append_1 (JR.send this jm_toString_0)) jm_toString_0) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))
(define (TouchButton.jnew_6 _touchButtonInput _animationInterface _rawRectangle _cellPosition _xBorder _yBorder)
  (JR.clinitChain Paintable%)
  (define this (new TouchButton% [jclass "TouchButton"]))
  (TouchButton.jinit_6 this _touchButtonInput _animationInterface _rawRectangle _cellPosition _xBorder _yBorder)
  this)



