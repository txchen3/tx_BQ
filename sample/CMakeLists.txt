set (CMAKE_RUNTIME_OUTPUT_DIRECTORY ${PROJECT_SOURCE_DIR}/bin)

# add_executable(symqg_indexing symqg_indexing.cpp)
# add_executable(symqg_querying symqg_querying.cpp)

# add_executable(ivf_rabitq_indexing ivf_rabitq_indexing.cpp)
# add_executable(ivf_rabitq_querying ivf_rabitq_querying.cpp)

set(AVX512_COMPILE_OPTIONS
    -mavx512f
    -mavx512cd
    -mavx512dq
    -mavx512bw
    -mavx512vl
    -mfma
    -mavx512vpopcntdq
)

add_executable(hnsw_rabitq_indexing hnsw_rabitq_indexing.cpp)
target_compile_options(hnsw_rabitq_indexing PRIVATE ${AVX512_COMPILE_OPTIONS}) 
target_link_libraries(hnsw_rabitq_indexing PRIVATE rabitq_headers) # 链接头文件库
# 如果需要，链接系统库
target_link_libraries(hnsw_rabitq_indexing PRIVATE m rt)

add_executable(hnsw_rabitq_querying hnsw_rabitq_querying.cpp)
target_compile_options(hnsw_rabitq_querying PRIVATE ${AVX512_COMPILE_OPTIONS})
target_link_libraries(hnsw_rabitq_querying PRIVATE rabitq_headers)
target_link_libraries(hnsw_rabitq_querying PRIVATE m rt)