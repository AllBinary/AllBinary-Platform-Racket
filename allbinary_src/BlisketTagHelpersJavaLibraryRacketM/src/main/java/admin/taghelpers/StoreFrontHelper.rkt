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
;; package admin.taghelpers

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt"
  "../../java/util/HashMap.rkt"
  "./TagHelper.rkt")
(lazy-require ["../../org/allbinary/business/context/modules/storefront/StoreFront.rkt" (StoreFront.jnew_0)])
(lazy-require ["../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/business/context/modules/storefront/StoreFrontFactory.rkt" (StoreFrontFactory.jm_getInstance_1)])
(lazy-require ["../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/string/regex/replace/Replace.rkt" (Replace.jnew_2)])
(lazy-require ["../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./TagHelper.rkt"))

(define StoreFrontHelper%
  (class TagHelper%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.StoreFrontHelper")
    (field [f_storeFrontInterface JR.null])
    (field [f_currentLocation JR.null])
    (field [f_currentHomeLocation JR.null])
    (define/public (jm_getCurrentLocation_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_currentLocation this)))))
    (define/public (jm_getCurrentHomeLocation_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_currentHomeLocation this)))))))
(define (StoreFrontHelper.jclassValue) StoreFrontHelper%)
(JR.registerType "StoreFrontHelper" StoreFrontHelper%)

(JR.registerClass! StoreFrontHelper% TagHelper% #f)

(define (StoreFrontHelper.jinit_2 this _hashMap _pageContext)
  (TagHelper.jinit_0 this)
    
    
    
    (let ([_storeName JR.null][_stringUtil JR.null])
      (let/ec jreturn
        (set! _storeName (JR.send _hashMap jm_get_1 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0))))
        (if (not (JR.null? _storeName))
            (begin
            (JR.set-field! f_storeFrontInterface this (StoreFrontFactory.jm_getInstance_1 _storeName))
            (JR.set-field! f_currentLocation this (JR.send (Replace.jnew_2 (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0)) "%20") jm_all_1 (JR.concat (JR.send (JR.get-field f_storeFrontInterface this) jm_getCurrentHostName_0) (JR.send (JR.get-field f_storeFrontInterface this) jm_getCurrentHostNamePath_0))))
            (JR.set-field! f_currentHomeLocation this (JR.send (Replace.jnew_2 (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0)) "%20") jm_all_1 (JR.concat (JR.send (JR.get-field f_storeFrontInterface this) jm_getCurrentHomeHostName_0) (JR.send (JR.get-field f_storeFrontInterface this) jm_getCurrentHomeHostNamePath_0)))))
            (begin
            (set! _stringUtil (StringUtil.jm_getInstance_0))
            (JR.set-field! f_storeFrontInterface this (StoreFront.jnew_0))
            (JR.set-field! f_currentLocation this (JR.get-field f_EMPTY_STRING _stringUtil))
            (JR.set-field! f_currentHomeLocation this (JR.get-field f_EMPTY_STRING _stringUtil)))))))
(define (StoreFrontHelper.jnew_2 _hashMap _pageContext)
  (JR.clinitChain TagHelper%)
  (define this (new StoreFrontHelper% [jclass "StoreFrontHelper"]))
  (StoreFrontHelper.jinit_2 this _hashMap _pageContext)
  this)



