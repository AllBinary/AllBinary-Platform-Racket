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
;; package views.business.context.modules.storefront.generator

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/visual/transform/generator/TransformsGeneratorUtil.rkt" (TransformsGeneratorUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/visual/transform/info/TransformInfosData.rkt" (TransformInfosData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt"))

(define GeneratorStoreFrontContextView%
  (class HttpStoreComponentView%
    (super-new)
    (define/override (jm_getClass_0) "views.business.context.modules.storefront.generator.GeneratorStoreFrontContextView")
    (define/public (jm_view_1 _group)
    (let ([_result JR.null])
      (let/ec jreturn
        (set! _result (JR.send (TransformsGeneratorUtil.jm_getInstance_0) jm_generateComponentsFromObjectConfig_3 (JR.get-field f_abeClientInformation this) (JR.send this jm_getTransformInfoInterface_0) _group))
        (if (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPEXTRAOUTPUT (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (jreturn _result))
            (begin
            (jreturn (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))))))
    (define/override (jm_view_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "view()" _e)))
            (raise _e)))])
            (jreturn (JR.send this jm_view_1 (JR.get-field f_ALL (TransformInfosData.jm_getInstance_0))))))))))
(define (GeneratorStoreFrontContextView.jclassValue) GeneratorStoreFrontContextView%)
(JR.registerType "GeneratorStoreFrontContextView" GeneratorStoreFrontContextView%)

(JR.registerClass! GeneratorStoreFrontContextView% HttpStoreComponentView% #f)

(define (GeneratorStoreFrontContextView.jinit_1 this _transformInfoInterface)
  (HttpStoreComponentView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "View Name: " (JR.send _transformInfoInterface jm_getName_0)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))))
(define (GeneratorStoreFrontContextView.jnew_1 _transformInfoInterface)
  (JR.clinitChain HttpStoreComponentView%)
  (define this (new GeneratorStoreFrontContextView% [jclass "GeneratorStoreFrontContextView"]))
  (GeneratorStoreFrontContextView.jinit_1 this _transformInfoInterface)
  this)



