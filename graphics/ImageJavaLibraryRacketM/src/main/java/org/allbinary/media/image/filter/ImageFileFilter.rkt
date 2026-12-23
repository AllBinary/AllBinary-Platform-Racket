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
;; package org.allbinary.media.image.filter

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/io/File.rkt")
(provide (all-defined-out))

;TWB - replace with file visitor version
(define ImageFileFilter%
  (class FileFilter%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.filter.ImageFileFilter")
    (define/override (jm_accept_1 _f)
    (let ([_s JR.null][_i JR.null][_ext JR.null])
      (let/ec jreturn
        (when (JR.send _f jm_isDirectory_0)
            (begin
            (jreturn #t)))
        (set! _s (JR.send _f jm_getName_0))
        (set! _i (JR.lastIndexOf _s (char->integer #\.)))
        (when (and (> _i 0) (< _i (JR.i32 (- (string-length _s) 1))))
            (begin
            (set! _ext (JR.toLowerCase (JR.substring _s (JR.i32 (+ _i 1)))))
            (when (or (equal? _ext "jpg") (equal? _ext "jpeg"))
                (begin
                (jreturn #t)))))
        (jreturn #f))))
    (define/public (jm_getDescription_0)
    (let ()
      (let/ec jreturn
        (jreturn "Accepts .jpg and .jpeg files"))))))
(define (ImageFileFilter.jclassValue) ImageFileFilter%)
(JR.registerType "ImageFileFilter" ImageFileFilter%)

(define (ImageFileFilter.jinit_0 this)
  (void))
(define (ImageFileFilter.jnew_0)
  (define this (new ImageFileFilter% [jclass "ImageFileFilter"]))
  (ImageFileFilter.jinit_0 this)
  this)



