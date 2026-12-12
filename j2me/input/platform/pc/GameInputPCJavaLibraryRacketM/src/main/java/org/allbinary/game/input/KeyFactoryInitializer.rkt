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
;; package org.allbinary.game.input

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/init/Init.rkt")
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/init/Init.rkt"))

(define KeyFactoryInitializer%
  (class Init%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.KeyFactoryInitializer")
    (field [f_logUtil JR.null])
    (define/override (jm_init_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_INIT (JR.get-field f_commonStrings this)))
        (JR.send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_initWithRange_2 #x2D0 6))))))
(define (KeyFactoryInitializer.jclassValue) KeyFactoryInitializer%)
(JR.registerType "KeyFactoryInitializer" KeyFactoryInitializer%)

(JR.registerClass! KeyFactoryInitializer% Init% #f)

(define (KeyFactoryInitializer.jinit_0 this)
  (Init.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
  (void))
(define (KeyFactoryInitializer.jnew_0)
  (JR.clinitChain Init%)
  (define this (new KeyFactoryInitializer% [jclass "KeyFactoryInitializer"]))
  (KeyFactoryInitializer.jinit_0 this)
  this)



