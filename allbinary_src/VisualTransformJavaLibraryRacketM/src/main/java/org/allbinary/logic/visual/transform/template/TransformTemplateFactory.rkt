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
;; package org.allbinary.logic.visual.transform.template

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/HashMap.rkt")
(lazy-require ["../../../../../../org/allbinary/data/tables/transform/info/TransformInfoEntityBuilder.rkt" (TransformInfoEntityBuilder.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/visual/transform/info/TransformInfoObjectFactory.rkt" (TransformInfoObjectFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define TransformTemplateFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.template.TransformTemplateFactory")
    (field [f_logUtil JR.null])
    (define/public (jm_getInstance_4 _abeClientInformation _templateName _propertiesHashMap _pageContext)
    (let ([_transformInfoEntity JR.null][_transformInfoInterface JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed To Get Instance")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat (JR.concat _error _templateName) "->TemplateFactory") this "getInstance(viewName, HashMap, PageContext)" _e)))
            (raise _e)))])
            (set! _transformInfoEntity (TransformInfoEntityBuilder.jm_getInstance_0))
            (set! _transformInfoInterface (JR.send _transformInfoEntity jm_get_3 _templateName _propertiesHashMap _pageContext))
            (jreturn (JR.send (TransformInfoObjectFactory.jm_getInstance_0) jm_getInstance_2 _abeClientInformation _transformInfoInterface))))))))
(define (TransformTemplateFactory.jclassValue) TransformTemplateFactory%)
(JR.registerType "TransformTemplateFactory" TransformTemplateFactory%)

(define TransformTemplateFactory.jcell_instance 'jnone)
(define (TransformTemplateFactory.jstatic_instance)
  (when (eq? TransformTemplateFactory.jcell_instance 'jnone) (set! TransformTemplateFactory.jcell_instance (TransformTemplateFactory.jnew_0)))
  TransformTemplateFactory.jcell_instance)
(define (TransformTemplateFactory.jsetstatic_instance value) (set! TransformTemplateFactory.jcell_instance value))

(define (TransformTemplateFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (TransformTemplateFactory.jnew_0)
  (define this (new TransformTemplateFactory% [jclass "TransformTemplateFactory"]))
  (TransformTemplateFactory.jinit_0 this)
  this)

(define (TransformTemplateFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TransformTemplateFactory.jstatic_instance)))))



