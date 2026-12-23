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
;; package org.allbinary.media.image.io

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/awt/image/BufferedImage.rkt"
  "../../../../../org/allbinary/logic/util/cache/CacheableInterface.rkt")
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/logic/util/cache/CacheableInterface.rkt"))

(define IIOImageCacheable%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.io.IIOImageCacheable")
    (field [f_key JR.null])
    (field [f_iioImage JR.null])
    (define/public (jm_getKey_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_key this)))))
    (define/public (jm_setBufferedImage_1 _bufferedImage)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setIioImage_1 (IIOImage.jnew_3 _bufferedImage JR.null JR.null)))))
    (define/public (jm_getIioImage_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_iioImage this)))))
    (define/public (jm_setIioImage_1 _iioImage)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_iioImage this _iioImage))))
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.javaClass this))
        (JR.send _stringBuffer jm_append_1 " Reusable IIOImage")
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (IIOImageCacheable.jclassValue) IIOImageCacheable%)
(JR.registerType "IIOImageCacheable" IIOImageCacheable%)

(define (IIOImageCacheable.jinit_1 this _key)
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_key this _key))))
(define (IIOImageCacheable.jnew_1 _key)
  (define this (new IIOImageCacheable% [jclass "IIOImageCacheable"]))
  (IIOImageCacheable.jinit_1 this _key)
  this)



