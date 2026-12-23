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
;; package org.allbinary.graphics.j2me

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/logic/communication/log/GuiLog.rkt" (GuiLog.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define GraphicsException%
  (class Exception%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.j2me.GraphicsException")
    (field [f_logUtil JR.null])
    (field [f_guiLog JR.null])))
(define (GraphicsException.jclassValue) GraphicsException%)
(JR.registerType "GraphicsException" GraphicsException%)

(define (GraphicsException.jinit_3 this jp1 jp2 jp3)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)) (or (JR.null? jp2) (string? jp2)) (or (JR.null? jp3) (string? jp3)))
         ((lambda (_msg _className _method)
  (JR.superInit this 'jsuper_1 _msg)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_guiLog this (GuiLog.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (void)))])
            (JR.send (JR.get-field f_guiLog this) jm_showDialog_1 _msg)
            (JR.send (JR.get-field f_logUtil this) jm_put_4 _msg _className _method this))))) jp1 jp2 jp3)]
        [else
         ((lambda (_msg _obj _method)
  (JR.superInit this 'jsuper_1 _msg)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_guiLog this (GuiLog.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (void)))])
            (JR.send (JR.get-field f_guiLog this) jm_showDialog_1 _msg)
            (JR.send (JR.get-field f_logUtil this) jm_put_4 _msg _obj _method this))))) jp1 jp2 jp3)]))

(define (GraphicsException.jnew_3 jp1 jp2 jp3)
  (define this (new GraphicsException% [jclass "GraphicsException"]))
  (GraphicsException.jinit_3 this jp1 jp2 jp3)
  this)



