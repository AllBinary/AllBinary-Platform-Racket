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
;; package org.allbinary.media.image.comparison.color

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/logic/util/cache/CacheableInterface.rkt"
  "../../../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/util/cache/CacheableInterface.rkt"))

(define ColorDelta%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.comparison.color.ColorDelta")
    (field [f_rgb1 0])
    (field [f_rgb2 0])
    (field [f_key JR.null])
    (define/public (jm_getKey_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_key this)))))
    (define/public (jm_getRgb1_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_rgb1 this)))))
    (define/public (jm_setRgb1_1 _rgb1)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_rgb1 this _rgb1))))
    (define/public (jm_getRgb2_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_rgb2 this)))))
    (define/public (jm_setRgb2_1 _rgb2)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_rgb2 this _rgb2))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "ColorDelta: ") jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 (JR.send this jm_getKey_0))) jm_append_1 " RGB1: ") jm_appendint_1 (JR.send this jm_getRgb1_0)) jm_append_1 " RGB2: ") jm_appendint_1 (JR.send this jm_getRgb2_0)) jm_toString_0)))))))
(define (ColorDelta.jclassValue) ColorDelta%)
(JR.registerType "ColorDelta" ColorDelta%)

(define (ColorDelta.jinit_2 this _rgb1 _rgb2)
    
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setRgb1_1 _rgb1)
        (JR.send this jm_setRgb2_1 _rgb2)
        (JR.set-field! f_key this (ColorDelta.jm_getKey_2 _rgb1 _rgb2)))))
(define (ColorDelta.jnew_2 _rgb1 _rgb2)
  (define this (new ColorDelta% [jclass "ColorDelta"]))
  (ColorDelta.jinit_2 this _rgb1 _rgb2)
  this)

(define (ColorDelta.jm_getKey_2 _rgb1 _rgb2)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.str _rgb1)) jm_append_1 (JR.get-field f_UNDERSCORE (CommonSeps.jm_getInstance_0))) jm_append_1 (JR.str _rgb2)) jm_toString_0)))))



