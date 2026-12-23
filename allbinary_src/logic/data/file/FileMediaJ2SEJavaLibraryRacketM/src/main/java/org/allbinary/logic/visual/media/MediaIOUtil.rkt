#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.logic.visual.media

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define MediaIOUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.media.MediaIOUtil")
    (define/public (jm_getReaderFormatNames_0)
    (let ()
      (let/ec jreturn
        (jreturn (ImageIO.jm_getReaderFormatNames_0)))))
    (define/public (jm_getWriterFormatNames_0)
    (let ()
      (let/ec jreturn
        (jreturn (ImageIO.jm_getWriterFormatNames_0)))))))
(define (MediaIOUtil.jclassValue) MediaIOUtil%)
(JR.registerType "MediaIOUtil" MediaIOUtil%)

(define MediaIOUtil.jcell_instance 'jnone)
(define (MediaIOUtil.jstatic_instance)
  (when (eq? MediaIOUtil.jcell_instance 'jnone) (set! MediaIOUtil.jcell_instance (MediaIOUtil.jnew_0)))
  MediaIOUtil.jcell_instance)
(define (MediaIOUtil.jsetstatic_instance value) (set! MediaIOUtil.jcell_instance value))

(define (MediaIOUtil.jinit_0 this)
  (void))
(define (MediaIOUtil.jnew_0)
  (define this (new MediaIOUtil% [jclass "MediaIOUtil"]))
  (MediaIOUtil.jinit_0 this)
  this)

(define (MediaIOUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (MediaIOUtil.jstatic_instance)))))



