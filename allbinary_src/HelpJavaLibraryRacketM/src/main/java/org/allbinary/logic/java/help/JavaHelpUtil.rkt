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
  "../../../../../java/awt/Point.rkt"
  "../../../../../java/awt/Dimension.rkt"
  "../../../../../java/awt/event/ActionEvent.rkt"
  "../../../../../java/io/File.rkt"
  "../../../../../java/net/URI.rkt"
  "../../../../../java/net/URL.rkt")
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./CSH_DisplayHelpFromSource.rkt" (CSH_DisplayHelpFromSource.jnew_1)])
(provide (all-defined-out))

(define JavaHelpUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.java.help.JavaHelpUtil")
    (field [f_logUtil JR.null])
    (field [f_point JR.null])
    (field [f_dimension JR.null])
    (field [f_contextSensitiveHelpActionEvent JR.null])
    (field [f_commonStrings JR.null])
    (define/public (jm_getHelpSet_1 jp1)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)))
         ((lambda (_filePath)
    (let ([_helpSetURI JR.null][_helpSetURL JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) (JavaHelpUtil.jm_getInstance_0) "set" _e)
            (jreturn JR.null)))])
            (set! _helpSetURI (JR.send (File.jnew_1 _filePath) jm_toURI_0))
            (set! _helpSetURL (JR.send _helpSetURI jm_toURL_0))
            (jreturn (JR.send this jm_getHelpSet_1 _helpSetURL)))))) jp1)]
        [else
         ((lambda (_url)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) (JavaHelpUtil.jm_getInstance_0) "set" _e)
            (jreturn JR.null)))])
            (jreturn (HelpSet.jnew_2 JR.null _url)))))) jp1)]))
    (define/public (jm_show_1 _helpSet)
    (let ([_helpBroker JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) (JavaHelpUtil.jm_getInstance_0) "show" _e)))])
            (set! _helpBroker (JR.send _helpSet jm_createHelpBroker_0))
            (JR.send _helpBroker jm_setLocation_1 (JR.get-field f_point this))
            (JR.send _helpBroker jm_setSize_1 (JR.get-field f_dimension this))
            (JR.send (CSH_DisplayHelpFromSource.jnew_1 _helpBroker) jm_actionPerformed_1 (JR.get-field f_contextSensitiveHelpActionEvent this))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "CSH Action" (JavaHelpUtil.jm_getInstance_0) "show")))))))
(define (JavaHelpUtil.jclassValue) JavaHelpUtil%)
(JR.registerType "JavaHelpUtil" JavaHelpUtil%)

(define JavaHelpUtil.jcell_instance 'jnone)
(define (JavaHelpUtil.jstatic_instance)
  (when (eq? JavaHelpUtil.jcell_instance 'jnone) (set! JavaHelpUtil.jcell_instance (JavaHelpUtil.jnew_0)))
  JavaHelpUtil.jcell_instance)
(define (JavaHelpUtil.jsetstatic_instance value) (set! JavaHelpUtil.jcell_instance value))

(define (JavaHelpUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_point this (Point.jnew_2 0 0))
    (set-field! f_dimension this (Dimension.jnew_2 640 480))
    (set-field! f_contextSensitiveHelpActionEvent this (ActionEvent.jnew_3 (JLabel.jnew_0) (ActionEvent.jstatic_ACTION_FIRST) JR.null))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (JavaHelpUtil.jnew_0)
  (define this (new JavaHelpUtil% [jclass "JavaHelpUtil"]))
  (JavaHelpUtil.jinit_0 this)
  this)

(define (JavaHelpUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (JavaHelpUtil.jstatic_instance)))))

(define (JavaHelpUtil.jm_main_1 _args)
    (let ([_javaHelpUtil JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (void)))])
            (set! _javaHelpUtil (JavaHelpUtil.jm_getInstance_0))
            (JR.send _javaHelpUtil jm_show_1 (JR.send _javaHelpUtil jm_getHelpSet_1 "G:/mnt/bc/mydev/working/automation/InputAutomationJavaApplication/AllBinaryInputAutomationHelp/AllBinaryInputAutomation.hs"))))))



