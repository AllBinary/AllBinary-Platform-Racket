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
;; package org.allbinary.media.image.comparison

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/logic/util/cache/CacheableInterface.rkt"
  "../../../../../java/lang/Long.rkt")
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/logic/util/cache/CacheableInterface.rkt"))

(define ImageComparisonResultFrameCacheable%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.comparison.ImageComparisonResultFrameCacheable")
    (field [f_frame JR.null])
    (field [f_imageComparisonResult JR.null])
    (define/public (jm_getKey_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_frame this)))))
    (define/public (jm_getFrame_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_frame this)))))
    (define/public (jm_setFrame_1 _frame)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_frame this _frame))))
    (define/public (jm_getImageComparisonResult_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_imageComparisonResult this)))))
    (define/public (jm_setImageComparisonResult_1 _imageComparisonResult)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_imageComparisonResult this _imageComparisonResult))))
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.javaClass this))
        (JR.send _stringBuffer jm_append_1 " Frame: ")
        (JR.send _stringBuffer jm_appendlong_1 (JR.send this jm_getFrame_0))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (ImageComparisonResultFrameCacheable.jclassValue) ImageComparisonResultFrameCacheable%)
(JR.registerType "ImageComparisonResultFrameCacheable" ImageComparisonResultFrameCacheable%)

(define (ImageComparisonResultFrameCacheable.jinit_2 this _imageComparisonResult _frame)
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setImageComparisonResult_1 _imageComparisonResult)
        (JR.set-field! f_frame this _frame))))
(define (ImageComparisonResultFrameCacheable.jnew_2 _imageComparisonResult _frame)
  (define this (new ImageComparisonResultFrameCacheable% [jclass "ImageComparisonResultFrameCacheable"]))
  (ImageComparisonResultFrameCacheable.jinit_2 this _imageComparisonResult _frame)
  this)



