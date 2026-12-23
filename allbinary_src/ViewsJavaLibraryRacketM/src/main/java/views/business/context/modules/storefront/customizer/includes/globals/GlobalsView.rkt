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
;; package views.business.context.modules.storefront.customizer.includes.globals

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"
  "../../../../../../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt")
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/visual/transform/template/customizer/includes/globals/GlobalsValidation.rkt" (GlobalsValidation.jnew_1)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt"))
(provide (all-from-out "../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define GlobalsView%
  (class HttpStoreComponentView%
    (super-new)
    (define/override (jm_getClass_0) "views.business.context.modules.storefront.customizer.includes.globals.GlobalsView")
    (field [f_globalsValidation JR.null])
    (define/public (jm_addDomNodeInterfaces_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_addDomNodeInterface_1 (JR.get-field f_globalsValidation this)))))
    (define/public (jm_toXmlNode_1 _document)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_XSLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "toXmlNode" _e)))
            (raise _e)))])
            (jreturn (JR.send (JR.get-field f_globalsValidation this) jm_toXmlNode_1 _document))))))
    (define/override (jm_view_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "view()" _e)))
            (raise _e)))])
            (JR.send this jm_addDomNodeInterfaces_0)
            (jreturn (super jm_view_0))))))))
(define (GlobalsView.jclassValue) GlobalsView%)
(JR.registerType "GlobalsView" GlobalsView%)

(JR.registerClass! GlobalsView% HttpStoreComponentView% #f)

(define (GlobalsView.jinit_1 this _transformInfoInterface)
  (HttpStoreComponentView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_globalsValidation this (GlobalsValidation.jnew_1 (JR.send (JR.send this jm_getWeblisketSession_0) jm_getStoreName_0))))))
(define (GlobalsView.jnew_1 _transformInfoInterface)
  (JR.clinitChain HttpStoreComponentView%)
  (define this (new GlobalsView% [jclass "GlobalsView"]))
  (GlobalsView.jinit_1 this _transformInfoInterface)
  this)



