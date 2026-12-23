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
;; package org.allbinary.globals

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "./UrlGlobalsInterface.rkt")
(lazy-require ["../../../org/allbinary/business/init/InitInfo.rkt" (InitInfo.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./UrlGlobalsInterface.rkt"))

(define WebAppUrlGlobals%
  (class UrlGlobalsInterface%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.globals.WebAppUrlGlobals")
    (field [f_path JR.null])
    (field [f_isWebappPathSet #f])
    (define/override (jm_isTestingMode_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (InitInfo.jm_getInstance_0) jm_isTesting_0)))))
    (define/override (jm_getWebappPath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_path this)))))
    (define/public (jm_setWebappPath_1 _path)
    (let ()
      (let/ec jreturn
        (set! _path _path)
        (JR.set-field! f_isWebappPathSet this #t))))
    (define/override (jm_getTestHtmlPath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (InitInfo.jm_getInstance_0) jm_getTestHtmlPath_0)))))
    (define/override (jm_getMainPath_0)
    (let ([_mainPath JR.null])
      (let/ec jreturn
        (set! _mainPath (JR.send (InitInfo.jm_getInstance_0) jm_getMainPath_0))
        (if (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 _mainPath))
            (begin
            (jreturn _mainPath))
            (if (JR.get-field f_isWebappPathSet this)
            (begin
            (jreturn (JR.send this jm_getWebappPath_0)))
            (begin
            (raise (JR.newException "Exception" "Webapp Path is not set"))))))))))
(define (WebAppUrlGlobals.jclassValue) WebAppUrlGlobals%)
(JR.registerType "WebAppUrlGlobals" WebAppUrlGlobals%)

(JR.registerClass! WebAppUrlGlobals% UrlGlobalsInterface% #f)

(define (WebAppUrlGlobals.jinit_0 this)
  (UrlGlobalsInterface.jinit_0 this)
    
    (set-field! f_isWebappPathSet this #f)
  (void))
(define (WebAppUrlGlobals.jnew_0)
  (JR.clinitChain UrlGlobalsInterface%)
  (define this (new WebAppUrlGlobals% [jclass "WebAppUrlGlobals"]))
  (WebAppUrlGlobals.jinit_0 this)
  this)



