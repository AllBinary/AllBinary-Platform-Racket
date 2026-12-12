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
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/graphics/CellPositionFactory.rkt" (CellPositionFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./TouchButtonLocationHelper.rkt" (TouchButtonLocationHelper.jnew_0)])
(provide (all-defined-out))

(define BasicTouchButtonCellPositionFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.button.BasicTouchButtonCellPositionFactory")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_TOP_RIGHT JR.null])
    (field [f_TOP_LEFT JR.null])
    (field [f_SECOND_FROM_TOP_LEFT JR.null])
    (field [f_SECOND_FROM_TOP_RIGHT JR.null])
    (field [f_TOP_SECOND_FROM_LEFT JR.null])
    (field [f_TOP_SECOND_FROM_RIGHT JR.null])
    (field [f_BOTTOM_RIGHT JR.null])
    (field [f_BOTTOM_SECOND_FROM_RIGHT JR.null])
    (field [f_SECOND_FROM_BOTTOM_RIGHT JR.null])
    (field [f_THIRD_FROM_BOTTOM_RIGHT JR.null])
    (field [f_FOURTH_FROM_BOTTOM_RIGHT JR.null])
    (field [f_SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT JR.null])
    (field [f_SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT JR.null])
    (field [f_SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT JR.null])
    (field [f_BOTTOM_THIRD_FROM_RIGHT JR.null])
    (field [f_BOTTOM_FOURTH_FROM_RIGHT JR.null])
    (field [f_BOTTOM_SECOND_FROM_LEFT JR.null])
    (field [f_SECOND_FROM_BOTTOM_LEFT JR.null])
    (field [f_THIRD_FROM_BOTTOM_LEFT JR.null])
    (field [f_BOTTOM_LEFT JR.null])
    (field [f_SECOND_FROM_BOTTOM_SECOND_FROM_LEFT JR.null])))
(define (BasicTouchButtonCellPositionFactory.jclassValue) BasicTouchButtonCellPositionFactory%)
(JR.registerType "BasicTouchButtonCellPositionFactory" BasicTouchButtonCellPositionFactory%)

(define (BasicTouchButtonCellPositionFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (let ([_touchButtonLocationHelper JR.null][_cellPositionFactory JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (set! _touchButtonLocationHelper (TouchButtonLocationHelper.jnew_0))
        (set! _cellPositionFactory (CellPositionFactory.jm_getInstance_0))
        (JR.send _cellPositionFactory jm_init_2 (JR.send _touchButtonLocationHelper jm_getTotalColumns_0) (JR.send _touchButtonLocationHelper jm_getTotalRows_0))
        (JR.set-field! f_TOP_LEFT this (JR.send _cellPositionFactory jm_getInstanceColRow_2 0 0))
        (JR.set-field! f_TOP_RIGHT this (JR.send _cellPositionFactory jm_getInstanceColRow_2 (JR.i32 (- (JR.send _touchButtonLocationHelper jm_getTotalColumns_0) 1)) 0))
        (JR.set-field! f_BOTTOM_LEFT this (JR.send _cellPositionFactory jm_getInstanceColRow_2 0 (JR.i32 (- (JR.send _touchButtonLocationHelper jm_getTotalRows_0) 1))))
        (JR.set-field! f_BOTTOM_RIGHT this (JR.send _cellPositionFactory jm_getInstanceColRow_2 (JR.i32 (- (JR.send _touchButtonLocationHelper jm_getTotalColumns_0) 1)) (JR.i32 (- (JR.send _touchButtonLocationHelper jm_getTotalRows_0) 1))))
        (JR.set-field! f_BOTTOM_SECOND_FROM_RIGHT this (JR.send _cellPositionFactory jm_getInstanceColRow_2 (JR.i32 (- (JR.send _touchButtonLocationHelper jm_getTotalColumns_0) 2)) (JR.i32 (- (JR.send _touchButtonLocationHelper jm_getTotalRows_0) 1))))
        (JR.set-field! f_SECOND_FROM_BOTTOM_RIGHT this (JR.send _cellPositionFactory jm_getInstanceColRow_2 (JR.i32 (- (JR.send _touchButtonLocationHelper jm_getTotalColumns_0) 1)) (JR.i32 (- (JR.send _touchButtonLocationHelper jm_getTotalRows_0) 2))))
        (JR.set-field! f_SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT this (JR.send _cellPositionFactory jm_getInstanceColRow_2 (JR.i32 (- (JR.send _touchButtonLocationHelper jm_getTotalColumns_0) 2)) (JR.i32 (- (JR.send _touchButtonLocationHelper jm_getTotalRows_0) 2))))
        (JR.set-field! f_BOTTOM_SECOND_FROM_LEFT this (JR.send _cellPositionFactory jm_getInstanceColRow_2 1 (JR.i32 (- (JR.send _touchButtonLocationHelper jm_getTotalRows_0) 1))))
        (JR.set-field! f_SECOND_FROM_BOTTOM_LEFT this (JR.send _cellPositionFactory jm_getInstanceColRow_2 0 (JR.i32 (- (JR.send _touchButtonLocationHelper jm_getTotalRows_0) 2))))
        (JR.set-field! f_SECOND_FROM_BOTTOM_SECOND_FROM_LEFT this (JR.send _cellPositionFactory jm_getInstanceColRow_2 1 (JR.i32 (- (JR.send _touchButtonLocationHelper jm_getTotalRows_0) 2))))
        (if (> (JR.send _touchButtonLocationHelper jm_getTotalRows_0) 2)
            (begin
            (JR.set-field! f_SECOND_FROM_TOP_LEFT this (JR.send _cellPositionFactory jm_getInstanceColRow_2 0 1))
            (JR.set-field! f_SECOND_FROM_TOP_RIGHT this (JR.send _cellPositionFactory jm_getInstanceColRow_2 (JR.i32 (- (JR.send _touchButtonLocationHelper jm_getTotalColumns_0) 1)) 1)))
            (begin
            (JR.set-field! f_SECOND_FROM_TOP_LEFT this (JR.get-field f_NONE _cellPositionFactory))
            (JR.set-field! f_SECOND_FROM_TOP_RIGHT this (JR.get-field f_NONE _cellPositionFactory))))
        (if (>= (JR.send _touchButtonLocationHelper jm_getTotalRows_0) 4)
            (begin
            (JR.set-field! f_THIRD_FROM_BOTTOM_RIGHT this (JR.send _cellPositionFactory jm_getInstanceColRow_2 (JR.i32 (- (JR.send _touchButtonLocationHelper jm_getTotalColumns_0) 1)) (JR.i32 (- (JR.send _touchButtonLocationHelper jm_getTotalRows_0) 3))))
            (JR.set-field! f_FOURTH_FROM_BOTTOM_RIGHT this (JR.send _cellPositionFactory jm_getInstanceColRow_2 (JR.i32 (- (JR.send _touchButtonLocationHelper jm_getTotalColumns_0) 1)) (JR.i32 (- (JR.send _touchButtonLocationHelper jm_getTotalRows_0) 4))))
            (JR.set-field! f_THIRD_FROM_BOTTOM_LEFT this (JR.send _cellPositionFactory jm_getInstanceColRow_2 0 (JR.i32 (- (JR.send _touchButtonLocationHelper jm_getTotalRows_0) 3)))))
            (begin
            (JR.set-field! f_THIRD_FROM_BOTTOM_RIGHT this (JR.get-field f_NONE _cellPositionFactory))
            (JR.set-field! f_FOURTH_FROM_BOTTOM_RIGHT this (JR.get-field f_NONE _cellPositionFactory))
            (JR.set-field! f_THIRD_FROM_BOTTOM_LEFT this (JR.get-field f_NONE _cellPositionFactory))))
        (if (>= (JR.send _touchButtonLocationHelper jm_getTotalColumns_0) 4)
            (begin
            (JR.set-field! f_SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT this (JR.send _cellPositionFactory jm_getInstanceColRow_2 (JR.i32 (- (JR.send _touchButtonLocationHelper jm_getTotalColumns_0) 3)) (JR.i32 (- (JR.send _touchButtonLocationHelper jm_getTotalRows_0) 2))))
            (JR.set-field! f_SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT this (JR.send _cellPositionFactory jm_getInstanceColRow_2 (JR.i32 (- (JR.send _touchButtonLocationHelper jm_getTotalColumns_0) 4)) (JR.i32 (- (JR.send _touchButtonLocationHelper jm_getTotalRows_0) 2))))
            (JR.set-field! f_BOTTOM_THIRD_FROM_RIGHT this (JR.send _cellPositionFactory jm_getInstanceColRow_2 (JR.i32 (- (JR.send _touchButtonLocationHelper jm_getTotalColumns_0) 3)) (JR.i32 (- (JR.send _touchButtonLocationHelper jm_getTotalRows_0) 1))))
            (JR.set-field! f_BOTTOM_FOURTH_FROM_RIGHT this (JR.send _cellPositionFactory jm_getInstanceColRow_2 (JR.i32 (- (JR.send _touchButtonLocationHelper jm_getTotalColumns_0) 4)) (JR.i32 (- (JR.send _touchButtonLocationHelper jm_getTotalRows_0) 1))))
            (JR.set-field! f_TOP_SECOND_FROM_LEFT this (JR.send _cellPositionFactory jm_getInstanceColRow_2 1 0))
            (JR.set-field! f_TOP_SECOND_FROM_RIGHT this (JR.send _cellPositionFactory jm_getInstanceColRow_2 (JR.i32 (- (JR.send _touchButtonLocationHelper jm_getTotalColumns_0) 2)) 0)))
            (begin
            (JR.set-field! f_SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT this (JR.get-field f_NONE _cellPositionFactory))
            (JR.set-field! f_SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT this (JR.get-field f_NONE _cellPositionFactory))
            (JR.set-field! f_BOTTOM_THIRD_FROM_RIGHT this (JR.get-field f_NONE _cellPositionFactory))
            (JR.set-field! f_BOTTOM_FOURTH_FROM_RIGHT this (JR.get-field f_NONE _cellPositionFactory))
            (JR.set-field! f_TOP_SECOND_FROM_LEFT this (JR.get-field f_NONE _cellPositionFactory))
            (JR.set-field! f_TOP_SECOND_FROM_RIGHT this (JR.get-field f_NONE _cellPositionFactory)))))))
(define (BasicTouchButtonCellPositionFactory.jnew_0)
  (define this (new BasicTouchButtonCellPositionFactory% [jclass "BasicTouchButtonCellPositionFactory"]))
  (BasicTouchButtonCellPositionFactory.jinit_0 this)
  this)



