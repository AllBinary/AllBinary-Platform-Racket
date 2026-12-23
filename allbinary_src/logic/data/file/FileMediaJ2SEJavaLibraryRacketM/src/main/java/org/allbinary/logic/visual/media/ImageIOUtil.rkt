#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.logic.visual.media

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/awt/image/BufferedImage.rkt"
  "../../../../../java/awt/image/RenderedImage.rkt")
(lazy-require ["../../../../../org/allbinary/logic/io/file/AbFileNativeUtil.rkt" (AbFileNativeUtil.jm_get_1)])
(provide (all-defined-out))

(define ImageIOUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.media.ImageIOUtil")))
(define (ImageIOUtil.jclassValue) ImageIOUtil%)
(JR.registerType "ImageIOUtil" ImageIOUtil%)

(define (ImageIOUtil.jinit_0 this)
  (void))
(define (ImageIOUtil.jnew_0)
  (define this (new ImageIOUtil% [jclass "ImageIOUtil"]))
  (ImageIOUtil.jinit_0 this)
  this)

(define (ImageIOUtil.jm_read_1 _file)
    (let ()
      (let/ec jreturn
        (jreturn (ImageIO.jm_read_1 (AbFileNativeUtil.jm_get_1 _file))))))

(define (ImageIOUtil.jm_write_3 _renderedImage _name _file)
    (let ()
      (let/ec jreturn
        (jreturn (ImageIO.jm_write_3 _renderedImage _name (AbFileNativeUtil.jm_get_1 _file))))))



