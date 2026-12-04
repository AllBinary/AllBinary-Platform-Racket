#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2007 AllBinary 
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
  "./BaseTouchInput.rkt")
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListUtil.rkt" (BasicArrayListUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["./TouchButtonLocationHelper.rkt" (TouchButtonLocationHelper.jnew_0)])
(lazy-require ["./CommonButtons.rkt" (CommonButtons.jm_getInstance_0)])
(lazy-require ["./BasicTouchButtonCellPositionFactory.rkt" (BasicTouchButtonCellPositionFactory.jnew_0)])
(lazy-require ["./TouchButton.rkt" (TouchButton.jm_createButton_6)])
(lazy-require ["./BasicTouchInputFactory.rkt" (BasicTouchInputFactory.jm_getInstance_0)])
(lazy-require ["./TouchButtonStrafeLeftResource.rkt" (TouchButtonStrafeLeftResource.jm_getInstance_0)])
(lazy-require ["./TouchButtonStrafeRightResource.rkt" (TouchButtonStrafeRightResource.jm_getInstance_0)])
(lazy-require ["./TouchButtonStartResource.rkt" (TouchButtonStartResource.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./BaseTouchInput.rkt"))

(define PreGameScrollSelectionTouchButtonsBuilder%
  (class BaseTouchInput%
    (super-new)
    (field [f_logUtil JR.null])
    (define/override (jm_getList_0)
    (let ([_list JR.null][_touchButtonLocationHelper JR.null][_commonButtons JR.null][_basicTouchButtonCellPositionFactory JR.null][_LEFT JR.null][_RIGHT JR.null][_START JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) #t) (lambda (_e)
            (send (get-field f_logUtil this) jm_put_4 (get-field f_EXCEPTION (get-field f_commonStrings this)) this (get-field f_GET_LIST (get-field f_commonStrings this)) _e)
            (jreturn (send (BasicArrayListUtil.jm_getInstance_0) jm_getImmutableInstance_0)))])
            (send (get-field f_logUtil this) jm_putF_3 (get-field f_START (get-field f_commonStrings this)) this (get-field f_GET_LIST (get-field f_commonStrings this)))
            (set! _list (BasicArrayListD.jnew_0))
            (set! _touchButtonLocationHelper (TouchButtonLocationHelper.jnew_0))
            (set! _commonButtons (CommonButtons.jm_getInstance_0))
            (set! _basicTouchButtonCellPositionFactory (BasicTouchButtonCellPositionFactory.jnew_0))
            (set! _LEFT (TouchButton.jm_createButton_6 (get-field f_LEFT (BasicTouchInputFactory.jm_getInstance_0)) (TouchButtonStrafeLeftResource.jm_getInstance_0) (get-field f_NORMAL_BUTTON _commonButtons) (get-field f_TOP_LEFT _basicTouchButtonCellPositionFactory) (send _touchButtonLocationHelper jm_getColumnsRemainderHalf_0) (send _touchButtonLocationHelper jm_getRowsRemainderHalf_0)))
            (set! _RIGHT (TouchButton.jm_createButton_6 (get-field f_RIGHT (BasicTouchInputFactory.jm_getInstance_0)) (TouchButtonStrafeRightResource.jm_getInstance_0) (get-field f_NORMAL_BUTTON _commonButtons) (get-field f_TOP_RIGHT _basicTouchButtonCellPositionFactory) (send _touchButtonLocationHelper jm_getColumnsRemainderHalf_0) (send _touchButtonLocationHelper jm_getRowsRemainderHalf_0)))
            (set! _START (TouchButton.jm_createButton_6 (get-field f_SPECIAL_BUTTON_FIVE (BasicTouchInputFactory.jm_getInstance_0)) (TouchButtonStartResource.jm_getInstance_0) (get-field f_NORMAL_BUTTON _commonButtons) (get-field f_BOTTOM_RIGHT _basicTouchButtonCellPositionFactory) (send _touchButtonLocationHelper jm_getColumnsRemainderHalf_0) (send _touchButtonLocationHelper jm_getRowsRemainderHalf_0)))
            (send _list jm_add_1 _LEFT)
            (send _list jm_add_1 _RIGHT)
            (send _list jm_add_1 _START)
            (jreturn _list)))))))
(define (PreGameScrollSelectionTouchButtonsBuilder.jclassValue) PreGameScrollSelectionTouchButtonsBuilder%)

(JR.registerClass! PreGameScrollSelectionTouchButtonsBuilder% BaseTouchInput% #f)

(define (PreGameScrollSelectionTouchButtonsBuilder.jinit_0 this)
  (BaseTouchInput.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
  (void))
(define (PreGameScrollSelectionTouchButtonsBuilder.jnew_0)
  (JR.clinitChain BaseTouchInput%)
  (define this (new PreGameScrollSelectionTouchButtonsBuilder% [jclass "PreGameScrollSelectionTouchButtonsBuilder"]))
  (PreGameScrollSelectionTouchButtonsBuilder.jinit_0 this)
  this)



