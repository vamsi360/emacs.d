;;; lang-java.el --- Java development with lsp-java (jdtls) -*- lexical-binding: t; -*-

(use-package lsp-java
  :after lsp-mode
  :custom
  ;; Tune JVM heap for large Maven/Gradle codebases (adjust -Xmx as needed)
  (lsp-java-vmargs '("-XX:+UseParallelGC"
                     "-XX:GCTimeRatio=4"
                     "-XX:AdaptiveSizePolicyWeight=90"
                     "-Dsun.zip.disableMemoryMapping=true"
                     "-Xmx4G"
                     "-Xms512m"))
  (lsp-java-autobuild-enabled t)
  (lsp-java-import-gradle-enabled t)
  (lsp-java-import-maven-enabled t)
  (lsp-java-save-actions-organize-imports t)
  :hook
  ((java-mode java-ts-mode) . (lambda ()
                                 (require 'lsp-java)
                                 (require 'dap-java)
                                 (lsp-deferred))))

(provide 'lang-java)

