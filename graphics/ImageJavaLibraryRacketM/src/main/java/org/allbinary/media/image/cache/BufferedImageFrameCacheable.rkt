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
  "../../../../../org/allbinary/logic/util/cache/CacheableInterface.rkt"
  "../../../../../java/lang/Long.rkt")
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/logic/util/cache/CacheableInterface.rkt"))

(define BufferedImageFrameCacheable%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.cache.BufferedImageFrameCacheable")
    (field [f_frame JR.null])
    (field [f_bufferedImage JR.null])
    (define/public (jm_getKey_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_frame this)))))
    (define/public (jm_getBufferedImage_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_bufferedImage this)))))
    (define/public (jm_setBufferedImage_1 _bufferedImage)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_bufferedImage this _bufferedImage))))
    (define/public (jm_getFrame_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_frame this)))))
    (define/public (jm_setFrame_1 _frame)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_frame this _frame))))
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.javaClass this))
        (JR.send _stringBuffer jm_append_1 " Frame: ")
        (JR.send _stringBuffer jm_appendlong_1 (JR.send this jm_getFrame_0))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (BufferedImageFrameCacheable.jclassValue) BufferedImageFrameCacheable%)
(JR.registerType "BufferedImageFrameCacheable" BufferedImageFrameCacheable%)

(define (BufferedImageFrameCacheable.jinit_2 this _bufferedImage _frame)
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_frame this _frame)
        (JR.send this jm_setBufferedImage_1 _bufferedImage))))
(define (BufferedImageFrameCacheable.jnew_2 _bufferedImage _frame)
  (define this (new BufferedImageFrameCacheable% [jclass "BufferedImageFrameCacheable"]))
  (BufferedImageFrameCacheable.jinit_2 this _bufferedImage _frame)
  this)



