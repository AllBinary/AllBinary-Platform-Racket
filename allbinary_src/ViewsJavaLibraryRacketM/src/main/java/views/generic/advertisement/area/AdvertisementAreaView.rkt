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
;; package views.generic.advertisement.area

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"
  "../../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt")
(lazy-require ["../../../../org/allbinary/business/advertisement/area/AdvertisementAreaData.rkt" (AdvertisementAreaData.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/data/tables/advertisement/areas/AdvertisementAreasEntityFactory.rkt" (AdvertisementAreasEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt"))
(provide (all-from-out "../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define AdvertisementAreaView%
  (class HttpStoreComponentView%
    (super-new)
    (define/override (jm_getClass_0) "views.generic.advertisement.area.AdvertisementAreaView")
    (field [f_advertisementAreaName JR.null])
    (define/public (jm_toXmlNode_1 _document)
    (let ([_advertisementAreasEntityInterface JR.null][_advertisementAreaInterface JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_XSLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "toXmlNode" _e)))
            (raise _e)))])
            (set! _advertisementAreasEntityInterface (AdvertisementAreasEntityFactory.jm_getInstance_0))
            (set! _advertisementAreaInterface (JR.send _advertisementAreasEntityInterface jm_get_2 (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getStoreName_0) (JR.get-field f_advertisementAreaName this)))
            (jreturn JR.null)))))
    (define/public (jm_addDomNodeInterfaces_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_addDomNodeInterface_1 this))))
    (define/override (jm_view_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "view()" _e)))
            (raise _e)))])
            (JR.send this jm_addDomNodeInterfaces_0)
            (jreturn (super jm_view_0))))))))
(define (AdvertisementAreaView.jclassValue) AdvertisementAreaView%)
(JR.registerType "AdvertisementAreaView" AdvertisementAreaView%)

(JR.registerClass! AdvertisementAreaView% HttpStoreComponentView% #f)

(define (AdvertisementAreaView.jinit_1 this _transformInfoInterface)
  (HttpStoreComponentView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_advertisementAreaName this (JR.send (JR.send this jm_getPropertiesHashMap_0) jm_get_1 (JR.get-field f_NAME (AdvertisementAreaData.jm_getInstance_0)))))))
(define (AdvertisementAreaView.jnew_1 _transformInfoInterface)
  (JR.clinitChain HttpStoreComponentView%)
  (define this (new AdvertisementAreaView% [jclass "AdvertisementAreaView"]))
  (AdvertisementAreaView.jinit_1 this _transformInfoInterface)
  this)



