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
  "./TouchButtonsListBuilder.rkt")
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListUtil.rkt" (BasicArrayListUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["./BasicTouchButtonsBuilder.rkt" (BasicTouchButtonsBuilder.jnew_0)])
(lazy-require ["./BuildingScrollTouchButtonsBuilder.rkt" (BuildingScrollTouchButtonsBuilder.jnew_0)])
(lazy-require ["./UpgradeDowngradeTouchButtonsBuilder.rkt" (UpgradeDowngradeTouchButtonsBuilder.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./TouchButtonsListBuilder.rkt"))

(define EndLevelTouchButtonsBuilder%
  (class TouchButtonsListBuilder%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.button.EndLevelTouchButtonsBuilder")
    (field [f_logUtil JR.null])
    (define/override (jm_getList_0)
    (let ([_list JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)
            (jreturn (JR.send (BasicArrayListUtil.jm_getInstance_0) jm_getImmutableInstance_0))))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
            (set! _list (BasicArrayListD.jnew_0))
            (JR.send _list jm_addAllList_1 (JR.send (BasicTouchButtonsBuilder.jnew_0) jm_getList_0))
            (JR.send _list jm_addAllList_1 (JR.send (BuildingScrollTouchButtonsBuilder.jnew_0) jm_getList_0))
            (JR.send _list jm_addAllList_1 (JR.send (UpgradeDowngradeTouchButtonsBuilder.jnew_0) jm_getList_0))
            (JR.send this jm_addList_1 _list)
            (jreturn _list)))))))
(define (EndLevelTouchButtonsBuilder.jclassValue) EndLevelTouchButtonsBuilder%)
(JR.registerType "EndLevelTouchButtonsBuilder" EndLevelTouchButtonsBuilder%)

(JR.registerClass! EndLevelTouchButtonsBuilder% TouchButtonsListBuilder% #f)

(define (EndLevelTouchButtonsBuilder.jinit_0 this)
  (TouchButtonsListBuilder.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
  (void))
(define (EndLevelTouchButtonsBuilder.jnew_0)
  (JR.clinitChain TouchButtonsListBuilder%)
  (define this (new EndLevelTouchButtonsBuilder% [jclass "EndLevelTouchButtonsBuilder"]))
  (EndLevelTouchButtonsBuilder.jinit_0 this)
  this)



