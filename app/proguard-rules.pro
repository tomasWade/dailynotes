# R8 规则（首次启用 minify 的 release 构建补齐）
# Tink（经 androidx.security:security-crypto 间接引入）引用了 errorprone 注解，
# 这些注解是 compileOnly 依赖、运行时不存在，R8 的标准处理就是 dontwarn
# （即 R8 报错信息里 missing_rules.txt 生成的同款规则）
-dontwarn com.google.errorprone.annotations.**
