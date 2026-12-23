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
;; package org.allbinary.media.image.comparison.pixel

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/logic/util/cache/CacheableInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/TsUtil.rkt" (TsUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/util/cache/CacheableInterface.rkt"))

(define PixelDelta%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.comparison.pixel.PixelDelta")
    (field [f_point JR.null])
    (field [f_colorDelta JR.null])
    (field [f_key JR.null])
    (define/public (jm_getKey_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_key this)))))
    (define/public (jm_getPoint_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_point this)))))
    (define/public (jm_setPoint_1 _point)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_point this _point))))
    (define/public (jm_getColorDelta_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_colorDelta this)))))
    (define/public (jm_setColorDelta_1 _colorDelta)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_colorDelta this _colorDelta))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "PixelDelta: Point: ") jm_append_1 (JR.send (JR.get-field f_point this) jm_toString_0)) jm_append_1 (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0))) jm_append_1 (JR.send (JR.get-field f_colorDelta this) jm_toString_0)) jm_toString_0)))))))
(define (PixelDelta.jclassValue) PixelDelta%)
(JR.registerType "PixelDelta" PixelDelta%)

(define (PixelDelta.jinit_2 this _point _colorDelta)
    
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setPoint_1 _point)
        (JR.send this jm_setColorDelta_1 _colorDelta)
        (JR.set-field! f_key this (PixelDelta.jm_getKey_2 (JR.send this jm_getPoint_0) (JR.send this jm_getColorDelta_0))))))
(define (PixelDelta.jnew_2 _point _colorDelta)
  (define this (new PixelDelta% [jclass "PixelDelta"]))
  (PixelDelta.jinit_2 this _point _colorDelta)
  this)

(define (PixelDelta.jm_getKey_2 _point _colorDelta)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_appendint_1 (JR.send (TsUtil.jm_getInstance_0) jm_hashCode_1 _point)) jm_append_1 (JR.get-field f_UNDERSCORE (CommonSeps.jm_getInstance_0))) jm_append_1 (JR.toString (JR.send _colorDelta jm_getKey_0))) jm_toString_0)))))



