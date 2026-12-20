; extends

; nested yaml blocks for kubernetes
(block_node
  (block_scalar) @injection.content
  (#lua-match? @injection.content "^|%p?\n%s*apiVersion:%s*[%w%p%d]+%s*\n")
  (#offset! @injection.content 0 1 0 0)
  (#set! injection.language "yaml"))

; jinja for yaml
((string_scalar) @injection.content
  (#lua-match? @injection.content "{{.*}}")
  (#set! injection.language "jinja"))

((double_quote_scalar) @injection.content
  (#lua-match? @injection.content "{{.*}}")
  (#set! injection.language "jinja"))

((single_quote_scalar) @injection.content
  (#lua-match? @injection.content "{{.*}}")
  (#set! injection.language "jinja"))
