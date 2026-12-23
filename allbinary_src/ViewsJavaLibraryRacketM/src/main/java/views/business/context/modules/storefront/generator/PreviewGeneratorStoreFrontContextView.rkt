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
  "./GeneratorStoreFrontContextView.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/visual/transform/info/TransformInfoData.rkt" (TransformInfoData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/visual/transform/info/TransformInfosData.rkt" (TransformInfosData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./GeneratorStoreFrontContextView.rkt"))

(define PreviewGeneratorStoreFrontContextView%
  (class GeneratorStoreFrontContextView%
    (super-new)
    (define/override (jm_getClass_0) "views.business.context.modules.storefront.generator.PreviewGeneratorStoreFrontContextView")
    (define/override (jm_view_0)
    (let ([_httpTransformInfoInterface JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "view()" _e)))
            (raise _e)))])
            (set! _httpTransformInfoInterface (JR.send this jm_getTransformInfoInterface_0))
            (JR.send (JR.send _httpTransformInfoInterface jm_getPropertiesHashMap_0) jm_put_2 (JR.get-field f_PARTIAL (TransformInfoData.jm_getInstance_0)) (JR.concat (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0)) (JR.get-field f_PREVIEW (TransformInfosData.jm_getInstance_0))))
            (jreturn (JR.send this jm_view_1 (JR.get-field f_PREVIEW (TransformInfosData.jm_getInstance_0))))))))))
(define (PreviewGeneratorStoreFrontContextView.jclassValue) PreviewGeneratorStoreFrontContextView%)
(JR.registerType "PreviewGeneratorStoreFrontContextView" PreviewGeneratorStoreFrontContextView%)

(JR.registerClass! PreviewGeneratorStoreFrontContextView% GeneratorStoreFrontContextView% #f)

(define (PreviewGeneratorStoreFrontContextView.jinit_1 this _transformInfoInterface)
  (GeneratorStoreFrontContextView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (PreviewGeneratorStoreFrontContextView.jnew_1 _transformInfoInterface)
  (JR.clinitChain GeneratorStoreFrontContextView%)
  (define this (new PreviewGeneratorStoreFrontContextView% [jclass "PreviewGeneratorStoreFrontContextView"]))
  (PreviewGeneratorStoreFrontContextView.jinit_1 this _transformInfoInterface)
  this)



