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
;; package org.allbinary.string

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define CommonPhoneStrings%
  (class JObject%
    (super-new)
    (field [f_UP JR.null])
    (field [f_DOWN JR.null])
    (field [f_LEFT JR.null])
    (field [f_RIGHT JR.null])
    (field [f_ZERO JR.null])
    (field [f_ONE JR.null])
    (field [f_TWO JR.null])
    (field [f_THREE JR.null])
    (field [f_FOUR JR.null])
    (field [f_FIVE JR.null])
    (field [f_SIX JR.null])
    (field [f_SEVEN JR.null])
    (field [f_EIGHT JR.null])
    (field [f_NINE JR.null])
    (field [f_POUND JR.null])
    (field [f_STAR JR.null])
    (field [f_FIRE JR.null])))
(define (CommonPhoneStrings.jclassValue) CommonPhoneStrings%)

(define CommonPhoneStrings.jcell_instance 'jnone)
(define (CommonPhoneStrings.jstatic_instance)
  (when (eq? CommonPhoneStrings.jcell_instance 'jnone) (set! CommonPhoneStrings.jcell_instance (CommonPhoneStrings.jnew_0)))
  CommonPhoneStrings.jcell_instance)
(define (CommonPhoneStrings.jsetstatic_instance value) (set! CommonPhoneStrings.jcell_instance value))

(define (CommonPhoneStrings.jinit_0 this)
    (JR.set-field! f_UP this "UP")
    (JR.set-field! f_DOWN this "DOWN")
    (JR.set-field! f_LEFT this "LEFT")
    (JR.set-field! f_RIGHT this "RIGHT")
    (JR.set-field! f_ZERO this "0")
    (JR.set-field! f_ONE this "1")
    (JR.set-field! f_TWO this "2")
    (JR.set-field! f_THREE this "3")
    (JR.set-field! f_FOUR this "4")
    (JR.set-field! f_FIVE this "5")
    (JR.set-field! f_SIX this "6")
    (JR.set-field! f_SEVEN this "7")
    (JR.set-field! f_EIGHT this "8")
    (JR.set-field! f_NINE this "9")
    (JR.set-field! f_POUND this "#")
    (JR.set-field! f_STAR this "*")
    (JR.set-field! f_FIRE this "FIRE")
  (void))
(define (CommonPhoneStrings.jnew_0)
  (define this (new CommonPhoneStrings% [jclass "CommonPhoneStrings"]))
  (CommonPhoneStrings.jinit_0 this)
  this)

(define (CommonPhoneStrings.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (CommonPhoneStrings.jstatic_instance)))))



