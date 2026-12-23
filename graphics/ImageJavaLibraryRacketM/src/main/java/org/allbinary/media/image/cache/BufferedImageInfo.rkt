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
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(provide (all-defined-out))

(define BufferedImageInfo%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.cache.BufferedImageInfo")
    (field [f_width 0])
    (field [f_height 0])
    (field [f_type 0])
    (define/public (jm_getWidth_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_width this)))))
    (define/public (jm_setWidth_1 _width)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_width this _width))))
    (define/public (jm_getHeight_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_height this)))))
    (define/public (jm_setHeight_1 _height)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_height this _height))))
    (define/public (jm_getType_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_type this)))))
    (define/public (jm_setType_1 _type)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_type this _type))))
    (define/override (jm_toString_0)
    (let ([_commonLabels JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (set! _commonLabels (CommonLabels.jm_getInstance_0))
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 "BufferedImageInfo -")
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_WIDTH_LABEL _commonLabels))
        (JR.send _stringBuffer jm_appendint_1 (JR.send this jm_getWidth_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_HEIGHT_LABEL _commonLabels))
        (JR.send _stringBuffer jm_appendint_1 (JR.send this jm_getHeight_0))
        (JR.send _stringBuffer jm_append_1 " Type: ")
        (JR.send _stringBuffer jm_appendint_1 (JR.send this jm_getType_0))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (BufferedImageInfo.jclassValue) BufferedImageInfo%)
(JR.registerType "BufferedImageInfo" BufferedImageInfo%)

(define (BufferedImageInfo.jinit_3 this _width _height _type)
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_width this _width)
        (JR.set-field! f_height this _height)
        (JR.set-field! f_type this _type))))
(define (BufferedImageInfo.jnew_3 _width _height _type)
  (define this (new BufferedImageInfo% [jclass "BufferedImageInfo"]))
  (BufferedImageInfo.jinit_3 this _width _height _type)
  this)



