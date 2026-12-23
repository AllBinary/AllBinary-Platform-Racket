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
;; package org.allbinary.business.category.store.theme

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/Comparator.rkt")
(provide (all-defined-out))

(define ThemeComparator%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.category.store.theme.ThemeComparator")
    (define/public (jm_compare_2 _anyType _object2)
    (let ([_string JR.null][_string2 JR.null])
      (let/ec jreturn
        (set! _string _anyType)
        (set! _string2 _object2)
        (jreturn (JR.compareTo _string _string2)))))))
(define (ThemeComparator.jclassValue) ThemeComparator%)
(JR.registerType "ThemeComparator" ThemeComparator%)

(define (ThemeComparator.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (ThemeComparator.jnew_0)
  (define this (new ThemeComparator% [jclass "ThemeComparator"]))
  (ThemeComparator.jinit_0 this)
  this)



