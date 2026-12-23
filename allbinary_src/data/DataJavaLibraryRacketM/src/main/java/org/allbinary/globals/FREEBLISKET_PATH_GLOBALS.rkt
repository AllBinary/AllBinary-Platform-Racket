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
  "../../../allbinary_java.rkt")
(lazy-require ["../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["./PATH_GLOBALS.rkt" (PATH_GLOBALS.jm_getInstance_0)])
(provide (all-defined-out))

(define FREEBLISKET_PATH_GLOBALS%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.globals.FREEBLISKET_PATH_GLOBALS")
    (field [f_INSTALLPATH JR.null])
    (field [f_XSLPATH JR.null])
    (field [f_TEMPLATEPATH JR.null])
    (field [f_STYLEPATH JR.null])
    (field [f_THEMEPATH JR.null])
    (field [f_DBINITPATH JR.null])
    (field [f_LINEDATAPATH JR.null])
    (field [f_CONFIGURATIONPATH JR.null])
    (field [f_USERCONFIGURATIONPATH JR.null])
    (field [f_CONTEXTCONFIGURATIONPATH JR.null])
    (field [f_LICENSEERRORPAGE JR.null])
    (field [f_ERRORPAGE JR.null])))
(define (FREEBLISKET_PATH_GLOBALS.jclassValue) FREEBLISKET_PATH_GLOBALS%)
(JR.registerType "FREEBLISKET_PATH_GLOBALS" FREEBLISKET_PATH_GLOBALS%)

(define FREEBLISKET_PATH_GLOBALS.jcell_instance 'jnone)
(define (FREEBLISKET_PATH_GLOBALS.jstatic_instance)
  (when (eq? FREEBLISKET_PATH_GLOBALS.jcell_instance 'jnone) (set! FREEBLISKET_PATH_GLOBALS.jcell_instance (FREEBLISKET_PATH_GLOBALS.jnew_0)))
  FREEBLISKET_PATH_GLOBALS.jcell_instance)
(define (FREEBLISKET_PATH_GLOBALS.jsetstatic_instance value) (set! FREEBLISKET_PATH_GLOBALS.jcell_instance value))

(define (FREEBLISKET_PATH_GLOBALS.jinit_0 this)
    
    
    (set-field! f_TEMPLATEPATH this (JR.concat "template" (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0))))
    (set-field! f_STYLEPATH this (JR.concat (JR.concat (JR.get-field f_TEMPLATEPATH this) "style") (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0))))
    (set-field! f_THEMEPATH this (JR.concat (JR.concat (JR.get-field f_STYLEPATH this) "theme") (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0))))
    (set-field! f_DBINITPATH this (JR.concat (JR.concat (JR.get-field f_INIT_PATH (PATH_GLOBALS.jm_getInstance_0)) "db") (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0))))
    (set-field! f_LINEDATAPATH this (JR.concat (JR.concat (JR.get-field f_INIT_PATH (PATH_GLOBALS.jm_getInstance_0)) "lineData") (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0))))
    
    
    
    (set-field! f_LICENSEERRORPAGE this "LicensingError.jsp")
    (set-field! f_ERRORPAGE this "Error.jsp")
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 "install")
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0)))
        (JR.set-field! f_INSTALLPATH this (JR.send _stringBuffer jm_toString_0))
        (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_INIT_PATH (PATH_GLOBALS.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 "views")
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0)))
        (JR.set-field! f_XSLPATH this (JR.send _stringBuffer jm_toString_0))
        (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_XSLPATH this))
        (JR.send _stringBuffer jm_append_1 "configuration")
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0)))
        (JR.set-field! f_CONFIGURATIONPATH this (JR.send _stringBuffer jm_toString_0))
        (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_CONFIGURATIONPATH this))
        (JR.send _stringBuffer jm_append_1 "user")
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0)))
        (JR.set-field! f_USERCONFIGURATIONPATH this (JR.send _stringBuffer jm_toString_0))
        (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_CONFIGURATIONPATH this))
        (JR.send _stringBuffer jm_append_1 "context")
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0)))
        (JR.set-field! f_CONTEXTCONFIGURATIONPATH this (JR.send _stringBuffer jm_toString_0))
        (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0)))))
(define (FREEBLISKET_PATH_GLOBALS.jnew_0)
  (define this (new FREEBLISKET_PATH_GLOBALS% [jclass "FREEBLISKET_PATH_GLOBALS"]))
  (FREEBLISKET_PATH_GLOBALS.jinit_0 this)
  this)

(define (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (FREEBLISKET_PATH_GLOBALS.jstatic_instance)))))



