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
;; package views

(require racket/class racket/lazy-require
  "../allbinary_java.rkt")
(lazy-require ["../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

;Replace when validation node is added
(define ValidationOnlyTempUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "views.ValidationOnlyTempUtil")
    (field [f_logUtil JR.null])
    (define/public (jm_view_1 _validationComponentInterface)
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this "view()" _e)))
            (raise _e)))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "View Name: " (JR.send (JR.send _validationComponentInterface jm_getTransformInfoInterface_0) jm_getName_0)) this "view()")))
            (jreturn (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))))))))
(define (ValidationOnlyTempUtil.jclassValue) ValidationOnlyTempUtil%)
(JR.registerType "ValidationOnlyTempUtil" ValidationOnlyTempUtil%)

(define ValidationOnlyTempUtil.jcell_instance 'jnone)
(define (ValidationOnlyTempUtil.jstatic_instance)
  (when (eq? ValidationOnlyTempUtil.jcell_instance 'jnone) (set! ValidationOnlyTempUtil.jcell_instance (ValidationOnlyTempUtil.jnew_0)))
  ValidationOnlyTempUtil.jcell_instance)
(define (ValidationOnlyTempUtil.jsetstatic_instance value) (set! ValidationOnlyTempUtil.jcell_instance value))

(define (ValidationOnlyTempUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (ValidationOnlyTempUtil.jnew_0)
  (define this (new ValidationOnlyTempUtil% [jclass "ValidationOnlyTempUtil"]))
  (ValidationOnlyTempUtil.jinit_0 this)
  this)

(define (ValidationOnlyTempUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ValidationOnlyTempUtil.jstatic_instance)))))



