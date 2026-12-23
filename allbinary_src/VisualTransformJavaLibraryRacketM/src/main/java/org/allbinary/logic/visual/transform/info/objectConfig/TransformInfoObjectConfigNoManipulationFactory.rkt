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
  "../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/document/DomDocumentHelper.rkt" (DomDocumentHelper.jm_create_1)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/control/crypt/file/CryptFileReader.rkt" (CryptFileReader.jnew_2)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./TransformInfoObjectConfigData.rkt" (TransformInfoObjectConfigData.jm_getInstance_0)])
(lazy-require ["./TransformInfoObjectConfig.rkt" (TransformInfoObjectConfig.jnew_2)])
(provide (all-defined-out))

(define TransformInfoObjectConfigNoManipulationFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigNoManipulationFactory")
    (field [f_logUtil JR.null])
    (define/public (jm_getInstance_2 _transformInfoInterface _objectConfigFileAbPath)
    (let ([_transformInfoObjectConfigData JR.null][_data JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Could Not Load Object Config" this (JR.get-field f_GET_INSTANCE _commonStrings) _e)))
            (raise _e)))])
            (set! _transformInfoObjectConfigData (TransformInfoObjectConfigData.jm_getInstance_0))
            (set! _data (JR.send (CryptFileReader.jnew_2 (JR.get-field f_UNCRYPTED_EXTENSION _transformInfoObjectConfigData) (JR.get-field f_ENCRYPTED_EXTENSION (JR.send _transformInfoObjectConfigData jm_getInstance_0))) jm_get_1 _objectConfigFileAbPath))
            (jreturn (TransformInfoObjectConfig.jnew_2 _transformInfoInterface (DomDocumentHelper.jm_create_1 _data)))))))))
(define (TransformInfoObjectConfigNoManipulationFactory.jclassValue) TransformInfoObjectConfigNoManipulationFactory%)
(JR.registerType "TransformInfoObjectConfigNoManipulationFactory" TransformInfoObjectConfigNoManipulationFactory%)

(define TransformInfoObjectConfigNoManipulationFactory.jcell_instance 'jnone)
(define (TransformInfoObjectConfigNoManipulationFactory.jstatic_instance)
  (when (eq? TransformInfoObjectConfigNoManipulationFactory.jcell_instance 'jnone) (set! TransformInfoObjectConfigNoManipulationFactory.jcell_instance (TransformInfoObjectConfigNoManipulationFactory.jnew_0)))
  TransformInfoObjectConfigNoManipulationFactory.jcell_instance)
(define (TransformInfoObjectConfigNoManipulationFactory.jsetstatic_instance value) (set! TransformInfoObjectConfigNoManipulationFactory.jcell_instance value))

(define (TransformInfoObjectConfigNoManipulationFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (TransformInfoObjectConfigNoManipulationFactory.jnew_0)
  (define this (new TransformInfoObjectConfigNoManipulationFactory% [jclass "TransformInfoObjectConfigNoManipulationFactory"]))
  (TransformInfoObjectConfigNoManipulationFactory.jinit_0 this)
  this)

(define (TransformInfoObjectConfigNoManipulationFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TransformInfoObjectConfigNoManipulationFactory.jstatic_instance)))))



