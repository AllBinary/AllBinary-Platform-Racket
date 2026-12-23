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
    (define/override (jm_getClass_0) "org.allbinary.input.motion.button.PreGameScrollSelectionTouchButtonsBuilder")
    (field [f_logUtil JR.null])
    (define/override (jm_getList_0)
    (let ([_list JR.null][_touchButtonLocationHelper JR.null][_commonButtons JR.null][_basicTouchButtonCellPositionFactory JR.null][_LEFT JR.null][_RIGHT JR.null][_START JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_GET_LIST (JR.get-field f_commonStrings this)) _e)
            (jreturn (JR.send (BasicArrayListUtil.jm_getInstance_0) jm_getImmutableInstance_0))))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_GET_LIST (JR.get-field f_commonStrings this)))
            (set! _list (BasicArrayListD.jnew_0))
            (set! _touchButtonLocationHelper (TouchButtonLocationHelper.jnew_0))
            (set! _commonButtons (CommonButtons.jm_getInstance_0))
            (set! _basicTouchButtonCellPositionFactory (BasicTouchButtonCellPositionFactory.jnew_0))
            (set! _LEFT (TouchButton.jm_createButton_6 (JR.get-field f_LEFT (BasicTouchInputFactory.jm_getInstance_0)) (TouchButtonStrafeLeftResource.jm_getInstance_0) (JR.get-field f_NORMAL_BUTTON _commonButtons) (JR.get-field f_TOP_LEFT _basicTouchButtonCellPositionFactory) (JR.send _touchButtonLocationHelper jm_getColumnsRemainderHalf_0) (JR.send _touchButtonLocationHelper jm_getRowsRemainderHalf_0)))
            (set! _RIGHT (TouchButton.jm_createButton_6 (JR.get-field f_RIGHT (BasicTouchInputFactory.jm_getInstance_0)) (TouchButtonStrafeRightResource.jm_getInstance_0) (JR.get-field f_NORMAL_BUTTON _commonButtons) (JR.get-field f_TOP_RIGHT _basicTouchButtonCellPositionFactory) (JR.send _touchButtonLocationHelper jm_getColumnsRemainderHalf_0) (JR.send _touchButtonLocationHelper jm_getRowsRemainderHalf_0)))
            (set! _START (TouchButton.jm_createButton_6 (JR.get-field f_SPECIAL_BUTTON_FIVE (BasicTouchInputFactory.jm_getInstance_0)) (TouchButtonStartResource.jm_getInstance_0) (JR.get-field f_NORMAL_BUTTON _commonButtons) (JR.get-field f_BOTTOM_RIGHT _basicTouchButtonCellPositionFactory) (JR.send _touchButtonLocationHelper jm_getColumnsRemainderHalf_0) (JR.send _touchButtonLocationHelper jm_getRowsRemainderHalf_0)))
            (JR.send _list jm_add_1 _LEFT)
            (JR.send _list jm_add_1 _RIGHT)
            (JR.send _list jm_add_1 _START)
            (jreturn _list)))))))
(define (PreGameScrollSelectionTouchButtonsBuilder.jclassValue) PreGameScrollSelectionTouchButtonsBuilder%)
(JR.registerType "PreGameScrollSelectionTouchButtonsBuilder" PreGameScrollSelectionTouchButtonsBuilder%)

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



