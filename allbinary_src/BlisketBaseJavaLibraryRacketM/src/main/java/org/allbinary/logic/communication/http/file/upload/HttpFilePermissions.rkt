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
;; package org.allbinary.logic.communication.http.file.upload

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/business/user/role/BasicUserRoleFactory.rkt" (BasicUserRoleFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/io/file/AbFile.rkt" (AbFile.jm_createAbFileFromAbPath_1)])
(lazy-require ["../../../../../../../org/allbinary/logic/io/path/AbPath.rkt" (AbPath.jnew_2)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./FileUploadData.rkt" (FileUploadData.jm_getInstance_0)])
(provide (all-defined-out))

(define HttpFilePermissions%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.http.file.upload.HttpFilePermissions")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_file JR.null])
    (field [f_userRoles JR.null])
    (define/public (jm_isFile_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_file this) jm_isFile_0)))))
    (define/public (jm_getUserRoles_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_userRoles this)))))))
(define (HttpFilePermissions.jclassValue) HttpFilePermissions%)
(JR.registerType "HttpFilePermissions" HttpFilePermissions%)

(define (HttpFilePermissions.jinit_1 this _fullPath)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (set-field! f_userRoles this (BasicArrayListD.jnew_0))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_file this (AbFile.jm_createAbFileFromAbPath_1 (AbPath.jnew_2 (JR.send _fullPath jm_toFileSystemString_0) (JR.get-field f_FILE (FileUploadData.jm_getInstance_0)))))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Loading Privileges: " (JR.send _fullPath jm_toFileSystemString_0)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))
        (when (JR.send this jm_isFile_0)
            (begin
            (JR.send (JR.get-field f_userRoles this) jm_add_1 (JR.get-field f_ADMINISTRATOR (BasicUserRoleFactory.jm_getInstance_0)))))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "User Roles: " (JR.str (JR.get-field f_userRoles this))) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))))
(define (HttpFilePermissions.jnew_1 _fullPath)
  (define this (new HttpFilePermissions% [jclass "HttpFilePermissions"]))
  (HttpFilePermissions.jinit_1 this _fullPath)
  this)



