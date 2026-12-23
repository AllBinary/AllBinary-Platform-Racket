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
  "../../../../../java/util/HashMap.rkt")
(lazy-require ["../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["./BufferedImageInfo.rkt" (BufferedImageInfo.jnew_3)])
(provide (all-defined-out))

(define BufferedImageInfoFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.cache.BufferedImageInfoFactory")))
(define (BufferedImageInfoFactory.jclassValue) BufferedImageInfoFactory%)
(JR.registerType "BufferedImageInfoFactory" BufferedImageInfoFactory%)

(define BufferedImageInfoFactory.jcell_hashMap 'jnone)
(define (BufferedImageInfoFactory.jstatic_hashMap)
  (when (eq? BufferedImageInfoFactory.jcell_hashMap 'jnone) (set! BufferedImageInfoFactory.jcell_hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0)))
  BufferedImageInfoFactory.jcell_hashMap)
(define (BufferedImageInfoFactory.jsetstatic_hashMap value) (set! BufferedImageInfoFactory.jcell_hashMap value))

(define (BufferedImageInfoFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (BufferedImageInfoFactory.jnew_0)
  (define this (new BufferedImageInfoFactory% [jclass "BufferedImageInfoFactory"]))
  (BufferedImageInfoFactory.jinit_0 this)
  this)

(define (BufferedImageInfoFactory.jm_getInstance_3 _width _height _type)
    (let ([_stringbuffer JR.null][_key JR.null][_bufferedImageInfo JR.null])
      (let/ec jreturn
        (set! _stringbuffer (StringMaker.jnew_0))
        (JR.send _stringbuffer jm_appendint_1 _width)
        (JR.send _stringbuffer jm_appendint_1 _height)
        (JR.send _stringbuffer jm_appendint_1 _type)
        (set! _key (JR.send _stringbuffer jm_toString_0))
        (set! _bufferedImageInfo (JR.send (BufferedImageInfoFactory.jstatic_hashMap) jm_get_1 _key))
        (when (JR.null? _bufferedImageInfo)
            (begin
            (set! _bufferedImageInfo (BufferedImageInfo.jnew_3 _width _height _type))
            (JR.send (BufferedImageInfoFactory.jstatic_hashMap) jm_put_2 _key _bufferedImageInfo)))
        (jreturn _bufferedImageInfo))))



