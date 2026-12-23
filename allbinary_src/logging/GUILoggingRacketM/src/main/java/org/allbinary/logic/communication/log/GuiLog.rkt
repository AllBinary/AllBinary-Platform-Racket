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
;; package org.allbinary.logic.communication.log

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/awt/GridLayout.rkt"
  "../../../../../java/lang/System.rkt")
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./LogFormatUtil.rkt" (LogFormatUtil.jm_getInstance_0)])
(lazy-require ["./PreLogUtil.rkt" (PreLogUtil.jm_putOE_4)])
(provide (all-defined-out))

(define GuiLog%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.log.GuiLog")
    (field [f_logFormatUtil JR.null])
    (field [f_commonStrings JR.null])
    (define/public (jm_showDialog_1 _msg)
    (let ([_error JR.null][_size JR.null][_x JR.null][_y JR.null])
      (let/ec jreturn
        (set! _error (JDialog.jnew_0))
        (set! _size (JR.i32 (* (string-length _msg) 9)))
        (set! _x _size)
        (when (> _x 550)
            (begin
            (set! _x 550)))
        (JR.send (JR.send _error jm_getContentPane_0) jm_setLayout_1 (GridLayout.jnew_2 1 1))
        (if (> _size 255)
            (begin
            (set! _y 550)
            (JR.send _error jm_setSize_2 _x _y)
            (JR.send (JR.send _error jm_getContentPane_0) jm_add_1 (JScrollPane.jnew_1 (JTextArea.jnew_1 _msg))))
            (when (> _size 0)
            (begin
            (set! _y 50)
            (JR.send _error jm_setSize_2 _x _y)
            (JR.send (JR.send _error jm_getContentPane_0) jm_add_1 (JScrollPane.jnew_1 (JLabel.jnew_1 _msg))))))
        (JR.send _error jm_show_0))))
    (define/public (jm_put_3 jp1 jp2 jp3)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)) (or (JR.null? jp2) (string? jp2)) (or (JR.null? jp3) (string? jp3)))
         ((lambda (_specialMessage _className _functionName)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_put_4 _specialMessage _className _functionName JR.null))))) jp1 jp2 jp3)]
        [else
         ((lambda (_specialMessage _anyType _functionName)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_put_4 _specialMessage _anyType _functionName JR.null))))) jp1 jp2 jp3)]))
    (define/public (jm_put_4 jp1 jp2 jp3 jp4)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)) (or (JR.null? jp2) (string? jp2)) (or (JR.null? jp3) (string? jp3)) (JR.namedInstance? jp4 "Exception"))
         ((lambda (_specialMessage _className _functionName _exception)
    (let ([_data JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (PreLogUtil.jm_putOE_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "put" _e)
            (jreturn "Logging Error")))])
            (set! _data (JR.send (JR.get-field f_logFormatUtil this) jm_get_4 _specialMessage _className _functionName _exception))
            (JR.send this jm_showDialog_1 _data)
            (JR.println _data)
            (jreturn _data))))) jp1 jp2 jp3 jp4)]
        [else
         ((lambda (_specialMessage _anyType _functionName _exception)
    (let ([_data JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (PreLogUtil.jm_putOE_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "put" _e)
            (jreturn "Logging Error")))])
            (set! _data (JR.send (JR.get-field f_logFormatUtil this) jm_get_4 _specialMessage (JR.javaClass _anyType) _functionName _exception))
            (JR.send this jm_showDialog_1 _data)
            (JR.println _data)
            (jreturn _data))))) jp1 jp2 jp3 jp4)]))))
(define (GuiLog.jclassValue) GuiLog%)
(JR.registerType "GuiLog" GuiLog%)

(define GuiLog.jcell_instance 'jnone)
(define (GuiLog.jstatic_instance)
  (when (eq? GuiLog.jcell_instance 'jnone) (set! GuiLog.jcell_instance (GuiLog.jnew_0)))
  GuiLog.jcell_instance)
(define (GuiLog.jsetstatic_instance value) (set! GuiLog.jcell_instance value))

(define (GuiLog.jinit_0 this)
    (set-field! f_logFormatUtil this (LogFormatUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (GuiLog.jnew_0)
  (define this (new GuiLog% [jclass "GuiLog"]))
  (GuiLog.jinit_0 this)
  this)

(define (GuiLog.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GuiLog.jstatic_instance)))))



