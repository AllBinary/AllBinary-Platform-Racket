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
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListUtil.rkt" (BasicArrayListUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define BaseTouchInput%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.button.BaseTouchInput")
    (field [f_commonStrings JR.null])
    (field [f_basicArrayListUtil JR.null])
    (define/public (jm_getList_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_basicArrayListUtil this) jm_getImmutableInstance_0)))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.javaClass this)))))))
(define (BaseTouchInput.jclassValue) BaseTouchInput%)
(JR.registerType "BaseTouchInput" BaseTouchInput%)

(define (BaseTouchInput.jinit_0 this)
    (JR.set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (JR.set-field! f_basicArrayListUtil this (BasicArrayListUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (BaseTouchInput.jnew_0)
  (define this (new BaseTouchInput% [jclass "BaseTouchInput"]))
  (BaseTouchInput.jinit_0 this)
  this)



