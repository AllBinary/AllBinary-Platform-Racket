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
;; package org.allbinary.graphics.color

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/awt/Color.rkt"
  "../../../../org/allbinary/logic/util/cache/CacheableInterface.rkt"
  "../../../../java/lang/Integer.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/logic/util/cache/CacheableInterface.rkt"))

(define ColorCacheable%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.color.ColorCacheable")
    (field [f_key JR.null])
    (field [f_color JR.null])
    (define/public (jm_getKey_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_key this)))))
    (define/public (jm_getColor_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_color this)))))
    (define/public (jm_setColor_1 _color)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_color this _color))))))
(define (ColorCacheable.jclassValue) ColorCacheable%)
(JR.registerType "ColorCacheable" ColorCacheable%)

(define (ColorCacheable.jinit_1 this _key)
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_key this _key)
        (JR.set-field! f_color this (Color.jnew_1 (JR.i32 (JR.toIntegral _key)))))))
(define (ColorCacheable.jnew_1 _key)
  (define this (new ColorCacheable% [jclass "ColorCacheable"]))
  (ColorCacheable.jinit_1 this _key)
  this)



