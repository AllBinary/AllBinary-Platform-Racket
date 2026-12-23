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
;; package org.allbinary.logic.visual.transform.info.objectConfig

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "./TransformInfoObjectConfigAndManipulatorFactoryBase.rkt")
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/document/DomDocumentHelper.rkt" (DomDocumentHelper.jm_create_1)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/control/crypt/file/CryptFileReader.rkt" (CryptFileReader.jnew_2)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./TransformInfoObjectConfigData.rkt" (TransformInfoObjectConfigData.jm_getInstance_0)])
(lazy-require ["./TransformInfoObjectConfig.rkt" (TransformInfoObjectConfig.jnew_1 TransformInfoObjectConfig.jnew_2)])
(lazy-require ["./GenericStoreTransformInfoObjectConfig.rkt" (GenericStoreTransformInfoObjectConfig.jnew_2 GenericStoreTransformInfoObjectConfig.jnew_3)])
(provide (all-defined-out))
(provide (all-from-out "./TransformInfoObjectConfigAndManipulatorFactoryBase.rkt"))

(define TransformInfoObjectConfigAndManipulatorFactory%
  (class TransformInfoObjectConfigAndManipulatorFactoryBase%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactory")
    (field [f_logUtil JR.null])
    (define/override (jm_getInstance_3 jp1 jp2 jp3)
      (cond
        [(and (JR.namedInstance? jp1 "AbeClientInformationInterface") (JR.namedInstance? jp2 "TransformInfoInterface") (JR.namedInstance? jp3 "AbPath"))
         ((lambda (_abeClientInformation _transformInfoInterface _objectConfigFileAbPath)
    (let ([_data JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Could Not Load Object Config" (TransformInfoObjectConfigAndManipulatorFactory.jm_getInstance_0) (JR.get-field f_GET_INSTANCE (JR.get-field f_commonStrings this)) _e)))
            (raise _e)))])
            (set! _data (JR.send (CryptFileReader.jnew_2 (JR.get-field f_UNCRYPTED_EXTENSION (TransformInfoObjectConfigData.jm_getInstance_0)) (JR.get-field f_ENCRYPTED_EXTENSION (TransformInfoObjectConfigData.jm_getInstance_0))) jm_get_1 _objectConfigFileAbPath))
            (jreturn (JR.send this jm_getInstance_3 _abeClientInformation _transformInfoInterface (DomDocumentHelper.jm_create_1 _data))))))) jp1 jp2 jp3)]
        [else
         ((lambda (_abeClientInformation _transformInfoInterface _document)
    (let ([_stringValidationUtil JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed To Get Instance: ")
            (when (not (JR.null? _transformInfoInterface))
                (begin
                (set! _error (JR.concat _error (JR.send _transformInfoInterface jm_getName_0)))))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) (TransformInfoObjectConfigAndManipulatorFactory.jm_getInstance_0) "getInstance(document)" _e)))
            (raise _e)))])
            (set! _stringValidationUtil (StringValidationUtil.jm_getInstance_0))
            (if (and (not (JR.null? _transformInfoInterface)) (not (JR.send _stringValidationUtil jm_isEmpty_1 (JR.send _transformInfoInterface jm_getStoreName_0))))
                (begin
                (jreturn (GenericStoreTransformInfoObjectConfig.jnew_3 _abeClientInformation _transformInfoInterface _document)))
                (begin
                (jreturn (TransformInfoObjectConfig.jnew_2 _transformInfoInterface _document)))))))) jp1 jp2 jp3)]))
    (define/override (jm_getInstance_2 _abeClientInformation _transformInfoInterface)
    (let ([_stringValidationUtil JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed To Get Instance: ")
            (when (not (JR.null? _transformInfoInterface))
                (begin
                (set! _error (JR.concat _error (JR.send _transformInfoInterface jm_getName_0)))))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) (TransformInfoObjectConfigAndManipulatorFactory.jm_getInstance_0) (JR.get-field f_GET_INSTANCE (JR.get-field f_commonStrings this)) _e)))
            (raise _e)))])
            (set! _stringValidationUtil (StringValidationUtil.jm_getInstance_0))
            (if (and (not (JR.null? _transformInfoInterface)) (not (JR.send _stringValidationUtil jm_isEmpty_1 (JR.send _transformInfoInterface jm_getStoreName_0))))
                (begin
                (jreturn (GenericStoreTransformInfoObjectConfig.jnew_2 _abeClientInformation _transformInfoInterface)))
                (begin
                (jreturn (TransformInfoObjectConfig.jnew_1 _transformInfoInterface))))))))))
(define (TransformInfoObjectConfigAndManipulatorFactory.jclassValue) TransformInfoObjectConfigAndManipulatorFactory%)
(JR.registerType "TransformInfoObjectConfigAndManipulatorFactory" TransformInfoObjectConfigAndManipulatorFactory%)

(JR.registerClass! TransformInfoObjectConfigAndManipulatorFactory% TransformInfoObjectConfigAndManipulatorFactoryBase% #f)

(define TransformInfoObjectConfigAndManipulatorFactory.jcell_instance 'jnone)
(define (TransformInfoObjectConfigAndManipulatorFactory.jstatic_instance)
  (JR.clinitChain TransformInfoObjectConfigAndManipulatorFactoryBase%)
  (when (eq? TransformInfoObjectConfigAndManipulatorFactory.jcell_instance 'jnone) (set! TransformInfoObjectConfigAndManipulatorFactory.jcell_instance (TransformInfoObjectConfigAndManipulatorFactory.jnew_0)))
  TransformInfoObjectConfigAndManipulatorFactory.jcell_instance)
(define (TransformInfoObjectConfigAndManipulatorFactory.jsetstatic_instance value)
  (JR.clinitChain TransformInfoObjectConfigAndManipulatorFactoryBase%) (set! TransformInfoObjectConfigAndManipulatorFactory.jcell_instance value))

(define (TransformInfoObjectConfigAndManipulatorFactory.jinit_0 this)
  (TransformInfoObjectConfigAndManipulatorFactoryBase.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (TransformInfoObjectConfigAndManipulatorFactory.jnew_0)
  (JR.clinitChain TransformInfoObjectConfigAndManipulatorFactoryBase%)
  (define this (new TransformInfoObjectConfigAndManipulatorFactory% [jclass "TransformInfoObjectConfigAndManipulatorFactory"]))
  (TransformInfoObjectConfigAndManipulatorFactory.jinit_0 this)
  this)

(define (TransformInfoObjectConfigAndManipulatorFactory.jm_getInstance_0)
  (JR.clinitChain TransformInfoObjectConfigAndManipulatorFactoryBase%)
    (let ()
      (let/ec jreturn
        (jreturn (TransformInfoObjectConfigAndManipulatorFactory.jstatic_instance)))))



