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
(lazy-require ["../../../../../org/allbinary/game/input/resource/TouchButtonDowngradeResource.rkt" (TouchButtonDowngradeResource.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/input/resource/TouchButtonUpgradeResource.rkt" (TouchButtonUpgradeResource.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListUtil.rkt" (BasicArrayListUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/CellPositionFactory.rkt" (CellPositionFactory.jm_getInstance_0)])
(lazy-require ["./TouchButtonLocationHelper.rkt" (TouchButtonLocationHelper.jnew_0)])
(lazy-require ["./BasicTouchButtonCellPositionFactory.rkt" (BasicTouchButtonCellPositionFactory.jnew_0)])
(lazy-require ["./CommonButtons.rkt" (CommonButtons.jm_getInstance_0)])
(lazy-require ["./TouchButton.rkt" (TouchButton.jm_createButton_6)])
(lazy-require ["./BasicTouchInputFactory.rkt" (BasicTouchInputFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./BaseTouchInput.rkt"))

(define UpgradeDowngradeTouchButtonsBuilder%
  (class BaseTouchInput%
    (super-new)
    (field [f_logUtil JR.null])
    (define/override (jm_getList_0)
    (let ([_list JR.null][_touchButtonLocationHelper JR.null][_cellPositionFactory JR.null][_basicTouchButtonCellPositionFactory JR.null][_commonButtons JR.null][_UP JR.null][_DOWN JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) #t) (lambda (_e)
            (send (get-field f_logUtil this) jm_put_4 (get-field f_EXCEPTION (get-field f_commonStrings this)) this (get-field f_CONSTRUCTOR (get-field f_commonStrings this)) _e)
            (jreturn (send (BasicArrayListUtil.jm_getInstance_0) jm_getImmutableInstance_0)))])
            (send (get-field f_logUtil this) jm_putF_3 (get-field f_START (get-field f_commonStrings this)) this (get-field f_CONSTRUCTOR (get-field f_commonStrings this)))
            (set! _list (BasicArrayListD.jnew_0))
            (set! _touchButtonLocationHelper (TouchButtonLocationHelper.jnew_0))
            (set! _cellPositionFactory (CellPositionFactory.jm_getInstance_0))
            (set! _basicTouchButtonCellPositionFactory (BasicTouchButtonCellPositionFactory.jnew_0))
            (when (and (not (eq? (get-field f_SECOND_FROM_TOP_LEFT _basicTouchButtonCellPositionFactory) (get-field f_NONE _cellPositionFactory))) (not (eq? (get-field f_SECOND_FROM_TOP_RIGHT _basicTouchButtonCellPositionFactory) (get-field f_NONE _cellPositionFactory))))
                (begin
                (set! _commonButtons (CommonButtons.jm_getInstance_0))
                (set! _UP (TouchButton.jm_createButton_6 (get-field f_SPECIAL_BUTTON_TWO (BasicTouchInputFactory.jm_getInstance_0)) (TouchButtonUpgradeResource.jm_getInstance_0) (get-field f_NORMAL_BUTTON _commonButtons) (get-field f_SECOND_FROM_TOP_LEFT _basicTouchButtonCellPositionFactory) (send _touchButtonLocationHelper jm_getColumnsRemainderHalf_0) (send _touchButtonLocationHelper jm_getRowsRemainderHalf_0)))
                (set! _DOWN (TouchButton.jm_createButton_6 (get-field f_SPECIAL_BUTTON_ONE (BasicTouchInputFactory.jm_getInstance_0)) (TouchButtonDowngradeResource.jm_getInstance_0) (get-field f_NORMAL_BUTTON _commonButtons) (get-field f_SECOND_FROM_TOP_RIGHT _basicTouchButtonCellPositionFactory) (send _touchButtonLocationHelper jm_getColumnsRemainderHalf_0) (send _touchButtonLocationHelper jm_getRowsRemainderHalf_0)))
                (send _list jm_add_1 _UP)
                (send _list jm_add_1 _DOWN)))
            (jreturn _list)))))))
(define (UpgradeDowngradeTouchButtonsBuilder.jclassValue) UpgradeDowngradeTouchButtonsBuilder%)

(JR.registerClass! UpgradeDowngradeTouchButtonsBuilder% BaseTouchInput% #f)

(define (UpgradeDowngradeTouchButtonsBuilder.jinit_0 this)
  (BaseTouchInput.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
  (void))
(define (UpgradeDowngradeTouchButtonsBuilder.jnew_0)
  (JR.clinitChain BaseTouchInput%)
  (define this (new UpgradeDowngradeTouchButtonsBuilder% [jclass "UpgradeDowngradeTouchButtonsBuilder"]))
  (UpgradeDowngradeTouchButtonsBuilder.jinit_0 this)
  this)



