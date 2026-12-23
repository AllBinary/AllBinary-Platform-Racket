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
;; package org.allbinary.media.image.cache

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/awt/image/BufferedImage.rkt"
  "../../../../../org/allbinary/logic/util/cache/CacheableInterface.rkt")
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/logic/util/cache/CacheableInterface.rkt"))

(define BufferedImageCacheable%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.cache.BufferedImageCacheable")
    (field [f_key JR.null])
    (field [f_bufferedImage JR.null])
    (define/public (jm_getKey_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_key this)))))
    (define/public (jm_getBufferedImage_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_bufferedImage this)))))
    (define/public (jm_setBufferedImage_1 _bufferedImage)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_bufferedImage this _bufferedImage))))
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.javaClass this))
        (JR.send _stringBuffer jm_append_1 " ")
        (JR.send _stringBuffer jm_append_1 (JR.toString (JR.send this jm_getKey_0)))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (BufferedImageCacheable.jclassValue) BufferedImageCacheable%)
(JR.registerType "BufferedImageCacheable" BufferedImageCacheable%)

(define (BufferedImageCacheable.jinit_1 this _key)
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_key this _key)
        (JR.send this jm_setBufferedImage_1 (BufferedImage.jnew_3 (JR.send _key jm_getWidth_0) (JR.send _key jm_getHeight_0) (JR.send _key jm_getType_0))))))
(define (BufferedImageCacheable.jnew_1 _key)
  (define this (new BufferedImageCacheable% [jclass "BufferedImageCacheable"]))
  (BufferedImageCacheable.jinit_1 this _key)
  this)



