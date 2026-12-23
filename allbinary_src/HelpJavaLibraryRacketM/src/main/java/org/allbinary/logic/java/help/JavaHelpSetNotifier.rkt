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
;; package org.allbinary.logic.java.help

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/net/URL.rkt")
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))

(define JavaHelpSetNotifier%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.java.help.JavaHelpSetNotifier")))
(define (JavaHelpSetNotifier.jclassValue) JavaHelpSetNotifier%)
(JR.registerType "JavaHelpSetNotifier" JavaHelpSetNotifier%)

(define JavaHelpSetNotifier.jcell_vector 'jnone)
(define (JavaHelpSetNotifier.jstatic_vector)
  (when (eq? JavaHelpSetNotifier.jcell_vector 'jnone) (set! JavaHelpSetNotifier.jcell_vector (BasicArrayListD.jnew_0)))
  JavaHelpSetNotifier.jcell_vector)
(define (JavaHelpSetNotifier.jsetstatic_vector value) (set! JavaHelpSetNotifier.jcell_vector value))

(define (JavaHelpSetNotifier.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (JavaHelpSetNotifier.jnew_0)
  (define this (new JavaHelpSetNotifier% [jclass "JavaHelpSetNotifier"]))
  (JavaHelpSetNotifier.jinit_0 this)
  this)

(define (JavaHelpSetNotifier.jm_get_0)
    (let ()
      (let/ec jreturn
        (jreturn (JavaHelpSetNotifier.jstatic_vector)))))

(define (JavaHelpSetNotifier.jm_isNotified_1 _helpSet)
    (let ([_isNotified JR.null][_url JR.null][_size JR.null][_urlArray JR.null][_nextURL JR.null][_i JR.null])
      (let/ec jreturn
        (set! _isNotified #f)
        (set! _url (JR.send _helpSet jm_getHelpSetURL_0))
        (set! _size (JR.send (JavaHelpSetNotifier.jstatic_vector) jm_size_0))
        (set! _urlArray (JR.send (JavaHelpSetNotifier.jstatic_vector) jm_toArray_0))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _size)
                (let/ec jcontinue
            (set! _nextURL (vector-ref _urlArray _i))
            (when (eq? (JR.compareTo (JR.send _url jm_toString_0) (JR.send _nextURL jm_toString_0)) 0)
                (begin
                (set! _isNotified #t))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (JR.send (JavaHelpSetNotifier.jstatic_vector) jm_add_1 _url)
        (jreturn _isNotified))))



