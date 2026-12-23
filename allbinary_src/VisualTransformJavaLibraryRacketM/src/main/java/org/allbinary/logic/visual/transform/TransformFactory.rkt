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
;; package org.allbinary.logic.visual.transform

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/util/HashMap.rkt")
(lazy-require ["../../../../../org/allbinary/data/tables/transform/info/TransformInfoEntityBuilder.rkt" (TransformInfoEntityBuilder.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/visual/transform/info/TransformInfoData.rkt" (TransformInfoData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/visual/transform/info/TransformInfoHttpFactory.rkt" (TransformInfoHttpFactory.jm_getInstance_2)])
(lazy-require ["../../../../../org/allbinary/logic/visual/transform/info/TransformInfoObjectFactory.rkt" (TransformInfoObjectFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define TransformFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.TransformFactory")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (define/public (jm_getInstance_3 jp1 jp2 jp3)
      (cond
        [(and (JR.namedInstance? jp1 "AbeClientInformationInterface") (or (JR.null? jp2) (string? jp2)) (JR.namedInstance? jp3 "TransformInfoInterface"))
         ((lambda (_abeClientInformation _viewName _ownerTransformInfoInterface)
    (let ([_ownerTransformInfoHttpInterface JR.null][_transformInfoEntity JR.null][_transformInfoInterface JR.null][_anyType JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_GET_INSTANCE (JR.get-field f_commonStrings this)) _e)))
            (raise _e)))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORY (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Creating Transform: " _viewName) this (JR.get-field f_GET_INSTANCE (JR.get-field f_commonStrings this)))))
            (set! _ownerTransformInfoHttpInterface _ownerTransformInfoInterface)
            (set! _transformInfoEntity (TransformInfoEntityBuilder.jm_getInstance_0))
            (set! _transformInfoInterface (JR.send _transformInfoEntity jm_get_3 _viewName (JR.send _ownerTransformInfoHttpInterface jm_getPropertiesHashMap_0) (JR.send _ownerTransformInfoHttpInterface jm_getPageContext_0)))
            (when (JR.null? _transformInfoInterface)
                (begin
                (raise (JR.newException "Exception" (JR.concat "No Such View In DB: " _viewName)))))
            (JR.send _transformInfoInterface jm_setChild_0)
            (set! _anyType (JR.send (TransformInfoObjectFactory.jm_getInstance_0) jm_getInstance_2 _abeClientInformation _transformInfoInterface))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORY (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Created Transform: " _viewName) this (JR.get-field f_GET_INSTANCE (JR.get-field f_commonStrings this)))))
            (jreturn _anyType))))) jp1 jp2 jp3)]
        [else
         ((lambda (_abeClientInformation _propertiesHashMap _pageContext)
    (let ([_transformInfoData JR.null][_transformInfoEntity JR.null][_transformInfoInterface JR.null][_anyType JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 "Failed To Get Instance: ")
                (JR.send _stringBuffer jm_append_1 (JR.send _propertiesHashMap jm_get_1 (JR.get-field f_NAME (TransformInfoData.jm_getInstance_0))))
                (JR.send _stringBuffer jm_append_1 "->TransformFactory")
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_GET_INSTANCE (JR.get-field f_commonStrings this)) _e)))
            (raise _e)))])
            (set! _transformInfoData (TransformInfoData.jm_getInstance_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORY (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Creating Transform: " (JR.str (JR.send _propertiesHashMap jm_get_1 (JR.get-field f_NAME _transformInfoData)))) this (JR.get-field f_GET_INSTANCE (JR.get-field f_commonStrings this)))))
            (set! _transformInfoEntity (TransformInfoEntityBuilder.jm_getInstance_0))
            (set! _transformInfoInterface (JR.send _transformInfoEntity jm_get_3 (JR.send _propertiesHashMap jm_get_1 (JR.get-field f_NAME _transformInfoData)) _propertiesHashMap _pageContext))
            (if (not (JR.null? _transformInfoInterface))
                (begin
                (JR.send _transformInfoInterface jm_override_1 _propertiesHashMap))
                (begin
                (set! _transformInfoInterface (TransformInfoHttpFactory.jm_getInstance_2 _propertiesHashMap _pageContext))))
            (set! _anyType (JR.send (TransformInfoObjectFactory.jm_getInstance_0) jm_getInstance_2 _abeClientInformation _transformInfoInterface))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORY (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Created Transform: " (JR.str (JR.send _propertiesHashMap jm_get_1 (JR.get-field f_NAME _transformInfoData)))) this (JR.get-field f_GET_INSTANCE (JR.get-field f_commonStrings this)))))
            (jreturn _anyType))))) jp1 jp2 jp3)]))
    (define/public (jm_getInstance_2 _abeClientInformation _transformInfoInterface)
    (let ([_anyType JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getInstance(TransformInfoInterface)" _e)))
            (raise _e)))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORY (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Creating Transform: " (JR.send _transformInfoInterface jm_getName_0)) this "getInstance(TransformInfoInterface)")))
            (set! _anyType (JR.send (TransformInfoObjectFactory.jm_getInstance_0) jm_getInstance_2 _abeClientInformation _transformInfoInterface))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORY (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Created Transform: " (JR.send _transformInfoInterface jm_getName_0)) this "getInstance(TransformInfoInterface)")))
            (jreturn _anyType)))))))
(define (TransformFactory.jclassValue) TransformFactory%)
(JR.registerType "TransformFactory" TransformFactory%)

(define TransformFactory.jcell_instance 'jnone)
(define (TransformFactory.jstatic_instance)
  (when (eq? TransformFactory.jcell_instance 'jnone) (set! TransformFactory.jcell_instance (TransformFactory.jnew_0)))
  TransformFactory.jcell_instance)
(define (TransformFactory.jsetstatic_instance value) (set! TransformFactory.jcell_instance value))

(define (TransformFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (TransformFactory.jnew_0)
  (define this (new TransformFactory% [jclass "TransformFactory"]))
  (TransformFactory.jinit_0 this)
  this)

(define (TransformFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TransformFactory.jstatic_instance)))))



