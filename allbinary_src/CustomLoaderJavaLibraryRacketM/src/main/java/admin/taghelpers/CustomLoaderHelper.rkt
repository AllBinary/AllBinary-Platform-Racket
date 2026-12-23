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
  "../../java/util/HashMap.rkt")
(lazy-require ["../../org/allbinary/globals/AppUrlGlobals.rkt" (AppUrlGlobals.jnew_0)])
(lazy-require ["../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getWebappPath_0 URLGLOBALS.jm_init_1)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define CustomLoaderHelper%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.CustomLoaderHelper")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (define/public (jm_getWebappPath_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (jreturn JR.null)))])
            (jreturn (URLGLOBALS.jm_getWebappPath_0))))))
    (define/public (jm_setWebappPath_1 _path)
    (let ([_urlGlobals JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "setWebappPath()" _e)))))])
            (set! _urlGlobals (AppUrlGlobals.jnew_0))
            (JR.send _urlGlobals jm_setWebappPath_1 _path)
            (URLGLOBALS.jm_init_1 _urlGlobals)))))))
(define (CustomLoaderHelper.jclassValue) CustomLoaderHelper%)
(JR.registerType "CustomLoaderHelper" CustomLoaderHelper%)

(define (CustomLoaderHelper.jinit_2 this _hashMap _pageContext)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (CustomLoaderHelper.jnew_2 _hashMap _pageContext)
  (define this (new CustomLoaderHelper% [jclass "CustomLoaderHelper"]))
  (CustomLoaderHelper.jinit_2 this _hashMap _pageContext)
  this)

(define (CustomLoaderHelper.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (CustomLoaderHelper.jnew_0)
  (define this (new CustomLoaderHelper% [jclass "CustomLoaderHelper"]))
  (CustomLoaderHelper.jinit_0 this)
  this)



