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
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define MediaTypeData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.media.MediaTypeData")
    (field [f_RESIZABLE_MEDIA JR.null])
    (field [f_NOT_RESIZABLE_MEDIA JR.null])))
(define (MediaTypeData.jclassValue) MediaTypeData%)
(JR.registerType "MediaTypeData" MediaTypeData%)

(define MediaTypeData.jcell_instance 'jnone)
(define (MediaTypeData.jstatic_instance)
  (when (eq? MediaTypeData.jcell_instance 'jnone) (set! MediaTypeData.jcell_instance (MediaTypeData.jnew_0)))
  MediaTypeData.jcell_instance)
(define (MediaTypeData.jsetstatic_instance value) (set! MediaTypeData.jcell_instance value))

(define (MediaTypeData.jinit_0 this)
    (set-field! f_RESIZABLE_MEDIA this "RESIZABLE_MEDIA")
    (set-field! f_NOT_RESIZABLE_MEDIA this "NOT_RESIZABLE_MEDIA")
    (let ()
      (let/ec jreturn (void))))
(define (MediaTypeData.jnew_0)
  (define this (new MediaTypeData% [jclass "MediaTypeData"]))
  (MediaTypeData.jinit_0 this)
  this)

(define (MediaTypeData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (MediaTypeData.jstatic_instance)))))



