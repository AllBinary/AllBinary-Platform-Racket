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
;; package org.allbinary.logic.visual.transform.info

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/system/loader/AbeFactory.rkt" (AbeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define TransformInfoObjectFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.TransformInfoObjectFactory")
    (field [f_logUtil JR.null])
    (define/public (jm_getInstance_2 _abeClientInformation _transformInfoInterface)
    (let ([_commonStrings JR.null][_params JR.null][_classes JR.null][_anyType JR.null][_stringBuffer JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed To Get Instance: ")
            (when (not (JR.null? _transformInfoInterface))
                (begin
                (set! _error (JR.concat _error (JR.send _transformInfoInterface jm_getName_0)))))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send (JR.get-field f_logUtil this) jm_put_4 _error this (JR.get-field f_GET_INSTANCE _commonStrings) _e)))
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed To Get Instance: ")
            (when (not (JR.null? _transformInfoInterface))
                (begin
                (set! _error (JR.concat _error (JR.send _transformInfoInterface jm_getName_0)))))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send (JR.get-field f_logUtil this) jm_put_4 _error this (JR.get-field f_GET_INSTANCE _commonStrings) _e)))
            (raise _e)))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORY (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Creating View: " (JR.send _transformInfoInterface jm_getName_0)) this (JR.get-field f_GET_INSTANCE _commonStrings))))
            (set! _params (JR.newArray JR.null 1))
            (set! _classes (JR.newArray JR.null 1))
            (vector-set! _classes 0 "TransformInfoInterface")
            (vector-set! _params 0 _transformInfoInterface)
            (set! _anyType (JR.send (AbeFactory.jm_getInstance_0) jm_getInstance_4 _abeClientInformation (JR.send _transformInfoInterface jm_getObjectFile_0) _classes _params))
            (when (JR.null? _anyType)
                (begin
                (if (not (JR.null? _transformInfoInterface))
                    (begin
                    (set! _stringBuffer (StringMaker.jnew_0))
                    (JR.send _stringBuffer jm_append_1 "\nNo Such View Name: ")
                    (JR.send _stringBuffer jm_append_1 (JR.send _transformInfoInterface jm_getName_0))
                    (JR.send _stringBuffer jm_append_1 "\nNo Such View Object: ")
                    (JR.send _stringBuffer jm_append_1 (JR.send _transformInfoInterface jm_getObjectFile_0))
                    (raise (JR.newException "Exception" (JR.send _stringBuffer jm_toString_0))))
                    (begin
                    (raise (JR.newException "Exception" "No Such View Object since transformInfo is null"))))))
            (jreturn _anyType)))))))
(define (TransformInfoObjectFactory.jclassValue) TransformInfoObjectFactory%)
(JR.registerType "TransformInfoObjectFactory" TransformInfoObjectFactory%)

(define TransformInfoObjectFactory.jcell_instance 'jnone)
(define (TransformInfoObjectFactory.jstatic_instance)
  (when (eq? TransformInfoObjectFactory.jcell_instance 'jnone) (set! TransformInfoObjectFactory.jcell_instance (TransformInfoObjectFactory.jnew_0)))
  TransformInfoObjectFactory.jcell_instance)
(define (TransformInfoObjectFactory.jsetstatic_instance value) (set! TransformInfoObjectFactory.jcell_instance value))

(define (TransformInfoObjectFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (TransformInfoObjectFactory.jnew_0)
  (define this (new TransformInfoObjectFactory% [jclass "TransformInfoObjectFactory"]))
  (TransformInfoObjectFactory.jinit_0 this)
  this)

(define (TransformInfoObjectFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TransformInfoObjectFactory.jstatic_instance)))))



