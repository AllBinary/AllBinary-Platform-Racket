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
;; package org.allbinary.business.context.modules.storefronts

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/HashMap.rkt"
  "../../../../../../org/allbinary/business/init/InitSql.rkt")
(lazy-require ["../../../../../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/business/init/db/UserDbInitInfo.rkt" (UserDbInitInfo.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./BasicStoreFront.rkt" (BasicStoreFront.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/business/init/InitSql.rkt"))

(define BasicStoreFrontsEntity%
  (class InitSql%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.modules.storefronts.BasicStoreFrontsEntity")
    (inherit/super jm_getRow_1)
    (field [f_logUtil JR.null])
    (define/public (jm_getStoreFrontInterface_1 _name)
    (let ([_keysAndValues JR.null][_storeHashMap JR.null])
      (let/ec jreturn
        (set! _keysAndValues (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _keysAndValues jm_put_2 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0)) _name)
        (set! _storeHashMap (super jm_getRow_1 _keysAndValues))
        (when (JR.null? _storeHashMap)
            (begin
            (raise (JR.newException "Exception" (JR.concat "No Such Store: " _name)))))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_FACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "StoreFront: " (JR.send _storeHashMap jm_toString_0)) this "getStore()")))
        (jreturn (BasicStoreFront.jnew_1 _storeHashMap)))))))
(define (BasicStoreFrontsEntity.jclassValue) BasicStoreFrontsEntity%)
(JR.registerType "BasicStoreFrontsEntity" BasicStoreFrontsEntity%)

(JR.registerClass! BasicStoreFrontsEntity% InitSql% #f)

(define (BasicStoreFrontsEntity.jinit_0 this)
  (InitSql.jinit_1 this (UserDbInitInfo.jnew_0))
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_tableName this "storefronts")
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setTable_1 (JR.get-field f_tableName this)))))
(define (BasicStoreFrontsEntity.jnew_0)
  (JR.clinitChain InitSql%)
  (define this (new BasicStoreFrontsEntity% [jclass "BasicStoreFrontsEntity"]))
  (BasicStoreFrontsEntity.jinit_0 this)
  this)



