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
;; package org.allbinary.logic.visual.media

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/util/HashMap.rkt")
(lazy-require ["../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["./MediaTypeData.rkt" (MediaTypeData.jm_getInstance_0)])
(lazy-require ["./MediaDataFactory.rkt" (MediaDataFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define MediaData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.media.MediaData")
    (field [f_name JR.null])
    (field [f_type JR.null])
    (field [f_extension JR.null])
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))
    (define/public (jm_getType_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_type this)))))
    (define/public (jm_getExtension_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_extension this)))))
    (define/public (jm_isConvertableTo_1 _mediaData)
    (let ()
      (let/ec jreturn
        (when (and (eq? this (JR.get-field f_GIF (MediaDataFactory.jm_getInstance_0))) (eq? _mediaData (JR.get-field f_JPG (MediaDataFactory.jm_getInstance_0))))
            (begin
            (jreturn #t)))
        (jreturn #f))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getName_0)))))))
(define (MediaData.jclassValue) MediaData%)
(JR.registerType "MediaData" MediaData%)

(define MediaData.jcell_hashMap 'jnone)
(define (MediaData.jstatic_hashMap)
  (when (eq? MediaData.jcell_hashMap 'jnone) (set! MediaData.jcell_hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0)))
  MediaData.jcell_hashMap)
(define (MediaData.jsetstatic_hashMap value) (set! MediaData.jcell_hashMap value))

(define (MediaData.jinit_1 this _a_Name)
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _a_Name)
        (JR.set-field! f_extension this (JR.concat "." (JR.get-field f_name this)))
        (JR.set-field! f_type this (JR.get-field f_NOT_RESIZABLE_MEDIA (MediaTypeData.jm_getInstance_0)))
        (JR.send (MediaData.jstatic_hashMap) jm_put_2 _a_Name this))))
(define (MediaData.jnew_1 _a_Name)
  (define this (new MediaData% [jclass "MediaData"]))
  (MediaData.jinit_1 this _a_Name)
  this)

(define (MediaData.jm_get_1 _a_Name)
    (let ([_mediaData JR.null])
      (let/ec jreturn
        (set! _mediaData (JR.send (MediaData.jstatic_hashMap) jm_get_1 _a_Name))
        (if (not (JR.null? _mediaData))
            (begin
            (jreturn _mediaData))
            (begin
            (raise (JR.newException "Exception" "No Such MediaData")))))))

(define (MediaData.jm_getDefault_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_JPG (MediaDataFactory.jm_getInstance_0))))))

(define (MediaData.jm_toHashMap_0)
    (let ()
      (let/ec jreturn
        (jreturn (MediaData.jstatic_hashMap)))))



